"""SAUBerry9 VBAN PCM transport. No operating-system dependencies."""
from array import array
from dataclasses import dataclass
import math
import struct
import sys

RATE = 48000
RATE_INDEX = 3
CHANNELS = 2
SAMPLE_BYTES = 2
FRAME_BYTES = CHANNELS * SAMPLE_BYTES
PACKET_FRAMES = 240  # 5 ms, UDP packet = 988 bytes
HEADER = struct.Struct("<4sBBBB16sI")
MASK = 0xFFFFFFFF
PCM16 = 1

class PacketError(ValueError):
    pass

def stream_bytes(name):
    try:
        raw = name.encode("ascii")
    except UnicodeEncodeError as exc:
        raise ValueError("VBAN stream name must be ASCII") from exc
    if not 1 <= len(raw) <= 16 or b"\0" in raw:
        raise ValueError("VBAN stream name must have 1..16 ASCII characters")
    return raw

@dataclass(frozen=True)
class Packet:
    stream: str
    sequence: int
    frames: int
    channels: int
    pcm: bytes

def encode_packet(name, seq, pcm, channels=CHANNELS):
    if channels not in (1, 2):
        raise ValueError("only mono/stereo PCM16 supported")
    width = channels * SAMPLE_BYTES
    if len(pcm) % width:
        raise ValueError("incomplete PCM frame")
    frames = len(pcm) // width
    if not 1 <= frames <= 256:
        raise ValueError("VBAN packet requires 1..256 frames")
    return HEADER.pack(b"VBAN", RATE_INDEX, frames - 1, channels - 1,
                       PCM16, stream_bytes(name), seq & MASK) + pcm

def decode_packet(data):
    if len(data) < HEADER.size:
        raise PacketError("short header")
    magic, sr, nbs, nbc, kind, name, sequence = HEADER.unpack_from(data)
    if magic != b"VBAN":
        raise PacketError("not VBAN")
    if sr & 0xE0:
        raise PacketError("not audio protocol")
    if sr != RATE_INDEX:
        raise PacketError("not 48 kHz")
    if kind != PCM16:
        raise PacketError("not uncompressed PCM16")
    frames, channels = nbs + 1, nbc + 1
    if channels not in (1, 2):
        raise PacketError("not mono/stereo")
    pcm = data[HEADER.size:]
    if len(pcm) != frames * channels * SAMPLE_BYTES:
        raise PacketError("payload length mismatch")
    try:
        stream = name.rstrip(b"\0").decode("ascii")
        stream_bytes(stream)
    except (UnicodeError, ValueError) as exc:
        raise PacketError("invalid stream name") from exc
    return Packet(stream, sequence, frames, channels, pcm)

def stereo(packet):
    if packet.channels == 2:
        return packet.pcm
    # Duplicate mono samples without changing sample values.
    out = bytearray(packet.frames * FRAME_BYTES)
    for i in range(packet.frames):
        word = packet.pcm[i * 2:i * 2 + 2]
        out[i * 4:i * 4 + 4] = word + word
    return bytes(out)

def peak(pcm):
    if not pcm:
        return 0
    values = array("h")
    values.frombytes(pcm)
    if sys.byteorder != "little":
        values.byteswap()
    return max(max(values), -min(values))

def dbfs(value):
    return "-inf" if not value else f"{20 * math.log10(value / 32768):.1f}"

class AudioFIFO:
    """Bounded frame-aligned FIFO with a prebuffer and underrun recovery."""
    def __init__(self, prebuffer_ms=60, max_ms=200):
        if not 20 <= prebuffer_ms <= 150 or not prebuffer_ms < max_ms <= 500:
            raise ValueError("invalid buffer sizes")
        self.target = RATE * prebuffer_ms // 1000 * FRAME_BYTES
        self.limit = RATE * max_ms // 1000 * FRAME_BYTES
        self.data = bytearray()
        self.started = False
        self.underruns = 0
        self.overrun_frames = 0

    @property
    def ms(self):
        return len(self.data) * 1000 / (RATE * FRAME_BYTES)

    def clear(self):
        self.data.clear()
        self.started = False

    def append(self, pcm):
        if len(pcm) % FRAME_BYTES:
            raise ValueError("incomplete stereo frame")
        self.data.extend(pcm)
        if len(self.data) > self.limit:
            drop = len(self.data) - self.target
            self.overrun_frames += drop // FRAME_BYTES
            del self.data[:drop]

    def read(self, frames):
        size = frames * FRAME_BYTES
        if not self.started:
            if len(self.data) < max(size, self.target):
                return b"\0" * size
            self.started = True
        if len(self.data) < size:
            self.underruns += 1
            self.started = False
            # Keep partial samples for the next prebuffer, avoid truncation.
            return b"\0" * size
        pcm = bytes(self.data[:size])
        del self.data[:size]
        return pcm

