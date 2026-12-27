import socket
import subprocess
import sys
import time
import threading
import unittest
from pathlib import Path
from vban import encode_packet
from main import get_parser, discard_startup_packets, run

class CliTests(unittest.TestCase):
    def test_playback_queue_defaults(self):
        p = get_parser()
        a = p.parse_args(["--rx-device","6"])
        self.assertEqual(a.playback_ms,160)
        a = p.parse_args(["--rx-device","6","--playback-ms","200"])
        self.assertEqual(a.playback_ms,200)

    def test_startup_discards_queued_packets_nonblocking(self):
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as rx, socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as tx:
            rx.bind(("127.0.0.1",0))
            rx.setblocking(False)
            for _ in range(3):
                tx.sendto(b"test",rx.getsockname())
            self.assertEqual(discard_startup_packets(rx),3)
            self.assertEqual(discard_startup_packets(rx),0)

    def test_gui_callback_path_real_udp_and_cancel(self):
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as tmp:
            tmp.bind(("127.0.0.1",0))
            port=tmp.getsockname()[1]
        args=get_parser().parse_args(["--peer","127.0.0.1","--listen-port",str(port),"--monitor"])
        ready = threading.Event()
        stopped = threading.Event()
        snapshots = []
        messages = []
        errors = []
        def snapshot(data):
            snapshots.append(data)
            stopped.set()
        def worker():
            try:
                run(args, stop_event=stopped, on_ready=ready.set,
                    on_status=snapshot, on_message=messages.append)
            except Exception as exc:
                errors.append(exc)
        thread=threading.Thread(target=worker, daemon=True)
        thread.start()
        try:
            self.assertTrue(ready.wait(3))
            with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as sock:
                for seq in range(80):
                    sock.sendto(encode_packet("SAUBerry_RX",seq,b"\x00\x10\x00\x10"*240),
                                ("127.0.0.1",port))
                    time.sleep(.006)
            thread.join(3)
            self.assertFalse(thread.is_alive())
            self.assertFalse(errors)
            self.assertTrue(snapshots)
            s=snapshots[0]
            self.assertEqual(s["rx_packets"],80)
            self.assertEqual(s["rx_peak"],4096)
            self.assertTrue(s["rx_ok"])
            self.assertEqual(s["lost"],0)
            self.assertFalse(s["tx_enabled"])
            self.assertIsNone(s["buffer_ms"])
            self.assertIn("Total RX: 80 packets",messages[-1])
        finally:
            stopped.set()
            thread.join(3)

    def test_network_monitor_process(self):
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as tmp:
            tmp.bind(("127.0.0.1",0))
            port=tmp.getsockname()[1]
        main=Path(__file__).resolve().parents[1]/"main.py"
        with subprocess.Popen([sys.executable,str(main),"--peer","127.0.0.1",
                               "--listen-port",str(port),"--monitor","--duration","1.5"],
                              text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT) as proc:
            try:
                lines=[]
                while not any("READY" in line for line in lines):
                    line=proc.stdout.readline()
                    if not line:
                        self.fail("Client failed to start: "+"".join(lines))
                    lines.append(line)
                with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as s:
                    for seq in range(40):
                        s.sendto(encode_packet("SAUBerry_RX",seq,b"\x00\x10\x00\x10"*240),
                                 ("127.0.0.1",port))
                        time.sleep(.005)
                output=proc.communicate(timeout=5)[0]
                self.assertEqual(proc.returncode,0,output)
                self.assertIn("Total RX: 40 packets, lost=0, late=0, reject=0",output)
                self.assertIn("TX OFF",output)
            finally:
                if proc.poll() is None:
                    proc.kill()
                    proc.wait()

if __name__=="__main__":
    unittest.main()
