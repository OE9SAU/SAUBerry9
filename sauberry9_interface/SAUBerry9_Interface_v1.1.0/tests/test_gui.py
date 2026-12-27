"""Offscreen PySide6 tests. No real Windows audio device or RF is operated."""
import os
import tempfile
import time
import unittest
from pathlib import Path

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
try:
    from PySide6.QtCore import QSettings
    from PySide6.QtWidgets import QApplication
except ImportError:
    gui = None
else:
    import gui


class FakeDevices:
    def devices(self, capture):
        if capture:
            return {7: "Line 1 (Virtual Audio Cable)", 8: "Line 2 (Virtual Audio Cable)"}
        return {0: "Realtek", 6: "Line 1 (Virtual Audio Cable)", 10: "Line 2 (Virtual Audio Cable)"}


@unittest.skipIf(gui is None, "PySide6 not installed")
class GuiTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.app = QApplication.instance() or QApplication([])
        cls.app.setQuitOnLastWindowClosed(False)
        cls.app.setStyle("Fusion")
        cls.app.setStyleSheet(gui.theme_style(False))

    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.settings = QSettings(str(Path(self.temp.name) / "settings.ini"), QSettings.IniFormat)
        self.called_args = []
        self.window = gui.MainWindow(self.settings, FakeDevices, self.fake_runner)
        self.window.show()
        self.app.processEvents()

    def fake_runner(self, args, *, stop_event, on_status, on_message, on_ready, rx_gain, tx_gain):
        self.called_args.append(args)
        self.active_gains = rx_gain, tx_gain
        on_message("test ready")
        on_ready()
        on_status(dict(rx_ok=True, rx_packets=100, rx_rate=188, rx_peak=16384,
                       rx_output_peak=8192, lost=1, late=0, reject=0, foreign=0, reset=0,
                       buffer_ms=80, under=0, dropframes=0, outq_ms=160,
                       done_rate=48000, tx_enabled=args.tx_device is not None,
                       tx_packets=200, tx_peak=8192, tx_input_peak=16384, tx_errors=0))
        stop_event.wait(5)
        on_message("test stopped")

    def wait(self, pred, timeout=3):
        deadline = time.monotonic() + timeout
        while not pred() and time.monotonic() < deadline:
            self.app.processEvents()
            time.sleep(.01)
        self.app.processEvents()
        self.assertTrue(pred())

    def tearDown(self):
        if self.window.keyer_thread is not None:
            self.window.stop_keyer()
            self.wait(lambda: self.window.keyer_thread is None)
        if self.window.thread is not None:
            self.window.stop_session()
            self.wait(lambda: self.window.thread is None)
        self.window.close()
        self.app.processEvents()
        self.settings.sync()
        self.temp.cleanup()

    def test_monitor_live_controls(self):
        w = self.window
        self.assertFalse(w.listen_enable.isChecked())
        w.listen_enable.setChecked(True)
        for index in (6, 10):
            w.listen_combo.setCurrentIndex(w.listen_combo.findData(index))
            with self.assertRaises(ValueError):
                w.options()
        w.listen_combo.setCurrentIndex(w.listen_combo.findData(0))
        w.start_button.click()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        monitor = self.called_args[0].rx_listen
        self.assertEqual(monitor.name, "Realtek")
        w.listen_slider.setValue(-25)
        w.listen_mute.click()
        self.assertTrue(monitor.muted)
        self.assertEqual(monitor.gain.db,-25)
        self.assertEqual([g.db for g in self.active_gains], [-6,0])
        w.stop_button.click()
        self.wait(lambda: w.thread is None)
        self.assertEqual(self.settings.value("listen_name"),"Realtek")
        self.assertEqual(int(self.settings.value("listen_db")),-25)
        self.assertEqual(int(self.settings.value("listen_muted")),1)

    def test_application_icon(self):
        self.assertFalse(gui.application_icon().isNull())
        self.assertFalse(self.window.windowIcon().isNull())

    def test_rx_default_and_tx_explicit_start_stop(self):
        w = self.window
        self.assertEqual(w.rx_combo.currentData(), 6)
        self.assertEqual(w.tx_combo.currentData(), 8)
        self.assertTrue(w.tx_enable.isChecked())
        self.assertIsNone(w.thread)
        # RX-only remains selectable explicitly.
        w.tx_enable.setChecked(False)
        w.start_button.click()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        self.assertEqual(self.called_args[0].rx_device, 6)
        self.assertIsNone(self.called_args[0].tx_device)
        self.assertFalse(w.config.isEnabled())
        self.assertEqual(w.rx_meter.value.text(), "−12.0 dBFS")
        self.assertIn("−6.0", w.rx_meter.input_level.text())
        w.stop_button.click()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.start_button.isEnabled())
        self.assertFalse(w.tx_enable.isChecked())
        w.tx_enable.setChecked(True)
        w.start_button.click()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        self.assertEqual(self.called_args[-1].tx_device, 8)
        self.assertEqual(w.tx_meter.value.text(), "−12.0 dBFS")
        w.stop_session()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.tx_enable.isChecked())

    def test_tx_selected_by_default_but_not_started(self):
        w = self.window
        self.assertTrue(w.tx_enable.isChecked())
        self.assertTrue(w.tx_combo.isEnabled())
        self.assertEqual(w.tx_combo.currentData(),8)
        self.assertIsNone(w.thread)
        self.assertEqual(len(self.called_args),0)
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        self.assertEqual(self.called_args[-1].tx_device,8)
        w.stop_session()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.tx_enable.isChecked())

    def test_live_rx_tx_independent_settings(self):
        w = self.window
        self.assertEqual(w.rx_meter.gain_slider.value(), -6)
        self.assertEqual(w.tx_meter.gain_slider.value(), 0)
        w.tx_enable.setChecked(True)
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        w.rx_meter.gain_slider.setValue(-17)
        w.tx_meter.gain_slider.setValue(-4)
        self.assertEqual(self.active_gains[0].db, -17)
        self.assertEqual(self.active_gains[1].db, -4)
        self.assertTrue(w.rx_meter.gain_slider.isEnabled())
        self.assertTrue(w.tx_meter.gain_slider.isEnabled())
        w.stop_session()
        self.wait(lambda: w.thread is None)
        self.assertEqual(int(self.settings.value("rx_gain_db")), -17)
        self.assertEqual(int(self.settings.value("tx_gain_db")), -4)
        self.assertTrue(w.tx_enable.isChecked())

    def test_saved_settings_names_not_indices(self):
        w = self.window
        w.peer.setText("192.168.1.99")
        w.rx_combo.setCurrentIndex(w.rx_combo.findData(0))
        w.tx_enable.setChecked(True)
        w.save_settings()

        class Changed:
            def devices(self, capture):
                return {42: "Line 2 (Virtual Audio Cable)"} if capture else {11: "Realtek"}
        other = gui.MainWindow(self.settings, Changed, self.fake_runner)
        try:
            self.assertEqual(other.peer.text(), "192.168.1.99")
            self.assertEqual(other.rx_combo.currentData(), 11)
            self.assertEqual(other.tx_combo.currentData(), 42)
            self.assertTrue(other.tx_enable.isChecked())
            self.assertIsNone(other.thread)
        finally:
            other.close()

    def test_reject_same_cable_and_bad_ip(self):
        w = self.window
        w.tx_enable.setChecked(True)
        w.tx_combo.setCurrentIndex(w.tx_combo.findData(7))
        w.start_session()
        self.assertIsNone(w.thread)
        self.assertIn("dasselbe", w.error_line.text())
        w.tx_enable.setChecked(False)
        w.peer.setText("invalid")
        w.start_session()
        self.assertIsNone(w.thread)
        self.assertTrue(w.error_line.text())

    def test_worker_failure_releases_controls(self):
        def bad_runner(*args, **kwargs):
            raise OSError("UDP 6980 already in use")
        w = self.window
        w.runner = bad_runner
        w.start_session()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.start_button.isEnabled())
        self.assertIn("already in use", w.error_line.text())
        self.assertEqual(w.connection.text(), "Fehler")

    def test_close_stops_thread_before_close(self):
        w = self.window
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        w.close()
        self.wait(lambda: w.thread is None and not w.isVisible())

    def test_refresh_and_ambiguous_device(self):
        self.window.refresh.click()
        self.assertEqual(self.window.rx_combo.currentData(), 6)
        self.assertIsNone(gui.matching_device({1: "A", 2: "A"}, "A"))
        self.assertIsNone(gui.matching_device({1: "B"}, "A"))
        self.assertEqual(gui.matching_device({3: "A"}, "A"), 3)

    def fake_keyer(self, args, *, stop_event, message, status, ready):
        self.keyer_args = args
        ready()
        status((True, False, False, False, 20))
        stop_event.wait(5)

    def test_keyer_interlock(self):
        w = self.window
        w.keyer_runner = self.fake_keyer
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        w.start_keyer()
        self.assertIsNone(w.keyer_thread)
        self.assertIn("Zuerst Audio trennen", w.keyer_state.text())
        w.stop_session()
        self.wait(lambda: w.thread is None)
        w.start_keyer()
        self.wait(lambda: "MRP40 bereit" in w.keyer_state.text())
        self.assertFalse(w.tx_enable.isChecked())
        self.assertFalse(w.tx_enable.isEnabled())
        self.assertFalse(self.keyer_args.live)
        self.assertEqual(self.keyer_args.pair.host, "COM70")
        self.assertEqual(self.keyer_args.hang_ms, 1000)
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        self.assertIsNone(self.called_args[-1].tx_device)
        w.stop_keyer()
        self.wait(lambda: w.keyer_thread is None)
        w.stop_session()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.tx_enable.isEnabled())

    def test_close_releases_both_workers(self):
        w = self.window
        w.keyer_runner = self.fake_keyer
        w.start_keyer()
        self.wait(lambda: "MRP40 bereit" in w.keyer_state.text())
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        w.close()
        self.wait(lambda: w.thread is None and w.keyer_thread is None and not w.isVisible())

    def test_keyer_settings_saved_but_not_armed(self):
        w = self.window
        w.mrp_com.setValue(80)
        w.bridge_com.setValue(81)
        w.hang_ms.setValue(700)
        w.auto_com.setChecked(False)
        w.live_keyer.setChecked(True)
        w.save_settings()
        other = gui.MainWindow(self.settings, FakeDevices, self.fake_runner)
        try:
            self.assertEqual(other.mrp_com.value(),80)
            self.assertEqual(other.bridge_com.value(),81)
            self.assertEqual(other.hang_ms.value(),700)
            self.assertFalse(other.auto_com.isChecked())
            self.assertFalse(other.live_keyer.isChecked())
        finally:
            other.close()

    def test_compact_controls(self):
        w = self.window
        height = w.height()
        w.compact_button.click()
        self.app.processEvents()
        self.assertLess(w.height(), height)
        self.assertTrue(w.listen_mute.isVisible())
        self.assertTrue(w.keyer_stop.isVisible())
        self.assertFalse(w.rx_combo.isVisible())
        w.save_settings()
        self.assertEqual(int(w.settings.value("compact")), 1)
        w.compact_button.click()
        self.assertTrue(w.rx_combo.isVisible())

    def test_fold_and_theme(self):
        w = self.window
        dark = w.dark
        w.theme_button.click()
        self.assertNotEqual(w.dark, dark)
        w.fold.click()
        self.assertFalse(w.keyer_config.isVisible())
        self.assertTrue(w.live_keyer.isVisible())
        self.assertTrue(w.keyer_stop.isVisible())
        w.fold.click()
        self.assertTrue(w.keyer_config.isVisible())

    def test_meter_warning(self):
        for meter in self.window.meters:
            meter.set_peak(32767)
            self.assertEqual(meter.bar_color, "#c43a40")
            meter.set_peak(1000)
            self.assertEqual(meter.bar_color, meter.accent)

    def test_landscape_layout(self):
        w = self.window
        self.app.processEvents()
        self.assertGreater(w.width(), w.height())
        self.assertLess(w.audio_panel.geometry().bottom(), w.keyer_panel.geometry().top())
        self.assertEqual(len(w.cards),3)
        self.assertLess(w.cards[0].x(), w.cards[1].x())
        self.assertLess(w.cards[1].x(), w.cards[2].x())
        self.assertTrue(w.rx_meter.isVisible())
        self.assertTrue(w.keyer_start.isVisible())
        self.assertTrue(w.log_button.isVisible())

    def test_shared_ip_locked_by_audio(self):
        w = self.window
        self.assertTrue(w.peer.isEnabled())
        self.assertIsNot(w.peer.parentWidget(), w.config)
        w.start_session()
        self.wait(lambda: w.connection.text() == "RX verbunden")
        self.assertFalse(w.peer.isEnabled())
        w.stop_session()
        self.wait(lambda: w.thread is None)
        self.assertTrue(w.peer.isEnabled())
