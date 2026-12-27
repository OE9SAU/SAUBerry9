import struct
import unittest
from unittest.mock import patch

from rx_monitor import RxMonitor, Tap
from vban import AudioFIFO


class MonitorTests(unittest.TestCase):
    def setUp(self):
        self.monitor = RxMonitor(0, "Speakers", -6)
        self.pcm = struct.pack("<hh", 16384, -16384)*240

    def test_isolated_gain_and_mute(self):
        primary = AudioFIFO()
        tap = Tap(primary, self.monitor)
        tap.append(self.pcm)
        block = self.monitor.blocks.get_nowait()
        self.assertEqual(self.monitor.process(block), struct.pack("<hh",8211,-8211)*240)
        self.assertEqual(self.monitor.take_peak(),8211)
        self.monitor.muted = True
        self.assertEqual(self.monitor.process(block),bytes(len(block)))
        self.assertEqual(self.monitor.take_peak(),0)
        self.assertEqual(primary.data,self.pcm)
        self.monitor.muted = False
        self.monitor.gain.set_db(0)
        self.assertEqual(self.monitor.process(block), self.pcm)

    def test_stalled_device_does_not_block_primary(self):
        primary = AudioFIFO(40,400)
        tap = Tap(primary,self.monitor)
        for _ in range(60):
            tap.append(self.pcm)
        self.assertEqual(primary.data,self.pcm*60)
        self.assertLessEqual(self.monitor.blocks.qsize(),48)
        tap.clear()
        self.assertFalse(primary.data)

    def test_missing_device_stops_only_monitor(self):
        with patch("rx_monitor.API") as factory:
            factory.return_value.devices.return_value = {0:"Another device"}
            self.monitor.run(lambda msg: None)
        self.assertTrue(self.monitor.error)
        primary = AudioFIFO()
        Tap(primary,self.monitor).append(self.pcm)
        self.assertEqual(primary.data,self.pcm)
