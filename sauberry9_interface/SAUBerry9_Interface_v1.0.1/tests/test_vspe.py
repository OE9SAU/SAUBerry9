import os
from pathlib import Path
import tempfile
import threading
import unittest
from types import SimpleNamespace
from unittest.mock import Mock, patch

import vspe


def virtual():
    return SimpleNamespace(description="Eterlogic Virtual Serial Port",
                           manufacturer="Eterlogic", hwid="")


class VspeTests(unittest.TestCase):
    def setUp(self):
        self.pair = vspe.PortPair()
        self.stop = threading.Event()
        self.messages = []
        self.locate = Mock(return_value=r"C:\Program Files\Eterlogic\VSPEmulator.exe")
        self.launch = Mock(return_value=Mock(poll=Mock(return_value=None)))
        self.options = dict(stop_event=self.stop, message=self.messages.append,
                            locate=self.locate, launch=self.launch)

    def test_pair_validation(self):
        for a,b in (("COM70", "COM70"), ("COM0", "COM71"),
                    ("COM70;", "COM71"), ("COM257", "COM71")):
            with self.assertRaises(ValueError):
                vspe.PortPair(a,b)

    def test_reuse_never_launches(self):
        vspe.ensure_pair(self.pair, ports=lambda: {"COM70":virtual(),"COM71":virtual()}, **self.options)
        self.locate.assert_not_called()
        self.launch.assert_not_called()

    def test_collision_never_launches(self):
        with self.assertRaisesRegex(vspe.PortError, "belegt"):
            vspe.ensure_pair(self.pair, ports=lambda: {"COM70":SimpleNamespace(description="USB serial")}, **self.options)
        self.launch.assert_not_called()

    def test_partial_never_launches(self):
        with self.assertRaisesRegex(vspe.PortError, "Nur ein"):
            vspe.ensure_pair(self.pair, ports=lambda: {"COM71":virtual()}, **self.options)
        self.launch.assert_not_called()

    def test_creation_exact_pair_no_global_changes(self):
        read = Mock(side_effect=[{}, {}, {"COM70":virtual(),"COM71":virtual()}])
        vspe.ensure_pair(self.pair, ports=read, **self.options)
        argv = self.launch.call_args.args[0]
        self.assertEqual(argv,[self.locate.return_value,"-create_device=Pair;70;71;0",
                               "-hide_splash","-minimize"])
        self.assertNotIn("shell", self.launch.call_args.kwargs)

    def test_race_existing_pair_reused(self):
        read = Mock(side_effect=[{}, {"COM70":virtual(),"COM71":virtual()}])
        vspe.ensure_pair(self.pair, ports=read, **self.options)
        self.launch.assert_not_called()

    def test_retry_not_automatic(self):
        with self.assertRaisesRegex(vspe.PortError, "COM-Paar fehlt"):
            vspe.ensure_pair(self.pair, automatic=False, ports=lambda: {}, **self.options)
        self.launch.assert_not_called()

    def test_cancellation(self):
        self.stop.set()
        with self.assertRaises(vspe.Cancelled):
            vspe.ensure_pair(self.pair, ports=lambda: {}, **self.options)
        self.launch.assert_not_called()

    def test_error_and_timeout(self):
        self.launch.return_value.poll.return_value = 3
        self.launch.return_value.returncode = 3
        with self.assertRaisesRegex(vspe.PortError, "Fehler"):
            vspe.ensure_pair(self.pair, ports=lambda: {}, **self.options)
        with self.assertRaisesRegex(vspe.PortError, "nicht verfügbar"):
            vspe.ensure_pair(self.pair, ports=lambda: {}, timeout=0, **self.options)

    def test_exe_location(self):
        with tempfile.TemporaryDirectory() as folder:
            p = Path(folder)/"Eterlogic"/"VSPE"/"VSPEmulator.exe"
            p.parent.mkdir(parents=True)
            p.touch()
            with patch("vspe.shutil.which", return_value=None):
                self.assertEqual(vspe.find_executable(env={"ProgramFiles":folder}), str(p))
            self.assertEqual(vspe.find_executable(str(p)), str(p))
            with self.assertRaises(vspe.PortError):
                vspe.find_executable(str(p.with_name("wrong.exe")))
