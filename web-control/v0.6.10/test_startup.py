import socket,tempfile,unittest
from pathlib import Path
from dxcluster import Cluster

class Startup(unittest.TestCase):
    def test_settings(self):
        with tempfile.TemporaryDirectory() as d,socket.socket() as srv:
            srv.bind(('127.0.0.1',0))
            srv.listen()
            srv.settimeout(2)
            for rbn in (False,True):
                path=Path(d)/str(rbn)
                c=Cluster(rbn,path)
                self.assertEqual(c.opts['auto'],'no')
                c.action(dict(op='save',online='no',auto='yes',server='127.0.0.1',port=srv.getsockname()[1],call='TEST1'))
                if rbn:c.action(dict(op='mode',mode='FT8'))
                c=Cluster(rbn,path)
                c.startup()
                with srv.accept()[0] as peer:
                    peer.settimeout(2)
                    self.assertEqual(peer.recv(100),b'TEST1\r\n')
                    if rbn:self.assertEqual(c.opts['mode'],'FT8')
                    c.close()
                c.action(dict(c.opts,op='save',auto='no'))
                c=Cluster(rbn,path)
                c.startup()
                self.assertFalse(c.active)
