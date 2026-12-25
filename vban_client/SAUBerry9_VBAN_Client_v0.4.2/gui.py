#!/usr/bin/env python3
"""SAUBerry9 VBAN Client v0.4.2 – compact Windows control panel."""
import argparse
import sys
import threading
from datetime import datetime
from pathlib import Path

from PySide6.QtCore import QSettings, Qt, QThread, QTimer, Signal, Slot
from PySide6.QtGui import QIcon
from PySide6.QtWidgets import (
    QApplication, QCheckBox, QComboBox, QDialog, QFormLayout, QFrame, QGridLayout,
    QGroupBox, QHBoxLayout, QLabel, QLineEdit, QMainWindow,
    QPlainTextEdit, QProgressBar, QPushButton, QSlider, QSpinBox,
    QVBoxLayout, QWidget,
)

import main as engine
from vban import dbfs, stream_bytes
from audio_gain import AudioGain
from win_audio import API

APP_NAME = "SAUBerry9 VBAN Client"
DEFAULT_RX = "Line 1 (Virtual Audio Cable)"
DEFAULT_TX = "Line 2 (Virtual Audio Cable)"
MONITOR = -1

STYLE = """
QMainWindow, QWidget#root { background: #edf0f3; color: #202a35; }
QWidget { font-size: 13px; }
QLabel#title { font-size: 22px; font-weight: 700; color: #21354a; }
QLabel#subtitle, QLabel#hint { color: #566575; font-size: 12px; }
QLabel#section { font-size: 15px; font-weight: 700; color: #263c50; }
QGroupBox { background: #ffffff; border: 1px solid #cbd4dd;
            border-radius: 7px; margin-top: 10px; padding: 7px 8px 7px 8px;
            font-weight: 600; }
QGroupBox::title { subcontrol-origin: margin; left: 10px; padding: 0 5px;
                   color: #35516b; }
QLineEdit, QComboBox, QSpinBox { background: #ffffff; border: 1px solid #aebac7;
              border-radius: 4px; padding: 3px 6px; min-height: 18px; }
QLineEdit:focus, QComboBox:focus, QSpinBox:focus { border: 1px solid #2175ac; }
QLineEdit:disabled, QComboBox:disabled, QSpinBox:disabled { background: #f0f2f4; color: #657280; }
QPushButton, QToolButton { background: #f9fafb; border: 1px solid #aebac7;
             border-radius: 4px; padding: 4px 10px; min-height: 18px; }
QPushButton:hover, QToolButton:hover { background: #e5eef5; }
QPushButton#start { background: #226b9b; color: white; border-color: #226b9b; font-weight: 700; }
QPushButton#start:hover { background: #19567f; }
QPushButton#stop { background: #ffffff; color: #a82d32; border-color: #c97b7e; font-weight: 700; }
QPushButton:disabled, QPushButton#start:disabled, QPushButton#stop:disabled { background: #e3e7eb; color: #818d99; border-color: #ced5dc; }
QCheckBox { spacing: 7px; }
QLabel:disabled, QCheckBox:disabled { color: #647485; }
QPlainTextEdit { background: #f7f9fb; border: 1px solid #c4ced7; border-radius: 4px;
                 font-family: Consolas, monospace; font-size: 11px; }
QSlider::groove:horizontal { height: 5px; background: #d5dfe6; border-radius: 2px; }
QSlider::sub-page:horizontal { background: #438bb7; border-radius: 2px; }
QSlider::handle:horizontal { background: #236d9c; border: 1px solid #18557c;
                             width: 15px; margin: -5px 0; border-radius: 7px; }
QSlider::handle:horizontal:disabled { background: #aeb8bf; border-color: #9da9b3; }
QProgressBar { background: #dce5eb; border: 0; border-radius: 3px; min-height: 12px; }
"""

def application_icon():
    """Load the same icon from source or the PyInstaller onefile bundle."""
    return QIcon(str(Path(__file__).resolve().with_name("icon.png")))


def set_windows_app_id():
    """Use a stable Windows taskbar identity, also for direct Python starts."""
    if sys.platform == "win32":
        try:
            import ctypes
            set_id = ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID
            set_id.argtypes = [ctypes.c_wchar_p]
            set_id.restype = ctypes.c_long
            set_id("OE9SAU.SAUBerry9.VBAN")
        except (AttributeError, OSError):
            pass


