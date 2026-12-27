#!/usr/bin/env python3
"""SAUBerry9 WinKeyer bridge v0.2.1 (OE9SAU). Experimental WK2 subset."""
import argparse
from collections import deque
from dataclasses import dataclass
import math
import re
import socket
import time
import logging

LOG = logging.getLogger("winkey")
VERSION = "0.2.1"
MORSE = dict(zip("ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789",
    ".- -... -.-. -.. . ..-. --. .... .. .--- -.- .-.. -- -. --- .--. --.- .-. ... - ..- ...- .-- -..- -.-- --.. ----- .---- ..--- ...-- ....- ..... -.... --... ---.. ----.".split()))
MORSE.update({".":".-.-.-", ",":"--..--", "?":"..--..", "'":".----.", "-":"-....-", "/":"-..-.", "(":"-.--.", ")":"-.--.-", '"':".-..-.", "=":"-...-", "+":".-.-.", "@":".--.-.", ":":"---.."})
# WK control/prosign mappings. CAT delimiters never passed as raw text.
PROSIGNS = {"<":"AR", ">":"SK", ";":"AA", "$":"SX"}
MAX_QUEUE = 256
# Original piHPSDR CAT CW ends after a fixed ~250 ms queue-empty test.
# A standalone KY space schedules six dits with zero key-down samples.
# The final space is scheduled (not fully drained) before that timer starts.
def hang_space_count(wpm, hang_ms):
    if not hang_ms:
        return 0
    dit_ms = 1200.0 / wpm
    # Choose the closest available duration, but keep at least one
    # zero-key-down gap so the last RF element has finished before RX.
    extra = (hang_ms - 3 * dit_ms - 250) / (6 * dit_ms)
    return 1 + max(0, math.floor(extra + .5))

def nominal_hang_ms(wpm, count):
    if not count:
        return 250 + 1200.0 / wpm
    return 250 + (3 + 6 * (count - 1)) * 1200.0 / wpm

# One- or two-byte parameters, plus fixed default block.
ARGS = {0x01:1,0x02:1,0x03:1,0x04:2,0x05:3,0x06:1,0x07:0,0x08:0,
        0x09:1,0x0A:0,0x0B:1,0x0C:1,0x0D:1,0x0E:1,0x0F:15,
        0x10:1,0x11:1,0x12:1,0x13:0,0x14:1,0x15:0,0x17:1,
        0x18:1,0x19:1,0x1A:1,0x1B:2,0x1C:1,0x1D:1,0x1E:0,0x1F:0}
ADMIN_ARGS = {4:1,13:256,14:1,15:1,21:1}
@dataclass(frozen=True)
class Token:
    cat: str
    echo: bytes
    units: int

def token(ch):
    u = chr(ch).upper()
    if u == " ":
        # Echo actual host spaces as well as letters. Internally inserted
        # lead/tail spaces do not become Tokens and are never echoed.
        return Token(" ", bytes([ch]), 6)  # extra word gap (piHPSDR)
    if u in PROSIGNS:
        return merge(PROSIGNS[u], bytes([ch]))
    if u not in MORSE:
        raise ValueError(f"unsupported WK character 0x{ch:02X}")
    p = MORSE[u]
    return Token(u, bytes([ch]), sum(2 if x=="." else 4 for x in p)+2)

def merge(pair, echo):
    if len(pair)!=2 or not all(c in MORSE and c.isalnum() for c in pair):
        raise ValueError("unsupported prosign")
    # End joining before the final letter, so its normal trailing gap remains.
    return Token("[."+pair[0]+"]"+pair[1], echo,
                 sum(2 if x=="." else 4 for x in MORSE[pair[0]]+MORSE[pair[1]])+2)

def parse_if(s):
    # IF: frequency 11, step 4, signed RIT 6, flags 3, 00, TX, mode, 00, split...
    if not re.fullmatch(r"IF\d{15}[+-]\d{5}\d{14};", s):
        raise RuntimeError(f"unexpected IF reply {s!r}")
    if s[28] not in "01" or s[32] not in "01":
        raise RuntimeError(f"invalid IF flags {s!r}")
    return s[29] in "37", s[28]=="1", s[32]=="1"

