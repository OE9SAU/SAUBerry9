import ctypes as C
import math
import socket
import struct
import unittest

from vban import (AudioFIFO, HEADER, MASK, PacketError, Receiver, Transmitter,
                  dbfs, decode_packet, encode_packet, peak, stereo)
from win_audio import WAVEFORMATEX, WAVEHDR, WAVEINCAPS, WAVEOUTCAPS

PCM = struct.pack("<hh", 1234, -1234) * 240

class ProtocolTests(unittest.TestCase):
    def test_reference_header(self):
        # Equivalent to the existing SAUBerry9 1052-byte RX UDP payload.
        expected = bytes.fromhex("5642414e03ff0101") + b"SAUBerry_RX".ljust(16, b"\0")
        expected += bytes.fromhex("78563412")
        p = encode_packet("SAUBerry_RX", 0x12345678, PCM + PCM[:64])
        self.assertEqual(len(p), 1052)
        self.assertEqual(p[:28], expected)
        packet = decode_packet(p)
        self.assertEqual(packet.frames, 256)
        self.assertEqual(packet.channels, 2)
        self.assertEqual(packet.sequence, 0x12345678)
        self.assertEqual(packet.stream, "SAUBerry_RX")

    def test_mono(self):
        mono = struct.pack("<hhh", 123, -456, -32768)
        p = decode_packet(encode_packet("SAUBerry_RX", 0, mono, 1))
        self.assertEqual(stereo(p), struct.pack("<hhhhhh",123,123,-456,-456,-32768,-32768))
        self.assertEqual(peak(stereo(p)),32768)
        self.assertEqual(dbfs(32768), "0.0")

    def test_validate_lengths_and_formats(self):
        original = encode_packet("SAUBerry_RX", 0, PCM)
        for index, value in [(0, 0), (4, 16), (4, 0x43), (5, 0), (6, 8), (7, 2), (7, 0x81), (8, 255)]:
            p = bytearray(original)
            p[index] = value
            with self.subTest(index=index,value=value), self.assertRaises(PacketError):
                decode_packet(p)
        for p in (original[:27], original[:-1], original+b"x"):
            with self.assertRaises(PacketError):
                decode_packet(p)
        for name in ("", "a"*17, "ä", "abc\0x"):
            with self.assertRaises(ValueError):
                encode_packet(name, 0, PCM)
        for pcm in (b"", b"x", PCM*2):
            with self.assertRaises(ValueError):
                encode_packet("SAUBerry_RX", 0, pcm)

    def test_tx_packetizer(self):
        tx = Transmitter("SAUBerry_TX")
        self.assertEqual(list(tx.packetize(PCM[:400])), [])
        packets = list(tx.packetize(PCM[400:]+PCM))
        self.assertEqual(len(packets), 2)
        self.assertEqual(len(packets[0]), 988)
        self.assertEqual([decode_packet(p).sequence for p in packets], [0,1])
        self.assertEqual(b"".join(decode_packet(p).pcm for p in packets), PCM*2)

    def test_windows_abi_layout(self):
        self.assertEqual(HEADER.size, 28)
        self.assertEqual(C.sizeof(WAVEFORMATEX), 18)
        self.assertEqual(C.sizeof(WAVEHDR), 48 if C.sizeof(C.c_void_p)==8 else 32)
        self.assertEqual(C.sizeof(WAVEINCAPS), 80)
        self.assertEqual(C.sizeof(WAVEOUTCAPS), 84)

