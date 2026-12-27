import socket, re, json, ipaddress, webbrowser, threading
from pathlib import Path
from http.server import BaseHTTPRequestHandler, HTTPServer

import struct,time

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
            if 'fa' in d:
                f=int(d['fa'])
                if not 100000<=f<=60000000: raise ValueError('Frequenz prüfen')
                self.sock.sendall(('FA%011d;'%f).encode())
            if 'md' in d:
                m=int(d['md'])
                if m not in (1,2,3,4,5,6,7,9): raise ValueError('Mode prüfen')
                self.sock.sendall(('MD%d;'%m).encode())
        if d.get('write') is True:
            cmds=[]
            for name,(key,lo,hi,fmt) in fields.items():
                if name not in d or name in self.skip: continue
                value=int(d[name])
                if not lo<=value<=hi:raise ValueError(name+' außerhalb des Bereichs')
                if name=='rf':value=((value+12)*99+30)//60
                cmds.append(key+fmt%value+';')
            if cmds:self.sock.sendall(''.join(cmds).encode())
        result=dict(fa=self.query('FA',11),fb=self.query('FB',11),md=self.query('MD',1),tx=self.query('IF',None))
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
        self.heartbeat()
        result.update(streamNotice=self.notice,destination=self.destination,udp=self.options['udp'])
        return result

bank_file=Path.home()/'SAUBerry9-Memory.json'
def memory(d):
    bank=json.loads(bank_file.read_text()) if bank_file.exists() else [None]*4
    def valid(v):
        return isinstance(v,list) and len(v)==2 and type(v[0]) is int and 100000<=v[0]<=60000000 and v[1] in (1,2,3,4,5,6,7,9)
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
def config(d):
    save=bool(d)
    if not save:
        if not config_file.exists():return {}
        d=json.loads(config_file.read_text(encoding='utf-8-sig'))
    ip=d.get('ip','').strip()
    if ip:ip=str(ipaddress.IPv4Address(ip))
    port=int(d.get('port',19090))
    hz=int(d.get('stepHz',100))
    if not 1<=port<=65535 or hz not in [1,10,100,500,1000,5000]:
        raise ValueError('Port oder Schrittweite ungültig')
    out=dict(**waterfall(d),ip=ip,port=port,stepHz=hz,expanded=d.get('expanded') is True)
    if save:
        tmp=config_file.with_suffix('.json.tmp')
        tmp.write_text(json.dumps(out,indent=2),encoding='utf-8')
        tmp.replace(config_file)
    return out

radio=Radio()
class Handler(BaseHTTPRequestHandler):
    def reply(self,data,mime):
        self.send_response(200)
        self.send_header('Content-Type',mime)
        self.send_header('Cache-Control','no-store')
        self.send_header('X-Frame-Options','DENY')
        self.end_headers()
        self.wfile.write(data)
    def do_GET(self):
        if self.path=='/spectrum' and self.headers.get('Host')==host:
            return self.reply(json.dumps(spectrum.frame()).encode(),'application/json')
        if self.path!='/'  or self.headers.get('Host')!=host: return self.send_error(404)
        self.reply(Path(__file__).with_name('SAUBerry9.html').read_bytes(),'text/html; charset=utf-8')
    def do_POST(self):
        if self.path not in ('/cat','/memory','/config') or self.headers.get('Host')!=host or self.headers.get('Origin')!='http://'+host or self.headers.get('Content-Type')!='application/json':
            return self.send_error(403)
        try:
            n=int(self.headers['Content-Length'])
            if not 1<=n<=512: raise ValueError('Anfrage prüfen')
            result={'/memory':memory,'/config':config,'/cat':radio.call}[self.path](json.loads(self.rfile.read(n)))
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
            with lock: super().do_POST()
    server=ThreadingHTTPServer(('127.0.0.1',0),Local)
    host='127.0.0.1:'+str(server.server_port)
    print('http://'+host,flush=True)
    webbrowser.open('http://'+host)
    try: server.serve_forever()
    except KeyboardInterrupt: radio.close()
