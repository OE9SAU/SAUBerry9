#!/usr/bin/env python3
import importlib.util
import pathlib
import tempfile
import subprocess
import os
import time
import signal
import sys
import unittest
from unittest.mock import patch

p = pathlib.Path(__file__).resolve().parents[1] / "vban" / "vban_service.py"
spec = importlib.util.spec_from_file_location("vban_service", p)
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

class Tests(unittest.TestCase):
    def test_commands(self):
        a,b = m.commands("192.168.1.235", "192.168.1.226")
        self.assertIn('destination.ip = "192.168.1.235"',a)
        self.assertIn('sess.name = "SAUBerry_RX"',a)
        self.assertIn('source.ip = "192.168.1.226"',b)
        self.assertIn('sess.name = "SAUBerry_TX"',b)
        for cmd in (a,b):
            self.assertIn('audio.rate = 48000',cmd)
            self.assertIn('priority.session = 0',cmd)
            self.assertEqual(cmd.count('{'),cmd.count('}'))

    def test_restore_only_when_changed_to_ours(self):
        log = []
        def call(*args):
            log.append(args)
            if args[1] == "get-default-sink": return m.RX
            if args[1] == "get-default-source": return "usb_mic"
            return "OK"
        with patch.object(m,"call",side_effect=call), patch.object(m,"devices",return_value={"usb_speaker"}):
            m.restore_defaults("usb_speaker","usb_mic")
        self.assertIn(("pactl","set-default-sink","usb_speaker"),log)
        self.assertFalse(any(x[1]=="set-default-source" for x in log))

    def test_local_pty_session(self):
        # Emulate the tested pw-cli interactive prompt and verify both load
        # commands actually arrive via the persistent pseudo-terminal.
        with tempfile.TemporaryDirectory() as td:
            d=pathlib.Path(td)
            scripts={
                "ip": """#!/bin/sh
echo '[{"dev":"wlan0","prefsrc":"192.168.1.226"}]'
""",
                "pactl": """#!/bin/sh
case "$1" in get-default-sink) echo usb_speaker;; get-default-source) echo usb_mic;;
list) if [ -f "$TEST_ROOT/nodes" ]; then
 case "$3" in sinks) printf '1\\tsa u\\n' | sed 's/sa u/sauberry_vban_rx/';; sources) printf '2\\tsa u\\n' | sed 's/sa u/sauberry_vban_tx/';; esac
 else case "$3" in sinks) printf '1\\tusb_speaker\\n';; sources) printf '2\\tusb_mic\\n';; esac; fi;; esac
""",
                "pw-cli": """#!/usr/bin/env python3
import os,sys,pathlib,time
p=pathlib.Path(os.environ["TEST_ROOT"])
print("Welcome to PipeWire version 1.2.7. Type 'help' for usage.",flush=True)
print(">> remote 0 is named 'pipewire-0'",flush=True)
lines=[sys.stdin.readline(),sys.stdin.readline()]
(p/"commands").write_text("".join(lines))
(p/"nodes").touch()
while True: time.sleep(1)
"""
            }
            for n,s in scripts.items():
                (d/n).write_text(s)
                (d/n).chmod(0o755)
            env=dict(os.environ,PATH=str(d)+":"+os.environ["PATH"],TEST_ROOT=td)
            proc=subprocess.Popen([sys.executable,str(p)],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            try:
                end=time.monotonic()+8
                while not (d/"commands").exists() and time.monotonic()<end:
                    time.sleep(.1)
                self.assertTrue((d/"commands").exists())
                self.assertIn("libpipewire-module-vban-send",(d/"commands").read_text())
                self.assertIn("libpipewire-module-vban-recv",(d/"commands").read_text())
            finally:
                proc.terminate()
                out,_=proc.communicate(timeout=10)
                self.assertEqual(proc.returncode,0,out.decode(errors="replace"))

if __name__=="__main__":
    unittest.main()
