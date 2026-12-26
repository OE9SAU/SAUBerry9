#!/usr/bin/env python3
"""Persistent local PipeWire VBAN client, based on the working pw-cli test.
No PipeWire daemon restart, no automatic changes to the existing radio.
"""
import ipaddress
import json
import os
import pty
import select
import signal
import subprocess
import sys
import time

RX = "sauberry_vban_rx"
TX = "sauberry_vban_tx"
stopping = False

def say(s):
    print("SAUBerry9 VBAN:", s, flush=True)

def stop(_signum, _frame):
    global stopping
    stopping = True

def call(*args):
    return subprocess.check_output(args, text=True, stderr=subprocess.DEVNULL,
                                   timeout=5).strip()

def devices(kind):
    return {line.split()[1] for line in call("pactl", "list", "short", kind).splitlines()
            if len(line.split()) >= 2}

def route(peer):
    info = json.loads(call("ip", "-j", "route", "get", peer))[0]
    return (info["dev"], info.get("prefsrc") or info["src"])

def restore_defaults(old_sink, old_source):
    for kind, old, ours in [("sink", old_sink, {RX}), ("source", old_source, {TX, RX + ".monitor"})]:
        try:
            if call("pactl", "get-default-" + kind) in ours and old not in ours:
                if old in devices(kind + "s"):
                    call("pactl", "set-default-" + kind, old)
                    say("restored default " + kind + ": " + old)
        except (OSError, ValueError, subprocess.SubprocessError):
            pass

def commands(peer, local):
    # Keep the successfully tested stereo 48 kHz wire format; RX DATA is
    # mono duplicated to both channels by piHPSDR.
    return [
        f'load-module libpipewire-module-vban-send {{ destination.ip = "{peer}" '
        'destination.port = 6980 sess.name = "SAUBerry_RX" audio.format = "S16LE" '
        'audio.rate = 48000 audio.channels = 2 audio.position = [ FL FR ] '
        'stream.props = { node.name = "sauberry_vban_rx" '
        'node.description = "SAUBerry9 DATA RX (VBAN)" media.class = "Audio/Sink" '
        'priority.session = 0 } }',
        f'load-module libpipewire-module-vban-recv {{ source.ip = "{local}" '
        'source.port = 6980 sess.latency.msec = 100 sess.name = "SAUBerry_TX" '
        'audio.format = "S16LE" audio.rate = 48000 audio.channels = 2 '
        'audio.position = [ FL FR ] stream.props = { '
        'node.name = "sauberry_vban_tx" node.description = "SAUBerry9 DATA TX (VBAN)" '
        'media.class = "Audio/Source" priority.session = 0 } }'
    ]

def main():
    peer = str(ipaddress.IPv4Address(os.environ.get("SAUBERRY9_VBAN_PEER", "192.168.1.235")))
    # Wait independently of the desktop and sound server. A slow WLAN
    # must not make the main PipeWire daemon fail or delay its startup.
    say("waiting for PipeWire and route to " + peer)
    while not stopping:
        try:
            dev, local = route(peer)
            if dev == "lo":
                raise ValueError("remote host must not be loopback")
            old_sink = call("pactl", "get-default-sink")
            old_source = call("pactl", "get-default-source")
            sinks, sources = devices("sinks"), devices("sources")
            break
        except (OSError, KeyError, ValueError, IndexError, subprocess.SubprocessError):
            time.sleep(2)
    if stopping:
        return 0
    if RX in sinks or TX in sources:
        say("VBAN node already exists; stop the old pw-cli test session first")
        return 2

    master, slave = pty.openpty()
    proc = None
    try:
        # A PTY reproduces the tested interactive pw-cli session. Keep it
        # open as the owner of the two modules; no interactive SSH needed.
        proc = subprocess.Popen(["pw-cli"], stdin=slave, stdout=slave,
                                stderr=slave, close_fds=True)
        os.close(slave)
        slave = -1
        pending = b""
        deadline = time.monotonic() + 15
        sent = False
        next_check = time.monotonic() + 12
        while not stopping and proc.poll() is None:
            readable, _, _ = select.select([master], [], [], 0.5)
            if readable:
                try:
                    data = os.read(master, 8192)
                except OSError:
                    break
                if not data:
                    break
                sys.stdout.buffer.write(data)
                sys.stdout.buffer.flush()
                if not sent:
                    pending = (pending + data)[-4096:]
            if not sent:
                if b"remote 0 is named" in pending or (
                    b"Welcome to PipeWire" in pending and b">>" in pending
                ):
                    for cmd in commands(peer, local):
                        os.write(master, (cmd + "\n").encode())
                    sent = True
                    say("modules requested, peer=" + peer + " local=" + local)
                    next_check = time.monotonic() + 8
                elif time.monotonic() > deadline:
                    say("pw-cli did not become ready")
                    return 1
            if sent and time.monotonic() >= next_check:
                try:
                    if route(peer) != (dev, local):
                        say("network route changed; restarting VBAN")
                        return 1
                    if RX not in devices("sinks") or TX not in devices("sources"):
                        say("VBAN node missing; restarting VBAN")
                        return 1
                    restore_defaults(old_sink, old_source)
                except (OSError, ValueError, KeyError, IndexError, subprocess.SubprocessError):
                    say("PipeWire or route unavailable; retrying")
                    return 1
                next_check = time.monotonic() + 10
        return 0 if stopping else 1
    finally:
        if slave >= 0:
            os.close(slave)
        if proc is not None and proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=3)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()
        os.close(master)
        restore_defaults(old_sink, old_source)

if __name__ == "__main__":
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    try:
        sys.exit(main())
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        say(str(exc))
        sys.exit(1)