class CAT:
    def __init__(self, host, port, verbose=False):
        self.host, self.port, self.verbose = host, port, verbose
        self.sock = socket.create_connection((host,port),timeout=2)
        self.sock.settimeout(.6)
        self.buf = b""
    def send(self, cmd):
        if self.verbose or cmd.startswith(("KY ","KS0","RX;")):
            LOG.info("CAT >> %r",cmd)
        self.sock.sendall(cmd.encode("ascii"))
    def query(self, cmd, expected):
        self.send(cmd)
        deadline=time.monotonic()+.8
        while time.monotonic()<deadline:
            while b";" in self.buf:
                raw,self.buf=self.buf.split(b";",1)
                response=raw.decode("ascii")+";"
                if self.verbose: LOG.info("CAT << %s",response)
                if response in ("?;","E;"): raise RuntimeError("CAT rejected "+cmd)
                if re.fullmatch(expected,response): return response
            data=self.sock.recv(512)
            if not data: raise ConnectionError("CAT disconnected")
            self.buf += data
            if len(self.buf)>4096: raise RuntimeError("CAT reply too long")
        raise TimeoutError("CAT reply missing: "+cmd)
    def state(self, now):
        return parse_if(self.query("IF;",r"IF.*;"))
    def speed(self,wpm):
        self.send(f"KS{wpm:03d};")
        if self.query("KS;",r"KS\d{3};")!=f"KS{wpm:03d};":
            raise RuntimeError("CW speed readback mismatch")
    def ready(self):
        # Actual piHPSDR implementation (KY0 = space, KY1 = full).
        return self.query("KY;",r"KY[01];")=="KY0;"
    def enqueue(self, payload, now, duration):
        assert 1<=len(payload)<=24 and ";" not in payload and "\r" not in payload
        self.send("KY "+payload+";")
    def abort(self):
        try:
            self.send("RX;")
        except OSError:
            # One best-effort attempt to release the radio via a fresh socket.
            with socket.create_connection((self.host,self.port),timeout=.6) as s:
                s.sendall(b"RX;")
    def close(self):
        self.sock.close()

class DryCAT:
    """No socket, RF or audio: simulated radio state for MRP40 protocol tests."""
    def __init__(self):
        self.end=0.0
        self.stopped=True
        self.wpm=20
        self.release=0.0
    def state(self,now):
        return True, not self.stopped and now<self.release, False
    def speed(self,wpm):
        self.wpm=wpm
        LOG.info("SIM KS%03d;",wpm)
    def ready(self): return True
    def enqueue(self,payload,now,duration):
        LOG.info("SIM KY %s;",payload)
        self.end=max(self.end if not self.stopped else 0,now)+duration
        # Model stock CAT release: 250 ms after scheduling the last gap.
        final_gap=(6 if payload.endswith(" ") else 2)*1.2/self.wpm
        self.release=self.end-final_gap+.25
        self.stopped=False
    def abort(self):
        LOG.info("SIM RX;")
        self.stopped=True
    def close(self): pass

