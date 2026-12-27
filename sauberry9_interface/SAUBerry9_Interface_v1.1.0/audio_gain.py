"""Non-amplifying PCM16 level control. Frame length and sample rate stay identical."""
from array import array
import math
import sys
import threading
from vban import peak, FRAME_BYTES


class AudioGain:
    """One audio worker per instance; UI may change gain concurrently."""
    MIN_DB = -40
    MAX_DB = 0

    def __init__(self, db=0):
        self._lock = threading.Lock()
        self._input_peak = 0
        self._output_peak = 0
        self.set_db(db)

    def set_db(self, db):
        db = float(db)
        if not math.isfinite(db) or not self.MIN_DB <= db <= self.MAX_DB:
            raise ValueError(f"Gain must be {self.MIN_DB}..{self.MAX_DB} dB")
        with self._lock:
            self._db = db
            self._factor = 10.0 ** (db / 20.0)

    @property
    def db(self):
        with self._lock:
            return self._db

    def process(self, pcm):
        """Apply attenuation to an entire interleaved stereo PCM16 block."""
        if len(pcm) % FRAME_BYTES:
            raise ValueError("Incomplete stereo PCM frame")
        with self._lock:
            factor = self._factor
        input_peak = peak(pcm)
        if factor == 1.0 or not pcm:
            result = pcm
            output_peak = input_peak
        else:
            samples = array("h")
            samples.frombytes(pcm)
            if sys.byteorder != "little":
                samples.byteswap()
            # Rounding to nearest sample avoids systematic truncation. Because
            # gain is <= unity, the result always fits in signed 16-bit PCM.
            out = array("h", (round(value * factor) for value in samples))
            output_peak = max(max(out), -min(out))
            if sys.byteorder != "little":
                out.byteswap()
            result = out.tobytes()
        # Updated/read by the same audio worker only.
        self._input_peak = max(self._input_peak, input_peak)
        self._output_peak = max(self._output_peak, output_peak)
        return result

    def take_peaks(self):
        """Return pre-/post-gain interval peaks and reset the interval."""
        result = self._input_peak, self._output_peak
        self._input_peak = self._output_peak = 0
        return result
