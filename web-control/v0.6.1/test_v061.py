"""Offline checks with no radio, network logins or changes to user settings."""
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
import bridge
from dxcluster import classify, parse

class Modes(unittest.TestCase):
    def test_roundtrip(self):
        class Fake:
            def __init__(self):
                self.sent=[]
            def sendall(self,b):
                self.sent.append(b)
        for i,code in enumerate([1,2,10,7,3,4,5,9,11,6,12,13]):
            r=bridge.Radio()
            r.native=True
            r.sock=Fake()
            r.skip=set(bridge.fields)|{'ZZSM0','edges'}
            r.query=lambda k,n: i if k=='ZZMD' else 0
            r.heartbeat=lambda:None
            r.notice=r.destination=''
            r.options={'udp':19091}
            self.assertEqual(r.call({'md':code,'write':True})['md'],code)
            self.assertEqual(r.sock.sent,[('ZZMD%02d;'%i).encode()])
    def test_legacy(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(bridge,'bank_file',Path(tmp)/'bank'):
            bridge.bank_file.write_text('[[14060000,3],[7030000,7],null,null]')
            for code in bridge.NATIVE:
                bridge.memory({'i':2,'value':[14060000,code]})
                self.assertEqual(bridge.memory({})[:3],[[14060000,3],[7030000,7],[14060000,code]])
    def test_filters(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(bridge,'config_file',Path(tmp)/'cfg'):
            self.assertFalse(bridge.config({'port':19090})['dxFollow'])
            for modes in (['CW','USB'],[]):
                bridge.config(dict(dxModes=modes,dxBand=True,dxCurrent=True,dxFollow=True))
                cfg=bridge.config({})
                self.assertEqual(cfg['dxModes'],modes)
                self.assertTrue(cfg['dxBand'] and cfg['dxCurrent'] and cfg['dxFollow'])
    def test_dx(self):
        for comment,expected in [('CWL','CW'),('cw','CW'),('CWU','CW'),('ft-8','FT8'),('FT4','FT4'),('RTTY','RTTY'),('PSK31','DIGI'),('USB','USB'),('LSB','LSB'),('AM','UNKNOWN'),('CW USB','UNKNOWN')]:
            d=parse('DX de OE9SAU: 14074.0 OE9XYZ '+comment)
            self.assertEqual((d['mode'],d['guess']),(expected,False))
        for hz,n in [(14060000,'CW'),(7100000,'LSB'),(14200000,'USB'),(14074000,'FT8'),(14080000,'FT4')]:
            self.assertEqual(classify(hz,''),(n,True))
        self.assertEqual(classify(14092000,''),('UNKNOWN',False))
        self.assertEqual(classify(7150000,'SSB'),('LSB',True))
if __name__=='__main__':unittest.main()