def matching_device(devices, name):
    """Match only a unique visible WinMM device name; no index guessing."""
    matches = [index for index, value in devices.items() if value == name]
    return matches[0] if len(matches) == 1 else None


class AudioThread(QThread):
    message = Signal(str)
    snapshot = Signal(object)
    ready = Signal()
    failure = Signal(str)

    def __init__(self, args, parent=None, runner=engine.run):
        super().__init__(parent)
        self.args = args
        self.stop_event = threading.Event()
        self.runner = runner
        self.rx_gain = AudioGain(getattr(args, "rx_gain_db", 0))
        self.tx_gain = AudioGain(getattr(args, "tx_gain_db", 0))

    def stop(self):
        self.stop_event.set()

    def run(self):
        try:
            self.runner(
                self.args, stop_event=self.stop_event,
                on_status=self.snapshot.emit, on_message=self.message.emit,
                on_ready=self.ready.emit, rx_gain=self.rx_gain, tx_gain=self.tx_gain,
            )
        except Exception as exc:
            self.failure.emit(str(exc) or type(exc).__name__)


class LevelMeter(QWidget):
    """Peak meter updated once per statistics interval; not a PTT indicator."""
    def __init__(self, direction, parent=None):
        super().__init__(parent)
        self.name = QLabel(direction)
        self.name.setObjectName("section")
        self.input_name = "VBAN" if direction == "RX" else "Quelle"
        self.input_level = QLabel(f"{self.input_name}: –")
        self.input_level.setObjectName("hint")
        self.input_level.setToolTip("Spitzenpegel vor dem lokalen Pegelregler")
        heading = QHBoxLayout()
        heading.setContentsMargins(0, 0, 0, 0)
        heading.setSpacing(8)
        heading.addWidget(self.name)
        heading.addWidget(self.input_level)
        heading.addStretch(1)
        self.state = QLabel("Aus")
        self.state.setAlignment(Qt.AlignRight | Qt.AlignVCenter)
        self.value = QLabel("– dBFS")
        self.value.setAlignment(Qt.AlignRight | Qt.AlignVCenter)
        self.value.setMinimumWidth(84)
        self.value.setStyleSheet("font-weight: 700; font-size: 15px;")
        self.bar = QProgressBar()
        self.bar.setRange(0, 60)
        self.bar.setTextVisible(False)
        self.bar.setAccessibleName(direction + " Spitzenpegel")
        scale = QWidget()
        scale_layout = QHBoxLayout(scale)
        scale_layout.setContentsMargins(0, 0, 0, 0)
        scale_layout.setSpacing(0)
        for i, marker in enumerate(("−60", "−40", "−20", "0")):
            label = QLabel(marker)
            label.setObjectName("hint")
            label.setAlignment(Qt.AlignLeft if i == 0 else Qt.AlignRight if i == 3 else Qt.AlignCenter)
            scale_layout.addWidget(label)
            if i != 3:
                scale_layout.addStretch(1)
        self.detail = QLabel("–")
        self.detail.setObjectName("hint")
        self.detail.setWordWrap(True)
        self.gain_slider = QSlider(Qt.Horizontal)
        self.gain_slider.setRange(-40, 0)
        self.gain_slider.setSingleStep(1)
        self.gain_slider.setPageStep(5)
        self.gain_slider.setTracking(True)
        self.gain_slider.setAccessibleName(direction + " Pegel")
        self.gain_slider.setToolTip("Lokale Audioabschwächung: −40 bis 0 dB, keine Verstärkung")
        self.gain_value = QLabel("0 dB")
        self.gain_value.setMinimumWidth(55)
        self.gain_value.setAlignment(Qt.AlignRight | Qt.AlignVCenter)
        self.gain_value.setStyleSheet("font-weight: 600;")
        gain_row = QHBoxLayout()
        gain_row.setContentsMargins(0, 2, 0, 0)
        gain_row.setSpacing(8)
        gain_row.addWidget(QLabel("Pegel"))
        gain_row.addWidget(self.gain_slider, 1)
        gain_row.addWidget(self.gain_value)
        self.gain_slider.valueChanged.connect(
            lambda value: self.gain_value.setText(f"{value} dB".replace("-", "−")))
        grid = QGridLayout(self)
        grid.setContentsMargins(0, 0, 0, 0)
        grid.setHorizontalSpacing(8)
        grid.setVerticalSpacing(3)
        grid.addLayout(heading, 0, 0)
        grid.addWidget(self.state, 0, 1)
        grid.addWidget(self.bar, 1, 0)
        grid.addWidget(self.value, 1, 1)
        grid.addWidget(scale, 2, 0)
        grid.addWidget(self.detail, 3, 0, 1, 2)
        grid.addLayout(gain_row, 4, 0, 1, 2)
        grid.setColumnStretch(0, 1)
        self.set_peak(0, False)

    def set_state(self, text, color="#627181"):
        self.state.setText(text)
        self.state.setStyleSheet(f"font-weight: 600; color: {color};")

    def set_input_peak(self, peak, enabled=True):
        if not enabled or peak is None:
            self.input_level.setText(f"{self.input_name}: –")
            self.input_level.setStyleSheet("color: #566575;")
        else:
            text = dbfs(peak).replace("-", "−")
            self.input_level.setText(f"{self.input_name}: {text} dBFS")
            self.input_level.setStyleSheet("color: #b34a25;" if peak >= 29205 else "color: #566575;")

    def set_peak(self, peak, enabled=True):
        if not enabled:
            self.value.setText("– dBFS")
            level = -60.0
        elif not peak:
            self.value.setText("−∞ dBFS")
            level = -60.0
        else:
            level = float(dbfs(peak))
            self.value.setText(f"{level:.1f} dBFS".replace("-", "−"))
        if level >= -1:
            color = "#c43a40"
        elif level >= -6:
            color = "#c58a1a"
        else:
            color = "#27966b"
        self.bar.setStyleSheet("QProgressBar::chunk { background: " + color + "; border-radius: 3px; }")
        self.bar.setValue(max(0, min(60, round(level + 60))))


