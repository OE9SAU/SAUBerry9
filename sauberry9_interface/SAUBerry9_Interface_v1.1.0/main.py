#!/usr/bin/env python3
"""SAUBerry9 VBAN Client v0.4.2 - OE9SAU. Windows console prototype."""
import argparse
import ipaddress
import os
import select
import socket
import sys
import time

from vban import AudioFIFO, Receiver, Transmitter, dbfs, stream_bytes
from win_audio import API, WaveDevice, WinAudioError
from audio_gain import AudioGain
from rx_monitor import Tap

VERSION = "0.4.2"
DEFAULT_PEER = "192.168.1.226"

def ipv4(s):
    try:
        addr = ipaddress.IPv4Address(s)
    except ipaddress.AddressValueError as exc:
        raise argparse.ArgumentTypeError("IPv4 address required") from exc
    if addr.is_unspecified or addr.is_multicast or int(addr) == 0xFFFFFFFF:
        raise argparse.ArgumentTypeError("unicast peer address required")
    return str(addr)

def port(s):
    n = int(s)
    if not 1 <= n <= 65535:
        raise argparse.ArgumentTypeError("UDP port must be 1..65535")
    return n

def device_id(s):
    n = int(s)
    if n < 0:
        raise argparse.ArgumentTypeError("device ID must be nonnegative")
    return n

def get_parser():
    p = argparse.ArgumentParser(
        description="SAUBerry9 VBAN Client v0.4.2 | OE9SAU | 48 kHz PCM16 stereo")
    p.add_argument("--version", action="version", version="SAUBerry9 VBAN Client v" + VERSION)
    p.add_argument("--list-devices", action="store_true", help="list Windows playback and recording endpoints")
    p.add_argument("--peer", type=ipv4, default=DEFAULT_PEER, help="IPv4 of SAUBerry9 (default: %(default)s)")
    p.add_argument("--port", type=port, default=6980, help="remote UDP port (default: %(default)s)")
    p.add_argument("--listen-port", type=port, default=6980, help="local UDP port (default: %(default)s)")
    p.add_argument("--rx-stream", default="SAUBerry_RX")
    p.add_argument("--tx-stream", default="SAUBerry_TX")
    p.add_argument("--rx-device", type=device_id, help="Windows playback ID, e.g. CABLE-A Input")
    p.add_argument("--tx-device", type=device_id, help="Windows recording ID, e.g. CABLE-B Output; enables TX AUDIO")
    p.add_argument("--monitor", action="store_true", help="receive and measure without playback")
    p.add_argument("--buffer-ms", type=int, default=60, choices=range(20, 151, 10),
                   metavar="20..150", help="RX prebuffer in 10 ms steps (default: %(default)s)")
    p.add_argument("--playback-ms", type=int, default=160, choices=range(40, 241, 20),
                   metavar="40..240", help="WinMM queue in 20 ms blocks (default: %(default)s)")
    p.add_argument("--rx-gain-db", type=int, default=0, choices=range(-40, 1),
                   metavar="-40..0", help="RX playback attenuation in dB")
    p.add_argument("--tx-gain-db", type=int, default=0, choices=range(-40, 1),
                   metavar="-40..0", help="TX stream attenuation in dB")
    p.add_argument("--duration", type=float, default=0, help="stop after N seconds; 0 = until Ctrl+C")
    return p

def print_devices(api):
    for capture, heading in ((False, "RX playback devices (to speakers or CABLE Input)"),
                             (True, "TX recording devices (from microphone or CABLE Output)")):
        print("\n" + heading)
        devices = api.devices(capture)
        for i, name in devices.items():
            print(f"  {i:2d}  {name}")
        if not devices:
            print("  (none)")

def prompt_options(p):
    print("SAUBerry9 VBAN Client v" + VERSION + " | OE9SAU")
    api = API()
    print_devices(api)
    print("\nOnly explicitly selected devices are opened. TX audio is OFF by default.")
    peer = input(f"SAUBerry9 IPv4 [{DEFAULT_PEER}]: ").strip() or DEFAULT_PEER
    rx = input("RX playback ID (blank = network monitor only): ").strip()
    tx = input("TX recording ID (blank = TX audio OFF): ").strip()
    args = ["--peer", peer]
    args.extend(["--rx-device", rx] if rx else ["--monitor"])
    if tx:
        print("TX audio will be sent continuously, but this client never keys PTT.")
        if input("Enable TX audio? [y/N]: ").strip().lower() == "y":
            args.extend(["--tx-device", tx])
    return p.parse_args(args)

def open_socket(listen):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        if os.name == "nt" and hasattr(socket, "SO_EXCLUSIVEADDRUSE"):
            s.setsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE, 1)
        s.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 262144)
        s.bind(("0.0.0.0", listen))
        if os.name == "nt" and hasattr(socket, "SIO_UDP_CONNRESET"):
            s.ioctl(socket.SIO_UDP_CONNRESET, False)
        s.setblocking(False)
    except BaseException:
        s.close()
        raise
    return s

