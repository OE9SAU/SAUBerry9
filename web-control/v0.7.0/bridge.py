import socket, re, json, ipaddress, webbrowser, threading
from pathlib import Path, PureWindowsPath
import os, sys, subprocess
from interface_launcher import WindowsLauncher
from http.server import BaseHTTPRequestHandler, HTTPServer

import struct,time
from dxcluster import Cluster
cluster=Cluster()
rbn=Cluster(rbn=True)

def waterfall(d):
    auto=d.get('automatic',True) is True
    target=d.get('target','').strip()
    if target or not auto:
        ip=ipaddress.IPv4Address(target)
        if not any(ip in ipaddress.ip_network(n) for n in ('192.168.0.0/16','10.0.0.0/8','172.16.0.0/12')) or ip.packed[-1]==255:
            raise ValueError('Private Ziel-IP prüfen')
    udp=int(d.get('udp',19091))
    fps=int(d.get('fps',15))
    if not 1024<=udp<=65535 or not 1<=fps<=30:
        raise ValueError('UDP 1024–65535 und 1–30 Bilder/s wählen')
    return dict(automatic=auto,target=target,udp=udp,fps=fps,water=d.get('water',True) is True)

fields={
 'nb':('NB',0,2,'%d'),'nr':('NR',0,2,'%d'),'anf':('NT',0,1,'%d'),
 'f1':('ZZQ1',0,1,'%d'),'f2':('ZZQ2',0,1,'%d'),'f3':('ZZQ3',0,1,'%d'),
 'af':('ZZAX',-40,0,'%+03d'), 'rf':('RA',-12,48,'%02d'),
 'gain':('ZZAR',-20,120,'%+04d'), 'speed':('ZZGT',0,4,'%d'),
 'rit':('ZZRF',-9999,9999,'%+05d'), 'enabled':('ZZRT',0,1,'%d'),
 'fi':('ZZFI',0,11,'%02d')}
class Spectrum:
    sock=None
    error=''
    def stop(self):
        old,self.sock=self.sock,None
        if old: old.close()
    def start(self,ip,port=19091):
        self.stop()
        self.error=''
        try:
            self.sock=socket.socket(socket.AF_INET,socket.SOCK_DGRAM)
            self.sock.bind(('',port))
            self.sock.setblocking(False)
            self.ip=ip
        except OSError as exc:
            self.stop()
            self.error=str(exc)
    def frame(self):
        sock=self.sock
        if not sock:return {'error':self.error}
        result={}
        for _ in range(64):
            try: raw,addr=sock.recvfrom(1024)
            except OSError: break
            if addr[0]!=self.ip or (len(raw),raw[:4]) not in ((780,b'SB9W'),(792,b'SB9X')):continue
            low,width=struct.unpack('!II',raw[4:12])
            if 0<width<=10000000:
                result=dict(low=low,width=width,bins=list(raw[12:780]))
                if raw[:4]==b'SB9X':
                    fl,fh,vf=struct.unpack_from('!iii',raw,780)
                    result.update(filterLeft=fl/1000000,filterRight=fh/1000000,vfoPosition=vf/1000000)
        return result
spectrum=Spectrum()

# Map piHPSDR mode.h indices to persistent IDs. IDs 1..9 keep legacy memories.
NATIVE = (1,2,10,7,3,4,5,9,11,6,12,13)
LEGACY = (1,2,3,4,5,6,7,9)

