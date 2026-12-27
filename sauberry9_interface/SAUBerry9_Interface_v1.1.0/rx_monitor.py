"""One-way tap on accepted RX PCM, before the VAC gain."""
from queue import Queue, Empty, Full
from threading import Event, Thread, Lock
from audio_gain import AudioGain
from vban import AudioFIFO
from win_audio import API, WaveDevice


class Tap:
    def __init__(self, primary, monitor):
        self.primary = primary
        self.monitor = monitor

    def append(self, pcm):
        if self.primary is not None:
            self.primary.append(pcm)
        self.monitor.offer(pcm)

    def clear(self):
        if self.primary is not None:
            self.primary.clear()
        self.monitor.offer(None)


class RxMonitor:
    def __init__(self, index, name, db=-18, muted=False):
        self.index, self.name = index, name
        self.gain = AudioGain(db)
        self.muted = muted
        self.blocks = Queue(48)
        self.stop = Event()
        self.lock = Lock()
        self.peak = 0
        self.error = ''
        self.worker = None

    def offer(self, pcm):
        if self.stop.is_set():
            return
        try:
            self.blocks.put_nowait(pcm)
        except Full:
            # Drop stale monitor samples only. Never wait for the output driver.
            try:
                for _ in range(48):
                    self.blocks.get_nowait()
            except Empty:
                pass
            self.blocks.put_nowait(None)

    def process(self, pcm):
        if self.muted:
            return bytes(len(pcm))
        result = self.gain.process(pcm)
        _, level = self.gain.take_peaks()
        with self.lock:
            self.peak = max(level, self.peak)
        return result

    def take_peak(self):
        with self.lock:
            level, self.peak = self.peak, 0
        return 0 if self.muted else level

    def start(self, emit):
        self.worker = Thread(target=self.run, args=(emit,), daemon=True)
        self.worker.start()

    def run(self, emit):
        device = None
        try:
            api = API()
            if api.devices(False).get(self.index) != self.name:
                raise RuntimeError("Gerät geändert. Geräte aktualisieren.")
            device = WaveDevice(api, self.index, capture=False, frames=960, count=8)
            fifo = AudioFIFO(40, 200)
            emit(f"RX-Monitor → [{self.index}] {self.name}")
            while not self.stop.is_set():
                for _ in range(48):
                    try:
                        data = self.blocks.get_nowait()
                    except Empty:
                        break
                    if data is None:
                        fifo.clear()
                    else:
                        fifo.append(data)
                device.render(fifo, queue_blocks=3, pcm_transform=self.process)
                self.stop.wait(.005)
        except Exception as exc:
            self.error = str(exc) or type(exc).__name__
            self.stop.set()
            emit("RX-Monitor aus: " + self.error)
        finally:
            if device is not None:
                device.close()

    def close(self):
        self.stop.set()
        if self.worker:
            self.worker.join(timeout=1)
