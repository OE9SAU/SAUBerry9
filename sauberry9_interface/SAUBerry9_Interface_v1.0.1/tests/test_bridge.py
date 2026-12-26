import os
import sys
import unittest
from unittest.mock import patch
import socket
import threading
sys.path.insert(0,os.path.dirname(os.path.dirname(__file__)))
from winkeyer import Bridge,DryCAT,CAT,token,merge,parse_if,hang_space_count,nominal_hang_ms
def frame(tx=0,mode=3,split=0):
    return f"IF{7030000:011d}{100:04d}{0:+06d}00000{tx}{mode}00{split}0000;"
class Recorder(DryCAT):
    def __init__(self):
        super().__init__();self.calls=[]
        self.cw=True;self.split=False;self.force_tx=None
    def state(self,now):
        _,tx,_=super().state(now)
        return self.cw,tx if self.force_tx is None else self.force_tx,self.split
    def speed(self,wpm): self.calls.append(("speed",wpm)); super().speed(wpm)
    def enqueue(self,payload,now,duration):
        self.calls.append(("KY",payload))
        super().enqueue(payload,now,duration)
    def abort(self): self.calls.append(("RX",));super().abort()
class TestBridge(unittest.TestCase):
    def setUp(self):
        self.cat=Recorder();self.out=[]
        self.b=Bridge(self.cat,self.out.append,hang_ms=0)
    def open(self):
        self.b.feed(b"\x00\x02",0)
    def run_ticks(self,start=0,end=30):
        for i in range(round(start*100),round(end*100)):
            self.b.tick(i/100)
    def payload(self):
        return "".join(x[1] for x in self.cat.calls if x[0]=="KY")
    def test_if(self):
        self.assertEqual(parse_if(frame()),(True,False,False))
        self.assertEqual(parse_if(frame(1,7,1)),(True,True,True))
        self.assertEqual(parse_if(frame(0,9)),(False,False,False))
        with self.assertRaises(RuntimeError):parse_if("IF2;")
    def test_handshake_split(self):
        self.b.feed(b"\x00",0);self.assertEqual(self.out,[])
        self.b.feed(b"\x04",.01);self.b.feed(b"U",.02)
        self.b.feed(b"CQ",.03);self.assertEqual(self.cat.calls,[])
        self.b.feed(b"\x00\x02",.04)
        self.assertEqual(self.out,[b"U",b"\x17"])
        self.b.feed(b"\x15",.05)
        self.assertEqual(self.out[-1],b"\xc0")
    def test_no_rf_on_init(self):
        self.open();self.b.feed(b"\x0f"+bytes([4,25,7,50,20,0,10,30,0,0,0,50,50,5,0]),.02)
        self.run_ticks(end=1)
        self.assertEqual(self.cat.calls,[])
        self.assertEqual(self.b.wpm,25)
    def test_cq(self):
        self.open();self.b.feed(b"\x02\x14CQ CQ DE OE9SAU",.01)
        self.run_ticks(end=25)
        self.assertEqual(self.payload().lstrip(),"CQ CQ DE OE9SAU")
        self.assertTrue(self.payload().startswith(" "))
        self.assertFalse(self.b.active)
        self.assertEqual(self.out[-1],b"\xc0")
        self.assertEqual(b"".join(x for x in self.out if x[0]<128 and x!=b"\x17"),b"CQ CQ DE OE9SAU")
        self.assertFalse(any(x[0]=="RX" for x in self.cat.calls))
    def test_long_buffer_and_word_boundaries(self):
        self.open()
        msg="CQ CQ CQ DE OE9SAU OE9SAU OE9SAU PSE K "*3
        self.b.feed(msg.encode(),.01);self.run_ticks(end=180)
        self.assertEqual(self.payload().lstrip().rstrip(),msg.rstrip())
        self.assertTrue(all(len(x[1])<=24 for x in self.cat.calls if x[0]=="KY"))
        self.assertFalse(self.b.active);self.assertFalse(self.b.fault)
    def test_mode_guard(self):
        self.open();self.cat.cw=False
        self.b.feed(b"CQ",.01);self.run_ticks(end=1)
        self.assertEqual(self.cat.calls,[]);self.assertTrue(self.b.fault)
    def test_split_guard(self):
        self.open();self.cat.split=True
        self.b.feed(b"CQ",.01);self.run_ticks(end=1)
        self.assertEqual(self.cat.calls,[]);self.assertTrue(self.b.fault)
    def test_busy_guard(self):
        self.open();self.cat.force_tx=True
        self.b.feed(b"CQ",.01);self.run_ticks(end=1)
        self.assertEqual(self.cat.calls,[])
    def test_abort(self):
        self.open();self.b.feed(b"CQ CQ DE OE9SAU",.01);self.run_ticks(end=.5)
        self.b.feed(b"\x0a",.51)
        self.run_ticks(.52,10)
        self.assertEqual(self.cat.calls[-1],("RX",))
        self.assertFalse(self.b.active);self.assertFalse(self.b.pending);self.assertEqual(self.out[-1],b"\xc0")
    def test_early_rx(self):
        self.open();self.b.feed(b"CQ CQ DE OE9SAU",.01);self.run_ticks(end=.5)
        self.cat.force_tx=False;self.run_ticks(.51,1.0)
        self.assertTrue(self.b.fault);self.assertFalse(self.b.pending)
    def test_never_tx(self):
        self.open();self.cat.force_tx=False;self.b.feed(b"CQ",.01);self.run_ticks(end=3)
        self.assertTrue(self.b.fault);self.assertEqual(self.cat.calls[-1],("RX",))
    def test_closed_and_tune(self):
        self.open();self.b.feed(b"\x0b\x01",.01);self.run_ticks(end=.5)
        self.b.feed(b"\x00\x03CQ",.51);self.run_ticks(.52,1)
        self.assertEqual(self.cat.calls,[])
    def test_speed_clamp_and_delimiters(self):
        self.open();self.b.feed(b"\x02\x63A;B<>",.01);self.run_ticks(end=15)
        self.assertEqual(self.cat.calls[0],("speed",60))
        self.assertEqual(self.payload().lstrip(),"A[.A]AB[.A]R[.S]K")
        self.assertGreaterEqual(len(self.payload())-len(self.payload().lstrip()),2)
        self.assertNotIn(";",self.payload())
    def test_buffer_flow(self):
        self.open();self.b.feed(b"E"*30,.01);self.assertEqual(self.out[-1],b"\xc5")
        self.run_ticks(end=30);self.assertEqual(self.out[-1],b"\xc0")
    def test_host_close_abort(self):
        self.open();self.b.feed(b"CQ CQ",.01);self.run_ticks(end=.5)
        self.b.feed(b"\x00\x03",.51)
        self.assertEqual(self.cat.calls[-1],("RX",));self.assertFalse(self.b.open)
    def test_clear_idle_then_text(self):
        self.open();self.b.feed(b"\x0aCQ",.01);self.run_ticks(end=10)
        self.assertEqual(self.payload().lstrip(),"CQ")