@dataclass
class RxStats:
    packets: int = 0
    frames: int = 0
    lost: int = 0
    late: int = 0
    rejected: int = 0
    foreign: int = 0
    resets: int = 0
    peak: int = 0
    last_error: str = ""

class Receiver:
    """Accept only the configured peer/name; track sequence and short gaps.

    UDP packet reordering is not reconstructed: late packets are discarded.
    Small gaps use silence, large gaps restart the audio FIFO.
    """
    def __init__(self, peer, name, fifo=None):
        stream_bytes(name)
        self.peer = peer
        self.name = name
        self.fifo = fifo
        self.stats = RxStats()
        self.expected = None
        self.last = None
        self.last_frames = None
        self.last_channels = None

    def reset(self):
        self.expected = None
        self.last_frames = None
        self.last_channels = None
        self.last = None
        if self.fifo is not None:
            self.fifo.clear()

    def expire(self, now):
        if self.last is not None and now - self.last >= 0.75:
            self.reset()
            self.stats.resets += 1

    def accept(self, data, address, now):
        if address[0] != self.peer:
            self.stats.foreign += 1
            return False
        try:
            packet = decode_packet(data)
        except PacketError as exc:
            self.stats.rejected += 1
            self.stats.last_error = str(exc)
            return False
        if packet.stream != self.name:
            self.stats.foreign += 1
            return False
        self.expire(now)
        if self.expected is not None:
            delta = (packet.sequence - self.expected) & MASK
            if delta >= 0x80000000:
                self.stats.late += 1
                return False
            if packet.channels != self.last_channels:
                self.reset()
                self.stats.resets += 1
            elif delta:
                # A huge jump may be a restarted sender, not real loss.
                if delta <= 10000:
                    self.stats.lost += delta
                if delta <= 8 and self.last_frames == packet.frames:
                    if self.fifo is not None:
                        self.fifo.append(b"\0" * (delta * packet.frames * FRAME_BYTES))
                else:
                    self.reset()
                    self.stats.resets += 1
        self.expected = (packet.sequence + 1) & MASK
        self.last = now
        self.last_frames = packet.frames
        self.last_channels = packet.channels
        self.stats.packets += 1
        self.stats.frames += packet.frames
        audio = stereo(packet)
        self.stats.peak = max(self.stats.peak, peak(audio))
        if self.fifo is not None:
            self.fifo.append(audio)
        return True

class Transmitter:
    """Packetize PCM obtained from the explicitly chosen capture device."""
    def __init__(self, name):
        stream_bytes(name)
        self.name = name
        self.seq = 0
        self.pending = bytearray()
        self.packets = 0
        self.errors = 0
        self.peak = 0

    def packetize(self, pcm):
        if len(pcm) % FRAME_BYTES:
            raise ValueError("incomplete stereo frame")
        self.peak = max(self.peak, peak(pcm))
        self.pending.extend(pcm)
        size = PACKET_FRAMES * FRAME_BYTES
        while len(self.pending) >= size:
            block = bytes(self.pending[:size])
            del self.pending[:size]
            frame = encode_packet(self.name, self.seq, block)
            self.seq = (self.seq + 1) & MASK
            yield frame

    def send(self, pcm, sock, peer):
        for frame in self.packetize(pcm):
            try:
                if sock.sendto(frame, peer) == len(frame):
                    self.packets += 1
                else:
                    self.errors += 1
            except OSError:
                # Do not let a network outage queue old TX audio.
                self.errors += 1