class Radio:
    sock = None
    def close(self):
        spectrum.stop()
        if self.sock:
            self.sock.close()
            self.sock = None
    def query(self, key, size):
        self.sock.sendall((key+';').encode())
        data = bytearray()
        while len(data)<64:
            c=self.sock.recv(1)
            if not c: break
            if c==b';':
                if size is None:
                    if not data.startswith(key.encode()):return None
                    part=data[len(key):].strip()
                    if key=='IF':
                        # Read from the right because large frequency steps widen the field.
                        if re.fullmatch(rb'[0-9]{15,}[+-][0-9]{5,}[01]{2}000[01][0-9]{8}',part):
                            return int(part[-9:-8])
                        return None
                    if key=='RA':part=part[:2]
                    return int(part) if re.fullmatch(rb'[+-]?[0-9]+',part) else None
                if re.fullmatch(key.encode()+b'[0-9]'*size,data):
                    return int(data[len(key):])
                break
            data.extend(c)
        raise ValueError('Ungültige CAT-Antwort auf '+key)
    def subscribe(self,opts):
        self.options=opts
        self.renew=0
        self.subscription=None
        self.notice='Wasserfall aus'
        spectrum.stop()
        if not opts['water']:
            return
        spectrum.start(self.peer,opts['udp'])
        if spectrum.error:
            self.notice='UDP-Port nicht verfügbar'
            return
        target='0.0.0.0' if opts['automatic'] else opts['target']
        digits=''.join('%03d'%int(v) for v in target.split('.'))
        self.subscription='ZZQ4'+digits+'%05d%02d'%(opts['udp'],opts['fps'])
        self.destination=self.sock.getsockname()[0] if opts['automatic'] else target

    def heartbeat(self):
        if self.subscription and time.monotonic()>=self.renew:
            self.sock.sendall((self.subscription+';').encode())
            reply=bytearray()
            while len(reply)<32:
                c=self.sock.recv(1)
                if not c:raise ValueError('CAT getrennt')
                reply.extend(c)
                if c==b';':break
            if reply==b'ZZQ41;':
                self.notice=''
            elif reply==b'ZZQ42;':
                self.notice='RX1 bereits belegt'
            else:
                self.notice='Pi-Patch v0.4 prüfen'
                self.subscription=None
                spectrum.stop()
            self.renew=time.monotonic()+1.5

    def call(self,d):
        if 'ip' in d:
            self.close()
            ip=ipaddress.IPv4Address(d['ip'])
            port=int(d['port'])
            if not any(ip in ipaddress.ip_network(n) for n in ('192.168.0.0/16','10.0.0.0/8','172.16.0.0/12','127.0.0.0/8')) or not 1<=port<=65535:
                raise ValueError('Lokale IPv4-Adresse und Port prüfen')
            self.sock=socket.create_connection((str(ip),port),1.5)
            self.skip=set()
            self.native=True
            self.peer=str(ip)
            self.destination=''
            self.subscribe(waterfall(d))
            self.sock.setsockopt(socket.IPPROTO_TCP,socket.TCP_NODELAY,1)
        if d.get('close'):
            self.close()
            return {}
        if not self.sock: raise ValueError('CAT getrennt')
        if 'fa' in d or 'md' in d:
            if d.get('write') is not True: raise ValueError('Nur Lesen')
            if 'md' in d and d['md'] not in (NATIVE if self.native else LEGACY):
                raise ValueError('Betriebsart nicht verfügbar')
            if 'fa' in d:
                f=int(d['fa'])
                if not 100000<=f<=60000000: raise ValueError('Frequenz prüfen')
                self.sock.sendall(('FA%011d;'%f).encode())
            if 'md' in d:
                m=int(d['md'])
                cmd='ZZMD%02d;'%NATIVE.index(m) if self.native else 'MD%d;'%m
                self.sock.sendall(cmd.encode())
        if d.get('write') is True:
            cmds=[]
            for name,(key,lo,hi,fmt) in fields.items():
                if name not in d or name in self.skip: continue
                value=int(d[name])
                if not lo<=value<=hi:raise ValueError(name+' außerhalb des Bereichs')
                if name=='rf':value=((value+12)*99+30)//60
                cmds.append(key+fmt%value+';')
            if cmds:self.sock.sendall(''.join(cmds).encode())
        raw=self.query('ZZMD',None) if self.native else None
        if raw is None:
            self.native=False
            mode=self.query('MD',1)
        else:
            mode=NATIVE[raw] if 0<=raw<len(NATIVE) else -1
        result=dict(fa=self.query('FA',11),md=mode,native=self.native,tx=self.query('IF',None))
        for name,(key,lo,hi,fmt) in fields.items():
            if name in self.skip:continue
            value=self.query(key,None)
            if value is not None and name=='rf':value=round(value*60/99)-12
            if value is None or not lo<=value<=hi:self.skip.add(name)
            else:result[name]=value
        # RX1 filter edges are read-only here, including negative LSB offsets.
        if 'edges' not in self.skip:
            low=self.query('ZZFL',None)
            high=self.query('ZZFH',None)
            if low is None or high is None:
                self.skip.add('edges')
            elif -100000 <= low < high <= 100000:
                result['bandwidth']=high-low
                result['filterLow']=low
                result['filterHigh']=high
        if 'ZZSM0' not in self.skip:
            level=self.query('ZZSM0',None)
            if level is None or not 0<=level<=260:
                self.skip.add('ZZSM0')
            elif result['tx']!=1:
                result['dbm']=level/2-140
        self.heartbeat()
        result.update(streamNotice=self.notice,destination=self.destination,udp=self.options['udp'])
        return result