class TestHang(unittest.TestCase):
    def make_bridge(self,wpm=20,hang=500):
        cat=Recorder()
        out=[]
        b=Bridge(cat,out.append,wpm=wpm,hang_ms=hang)
        b.feed(b"\x00\x02",0)
        return b,cat,out
    def ticks(self,b,start=0,end=30):
        for i in range(round(start*100),round(end*100)):
            b.tick(i/100)
    def test_tail_math(self):
        for wpm in range(5,61):
            self.assertEqual(hang_space_count(wpm,0),0)
            for ms in (1,250,500,700,1000):
                n=hang_space_count(wpm,ms)
                self.assertGreaterEqual(n,1)
                self.assertLessEqual(n,7)
                err=abs(nominal_hang_ms(wpm,n)-ms)
                if n>1:
                    self.assertLessEqual(err,abs(nominal_hang_ms(wpm,n-1)-ms)+1e-6)
                self.assertLessEqual(err,abs(nominal_hang_ms(wpm,n+1)-ms)+1e-6)
    def test_tail_only_after_real_text(self):
        for wpm in (5,10,15,20,30,40,60):
            with self.subTest(wpm=wpm):
                b,cat,out=self.make_bridge(wpm)
                b.feed(b"TEST",.01)
                self.ticks(b,end=30)
                tx=[c[1] for c in cat.calls if c[0]=="KY"]
                self.assertEqual("".join(tx).strip(),"TEST")
                self.assertEqual(tx[-hang_space_count(wpm,500):],
                                 [" "]*hang_space_count(wpm,500))
                self.assertFalse(b.active)
                self.assertFalse(b.fault)
                self.assertEqual(out[-1],b"\xc0")
                self.assertEqual(b"".join(x for x in out if x[0]<128 and x!=b"\x17"),b"TEST")
                self.assertNotIn(("RX",),cat.calls)
    def test_long_text_no_extra_interior_blanks(self):
        b,cat,out=self.make_bridge()
        msg="CQ CQ DE OE9SAU OE9SAU PSE K "*3
        b.feed(msg.encode(),.01)
        self.ticks(b,end=180)
        payload="".join(x[1] for x in cat.calls if x[0]=="KY")
        self.assertEqual(payload.strip(),msg.strip())
        self.assertFalse(b.fault)
        self.assertFalse(b.active)
    def test_abort_during_tail(self):
        b,cat,out=self.make_bridge()
        b.feed(b"E",.01)
        for i in range(300):
            b.tick(i/100)
            if b.tail_sent: break
        self.assertTrue(b.tail_sent)
        now=i/100
        b.feed(b"\x0a",now+.001)
        self.ticks(b,start=now+.01,end=5)
        self.assertEqual(cat.calls[-1],("RX",))
        self.assertFalse(b.active)
        self.assertFalse(b.fault)
    def test_no_tail_on_blank_or_idle(self):
        b,cat,out=self.make_bridge()
        b.feed(b"   ",.01)
        self.ticks(b,end=3)
        self.assertEqual(cat.calls,[])
    def test_tail_not_retriggered(self):
        b,cat,out=self.make_bridge()
        b.feed(b"TEST",.01)
        self.ticks(b,end=20)
        n=len(cat.calls)
        self.ticks(b,start=20,end=40)
        self.assertEqual(len(cat.calls),n)
    def test_rx_before_tail_no_restart(self):
        b,cat,out=self.make_bridge()
        b.feed(b"CQ",.01)
        self.ticks(b,end=.3)
        cat.force_tx=False
        self.ticks(b,start=.3,end=10)
        self.assertFalse(any(c==("KY"," ") for c in cat.calls))
        self.assertFalse(b.active)
    def test_new_text_during_hang(self):
        b,cat,out=self.make_bridge()
        b.feed(b"E",.01)
        for i in range(300):
            b.tick(i/100)
            if b.tail_sent: break
        self.assertTrue(b.tail_sent)
        b.feed(b"T",i/100+.001)
        self.ticks(b,start=i/100+.01,end=10)
        self.assertFalse(b.fault)
        self.assertFalse(b.active)
        self.assertEqual(b"".join(x for x in out if x[0]<128 and x!=b"\x17"),b"ET")
    def test_mrp_speed_reply(self):
        b,cat,out=self.make_bridge()
        b.feed(bytes([2,15,7]),.01)
        self.assertIn(bytes([0x80|15]),out)
        b.feed(bytes([2,25,7]),.02)
        self.assertIn(bytes([0x80|25]),out)
