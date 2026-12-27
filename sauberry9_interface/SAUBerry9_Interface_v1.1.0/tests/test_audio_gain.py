"""DSP and real local UDP tests for independently attenuated RX/TX paths."""
import ctypes as C
import math
import socket
import struct
import threading
import time
import unittest
from unittest.mock import patch

from audio_gain import AudioGain
from vban import AudioFIFO, encode_packet, decode_packet, peak
from win_audio import WaveDevice
from main import get_parser, run
from test_audio_mock import FakeAPI


class GainTests(unittest.TestCase):
    def test_unity_bit_exact_and_peaks(self):
        pcm = struct.pack("<hhhh", -32768, 32767, 1, -1)
        gain = AudioGain()
        self.assertEqual(gain.process(pcm), pcm)
        self.assertEqual(gain.take_peaks(), (32768, 32768))
        self.assertEqual(gain.take_peaks(), (0, 0))

    def test_attenuation_and_stereo_length(self):
        pcm = struct.pack("<hhhh", -32768, 32767, 12345, -12345)
        for db in (-1, -6, -12, -40):
            gain = AudioGain(db)
            result = gain.process(pcm)
            expected = tuple(round(s * 10 ** (db/20)) for s in struct.unpack("<hhhh", pcm))
            self.assertEqual(struct.unpack("<hhhh", result), expected)
            self.assertEqual(len(result), len(pcm))
            self.assertEqual(gain.take_peaks(), (32768, max(map(abs, expected))))

    def test_live_gain_no_boost_and_no_channel_change(self):
        a = AudioGain(-6)
        b = AudioGain(-12)
        pcm = struct.pack("<hh", 12000, -6000)
        self.assertNotEqual(a.process(pcm), b.process(pcm))
        a.set_db(0)
        self.assertEqual(a.process(pcm), pcm)
        self.assertEqual(b.db, -12)
        for bad in (1, -41, math.inf, math.nan):
            with self.assertRaises(ValueError):
                a.set_db(bad)
        self.assertEqual(a.db, 0)
        with self.assertRaises(ValueError):
            a.process(b"\x00\x01")

    def test_render_transform_applied_without_changing_buffer_geometry(self):
        api = FakeAPI()
        dev = WaveDevice(api, 0, False, frames=960, count=12)
        fifo = AudioFIFO(60, 320)
        raw = struct.pack("<hh", 24000, -24000)
        gain = AudioGain(-6)
        try:
            fifo.append(raw * 10560)
            dev.render(fifo, queue_blocks=8, pcm_transform=gain.process)
            self.assertEqual(len(api.queued), 8)
            self.assertEqual(fifo.ms, 60)
            self.assertEqual(dev.queued_ms, 160)
            self.assertEqual(C.string_at(api.queued[0].lpData, 4), struct.pack("<hh",12028,-12028))
            self.assertEqual(gain.take_peaks(),(24000,12028))
            # The next finished header gets fresh gain, the already queued
            # headers remain intact, preserving the WinMM ownership contract.
            api.complete()
            gain.set_db(0)
            fifo.append(raw * 960)
            dev.render(fifo,queue_blocks=8,pcm_transform=gain.process)
            self.assertEqual(C.string_at(api.queued[-1].lpData,4),raw)
            self.assertEqual(len(api.queued),8)
            self.assertEqual(fifo.underruns,0)
            self.assertEqual(fifo.overrun_frames,0)
        finally:
            dev.close()


class FakeSessionAPI:
    def devices(self,capture):
        return {8:"TX test"} if capture else {6:"RX test"}
    def timeBeginPeriod(self,n):
        return 0
    def timeEndPeriod(self,n):
        return 0


class FakeSessionWave:
    instances = []
    def __init__(self,api,index,capture,frames=480,count=8):
        self.index = index
        self.capture = capture
        self.frames = frames
        self.completed_frames = 0
        self.queued_ms = 160
        self.sent = False
        self.rendered = []
        self.closed = False
        self.instances.append(self)

    def capture_blocks(self):
        if self.sent:
            return []
        self.sent = True
        return [struct.pack("<hh",16384,-16384)*240]

    def render(self,fifo,queue_blocks=8,pcm_transform=None):
        if fifo.ms >= 80:
            pcm = fifo.read(self.frames)
            self.rendered.append(pcm_transform(pcm))
            self.completed_frames += self.frames

    def close(self):
        self.closed = True


class EngineGainIntegration(unittest.TestCase):
    def test_engine_rx_playback_tx_udp_independently_attenuated(self):
        FakeSessionWave.instances.clear()
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as reserved:
            reserved.bind(("127.0.0.1",0))
            listen = reserved.getsockname()[1]
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as tx_peer:
            tx_peer.bind(("127.0.0.1",0))
            tx_peer.settimeout(3)
            args = get_parser().parse_args(["--peer","127.0.0.1","--port",str(tx_peer.getsockname()[1]),
                                            "--listen-port",str(listen),"--rx-device","6","--tx-device","8",
                                            "--rx-gain-db","-6","--tx-gain-db","-12"])
            from rx_monitor import RxMonitor
            args.rx_listen = RxMonitor(0,"Speakers",0)
            ready, stop = threading.Event(),threading.Event()
            snapshots,errors = [],[]
            def snapshot(s):
                snapshots.append(s)
                stop.set()
            def worker():
                try:
                    run(args,stop_event=stop,on_ready=ready.set,on_status=snapshot,on_message=lambda _:None)
                except Exception as exc:
                    errors.append(exc)
            with patch("main.API",FakeSessionAPI),patch("main.WaveDevice",FakeSessionWave), patch("rx_monitor.API") as api, patch("rx_monitor.WaveDevice",FakeSessionWave):
                api.return_value.devices.return_value = {0:"Speakers"}
                t = threading.Thread(target=worker,daemon=True)
                t.start()
                try:
                    self.assertTrue(ready.wait(3))
                    payload,_ = tx_peer.recvfrom(2048)
                    packet = decode_packet(payload)
                    self.assertEqual(packet.stream,"SAUBerry_TX")
                    self.assertEqual(packet.frames,240)
                    self.assertEqual(peak(packet.pcm),4115)
                    with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as sender:
                        raw = struct.pack("<hh",16384,-16384)*256
                        for seq in range(80):
                            sender.sendto(encode_packet("SAUBerry_RX",seq,raw),("127.0.0.1",listen))
                            time.sleep(.005)
                    t.join(3)
                    self.assertFalse(t.is_alive())
                    self.assertEqual(errors,[])
                    s = snapshots[0]
                    self.assertEqual(s["rx_peak"],16384)
                    self.assertEqual(s["rx_output_peak"],8211)
                    self.assertEqual(s["tx_input_peak"],16384)
                    self.assertEqual(s["tx_peak"],4115)
                    render = next(d for d in FakeSessionWave.instances if d.index == 6)
                    monitor = next(d for d in FakeSessionWave.instances if d.index == 0)
                    self.assertEqual(peak(monitor.rendered[0]),16384)
                    self.assertTrue(render.rendered)
                    self.assertEqual(peak(render.rendered[0]),8211)
                    self.assertTrue(all(d.closed for d in FakeSessionWave.instances))
                finally:
                    stop.set()
                    t.join(3)