bank_file=Path.home()/'SAUBerry9-Memory.json'
def memory(d):
    bank=json.loads(bank_file.read_text()) if bank_file.exists() else [None]*4
    def valid(v):
        return isinstance(v,list) and len(v)==2 and type(v[0]) is int and 100000<=v[0]<=60000000 and type(v[1]) is int and v[1] in NATIVE
    if not isinstance(bank,list) or len(bank)!=4 or not all(v is None or valid(v) for v in bank):
        raise ValueError('Speicherdatei prüfen')
    if d:
        i=d['i']
        if type(i)!=int or not 0<=i<4 or not valid(d['value']):raise ValueError('Speicherwert prüfen')
        bank[i]=d['value']
        tmp=bank_file.with_suffix('.tmp')
        tmp.write_text(json.dumps(bank))
        tmp.replace(bank_file)
    return bank

config_file=Path.home()/'SAUBerry9-Config.json'
interface_types={'.exe','.bat','.cmd','.lnk'}

def interface_path(value):
    if not isinstance(value,str):
        raise ValueError('Programmpfad prüfen')
    value=value.strip()
    if len(value)>=2 and value[0]==value[-1]=='"':
        value=value[1:-1]
    if not value:
        return ''
    path=PureWindowsPath(value)
    if len(value)>1024 or any(ord(c)<32 for c in value) or not path.is_absolute() or path.suffix.lower() not in interface_types:
        raise ValueError('Absoluten Windows-Pfad zu EXE, BAT, CMD oder LNK wählen')
    return str(path)

def config(d):
    save=bool(d)
    if not save:
        if not config_file.exists():return {}
        d=json.loads(config_file.read_text(encoding='utf-8-sig'))
    elif config_file.exists():
        # Merge partial interface changes with existing radio/display settings.
        try:
            old=json.loads(config_file.read_text(encoding='utf-8-sig'))
        except (ValueError,OSError):
            old={}
        if isinstance(old,dict):
            d={**old,**d}
    ip=d.get('ip','').strip()
    if ip:ip=str(ipaddress.IPv4Address(ip))
    port=int(d.get('port',19090))
    hz=int(d.get('stepHz',100))
    if not 1<=port<=65535 or hz not in [1,10,100,500,1000,5000]:
        raise ValueError('Port oder Schrittweite ungültig')
    low=int(d.get('minDb',-140))
    high=int(d.get('maxDb',-85))
    speed=int(d.get('wfSpeed',10))
    zoom=int(d.get('zoom',1))
    if not -200<=low<high<=55 or speed not in (2,5,10,15,30) or zoom not in (1,2,4,8):
        raise ValueError('Wasserfall-Pegel, Geschwindigkeit oder Zoom prüfen')
    path=interface_path(d.get('interfacePath',''))
    choices=['CW','LSB','USB','FT8','FT4','RTTY','DIGI','UNKNOWN']
    selected=d.get('dxModes',choices)
    if not isinstance(selected,list): selected=choices
    out=dict(**waterfall(d),dxModes=[m for m in choices if m in selected],
             dxBand=d.get('dxBand') is True, dxCurrent=d.get('dxCurrent') is True,
             rbnFollow=d.get('rbnFollow') is True,dxFollow=d.get('dxFollow') is True,analog=d.get('analog') is True,peak=d.get('peak') is True,
             palette=d.get('palette') if d.get('palette') in ('classic','ice','fire','gray') else 'classic',ip=ip,port=port,stepHz=hz,expanded=d.get('expanded') is True,
             autoLevel=d.get('autoLevel',True) is True,minDb=low,maxDb=high,
             wfSpeed=speed,zoom=zoom,autoCenter=d.get('autoCenter',True) is True,
             controlEnabled=d.get('controlEnabled',False) is True,
             interfacePath=path,interfaceAuto=bool(path) and d.get('interfaceAuto',False) is True)
    if save:
        tmp=config_file.with_suffix('.json.tmp')
        tmp.write_text(json.dumps(out,indent=2),encoding='utf-8')
        tmp.replace(config_file)
    return out