class TestHostEcho(unittest.TestCase):
    def make_bridge(self,hang=1000,echo=True):
        cat=Recorder()
        out=[]
        b=Bridge(cat,out.append,hang_ms=hang)
        b.feed(b"\x00\x02",0)
        b.feed(bytes([0x0e,0x54 if echo else 0x50]),.005)
        out.clear()
        return b,cat,out
    def ticks(self,b,start=0,end=60):
        for i in range(round(start*100),round(end*100)):
            b.tick(i/100)
    def chars(self,out):
        return b"".join(x for x in out if x[0]<128)
    def test_exact_echo_with_spaces(self):
        for hang in (0,500,1000):
            with self.subTest(hang=hang):
                b,cat,out=self.make_bridge(hang)
                msg=b" CQ CQ DE OE9SAU PSE K "
                b.feed(msg,.01)
                self.ticks(b,end=60)
                self.assertEqual(self.chars(out),msg)
                self.assertEqual(out[-1],b"\xc0")
                self.assertFalse(b.fault)
                self.assertFalse(b.active)
    def test_spaces_only_echo_without_rf(self):
        b,cat,out=self.make_bridge()
        b.feed(b"   ",.01)
        self.ticks(b,end=3)
        self.assertEqual(self.chars(out),b"   ")
        self.assertEqual(cat.calls,[])
        self.assertEqual(out[-1],b"\xc0")
    def test_only_host_characters_not_lead_tail(self):
        b,cat,out=self.make_bridge()
        b.feed(b"E E",.01)
        self.ticks(b,end=15)
        self.assertEqual(self.chars(out),b"E E")
        self.assertGreater(sum(x[1].count(" ") for x in cat.calls if x[0]=="KY"),1)
    def test_echo_disabled(self):
        b,cat,out=self.make_bridge(echo=False)
        b.feed(b" E E ",.01)
        self.ticks(b,end=15)
        self.assertEqual(self.chars(out),b"")
        self.assertEqual(out[-1],b"\xc0")
    def test_echo_order_streamed_characters(self):
        b,cat,out=self.make_bridge()
        for i,chunk in enumerate([b" ",b"C",b"Q",b" ",b"C",b"Q",b" ",b"E"]):
            start=.1+i*.25
            b.feed(chunk,start)
            self.ticks(b,start,start+.25)
        self.ticks(b,2.1,30)
        self.assertEqual(self.chars(out),b" CQ CQ E")
        self.assertFalse(b.fault)
class TestCAT(unittest.TestCase):
    def test_socket(self):
        with socket.socket() as srv:
            srv.bind(("127.0.0.1",0));srv.listen()
            got=[]
            def run():
                with srv.accept()[0] as s:
                    buf=b""
                    while data:=s.recv(512):
                        buf+=data
                        while b";" in buf:
                            raw,buf=buf.split(b";",1)
                            cmd=raw.decode()+";";got.append(cmd)
                            resp={"IF;":frame(),"KS;":"KS020;","KY;":"KY0;"}.get(cmd)
                            if resp: s.sendall(resp.encode())
            t=threading.Thread(target=run,daemon=True);t.start()
            c=CAT("127.0.0.1",srv.getsockname()[1])
            try:
                self.assertEqual(c.state(0),(True,False,False))
                c.speed(20);self.assertTrue(c.ready());c.enqueue(" CQ",0,1);c.enqueue(" ",0,.36);c.enqueue(" ",0,.36);c.abort()
            finally:c.close()
            t.join(2)
            self.assertEqual(got,["IF;","KS020;","KS;","KY;","KY  CQ;","KY  ;","KY  ;","RX;"])
if __name__=="__main__":unittest.main()