def discard_startup_packets(sock):
    # The socket is bound before WinMM opens. Discard old, queued datagrams
    # rather than beginning live playback with a stale network burst.
    discarded = 0
    for _ in range(512):
        try:
            sock.recvfrom(65535)
        except (BlockingIOError, InterruptedError, ConnectionResetError):
            break
        discarded += 1
    return discarded


def session_snapshot(receiver, tx, fifo, render, rate, done_rate, rx_output_peak=None, tx_input_peak=None):
    """Plain immutable-by-convention values for a GUI running in another thread."""
    rs = receiver.stats
    return {
        "rx_ok": receiver.last is not None, "rx_packets": rs.packets,
        "rx_rate": rate, "rx_peak": rs.peak, "rx_output_peak": rx_output_peak, "lost": rs.lost,
        "late": rs.late, "reject": rs.rejected, "foreign": rs.foreign,
        "reset": rs.resets, "buffer_ms": fifo.ms if fifo is not None else None,
        "under": fifo.underruns if fifo is not None else None,
        "dropframes": fifo.overrun_frames if fifo is not None else None,
        "outq_ms": render.queued_ms if render is not None else None,
        "done_rate": done_rate,
        "tx_enabled": tx is not None, "tx_packets": tx.packets if tx else 0,
        "tx_peak": tx.peak if tx else 0, "tx_input_peak": tx_input_peak, "tx_errors": tx.errors if tx else 0,
    }