# The local Windows launcher accepts only the saved path, never a command line.
interface_message=''
interface_lock=threading.Lock()
interface_launcher=None

def launch_interface():
    global interface_message, interface_launcher
    path=config({}).get('interfacePath','')
    if not path:
        raise ValueError('Zuerst den Programmpfad speichern')
    if os.name!='nt':
        raise ValueError('Programmstarter ist nur unter Windows verfügbar')
    if interface_launcher is None:
        interface_launcher=WindowsLauncher()
    started=interface_launcher.open(path)
    interface_message='Interface geöffnet' if started else 'Interface bereits geöffnet'
    return {'message':interface_message}

def close_interface():
    with interface_lock:
        if interface_launcher is not None:
            try:interface_launcher.close()
            except Exception as exc:print('Interface beenden: '+str(exc),flush=True)

def choose_interface():
    if os.name!='nt':
        raise ValueError('Dateiauswahl ist nur unter Windows verfügbar')
    # A separate process runs the Windows file dialog without blocking CAT polling.
    script="""import tkinter as tk, json
from tkinter import filedialog
root=tk.Tk()
root.withdraw()
root.attributes('-topmost',True)
try:
    path=filedialog.askopenfilename(parent=root,title='SAUBerry9 Interface auswählen',filetypes=[('Programme und Verknüpfungen','*.exe *.bat *.cmd *.lnk')])
    print(json.dumps(path))
finally:
    root.destroy()
"""
    proc=subprocess.Popen([sys.executable,'-c',script],stdout=subprocess.PIPE,stderr=subprocess.PIPE,
                          creationflags=getattr(subprocess,'CREATE_NO_WINDOW',0))
    deadline=time.monotonic()+300
    try:
        while True:
            if lifecycle.stop.is_set() or time.monotonic()>=deadline:
                raise ValueError('Dateiauswahl beendet')
            try:
                stdout,_=proc.communicate(timeout=.5)
                break
            except subprocess.TimeoutExpired:
                continue
        if proc.returncode:
            raise ValueError('Windows-Dateiauswahl nicht verfügbar. Pfad bitte direkt eingeben.')
        path=json.loads(stdout.decode('utf-8'))
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.communicate()
    return {'path':interface_path(path)} if path else {'path':''}

def interface_action(d):
    if not isinstance(d,dict) or set(d)!={'action'}:
        raise ValueError('Interface-Anfrage prüfen')
    if d['action']=='status':
        return {'message':interface_message}
    if not interface_lock.acquire(blocking=False):
        raise ValueError('Interface-Aktion läuft bereits')
    try:
        if d['action']=='choose':
            return choose_interface()
        if d['action']=='open':
            return launch_interface()
        raise ValueError('Unbekannte Interface-Aktion')
    finally:
        interface_lock.release()

def auto_interface():
    global interface_message
    try:
        if config({}).get('interfaceAuto',False):
            launch_interface()
    except Exception as exc:
        interface_message='Interface-Autostart: '+str(exc)
        print(interface_message,flush=True)

