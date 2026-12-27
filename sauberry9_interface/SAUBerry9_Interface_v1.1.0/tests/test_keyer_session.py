import threading
import unittest
from dataclasses import replace
from unittest.mock import Mock
import keyer_session as k
import vspe
from winkeyer import DryCAT


class FakeSerial:
    def __init__(self, chunks, stop):
        self.chunks = list(chunks)
        self.stop = stop
        self.writes = []
        self.closed = False
        self.in_waiting = 0

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        self.closed = True

    def read(self, n):
        if self.chunks:
            return self.chunks.pop(0)
        self.stop.set()
        return b""

    def write(self, data):
        self.writes.append(data)
        return len(data)


class KeyerSessionTests(unittest.TestCase):
    def setUp(self):
        self.stop = threading.Event()
        self.serial = FakeSerial([b"\x00\x02", b"\x02\x19\x07"], self.stop)
        self.open = Mock(return_value=self.serial)
        self.cat = Mock(wraps=DryCAT())
        self.dry_cat = Mock(return_value=self.cat)
        self.live_cat = Mock(return_value=self.cat)
        self.prep = Mock()
        self.ready = Mock()
        self.status = Mock()
        self.msg = Mock()
        self.kw = dict(stop_event=self.stop, message=self.msg, status=self.status,
                       ready=self.ready, prepare=self.prep, serial_open=self.open,
                       cat_open=self.live_cat, dry_cat=self.dry_cat)

    def test_simulation_handshake_no_network(self):
        k.run(k.Options(), **self.kw)
        self.open.assert_called_once_with("COM71")
        self.prep.assert_called_once()
        self.live_cat.assert_not_called()
        self.ready.assert_called_once()
        self.assertIn(b"\x17", self.serial.writes)
        self.assertIn(b"\x99", self.serial.writes)
        self.cat.enqueue.assert_not_called()
        self.cat.close.assert_called_once()
        self.assertTrue(self.serial.closed)

    def test_live_start_is_read_only(self):
        k.run(replace(k.Options(),live=True), **self.kw)
        self.live_cat.assert_called_once_with("192.168.1.226",19090,False)
        self.cat.state.assert_called_once()
        self.cat.enqueue.assert_not_called()
        self.cat.abort.assert_not_called()
        self.cat.close.assert_called_once()

    def test_cancel_during_port_creation(self):
        self.prep.side_effect = vspe.Cancelled
        k.run(k.Options(), **self.kw)
        self.open.assert_not_called()
        self.live_cat.assert_not_called()
        self.ready.assert_not_called()

    def test_busy_serial_does_not_open_network(self):
        self.open.side_effect = OSError("busy")
        with self.assertRaisesRegex(OSError,"busy"):
            k.run(replace(k.Options(),live=True), **self.kw)
        self.live_cat.assert_not_called()

    def test_disconnect_releases_own_transmission(self):
        # Simulate the bridge becoming TX-active, followed by a transport error.
        from unittest.mock import patch
        class Active:
            def __init__(self,cat,reply,*args):
                self.cat=cat; self.open=True; self.active=True; self.seen_tx=True
                self.fault=False; self.wpm=20
            def feed(self,data,now):
                raise OSError("serial disconnected")
            def abort(self,now,reason):
                self.cat.abort()
        with patch("keyer_session.Bridge",Active):
            with self.assertRaisesRegex(OSError,"disconnected"):
                k.run(replace(k.Options(),live=True), **self.kw)
        self.cat.abort.assert_called_once()
        self.cat.close.assert_called_once()
        self.assertTrue(self.serial.closed)
