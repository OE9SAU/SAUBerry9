"""Simulate WinMM header ownership; the actual Windows driver is NOT mocked into a success claim."""
import ctypes as C
import unittest
from vban import AudioFIFO
from win_audio import WaveDevice, HANDLE, WAVEHDR, WHDR_DONE, WHDR_INQUEUE, WHDR_PREPARED, WinAudioError

class FakeAPI:
    def __init__(self):
        self.queued=[]
        self.closed=False
        self.calls=[]
    def devices(self,capture):
        return {0:"Test device"}
    def check(self,name,*args):
        self.calls.append(name)
        if name.endswith("Open"):
            C.cast(args[0],C.POINTER(HANDLE)).contents.value=1
        elif name.endswith(("PrepareHeader","UnprepareHeader","Write","AddBuffer")):
            h=C.cast(args[1],C.POINTER(WAVEHDR)).contents
            if name.endswith("UnprepareHeader"):
                assert not h.dwFlags & WHDR_INQUEUE
                h.dwFlags=0
            elif name.endswith("PrepareHeader"):
                h.dwFlags=WHDR_PREPARED
            else:
                assert h.dwFlags & WHDR_PREPARED
                h.dwFlags=WHDR_PREPARED|WHDR_INQUEUE
                self.queued.append(h)
        elif name.endswith("Reset"):
            for h in self.queued:
                h.dwFlags=WHDR_PREPARED|WHDR_DONE
            self.queued.clear()
        elif name.endswith("Close"):
            self.closed=True

    def complete(self,pcm=None):
        h=self.queued.pop(0)
        if pcm is not None:
            C.memmove(h.lpData,pcm,len(pcm))
            h.dwBytesRecorded=len(pcm)
        h.dwFlags=WHDR_PREPARED|WHDR_DONE
        return h

class LifecycleTests(unittest.TestCase):
    def test_capture_rotation_and_cleanup(self):
        api=FakeAPI()
        dev=WaveDevice(api,0,capture=True,frames=4,count=4)
        self.assertEqual(len(api.queued),4)
        api.complete(b"A"*16)
        api.complete(b"B"*16)
        self.assertEqual(dev.capture_blocks(),[b"A"*16,b"B"*16])
        self.assertEqual(len(api.queued),4)
        api.complete(b"C"*16)
        self.assertEqual(dev.capture_blocks(),[b"C"*16])
        dev.close()
        self.assertTrue(api.closed)
        self.assertEqual(len(api.queued),0)
        self.assertFalse(dev.handle.value)

    def test_render_queue(self):
        api=FakeAPI()
        dev=WaveDevice(api,0,capture=False,frames=480,count=6)
        fifo=AudioFIFO(20,200)
        fifo.append(b"\x01\x00\x01\x00"*4800)
        dev.render(fifo)
        self.assertEqual(len(api.queued),4)
        h=api.complete()
        self.assertEqual(C.string_at(h.lpData,4),b"\x01\x00\x01\x00")
        dev.render(fifo)
        self.assertEqual(len(api.queued),4)
        dev.close()
        self.assertTrue(api.closed)
        dev.close()  # idempotent

    def test_v02_render_prime_full_queue_and_reserve(self):
        api=FakeAPI()
        dev=WaveDevice(api,0,capture=False,frames=960,count=12)
        fifo=AudioFIFO(60,320)
        pcm=b"\x01\x00\x01\x00"
        # Receive 200 ms: cannot supply queue 160 ms AND reserve 60 ms yet.
        fifo.append(pcm*9600)
        dev.render(fifo,queue_blocks=8)
        self.assertEqual(len(api.queued),0)
        self.assertEqual(fifo.underruns,0)
        fifo.append(pcm*960)
        dev.render(fifo,queue_blocks=8)
        self.assertEqual(len(api.queued),8)
        self.assertEqual(dev.queued_ms,160)
        self.assertEqual(fifo.ms,60)
        self.assertEqual(fifo.underruns,0)
        self.assertTrue(all(C.string_at(h.lpData,4)==pcm for h in api.queued))
        # Driver may complete four blocks in a batch rather than one at a time.
        for _ in range(4):
            api.complete()
        fifo.append(pcm*3840)
        dev.render(fifo,queue_blocks=8)
        self.assertEqual(dev.completed_frames,3840)
        self.assertEqual(dev.queued_ms,160)
        self.assertEqual(fifo.ms,60)
        self.assertEqual(fifo.overrun_frames,0)
        dev.close()

    def test_render_prime_rejects_impossible_fifo(self):
        api=FakeAPI()
        dev=WaveDevice(api,0,capture=False,frames=960,count=12)
        try:
            with self.assertRaises(ValueError):
                dev.render(AudioFIFO(60,200),queue_blocks=8)
        finally:
            dev.close()

    def test_failed_open(self):
        api=FakeAPI()
        with self.assertRaises(WinAudioError):
            WaveDevice(api,1,capture=False)

if __name__=="__main__":
    unittest.main()
