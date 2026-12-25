"""Windows WinMM PCM capture and render via ctypes; no third-party packages."""
import ctypes as C
from collections import deque
import os

from vban import RATE, FRAME_BYTES

U16 = C.c_uint16
U32 = C.c_uint32
UPTR = C.c_size_t
HANDLE = C.c_void_p
WHDR_DONE = 1
WHDR_PREPARED = 2
WHDR_INQUEUE = 16

class WAVEFORMATEX(C.Structure):
    _pack_ = 1
    _fields_ = [
        ("wFormatTag", U16), ("nChannels", U16),
        ("nSamplesPerSec", U32), ("nAvgBytesPerSec", U32),
        ("nBlockAlign", U16), ("wBitsPerSample", U16), ("cbSize", U16),
    ]

class WAVEHDR(C.Structure):
    _fields_ = [
        ("lpData", C.c_void_p), ("dwBufferLength", U32),
        ("dwBytesRecorded", U32), ("dwUser", UPTR),
        ("dwFlags", U32), ("dwLoops", U32),
        ("lpNext", C.c_void_p), ("reserved", UPTR),
    ]

# Use Windows UTF-16 WCHAR explicitly, independent of host wchar size.
class WAVEINCAPS(C.Structure):
    _fields_ = [
        ("wMid", U16), ("wPid", U16), ("vDriverVersion", U32),
        ("szPname", U16 * 32), ("dwFormats", U32),
        ("wChannels", U16), ("wReserved1", U16),
    ]

class WAVEOUTCAPS(C.Structure):
    _fields_ = WAVEINCAPS._fields_ + [("dwSupport", U32)]

def decoded_name(caps):
    raw = bytes(caps.szPname)
    return raw.decode("utf-16-le", errors="replace").split("\0", 1)[0]

class WinAudioError(RuntimeError):
    pass

class API:
    def __init__(self):
        if os.name != "nt":
            raise WinAudioError("Audio backend needs Windows 10/11.")
        self.lib = C.WinDLL("winmm.dll")
        for prefix, caps in (("waveIn", WAVEINCAPS), ("waveOut", WAVEOUTCAPS)):
            self.bind(prefix + "GetNumDevs", [], U32)
            self.bind(prefix + "GetDevCapsW", [UPTR, C.POINTER(caps), U32])
            self.bind(prefix + "GetErrorTextW", [U32, C.POINTER(C.c_wchar), U32])
            self.bind(prefix + "Open", [C.POINTER(HANDLE), U32,
                      C.POINTER(WAVEFORMATEX), UPTR, UPTR, U32])
            self.bind(prefix + "PrepareHeader", [HANDLE, C.POINTER(WAVEHDR), U32])
            self.bind(prefix + "UnprepareHeader", [HANDLE, C.POINTER(WAVEHDR), U32])
            self.bind(prefix + "Reset", [HANDLE])
            self.bind(prefix + "Close", [HANDLE])
        self.bind("waveInAddBuffer", [HANDLE, C.POINTER(WAVEHDR), U32])
        self.bind("waveInStart", [HANDLE])
        self.bind("waveOutWrite", [HANDLE, C.POINTER(WAVEHDR), U32])
        self.bind("timeBeginPeriod", [U32])
        self.bind("timeEndPeriod", [U32])

    def bind(self, name, argtypes, restype=U32):
        fn = getattr(self.lib, name)
        fn.argtypes = argtypes
        fn.restype = restype
        setattr(self, name, fn)

    def check(self, name, *args):
        result = getattr(self, name)(*args)
        if result:
            message = C.create_unicode_buffer(256)
            prefix = "waveIn" if name.startswith("waveIn") else "waveOut"
            getattr(self, prefix + "GetErrorTextW")(result, message, len(message))
            raise WinAudioError(f"{name}: {result} {message.value}")
        return result

    def devices(self, capture):
        prefix = "waveIn" if capture else "waveOut"
        caps_type = WAVEINCAPS if capture else WAVEOUTCAPS
        devices = {}
        for i in range(getattr(self, prefix + "GetNumDevs")()):
            caps = caps_type()
            if getattr(self, prefix + "GetDevCapsW")(i, C.byref(caps), C.sizeof(caps)) == 0:
                devices[i] = decoded_name(caps)
        return devices