# Watch the final browser tab through a live SSE connection; reloads get a grace period.
class BrowserLifecycle:
    def __init__(self,grace=6):
        self.lock=threading.Lock()
        self.stop=threading.Event()
        self.tabs=0
        self.closed_at=None
        self.grace=grace

    def enter(self):
        with self.lock:
            self.tabs+=1
            self.closed_at=None

    def leave(self):
        with self.lock:
            self.tabs=max(0,self.tabs-1)
            if self.tabs==0:self.closed_at=time.monotonic()

    def expired(self):
        with self.lock:
            return self.tabs==0 and self.closed_at is not None and time.monotonic()-self.closed_at>=self.grace

    def monitor(self,server):
        while not self.stop.wait(.5):
            if self.expired():
                self.stop.set()
                server.shutdown()
                return

lifecycle=BrowserLifecycle()
radio=Radio()
class Handler(BaseHTTPRequestHandler):
    def reply(self,data,mime):
        self.send_response(200)
        self.send_header('Content-Type',mime)
        self.send_header('Cache-Control','no-store')
        self.send_header('X-Frame-Options','DENY')
        self.end_headers()
        self.wfile.write(data)
    def lifecycle_stream(self):
        # Same-origin browser only, and allow several tabs without premature shutdown.
        if self.headers.get('Host')!=host or self.headers.get('Origin') not in (None,'http://'+host) or self.headers.get('Sec-Fetch-Site') not in (None,'same-origin'):
            return self.send_error(403)
        if 'text/event-stream' not in self.headers.get('Accept',''):
            return self.send_error(400)
        self.send_response(200)
        self.send_header('Content-Type','text/event-stream')
        self.send_header('Cache-Control','no-store')
        self.send_header('X-Frame-Options','DENY')
        self.end_headers()
        lifecycle.enter()
        try:
            while not lifecycle.stop.is_set():
                self.wfile.write(b'data: alive\n\n')
                self.wfile.flush()
                if lifecycle.stop.wait(2):break
        except (OSError,ConnectionError):
            pass
        finally:
            lifecycle.leave()

    def do_GET(self):
        if self.path=='/lifecycle':
            return self.lifecycle_stream()
        if self.path=='/spectrum' and self.headers.get('Host')==host:
            return self.reply(json.dumps(spectrum.frame()).encode(),'application/json')
        if self.path!='/'  or self.headers.get('Host')!=host: return self.send_error(404)
        self.reply(Path(__file__).with_name('SAUBerry9.html').read_bytes(),'text/html; charset=utf-8')
    def do_POST(self):
        if self.path not in ('/cat','/memory','/config','/interface','/dx','/rbn') or self.headers.get('Host')!=host or self.headers.get('Origin')!='http://'+host or self.headers.get('Content-Type')!='application/json':
            return self.send_error(403)
        try:
            n=int(self.headers['Content-Length'])
            if not 1<=n<=(8192 if self.path in ('/config','/rbn') else 512): raise ValueError('Anfrage prüfen')
            result={'/rbn':rbn.action,'/dx':cluster.action,'/memory':memory,'/config':config,'/cat':radio.call,'/interface':interface_action}[self.path](json.loads(self.rfile.read(n)))
        except Exception as exc:
            if self.path=='/cat':radio.close()
            result={'error':str(exc)}
        self.reply(json.dumps(result).encode(),'application/json')
    def log_message(self,*args): pass

if __name__=='__main__':
    from http.server import ThreadingHTTPServer
    lock=threading.Lock()
    class Local(Handler):
        def do_POST(self):
            if self.path in ('/interface','/dx','/rbn'):
                return super().do_POST()
            with lock: super().do_POST()
    server=ThreadingHTTPServer(('127.0.0.1',0),Local)
    host='127.0.0.1:'+str(server.server_port)
    print('http://'+host,flush=True)
    cluster.startup()
    rbn.startup()
    auto_interface()
    webbrowser.open('http://'+host)
    watcher=threading.Thread(target=lifecycle.monitor,args=(server,),daemon=True)
    watcher.start()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        cluster.close()
        rbn.close()
        lifecycle.stop.set()
        server.server_close()
        with lock:
            radio.close()
        close_interface()