class MainWindow(QMainWindow):
    def __init__(self, settings=None, device_api=API, runner=engine.run, parent=None):
        super().__init__(parent)
        self.settings = settings if settings is not None else QSettings("OE9SAU", APP_NAME)
        self.device_api = device_api
        self.runner = runner
        self.thread = None
        self.closing = False
        self.failed = False
        self.rx_devices = {}
        self.tx_devices = {}
        self.setWindowTitle(f"{APP_NAME} v{engine.VERSION}")
        self.setWindowIcon(application_icon())
        self.setMinimumWidth(510)
        self.resize(540, 0)
        root = QWidget()
        root.setObjectName("root")
        self.setCentralWidget(root)
        layout = QVBoxLayout(root)
        layout.setContentsMargins(14, 12, 14, 12)
        layout.setSpacing(8)

        header = QHBoxLayout()
        titles = QVBoxLayout()
        titles.setSpacing(1)
        title = QLabel("SAUBerry9 VBAN")
        title.setObjectName("title")
        subtitle = QLabel(f"DATA Audio · v{engine.VERSION} · OE9SAU")
        subtitle.setObjectName("subtitle")
        titles.addWidget(title)
        titles.addWidget(subtitle)
        header.addLayout(titles, 1)
        self.connection = QLabel("Getrennt")
        self.connection.setAlignment(Qt.AlignRight | Qt.AlignVCenter)
        header.addWidget(self.connection)
        layout.addLayout(header)

        self.config = QGroupBox("Verbindung")
        form = QFormLayout(self.config)
        form.setVerticalSpacing(6)
        self.peer = QLineEdit()
        self.peer.setPlaceholderText(engine.DEFAULT_PEER)
        self.peer.setMaxLength(15)
        self.peer.setAccessibleName("SAUBerry9 IPv4")
        form.addRow("SAUBerry9 IP:", self.peer)

        self.rx_combo = QComboBox()
        self.tx_combo = QComboBox()
        for combo in (self.rx_combo, self.tx_combo):
            combo.setSizeAdjustPolicy(QComboBox.AdjustToMinimumContentsLengthWithIcon)
            combo.setMinimumContentsLength(20)
        form.addRow("RX → Wiedergabe:", self.rx_combo)
        form.addRow("TX ← Aufnahme:", self.tx_combo)
        buttons = QHBoxLayout()
        self.tx_enable = QCheckBox("TX-Audio senden")
        self.tx_enable.setToolTip("Sendet Audio kontinuierlich. Keine PTT-/CAT-Steuerung.")
        buttons.addWidget(self.tx_enable)
        buttons.addStretch(1)
        self.refresh = QPushButton("Geräte aktualisieren")
        buttons.addWidget(self.refresh)
        form.addRow("", buttons)

        self.advanced_button = QPushButton("Netzwerk / Puffer …")
        form.addRow("", self.advanced_button)
        self.advanced = QDialog(self)
        self.advanced.setWindowTitle("Netzwerk / Puffer")
        self.advanced.setMinimumWidth(365)
        advanced_form = QFormLayout(self.advanced)
        advanced_form.setContentsMargins(14, 14, 14, 14)
        advanced_form.setVerticalSpacing(5)
        self.peer_port = self.spin(1, 65535, 6980)
        self.listen_port = self.spin(1, 65535, 6980)
        self.rx_stream = QLineEdit("SAUBerry_RX")
        self.tx_stream = QLineEdit("SAUBerry_TX")
        self.rx_stream.setMaxLength(16)
        self.tx_stream.setMaxLength(16)
        self.reserve = QComboBox()
        self.queue = QComboBox()
        for n in range(20, 151, 10): self.reserve.addItem(f"{n} ms", n)
        for n in range(40, 241, 20): self.queue.addItem(f"{n} ms", n)
        advanced_form.addRow("UDP Zielport:", self.peer_port)
        advanced_form.addRow("UDP Empfangsport:", self.listen_port)
        advanced_form.addRow("RX Stream:", self.rx_stream)
        advanced_form.addRow("TX Stream:", self.tx_stream)
        advanced_form.addRow("RX-Reserve:", self.reserve)
        advanced_form.addRow("Wiedergabepuffer:", self.queue)
        finish_advanced = QPushButton("Fertig")
        finish_advanced.clicked.connect(self.advanced.accept)
        advanced_form.addRow("", finish_advanced)
        layout.addWidget(self.config)

        controls = QHBoxLayout()
        self.start_button = QPushButton("Verbinden")
        self.start_button.setObjectName("start")
        self.stop_button = QPushButton("Trennen")
        self.stop_button.setObjectName("stop")
        self.stop_button.setEnabled(False)
        controls.addWidget(self.start_button, 1)
        controls.addWidget(self.stop_button, 1)
        layout.addLayout(controls)

        meters = QGroupBox("Audio · 48 kHz / 16 Bit / Stereo")
        meters_layout = QVBoxLayout(meters)
        meters_layout.setSpacing(6)
        self.rx_meter = LevelMeter("RX")
        self.tx_meter = LevelMeter("TX")
        meters_layout.addWidget(self.rx_meter)
        line = QFrame()
        line.setFrameShape(QFrame.HLine)
        line.setStyleSheet("color: #dce3e9;")
        meters_layout.addWidget(line)
        meters_layout.addWidget(self.tx_meter)
        layout.addWidget(meters)

        self.stats = QLabel("Puffer: –   |   Under: –   |   Dropframes: –")
        self.stats.setWordWrap(True)
        self.stats.setObjectName("hint")
        self.error_line = QLabel("")
        self.error_line.setWordWrap(True)
        self.error_line.setStyleSheet("color: #a82d32; font-weight: 600;")
        self.error_line.hide()
        layout.addWidget(self.stats)
        layout.addWidget(self.error_line)

        foot = QHBoxLayout()
        foot.addStretch(1)
        self.log_button = QPushButton("Diagnose …")
        foot.addWidget(self.log_button)
        layout.addLayout(foot)
        self.log_area = QDialog(self)
        self.log_area.setWindowTitle("SAUBerry9 VBAN – Diagnose")
        self.log_area.resize(750, 300)
        log_layout = QVBoxLayout(self.log_area)
        self.log = QPlainTextEdit()
        self.log.setReadOnly(True)
        self.log.setMaximumBlockCount(200)
        self.log.setMinimumHeight(113)
        log_layout.addWidget(self.log)
        log_buttons = QHBoxLayout()
        log_buttons.addStretch(1)
        copy = QPushButton("Kopieren")
        copy.clicked.connect(lambda: QApplication.clipboard().setText(self.log.toPlainText()))
        clear = QPushButton("Leeren")
        clear.clicked.connect(self.log.clear)
        log_buttons.addWidget(copy)
        log_buttons.addWidget(clear)
        log_layout.addLayout(log_buttons)

        layout.addStretch(1)

        self.advanced_button.clicked.connect(self.advanced.exec)
        self.log_button.clicked.connect(self.log_area.show)
        self.refresh.clicked.connect(self.refresh_devices)
        self.tx_enable.toggled.connect(self.update_tx_choice)
        self.rx_meter.gain_slider.valueChanged.connect(
            lambda value: self.change_gain("rx", value))
        self.tx_meter.gain_slider.valueChanged.connect(
            lambda value: self.change_gain("tx", value))
        self.start_button.clicked.connect(self.start_session)
        self.stop_button.clicked.connect(self.stop_session)

        self.load_settings()
        self.refresh_devices(initial=True)
        self.update_tx_choice()
        self.set_connection("Getrennt")
        self.adjustSize()
        self.resize(max(530, self.width()), self.height())

    @staticmethod
    def spin(low, high, value):
        widget = QSpinBox()
        widget.setRange(low, high)
        widget.setValue(value)
        return widget

    def set_connection(self, text, color="#647485"):
        self.connection.setText(text)
        self.connection.setStyleSheet("font-weight: 700; color: " + color + ";")

    def read_int(self, key, default, low, high):
        try:
            return max(low, min(high, int(self.settings.value(key, default))))
        except (ValueError, TypeError):
            return default

    def load_settings(self):
        self.peer.setText(str(self.settings.value("peer", engine.DEFAULT_PEER)))
        self.peer_port.setValue(self.read_int("peer_port", 6980, 1, 65535))
        self.listen_port.setValue(self.read_int("listen_port", 6980, 1, 65535))
        self.rx_stream.setText(str(self.settings.value("rx_stream", "SAUBerry_RX")))
        self.tx_stream.setText(str(self.settings.value("tx_stream", "SAUBerry_TX")))
        for key, combo, default in (("reserve", self.reserve, 60), ("queue", self.queue, 160)):
            value = self.read_int(key, default, 20, 240)
            index = combo.findData(value)
            combo.setCurrentIndex(index if index >= 0 else combo.findData(default))
        # OE9SAU: both audio directions are selected on launch.
        # Merely selecting TX never opens a device or sends anything.
        self.tx_enable.setChecked(True)
        self.rx_meter.gain_slider.setValue(self.read_int("rx_gain_db", -6, -40, 0))
        self.tx_meter.gain_slider.setValue(self.read_int("tx_gain_db", 0, -40, 0))
        self.saved_rx = str(self.settings.value("rx_name", DEFAULT_RX))
        self.saved_tx = str(self.settings.value("tx_name", DEFAULT_TX))

    def save_settings(self):
        fields = {
            "peer": self.peer.text().strip(), "peer_port": self.peer_port.value(),
            "listen_port": self.listen_port.value(), "rx_stream": self.rx_stream.text().strip(),
            "tx_stream": self.tx_stream.text().strip(), "reserve": self.reserve.currentData(),
            "queue": self.queue.currentData(),
            "rx_gain_db": self.rx_meter.gain_slider.value(),
            "tx_gain_db": self.tx_meter.gain_slider.value(),
        }
        rx = self.rx_combo.currentData()
        tx = self.tx_combo.currentData()
        if rx == MONITOR:
            fields["rx_name"] = "@monitor"
        elif rx in self.rx_devices:
            fields["rx_name"] = self.rx_devices[rx]
        if tx in self.tx_devices:
            fields["tx_name"] = self.tx_devices[tx]
        for key, value in fields.items():
            self.settings.setValue(key, value)
        self.settings.sync()

    def append_log(self, text):
        self.log.appendPlainText(f"{datetime.now():%H:%M:%S}  {text}")

    def show_error(self, message):
        self.error_line.setText(message)
        self.error_line.show()
        self.append_log("FEHLER: " + message)

    @Slot()
    def refresh_devices(self, initial=False):
        if self.thread is not None:
            return
        rx = self.rx_combo.currentData()
        tx = self.tx_combo.currentData()
        rx_name = self.saved_rx if initial else (
            "@monitor" if rx == MONITOR else self.rx_devices.get(rx, self.saved_rx))
        tx_name = self.saved_tx if initial else self.tx_devices.get(tx, self.saved_tx)
        try:
            api = self.device_api()
            outputs = api.devices(False)
            inputs = api.devices(True)
        except Exception as exc:
            self.rx_devices = {}
            self.tx_devices = {}
            self.rx_combo.clear()
            self.tx_combo.clear()
            self.rx_combo.addItem("Keine Geräte – Windows erforderlich", None)
            self.tx_combo.addItem("Keine Geräte", None)
            self.show_error(str(exc))
            return
        self.error_line.hide()
        self.rx_devices, self.tx_devices = outputs, inputs
        for combo, devices in ((self.rx_combo, outputs), (self.tx_combo, inputs)):
            combo.clear()
            combo.addItem("Bitte auswählen …", None)
            if combo is self.rx_combo:
                combo.addItem("Nur Netzwerkmonitor (ohne Wiedergabe)", MONITOR)
            for device_id, name in devices.items():
                combo.addItem(f"[{device_id}] {name}", device_id)
        rx_match = MONITOR if rx_name == "@monitor" else matching_device(outputs, rx_name)
        tx_match = matching_device(inputs, tx_name)
        for combo, identifier in ((self.rx_combo, rx_match), (self.tx_combo, tx_match)):
            if identifier is not None:
                combo.setCurrentIndex(combo.findData(identifier))
        self.append_log(f"Audiogeräte: {len(outputs)} Wiedergabe / {len(inputs)} Aufnahme")
        self.update_tx_choice()

    @Slot()
    def update_tx_choice(self):
        self.tx_combo.setEnabled(self.thread is None and self.tx_enable.isChecked())

    def change_gain(self, direction, value):
        if self.thread is not None:
            gain = self.thread.rx_gain if direction == "rx" else self.thread.tx_gain
            gain.set_db(value)
        # Keep last chosen dB values, not the TX enable state.
        self.settings.setValue(direction + "_gain_db", value)

    def options(self):
        peer = engine.ipv4(self.peer.text().strip())
        rx_stream = self.rx_stream.text().strip()
        tx_stream = self.tx_stream.text().strip()
        stream_bytes(rx_stream)
        stream_bytes(tx_stream)
        if rx_stream == tx_stream:
            raise ValueError("RX- und TX-Stream müssen unterschiedlich sein.")
        rx = self.rx_combo.currentData()
        if rx is None or (rx != MONITOR and rx not in self.rx_devices):
            raise ValueError("Bitte ein RX-Wiedergabegerät auswählen.")
        tx = self.tx_combo.currentData() if self.tx_enable.isChecked() else None
        if self.tx_enable.isChecked() and tx not in self.tx_devices:
            raise ValueError("Bitte ein TX-Aufnahmegerät auswählen.")
        # Identical virtual cable endpoints can feed RX straight into TX.
        if tx is not None and rx != MONITOR and self.rx_devices[rx] == self.tx_devices[tx]:
            raise ValueError("RX und TX dürfen nicht dasselbe virtuelle Kabel verwenden.")
        return argparse.Namespace(
            peer=peer, port=self.peer_port.value(), listen_port=self.listen_port.value(),
            rx_stream=rx_stream, tx_stream=tx_stream,
            rx_device=None if rx == MONITOR else rx, tx_device=tx,
            monitor=rx == MONITOR, buffer_ms=int(self.reserve.currentData()),
            playback_ms=int(self.queue.currentData()), duration=0,
            rx_gain_db=self.rx_meter.gain_slider.value(),
            tx_gain_db=self.tx_meter.gain_slider.value(),
            expected_rx_name=self.rx_devices.get(rx),
            expected_tx_name=self.tx_devices.get(tx),
        )

    @Slot()
    def start_session(self):
        if self.thread is not None:
            return
        try:
            args = self.options()
        except (ValueError, argparse.ArgumentTypeError) as exc:
            self.show_error(str(exc))
            return
        self.save_settings()
        self.failed = False
        self.error_line.hide()
        self.stats.setText("Puffer: –   |   Under: –   |   Dropframes: –")
        self.rx_meter.detail.setText("Warte auf den ersten Audiostream …")
        self.tx_meter.detail.setText("TX-Audio freigegeben" if args.tx_device is not None else "TX-Audio deaktiviert")
        self.rx_meter.set_peak(0, False)
        self.tx_meter.set_peak(0, False)
        self.rx_meter.set_input_peak(None, False)
        self.tx_meter.set_input_peak(None, False)
        self.rx_meter.gain_slider.setEnabled(args.rx_device is not None)
        self.rx_meter.set_state("Warte")
        self.tx_meter.set_state("Warte" if args.tx_device is not None else "Aus")
        self.set_connection("Verbinde …")
        self.config.setEnabled(False)
        self.start_button.setEnabled(False)
        self.stop_button.setEnabled(True)
        worker = AudioThread(args, self, self.runner)
        self.thread = worker
        worker.message.connect(self.append_log)
        worker.snapshot.connect(self.update_status)
        worker.ready.connect(self.session_ready)
        worker.failure.connect(self.session_failed)
        worker.finished.connect(self.session_finished)
        worker.start()

    @Slot()
    def session_ready(self):
        if self.thread is None or self.thread.stop_event.is_set():
            return
        self.set_connection("Warte auf RX", "#a47721")
        self.tx_meter.set_state("Audio aktiv" if self.thread.args.tx_device is not None else "Aus",
                                "#226b9b" if self.thread.args.tx_device is not None else "#647485")

    @Slot(object)
    def update_status(self, s):
        if self.thread is None or self.thread.stop_event.is_set():
            return
        self.set_connection("RX verbunden" if s["rx_ok"] else "Warte auf RX",
                            "#237c54" if s["rx_ok"] else "#a47721")
        self.rx_meter.set_state("Empfang" if s["rx_ok"] else "Warte",
                                "#237c54" if s["rx_ok"] else "#a47721")
        output_peak = s.get("rx_output_peak")
        self.rx_meter.set_peak(s["rx_peak"] if output_peak is None else output_peak, s["rx_ok"])
        self.rx_meter.set_input_peak(s["rx_peak"], s["rx_ok"])
        self.tx_meter.set_state("Audio aktiv" if s["tx_enabled"] else "Aus",
                                "#226b9b" if s["tx_enabled"] else "#647485")
        self.tx_meter.set_peak(s["tx_peak"], s["tx_enabled"])
        self.tx_meter.set_input_peak(s.get("tx_input_peak"), s["tx_enabled"])
        total = s["rx_packets"] + s["lost"]
        loss = s["lost"] / total * 100 if total else 0
        self.rx_meter.detail.setText(f'{s["rx_rate"]:.0f} Pakete/s  ·  Verlust {s["lost"]} ({loss:.2f} %)  ·  Reset {s["reset"]}')
        self.tx_meter.detail.setText(
            f'Gesendet {s["tx_packets"]} Pakete  ·  Fehler {s["tx_errors"]}'
            if s["tx_enabled"] else "TX-Audio deaktiviert")
        self.stats.setText(
            f'Puffer: {s["buffer_ms"]:.0f} + {s["outq_ms"]:.0f} ms  |  Under: {s["under"]}  |  Dropframes: {s["dropframes"]}'
            if s["buffer_ms"] is not None else "Netzwerkmonitor · keine Wiedergabe")
        # Highlight an actual local FIFO problem, not an ordinary idle signal.
        self.stats.setStyleSheet("color: #a82d32;" if s["under"] or s["dropframes"] else "color: #566575;")

    @Slot()
    def stop_session(self):
        if self.thread is not None:
            self.thread.stop()
            self.stop_button.setEnabled(False)
            self.set_connection("Trenne …")

    @Slot(str)
    def session_failed(self, error):
        self.failed = True
        self.show_error(error)

    @Slot()
    def session_finished(self):
        worker = self.thread
        self.thread = None
        if worker is not None:
            worker.deleteLater()
        self.config.setEnabled(True)
        self.start_button.setEnabled(True)
        self.stop_button.setEnabled(False)
        # Preserve the explicit choice made in this session for reconnect.
        # The next application launch defaults to enabled again.
        self.update_tx_choice()
        self.set_connection("Fehler" if self.failed else "Getrennt",
                            "#a82d32" if self.failed else "#647485")
        for meter in (self.rx_meter, self.tx_meter):
            meter.set_state("Aus")
            meter.set_peak(0, False)
            meter.set_input_peak(None, False)
            meter.gain_slider.setEnabled(True)
        self.save_settings()
        if self.closing:
            QTimer.singleShot(0, self.close)

    def closeEvent(self, event):
        if self.thread is not None:
            self.closing = True
            self.stop_session()
            event.ignore()
            return
        self.save_settings()
        event.accept()


def main():
    set_windows_app_id()
    app = QApplication(sys.argv)
    app.setApplicationName(APP_NAME)
    app.setOrganizationName("OE9SAU")
    app.setWindowIcon(application_icon())
    app.setStyle("Fusion")
    app.setStyleSheet(STYLE)
    window = MainWindow()
    window.show()
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