class Bridge:
    def __init__(self,cat,write,wpm=20,lead_ms=200,hang_ms=500):
        self.cat,self.write=cat,write
        self.default_wpm=wpm
        self.wpm=wpm
        self.lead_ms=lead_ms
        if not 0 <= hang_ms <= 1000:
            raise ValueError("hang_ms must be 0..1000")
        self.hang_ms=hang_ms
        self.tail_sent=False
        self.text_end=0
        self.values=[0x04,wpm,7,50,20,0,10,30,0,0,0,50,50,0x05,0]
        self.open=False
        self.rxbuf=bytearray()
        self.pending=deque()
        self.inflight=deque()
        self.active=False
        self.seen_tx=False
        self.paused=False
        self.blocked_until=0
        self.last_input=0
        self.next_poll=0
        self.end=0
        self.started=0
        self.status_last=None
        self.fault=False
    def reply(self,b):
        if isinstance(b,int): b=bytes([b])
        self.write(b)
    def ack_token(self,t):
        if t.echo and self.values[0]&4:
            self.reply(t.echo)
    def consume_leading_spaces(self):
        # A leading host space needs no RF, but it does need one echo
        # in character-echo mode, otherwise the host cursor falls behind.
        while self.pending and self.pending[0].cat==" ":
            self.ack_token(self.pending.popleft())
    def status(self,force=False):
        if not self.open: return
        n=len(self.pending)+len(self.inflight)
        s=0xC0 | (4 if self.active or n else 0) | (1 if n>=24 else 0)
        if force or s!=self.status_last:
            self.reply(s); self.status_last=s
    def set_speed(self,n):
        n=n or self.default_wpm
        self.wpm=max(5,min(60,n))
        self.values[1]=self.wpm
        LOG.info("WPM requested: %d",self.wpm)
    def abort(self,now,reason):
        LOG.info("STOP: %s",reason)
        self.pending.clear(); self.inflight.clear()
        was_active=self.active
        if was_active:
            self.cat.abort()
        self.active=False; self.seen_tx=False; self.paused=False
        self.tail_sent=False
        self.text_end=0
        self.blocked_until=now+.8 if was_active else max(now,self.blocked_until)
        self.status()
    def admin(self,cmd,p,now):
        if cmd==2:
            if self.active or self.pending: self.abort(now,"new host session")
            self.open=True; self.status_last=None; self.fault=False
            self.reply(23)  # advertised WK2 revision 23 (partial implementation)
            LOG.info("WK HOST OPEN (revision 23)")
        elif cmd in (1,3):
            self.abort(now,"host close/reset")
            self.open=False; self.status_last=None; self.fault=False
            LOG.info("WK HOST CLOSED")
        elif cmd==4: self.reply(p)
        elif cmd in (5,6,9,16): self.reply(0)
        elif cmd==7: self.reply(bytes(self.values))
        elif cmd in (0,10,11,15,17,18,21):
            LOG.info("WK admin %02X (configuration)",cmd)
        elif cmd in (12,13,14,19,20):
            self.fault=True
            LOG.warning("WK admin %02X unsupported (no RF)",cmd)
        else:
            self.fault=True
            LOG.warning("unknown administrative command %02X",cmd)
    def add(self,t,now):
        if not self.open or self.fault or now<self.blocked_until:
            LOG.warning("text ignored: closed/stopped/fault")
            return
        if len(self.pending)+len(self.inflight)>=MAX_QUEUE:
            self.abort(now,"buffer overflow")
            self.fault=True
            return
        self.pending.append(t); self.last_input=now; self.status()
    def command(self,c,p,now):
        LOG.info("WK CMD %02X %s",c,p.hex(" "))
        if c==0x02: self.set_speed(p[0])
        elif c==0x04:
            self.values[4:6]=list(p)
        elif c==0x05: self.values[6:8]=list(p[:2])
        elif c==0x06:
            # Pausing a remote queue cannot pause characters already sent.
            # Abort if in progress rather than claim true pause.
            if p[0] and self.active: self.abort(now,"pause during TX")
            self.paused=bool(p[0])
        elif c==0x07:
            # MRP40 compatibility: return current WPM directly, as verified
            # with main-speed-test.py; do not subtract the pot minimum.
            self.reply(0x80 | min(63,self.wpm))
        elif c==0x08:
            if self.pending: self.pending.pop()
        elif c==0x0A:
            self.abort(now,"clear buffer"); self.fault=False
        elif c==0x0B:
            if p[0]:
                LOG.warning("Tune/key-down not supported in v0.2.1")
            else: self.abort(now,"key up")
        elif c==0x0E: self.values[0]=p[0]
        elif c==0x0F:
            self.values=list(p); self.set_speed(p[1])
        elif c==0x15: self.status(force=True)
        elif c==0x1B:
            try: self.add(merge(p.decode("ascii").upper(),p),now)
            except (UnicodeError,ValueError) as e: LOG.warning("%s",e)
        elif c==0x1C:
            # Deferred until next burst. In-message speed changes unsupported.
            self.set_speed(p[0])
        elif c==0x16:
            if p[0] in (1,2,3): LOG.warning("buffer pointer editing unsupported")
        elif c in (0x01,0x03,0x09,0x0C,0x0D,0x10,0x11,0x12,0x13,0x14,0x17,0x18,0x19,0x1A,0x1D,0x1E,0x1F):
            # No direct key-down/PTT: radio owns automatic CW PTT.
            LOG.info("ignored configuration/unsupported control %02X",c)
            if c==0x19:
                self.abort(now,"timed key-down unsupported"); self.fault=True
        self.status()
    def feed(self,data,now):
        self.rxbuf+=data
        while self.rxbuf:
            c=self.rxbuf[0]
            if c==0:
                if len(self.rxbuf)<2: return
                sub=self.rxbuf[1]; n=2+ADMIN_ARGS.get(sub,0)
                if len(self.rxbuf)<n: return
                p=bytes(self.rxbuf[2:n]); del self.rxbuf[:n]
                LOG.info("WK ADMIN %02X %s",sub,p.hex(" ") if sub!=13 else "(EEPROM)")
                self.admin(sub,p,now)
            elif c<32:
                if c==0x16:
                    if len(self.rxbuf)<2: return
                    n=3 if self.rxbuf[1] in (1,2,3) else 2
                else: n=1+ARGS.get(c,0)
                if len(self.rxbuf)<n: return
                p=bytes(self.rxbuf[1:n]); del self.rxbuf[:n]
                if self.open: self.command(c,p,now)
            else:
                del self.rxbuf[0]
                if self.open and c<128:
                    try: self.add(token(c),now)
                    except ValueError as e: LOG.warning("%s (discarded)",e)
    def send_batch(self,now,first=False):
        if not self.pending or not self.cat.ready(): return
        dit=1.2/self.run_wpm
        prefix=""
        if first:
            # piHPSDR treats each leading blank as 6 dits of key-up;
            # automatic CAT TX begins before the first blank is timed.
            lead=min(1000,max(self.lead_ms,self.values[4]*10))/1000
            prefix=" "*max(1,math.ceil(lead/(6*dit)))
        batch=[]; payload=prefix; units=len(prefix)*6
        # Keep a limited amount of preloaded text on the remote rig.
        # At low WPM a single digit can be ~5 s, so always allow one.
        while self.pending:
            t=self.pending[0]
            if len(payload)+len(t.cat)>24 or (batch and (units+t.units)*dit>3.0):
                break
            self.pending.popleft(); batch.append(t); payload+=t.cat; units+=t.units
        # KY removes trailing blanks; leave them for next batch or send one
        # blank separately. Avoid starting a TX burst for only whitespace.
        while batch and batch[-1].cat==" ":
            t=batch.pop(); self.pending.appendleft(t); payload=payload[:-1]; units-=6
        if not batch:
            if first:
                self.consume_leading_spaces()
                self.status()
                return
            t=self.pending.popleft()
            if t.cat!=" ": raise RuntimeError("CW batch could not fit")
            batch=[t]; payload=" "; units=6
        if first:
            self.active=True; self.started=now; self.seen_tx=False
            # Start estimate includes normal CAT thread wake latency.
            self.end=now+.12+len(prefix)*6*dit
        base=max(now,self.end)
        duration=units*dit + (.12 if first else 0)
        self.cat.enqueue(payload,now,duration)
        for t in batch:
            base+=t.units*dit
            self.inflight.append((base,t))
        self.end=base
        # New transmitted content permits a new finite tail at the end.
        # Keep the text completion estimate separate from silent tail time.
        if any(t.cat != " " for t in batch):
            self.text_end=self.end
            self.tail_sent=False
        self.status()

    def maybe_send_tail(self,now):
        if (not self.hang_ms or self.tail_sent or self.pending or self.paused
                or not self.active or not self.seen_tx
                or self.end-now > .32):
            return
        # Give newly arriving text a chance to join the current batch.
        # Do not delay past the end of the last scheduled character.
        if now-self.last_input < .15 and self.end-now > .12:
            return
        # Re-read radio state immediately before adding silent characters.
        # Never try to turn TX back on merely for hang time.
        cw,tx,split=self.cat.state(now)
        if not cw or split:
            self.abort(now,"mode/split changed before tail")
            self.fault=True
            return
        if not tx:
            self.next_poll=now
            return
        if not self.cat.ready():
            return
        count=hang_space_count(self.run_wpm,self.hang_ms)
        self.tail_sent=True
        duration=6*1.2/self.run_wpm
        LOG.info("CW HANG target=%d ms, %d silent space(s), nominal %.0f ms",
                 self.hang_ms,count,nominal_hang_ms(self.run_wpm,count))
        # One separate KY call per space: trailing blanks inside a normal
        # CAT text command are removed by the stock piHPSDR parser.
        # No TX; command, no key-down, no WinKey character echo.
        for _ in range(count):
            self.cat.enqueue(" ",now,duration)
        self.end=max(now,self.end)+count*duration
    def tick(self,now):
        if self.fault or not self.open: return
        if self.active and now>=self.next_poll:
            cw,tx,split=self.cat.state(now); self.next_poll=now+.10
            if not cw or split:
                self.abort(now,"mode/split changed"); self.fault=True; return
            if tx:
                if not self.seen_tx: LOG.info("radio reports TX")
                self.seen_tx=True
            elif self.seen_tx:
                if now+0.6 < self.text_end:
                    self.abort(now,"radio returned RX early"); self.fault=True; return
                # Radio owns TX release; remaining echoes are estimates.
                while self.inflight:
                    _,t=self.inflight.popleft()
                    self.ack_token(t)
                self.active=False; self.seen_tx=False
                self.tail_sent=False
                self.text_end=0
                LOG.info("radio reports RX")
                self.status()
            elif now-self.started>1.5:
                self.abort(now,"radio never reported TX"); self.fault=True; return
            if self.active and now>self.end+2.0:
                self.abort(now,"TX completion timeout"); self.fault=True; return
        if self.active and self.seen_tx:
            while self.inflight and self.inflight[0][0]<=now:
                _,t=self.inflight.popleft()
                self.ack_token(t)
            self.status()
            if self.pending and not self.paused and self.end-now<1.6:
                self.send_batch(now)
            self.maybe_send_tail(now)
        if not self.active and self.pending and not self.paused and now>=self.blocked_until and now-self.last_input>=.08:
            # Leading blanks alone need not transmit.
            self.consume_leading_spaces()
            if not self.pending: self.status(); return
            cw,tx,split=self.cat.state(now)
            if not cw or tx or split:
                self.abort(now,"requires CWL/CWU, RX and split OFF")
                self.fault=True; return
            self.run_wpm=self.wpm
            self.cat.speed(self.run_wpm)
            self.send_batch(now,first=True)
            self.next_poll=now+.05