class ReceiverTests(unittest.TestCase):
    def setUp(self):
        self.fifo = AudioFIFO(20, 200)
        self.rx = Receiver("192.168.1.226", "SAUBerry_RX", self.fifo)
        self.addr = ("192.168.1.226", 54000)

    def send(self, seq, now=0, pcm=PCM):
        return self.rx.accept(encode_packet("SAUBerry_RX",seq,pcm),self.addr,now)

    def test_wrap_and_late(self):
        for i, seq in enumerate((MASK-1,MASK,0,1)):
            self.assertTrue(self.send(seq, .005*i))
        self.assertEqual(self.rx.stats.lost,0)
        self.assertFalse(self.send(0,.02))
        self.assertEqual(self.rx.stats.late,1)

    def test_gap_silence(self):
        self.send(10,0)
        self.send(12,.01)
        self.assertEqual(self.rx.stats.lost,1)
        self.assertEqual(self.fifo.data,PCM+b"\0"*len(PCM)+PCM)

    def test_source_filter_and_timeout(self):
        pkt = encode_packet("SAUBerry_RX",20,PCM)
        self.assertFalse(self.rx.accept(pkt,("192.168.1.235",6980),0))
        self.assertFalse(self.rx.accept(encode_packet("SAUBerry_TX",20,PCM),self.addr,0))
        self.assertFalse(self.rx.accept(b"oops",self.addr,0))
        self.assertEqual(self.rx.stats.foreign,2)
        self.assertEqual(self.rx.stats.rejected,1)
        self.send(20,.01)
        self.rx.expire(1)
        self.assertEqual(self.fifo.data,b"")
        self.assertTrue(self.send(0,1.1))
        self.assertEqual(self.rx.stats.resets,1)

    def test_big_gap_resync(self):
        self.send(10,0)
        self.send(500,.1)
        self.assertEqual(self.rx.stats.resets,1)
        self.assertEqual(self.fifo.data,PCM)

    def test_fifo_prebuffer_and_underrun(self):
        self.fifo.append(PCM)
        self.assertEqual(self.fifo.read(240),b"\0"*len(PCM))
        self.fifo.append(PCM*3)
        for _ in range(4):
            self.assertEqual(self.fifo.read(240),PCM)
        self.assertEqual(self.fifo.read(240),b"\0"*len(PCM))
        self.assertEqual(self.fifo.underruns,1)
        self.assertFalse(self.fifo.started)

    def test_fifo_bounded(self):
        for _ in range(1000):
            self.fifo.append(PCM)
            self.assertLessEqual(len(self.fifo.data),self.fifo.limit)
        self.assertGreater(self.fifo.overrun_frames,0)
        self.assertEqual(len(self.fifo.data)%4,0)

    def test_timing_with_jitter(self):
        # 60 seconds simulated: receive 5 ms packets, render 10 ms blocks;
        # bounded arrival jitter and realistic 60 ms prebuffer.
        fifo = AudioFIFO(60,200)
        rx = Receiver("127.0.0.1","SAUBerry_RX",fifo)
        events = []
        for i in range(12000):
            events.append((i*.005 + .0015*math.sin(i*.27),0,i))
        for i in range(6000):
            events.append((i*.01+.0003,1,i))
        for t,kind,i in sorted(events):
            if kind==0:
                rx.accept(encode_packet("SAUBerry_RX",i,PCM),("127.0.0.1",1000),t)
            else:
                fifo.read(480)
            self.assertLessEqual(len(fifo.data),fifo.limit)
        self.assertEqual(rx.stats.packets,12000)
        self.assertEqual(rx.stats.lost,0)
        self.assertEqual(fifo.underruns,0)
        self.assertEqual(fifo.overrun_frames,0)

class NetworkTests(unittest.TestCase):
    def test_local_udp_tx_rx_pcm_identity(self):
        with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as receiver, socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as sender:
            receiver.bind(("127.0.0.1",0))
            receiver.settimeout(1)
            tx=Transmitter("SAUBerry_TX")
            tx.send(PCM*4,sender,receiver.getsockname())
            self.assertEqual(tx.packets,4)
            self.assertEqual(tx.errors,0)
            fifo=AudioFIFO(20,200)
            rx=Receiver("127.0.0.1","SAUBerry_TX",fifo)
            for i in range(4):
                data,address=receiver.recvfrom(2048)
                self.assertTrue(rx.accept(data,address,i*.005))
            self.assertEqual(fifo.data,PCM*4)
            self.assertEqual(rx.stats.lost,0)

if __name__=="__main__":
    unittest.main()