class Buffer:
    def __init__(self, frames):
        size = frames * FRAME_BYTES
        self.data = C.create_string_buffer(size)
        self.header = WAVEHDR()
        self.header.lpData = C.addressof(self.data)
        self.header.dwBufferLength = size
        self.prepared = False

class WaveDevice:
    """Retain headers and sample buffers until reset/unprepare/close."""
    def __init__(self, api, index, capture, frames=480, count=8):
        self.api = api
        self.prefix = "waveIn" if capture else "waveOut"
        self.handle = HANDLE()
        self.buffers = []
        self.pending = deque()
        self.frames = frames
        self.capture = capture
        self.render_started = False
        self.completed_frames = 0
        self.format = WAVEFORMATEX(1, 2, RATE, RATE * FRAME_BYTES,
                                  FRAME_BYTES, 16, 0)
        if index not in api.devices(capture):
            raise WinAudioError(f"{self.prefix}: device {index} not present")
        try:
            api.check(self.prefix + "Open", C.byref(self.handle), index,
                      C.byref(self.format), 0, 0, 0)
            for _ in range(count):
                b = Buffer(frames)
                self.buffers.append(b)
                self.call_header("PrepareHeader", b)
                b.prepared = True
            if capture:
                for b in self.buffers:
                    self.enqueue(b)
                api.check("waveInStart", self.handle)
        except BaseException:
            self.close()
            raise

    def call_header(self, suffix, b):
        self.api.check(self.prefix + suffix, self.handle,
                       C.byref(b.header), C.sizeof(b.header))

    def enqueue(self, b):
        b.header.dwBytesRecorded = 0
        # The driver owns the flag transitions; do not overwrite PREPARED.
        self.call_header("AddBuffer" if self.capture else "Write", b)
        self.pending.append(b)

    def reap(self):
        while self.pending and self.pending[0].header.dwFlags & WHDR_DONE:
            yield self.pending.popleft()

    def capture_blocks(self):
        if not self.capture:
            raise RuntimeError("not a capture device")
        # Drain only the completed prefix, preserving the capture order.
        result = []
        for b in list(self.reap()):
            size = min(b.header.dwBytesRecorded, C.sizeof(b.data))
            size -= size % FRAME_BYTES
            if size:
                result.append(C.string_at(b.header.lpData, size))
            self.enqueue(b)
        return result

    @property
    def queued_ms(self):
        return len(self.pending) * self.frames * 1000 / RATE

    def render(self, fifo, queue_blocks=4, pcm_transform=None):
        if self.capture:
            raise RuntimeError("not a render device")
        if not 1 <= queue_blocks <= len(self.buffers):
            raise ValueError("invalid render queue size")
        # Do not submit a full queue of silence while the initial reserve builds.
        if not self.render_started:
            required = fifo.target + queue_blocks * self.frames * FRAME_BYTES
            if required > fifo.limit:
                raise ValueError("RX FIFO too small for initial playback queue")
            if len(fifo.data) < required:
                return
            self.render_started = True
        completed = list(self.reap())
        self.completed_frames += len(completed) * self.frames
        busy = {id(b) for b in self.pending}
        for b in self.buffers:
            if len(self.pending) >= queue_blocks:
                break
            if id(b) in busy or (b.header.dwFlags & WHDR_INQUEUE):
                continue
            pcm = fifo.read(self.frames)
            if pcm_transform is not None:
                pcm = pcm_transform(pcm)
                if len(pcm) != self.frames * FRAME_BYTES:
                    raise ValueError("Playback transform changed PCM block length")
            C.memmove(b.header.lpData, pcm, len(pcm))
            self.enqueue(b)

    def close(self):
        if not self.handle.value:
            return
        errors = []
        try:
            self.api.check(self.prefix + "Reset", self.handle)
        except WinAudioError as exc:
            errors.append(str(exc))
        for b in self.buffers:
            if b.prepared:
                try:
                    self.call_header("UnprepareHeader", b)
                    b.prepared = False
                except WinAudioError as exc:
                    errors.append(str(exc))
        try:
            self.api.check(self.prefix + "Close", self.handle)
            self.handle = HANDLE()
        except WinAudioError as exc:
            errors.append(str(exc))
        if not self.handle.value:
            self.pending.clear()
            self.buffers.clear()
        if errors:
            # Close failures are unusual; report them rather than claim success.
            import sys
            print("Audio cleanup:", "; ".join(errors), file=sys.stderr)