def main():
    p=argparse.ArgumentParser(description="SAUBerry9 WinKeyer v0.2.1 | OE9SAU")
    p.add_argument("--com",help="bridge-side COM port (not the MRP40 port)")
    p.add_argument("--host",default="192.168.1.226")
    p.add_argument("--port",type=int,default=19090)
    p.add_argument("--wpm",type=int,default=20,choices=range(5,61),metavar="5..60")
    p.add_argument("--lead-ms",type=int,default=200)
    p.add_argument("--hang-ms",type=int,default=500,
                   help="target silent TX hold after last CW element (0=off, 1..1000; approximate)")
    p.add_argument("--live",action="store_true",help="ALLOW actual RF via CAT")
    p.add_argument("--check-cat",action="store_true",help="read-only CAT diagnostics; no COM needed")
    p.add_argument("--list",action="store_true",help="list COM ports")
    p.add_argument("--trace",action="store_true")
    a=p.parse_args()
    logging.basicConfig(level=logging.INFO,format="%(asctime)s | %(message)s",datefmt="%H:%M:%S")
    if not 150<=a.lead_ms<=1000: p.error("--lead-ms must be 150..1000")
    if not 0<=a.hang_ms<=1000: p.error("--hang-ms must be 0..1000")
    if a.check_cat:
        cat=CAT(a.host,a.port,a.trace)
        try:
            print("ID:",cat.query("ID;",r"ID\d{3};"))
            print("IF:",(state:=cat.query("IF;",r"IF.*;")), "CW/TX/SPLIT",parse_if(state))
            print("Speed:",cat.query("KS;",r"KS\d{3};"))
            print("Buffer:",cat.query("KY;",r"KY[01];"))
            return
        finally: cat.close()
    try:
        import serial
        from serial.tools import list_ports
    except ImportError:
        p.error("Install pyserial: py -3 -m pip install pyserial")
    if a.list:
        for i in list_ports.comports(): print(i.device,i.description)
        return
    if not a.com: p.error("--com COMxx or --list required")
    cat=CAT(a.host,a.port,a.trace) if a.live else DryCAT()
    try:
        with serial.Serial(a.com,1200,bytesize=8,parity="N",stopbits=2,timeout=.02,write_timeout=.4,rtscts=False,dsrdtr=False,xonxoff=False) as ser:
            LOG.info("SAUBerry9 WinKeyer %s | %s | %s",VERSION,a.com,"LIVE - RF POSSIBLE" if a.live else "DRY RUN - NO RF")
            if a.live:
                LOG.info("CAT %s:%d | CW, RX, split OFF | dummyload / low drive",a.host,a.port)
                LOG.info("Read-only initial status: %s",cat.state(time.monotonic()))
            def reply(data):
                if a.trace: LOG.info("WK >> %s",data.hex(" "))
                ser.write(data)
            b=Bridge(cat,reply,a.wpm,a.lead_ms,a.hang_ms)
            LOG.info("CW hang target: %d ms (0=off; nominal, WPM-dependent)",a.hang_ms)
            LOG.info("READY - open MRP40 WinKeyer on other COM port | Ctrl+C stops")
            try:
                while True:
                    data=ser.read(min(max(ser.in_waiting,1),512))
                    now=time.monotonic()
                    if data:
                        if a.trace: LOG.info("WK << %s",data.hex(" "))
                        b.feed(data,now)
                    b.tick(now)
            except KeyboardInterrupt:
                LOG.info("Stopping")
            finally:
                b.abort(time.monotonic(),"bridge exit")
    finally:
        cat.close()
if __name__=="__main__":
    try: main()
    except Exception as e:
        LOG.error("%s: %s",type(e).__name__,e)
        raise SystemExit(1)