def run(args, *, stop_event=None, on_status=None, on_message=None, on_ready=None,
        rx_gain=None, tx_gain=None):
    # The audio and UDP loop is also the v0.2 console path. The GUI only
    # supplies a cancellation flag and receives copies of the counters.
    def emit(message, **_):
        if on_message is None:
            print(message, flush=True)
        else:
            on_message(message)

    stream_bytes(args.rx_stream)
    stream_bytes(args.tx_stream)
    if args.duration < 0 or not float("-inf") < args.duration < float("inf"):
        raise ValueError("duration must be finite and nonnegative")
    if args.rx_stream == args.tx_stream:
        raise ValueError("RX/TX streams must have different names")
    block_ms = 20
    queue_blocks = args.playback_ms // block_ms
    # Initial priming requires BOTH the full driver queue and RX reserve.
    fifo = AudioFIFO(args.buffer_ms, max(200, args.buffer_ms + args.playback_ms + 100)) if args.rx_device is not None else None
    listen = getattr(args, "rx_listen", None)
    if listen and listen.index == args.rx_device:
        raise ValueError("Für den Monitor einen separaten Ausgang auswählen.")
    receiver = Receiver(args.peer, args.rx_stream, Tap(fifo, listen) if listen else fifo)
    tx = Transmitter(args.tx_stream) if args.tx_device is not None else None
    if rx_gain is None:
        rx_gain = AudioGain(getattr(args, "rx_gain_db", 0))
    if tx_gain is None:
        tx_gain = AudioGain(getattr(args, "tx_gain_db", 0))
    render = capture = api = sock = None
    timer = False
    last_status = 0.0
    before_rx = 0
    before_played = 0
    try:
        # Bind before opening audio, detect existing VBAN clients first.
        try:
            sock = open_socket(args.listen_port)
        except OSError as exc:
            raise RuntimeError(f"Cannot bind UDP {args.listen_port}: {exc}. "
                               "Close Voicemeeter/other VBAN receivers first.") from exc
        if args.rx_device is not None or tx is not None:
            api = API()
            if api.timeBeginPeriod(1) == 0:
                timer = True
        emit(f"SAUBerry9 VBAN Client v{VERSION} | OE9SAU", flush=True)
        emit(f"Peer {args.peer}:{args.port} | Listen UDP {args.listen_port} | 48000 Hz / S16LE / stereo")
        # Recheck the selected endpoint immediately before opening it.
        for capture_flag, index, name in (
            (False, args.rx_device, getattr(args, "expected_rx_name", None)),
            (True, args.tx_device, getattr(args, "expected_tx_name", None)),
        ):
            if index is not None and name is not None and api.devices(capture_flag).get(index) != name:
                raise WinAudioError("Audiogerät wurde geändert. Bitte Geräte aktualisieren.")
        if args.rx_device is not None:
            render = WaveDevice(api, args.rx_device, capture=False,
                                frames=960, count=queue_blocks + 4)
            emit(f"RX {args.rx_stream} -> [{args.rx_device}] {api.devices(False)[args.rx_device]}")
            emit(f"RX playback gain: {rx_gain.db:+.0f} dB")
        else:
            emit(f"RX {args.rx_stream} -> monitor (no playback)")
        if tx is not None:
            capture = WaveDevice(api, args.tx_device, capture=True, count=10)
            emit(f"TX {args.tx_stream} <- [{args.tx_device}] {api.devices(True)[args.tx_device]}")
            emit("TX AUDIO ON | no CAT/PTT control; do not route RX back into TX.")
            emit(f"TX stream gain: {tx_gain.db:+.0f} dB")
        else:
            emit("TX AUDIO OFF")
        if fifo:
            emit(f"RX reserve {args.buffer_ms} ms + Windows playback queue "
                  f"{args.playback_ms} ms ({queue_blocks} x {block_ms} ms)")
            discarded = discard_startup_packets(sock)
            if discarded:
                emit(f"Startup: discarded {discarded} buffered UDP packets")
        if listen:
            listen.start(emit)
        emit("READY | Ctrl+C to stop", flush=True)
        if on_ready is not None:
            on_ready()
        start = time.monotonic()
        last_status = last_log = start
        interval = .1 if getattr(args,"fast_meters",False) else 1
        while stop_event is None or not stop_event.is_set():
            now = time.monotonic()
            if args.duration and now - start >= args.duration:
                break
            # Bound each network burst so audio capture/render cannot starve.
            for _ in range(256):
                try:
                    data, addr = sock.recvfrom(65535)
                except (BlockingIOError, InterruptedError):
                    break
                except ConnectionResetError:
                    # Windows UDP ICMP "port unreachable" is not a session failure.
                    break
                receiver.accept(data, addr, time.monotonic())
            now = time.monotonic()
            receiver.expire(now)
            if render is not None:
                render.render(fifo, queue_blocks=queue_blocks, pcm_transform=rx_gain.process)
            if capture is not None:
                for pcm in capture.capture_blocks():
                    tx.send(tx_gain.process(pcm), sock, (args.peer, args.port))
            if now - last_status >= interval:
                rs = receiver.stats
                status = "RX OK" if receiver.last is not None else "RX WAIT"
                rate = (rs.packets - before_rx) / (now - last_status)
                msg = (f"{status} pkts={rs.packets} ({rate:.0f}/s) "
                       f"peak={dbfs(rs.peak)} dBFS lost={rs.lost} late={rs.late} "
                       f"reject={rs.rejected} foreign={rs.foreign} reset={rs.resets}")
                done_rate = None
                _, rx_output_peak = rx_gain.take_peaks()
                tx_input_peak, _ = tx_gain.take_peaks()
                if fifo is not None:
                    done_rate = (render.completed_frames - before_played) / (now - last_status)
                    msg += (f" buf={fifo.ms:.0f}ms under={fifo.underruns} dropframes={fifo.overrun_frames}"
                            f" outq={render.queued_ms:.0f}ms done={done_rate:.0f}fr/s")
                    before_played = render.completed_frames
                    msg += f" outpeak={dbfs(rx_output_peak)} dBFS gain={rx_gain.db:+.0f}dB"
                if tx is not None:
                    msg += (f" | TX pkts={tx.packets} peak={dbfs(tx.peak)} dBFS err={tx.errors}"
                            f" inpeak={dbfs(tx_input_peak)} dBFS gain={tx_gain.db:+.0f}dB")
                else:
                    msg += " | TX OFF"
                if rs.last_error and rs.rejected:
                    msg += f" | last reject: {rs.last_error}"
                if now-last_log >= 1:
                    emit(msg, flush=True)
                    last_log = now
                if on_status is not None:
                    on_status(session_snapshot(receiver, tx, fifo, render, rate, done_rate,
                                               rx_output_peak if render else None,
                                               tx_input_peak if tx else None))
                if tx is not None:
                    tx.peak = 0
                rs.peak = 0
                last_status = now
                before_rx = rs.packets
            # Wake quickly for packet arrival, also continue servicing WinMM.
            select.select([sock], [], [], 0.005)
    except KeyboardInterrupt:
        emit("\nStopping...", flush=True)
    finally:
        if listen:
            listen.close()
        if capture is not None:
            capture.close()
        if render is not None:
            render.close()
        if timer:
            api.timeEndPeriod(1)
        if sock is not None:
            sock.close()
        emit(f"Total RX: {receiver.stats.packets} packets, lost={receiver.stats.lost}, "
              f"late={receiver.stats.late}, reject={receiver.stats.rejected} | "
              + (f"TX: {tx.packets} packets, err={tx.errors}" if tx is not None else "TX OFF"),
              flush=True)
    return 0

def main(argv=None):
    p = get_parser()
    argv = sys.argv[1:] if argv is None else argv
    try:
        args = p.parse_args(argv) if argv else prompt_options(p)
        if args.list_devices:
            print_devices(API())
            return 0
        if args.monitor and args.rx_device is not None:
            p.error("--monitor and --rx-device are mutually exclusive")
        if args.rx_device is None and args.tx_device is None and not args.monitor:
            p.error("use --list-devices, --monitor, --rx-device ID or --tx-device ID")
        return run(args)
    except (OSError, ValueError, WinAudioError, RuntimeError) as exc:
        print("ERROR:", exc, file=sys.stderr, flush=True)
        return 1
    except (EOFError, KeyboardInterrupt):
        return 0

if __name__ == "__main__":
    sys.exit(main())
