"""Cancellable WinKeyer session for the combined GUI; the proven bridge is unchanged."""
from dataclasses import dataclass
import logging
import time

import vspe
from winkeyer import Bridge, CAT, DryCAT, LOG


@dataclass(frozen=True)
class Options:
    host: str = "192.168.1.226"
    cat_port: int = 19090
    pair: vspe.PortPair = vspe.PortPair()
    automatic: bool = True
    vspe_exe: str = ""
    live: bool = False
    wpm: int = 20
    lead_ms: int = 200
    hang_ms: int = 1000


class CallbackHandler(logging.Handler):
    def __init__(self, callback):
        super().__init__()
        self.callback = callback

    def emit(self, record):
        self.callback(record.getMessage())


def open_serial(name):
    import serial
    return serial.Serial(name, 1200, bytesize=8, parity="N", stopbits=2,
                         timeout=.02, write_timeout=.4, rtscts=False,
                         dsrdtr=False, xonxoff=False)


def run(options, *, stop_event, message, status, ready,
        prepare=vspe.ensure_pair, serial_open=open_serial, cat_open=CAT,
        dry_cat=DryCAT):
    """Only explicit live session permits CAT; this function never starts RF by itself."""
    if not 150 <= options.lead_ms <= 1000 or not 0 <= options.hang_ms <= 1000:
        raise ValueError("Ungültige CW-Zeiten.")
    handler = CallbackHandler(message)
    previous_level = LOG.level
    LOG.setLevel(logging.INFO)
    LOG.addHandler(handler)
    cat = None
    bridge = None
    try:
        try:
            prepare(options.pair, automatic=options.automatic,
                    executable=options.vspe_exe, stop_event=stop_event, message=message)
        except vspe.Cancelled:
            return
        if stop_event.is_set():
            return
        with serial_open(options.pair.bridge) as ser:
            if stop_event.is_set():
                return
            cat = cat_open(options.host, options.cat_port, False) if options.live else dry_cat()
            if options.live:
                message(f"CAT {options.host}:{options.cat_port}: {cat.state(time.monotonic())}")
            if stop_event.is_set():
                return

            def reply(data):
                count = ser.write(data)
                if count != len(data):
                    raise OSError("Unvollständige WinKeyer-Antwort am COM-Port.")

            bridge = Bridge(cat, reply, options.wpm, options.lead_ms, options.hang_ms)
            message(f"WinKeyer bereit: MRP40 {options.pair.host}; Bridge {options.pair.bridge}; "
                    + ("CAT/HF freigegeben" if options.live else "Simulation ohne HF"))
            ready()
            last = None
            try:
                while not stop_event.is_set():
                    data = ser.read(min(max(ser.in_waiting, 1), 512))
                    if stop_event.is_set():
                        break
                    now = time.monotonic()
                    if data:
                        bridge.feed(data, now)
                    if stop_event.is_set():
                        break
                    bridge.tick(now)
                    snapshot = (bridge.open, bridge.active, bridge.seen_tx,
                                bridge.fault, bridge.wpm)
                    if snapshot != last:
                        status(snapshot)
                        last = snapshot
            finally:
                # The stock bridge releases its own active CAT TX and clears the queue.
                bridge.abort(time.monotonic(), "Interface stop")
    finally:
        try:
            if cat is not None:
                cat.close()
        finally:
            LOG.removeHandler(handler)
            LOG.setLevel(previous_level)
