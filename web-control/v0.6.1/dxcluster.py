"""Receive-only DX Spider / AR-Cluster text spots. No automatic external login."""
import json
import re
import socket
import threading
import time
from pathlib import Path

CONFIG = Path.home() / 'SAUBerry9-DX.json'
SPOT = re.compile(r'^\s*DX\s+de\s+([A-Z0-9/#.-]+)\s*:\s*(\d{1,6}(?:\.\d{1,3})?)\s+([A-Z0-9/.-]{3,18})(?=\s|$)', re.I)
ANSI = re.compile(r'\x1b\[[0-9;]*[a-zA-Z]')

# Conservative IARU Region 1 hints. Carrier frequency alone is not proof.
CW_WINDOWS=((1810,1838),(3500,3570),(7000,7040),(10100,10130),
            (14000,14070),(18068,18095),(21000,21070),(24890,24915),(28000,28070))
VOICE_WINDOWS=((3600,3800),(7060,7200),(14125,14350),(18120,18168),
               (21150,21450),(24940,24990),(28300,29000))
DIALS={'FT8':(1840,3573,5357,7074,10136,14074,18100,21074,24915,28074,50313),
       'FT4':(3575,7047.5,10140,14080,18104,21140,24919,28180,50318)}
MODE=re.compile(r'\b(FT[ -]?[48]|RTTY|CW[UL]?|USB|LSB|SSB|DIG[ULI]|PSK\d*|JT65|JS8|WSPR|OLIVIA|SSTV|FMN?|AM|DSB|DRM|SAM|SPEC)\b')
def classify(hz,comment):
    tokens=[m.replace(' ','').replace('-','') for m in MODE.findall(comment.upper())]
    explicit=set(tokens)-{'SSB'}
    if len(explicit)>1: return 'UNKNOWN',False
    if explicit:
        mode=explicit.pop()
        if mode in ('FM','FMN','AM','DSB','DRM','SAM','SPEC','SSTV'): return 'UNKNOWN',False
        if mode.startswith('CW'):return 'CW',False
        return (mode if mode in ('USB','LSB','FT8','FT4','RTTY') else 'DIGI'),False
    if 'SSB' in tokens: return ('LSB' if hz<10000000 else 'USB'),True
    khz=hz/1000
    for mode,freqs in DIALS.items():
        if khz in freqs:return mode,True
    if any(a<=khz<b for a,b in CW_WINDOWS):return 'CW',True
    if any(a<=khz<b for a,b in VOICE_WINDOWS):return ('LSB' if khz<10000 else 'USB'),True
    return 'UNKNOWN',False

def parse(line):
    line=ANSI.sub('',line)
    m=SPOT.match(line)
    if m:
        hz = round(float(m[2])*1000)
        if 100000 <= hz <= 60000000 and any(c.isdigit() for c in m[3]):
            mode,guess=classify(hz,line[m.end():])
            return dict(call=m[3].upper(),hz=hz,source=m[1].upper(),mode=mode,guess=guess)

def options(d):
    host = d.get('server','').strip()
    call = d.get('call','').strip().upper()
    port, age = int(d.get('port',7300)), int(d.get('age',10))
    if host and not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9.-]{0,251}',host):
        raise ValueError('Nur Hostname oder IPv4 ohne Port')
    if call and not re.fullmatch(r'[A-Z0-9][A-Z0-9/-]{2,17}',call):
        raise ValueError('Rufzeichen prüfen')
    if not 1<=port<=65535 or not 1<=age<=60:
        raise ValueError('Port oder Alter prüfen')
    return dict(server=host,call=call,port=port,age=age)

def telnet(sock):
    # Decline protocol options, ignore subnegotiation, preserve partial lines.
    state = 0
    line = bytearray()
    while True:
        try:
            buf = sock.recv(4096)
        except socket.timeout:
            continue
        if not buf:
            return
        for b in buf:
            if state == 1:
                state = b if b in (250,251,252,253,254) else 0
            elif state == 250:
                if b == 255: state = 2
            elif state == 2:
                state = 0 if b == 240 else 250
            elif state:
                if state in (251,253):
                    sock.sendall(bytes([255,254 if state==251 else 252,b]))
                state = 0
            elif b == 255:
                state = 1
            elif b in (10,13):
                if line:
                    yield line.decode('ascii','ignore')
                    line.clear()
            elif b != 7 and len(line)<4096:
                line.append(b)

class Cluster:
    def __init__(self):
        self.lock = threading.RLock()
        self.sock = None
        self.ticket = 0
        self.active = False
        self.spots = {}
        self.status = 'Getrennt'
        try:
            self.opts = options(json.loads(CONFIG.read_text(encoding='utf8')))
        except (OSError,ValueError,TypeError,AttributeError):
            self.opts = options({})

    def close(self):
        with self.lock:
            self.ticket += 1
            self.active = False
            self.status = 'Getrennt'
            self.spots.clear()
            if self.sock:
                try: self.sock.shutdown(socket.SHUT_RDWR)
                except OSError: pass
                self.sock.close()
                self.sock = None

    def listen(self, ticket, cfg):
        status = 'Server hat getrennt'
        try:
            with socket.create_connection((cfg['server'],cfg['port']),8) as sock:
                with self.lock:
                    if ticket != self.ticket: return
                    self.sock = sock
                    sock.settimeout(2)
                    if cfg['call']:
                        sock.sendall((cfg['call']+'\r\n').encode('ascii'))
                    self.status = 'TCP verbunden'
                for line in telnet(sock):
                    if 'password:' in line.lower():
                        status = 'Server verlangt Passwort'
                        break
                    spot = parse(line)
                    if not spot: continue
                    with self.lock:
                        if ticket != self.ticket: return
                        key = (spot['call'],spot['hz'])
                        self.spots.pop(key,None)
                        self.spots[key]=(time.monotonic(),spot)
                        if len(self.spots)>500:
                            self.spots.pop(next(iter(self.spots)))
                        self.status = 'Spots empfangen'
        except OSError as exc:
            status = 'Verbindung beendet · '+str(exc)
        finally:
            with self.lock:
                if self.ticket==ticket:
                    self.close()
                    self.status=status

    def action(self,d):
        with self.lock:
            op = d.get('op','status')
            if op=='stop':
                self.close()
            if op in ('save','start'):
                if self.active: raise ValueError('Zuerst DX-Cluster trennen')
                cfg = options(d)
                if op=='start' and not cfg['server']:
                    raise ValueError('Serveradresse fehlt')
                tmp = CONFIG.with_suffix('.tmp')
                tmp.write_text(json.dumps(cfg,indent=2),encoding='utf8')
                tmp.replace(CONFIG)
                self.opts = cfg
                self.status = 'Gespeichert'
                if op=='start':
                    self.ticket += 1
                    self.active = True
                    self.status = 'Verbindungsaufbau …'
                    threading.Thread(target=self.listen,args=(self.ticket,cfg),daemon=True).start()
            now=time.monotonic()
            spots=[dict(s,seconds=int(now-t)) for t,s in reversed(self.spots.values())
                   if now-t<self.opts['age']*60]
            return dict(settings=self.opts,active=self.active,status=self.status,spots=spots)
