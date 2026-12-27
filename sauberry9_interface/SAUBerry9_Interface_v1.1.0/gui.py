#!/usr/bin/env python3
"""SAUBerry9 Interface v1.1.0 – VBAN audio and WinKeyer."""
import argparse
import sys
import threading
from datetime import datetime
from pathlib import Path

from PySide6.QtCore import QSettings, Qt, QThread, QTimer, Signal, Slot
from PySide6.QtGui import QIcon, QPalette, QColor
from PySide6.QtWidgets import (
    QApplication, QCheckBox, QComboBox, QDialog, QFileDialog, QFormLayout, QFrame, QGridLayout,
    QGroupBox, QHBoxLayout, QLabel, QLineEdit, QMainWindow,
    QPlainTextEdit, QProgressBar, QPushButton, QSlider, QSpinBox,
    QVBoxLayout, QWidget,
)

import main as engine
from rx_monitor import RxMonitor
import keyer_session
import vspe
from vban import dbfs, stream_bytes
from audio_gain import AudioGain
from win_audio import API

APP_NAME = "SAUBerry9 Interface"
VERSION = "1.1.0"
DEFAULT_RX = "Line 1 (Virtual Audio Cable)"
DEFAULT_TX = "Line 2 (Virtual Audio Cable)"
MONITOR = -1

STYLE = """
QWidget { font-size: 13px; color: INK; }
QMainWindow, QDialog, QWidget#root { background: BASE; }
QFrame#card, QFrame#cw { background: PANEL; border: 1px solid LINE; border-radius: 10px; }
QLabel#title { font-size: 21px; font-weight: bold; }
QLabel#subtitle, QLabel#hint { color: MUTED; font-size: 12px; }
QLabel#section { font-size: 16px; font-weight: bold; }
QLineEdit, QComboBox, QSpinBox, QPlainTextEdit, QPushButton {
 background: PANEL; border: 1px solid LINE; border-radius: 5px; padding: 5px 8px; min-height: 18px; }
QComboBox, QPlainTextEdit { background: BASE; }
QComboBox QAbstractItemView {background: PANEL; color: INK; selection-background-color: #196798; selection-color:white;}
QPushButton:hover, QLineEdit:focus, QComboBox:focus, QSpinBox:focus { border-color: #429ad4; }
QPushButton#start:enabled { background: #186c99; color:white; border-color:#287eaf; font-weight:bold; }
QPushButton#stop:enabled { color: RED; border-color: RED; }
QPushButton:disabled,QLineEdit:disabled,QComboBox:disabled,QSpinBox:disabled,QCheckBox:disabled {color: MUTED;}
QCheckBox {spacing:6px;}
QCheckBox::indicator {width:12px;height:12px;border:1px solid MUTED;border-radius:3px;background:BASE;}
QCheckBox::indicator:checked {background:#14966c;border:2px solid INK;width:10px;height:10px;}
QSlider::groove:horizontal {height:5px; background:LINE; border-radius:2px;}
QSlider::handle:horizontal {width:15px; margin:-5px 0; border-radius:7px;}
QProgressBar {background: LINE; border:0; border-radius:2px; min-height:18px; max-height:18px;}
QPlainTextEdit {font-family:Consolas,monospace;font-size:12px;}
"""


def theme_style(dark):
    colors = (("#101822", "#192431", "#ecf3fa", "#a9bbcc", "#394859", "#ff8787")
              if dark else ("#edf2f6", "#ffffff", "#172739", "#52677b", "#cbd8e2", "#b43131"))
    css = STYLE
    for key, color in zip(("BASE","PANEL","INK","MUTED","LINE","RED"), colors):
        css = css.replace(key, color)
    return css


def status_color(color, dark):
    if not dark:
        return color
    return {"#237c54":"#58dfad", "#226b9b":"#78caff", "#a47721":"#ffcb71",
            "#a82d32":"#ff8181", "#b34a25":"#ff9b74"}.get(color, "#bacbdc")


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
            set_id("OE9SAU.SAUBerry9.Interface")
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
        self.args.fast_meters = True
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


class KeyerThread(QThread):
    message = Signal(str)
    snapshot = Signal(object)
    ready = Signal()
    failure = Signal(str)

    def __init__(self, options, parent=None, runner=keyer_session.run):
        super().__init__(parent)
        self.options = options
        self.stop_event = threading.Event()
        self.runner = runner

    def stop(self):
        self.stop_event.set()

    def run(self):
        try:
            self.runner(self.options, stop_event=self.stop_event,
                        message=self.message.emit, status=self.snapshot.emit,
                        ready=self.ready.emit)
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
        self.accent = "#27966b"
        self.dark = False
        self.last_input = (None,False)
        self.state_color = "#647485"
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
        gain_row.addWidget(QLabel("Lautstärke" if direction=="Monitor" else "Gain"))
        gain_row.addWidget(self.gain_slider, 1)
        gain_row.addWidget(self.gain_value)
        self.gain_slider.valueChanged.connect(
            lambda value: self.gain_value.setText(f"{value} dB".replace("-", "−")))
        self.scale = scale
        grid = QGridLayout(self)
        grid.setContentsMargins(0,0,0,0)
        grid.setVerticalSpacing(7)
        grid.addWidget(self.input_level,0,0)
        grid.addWidget(self.value,0,1)
        grid.addWidget(self.bar,1,0,1,2)
        grid.addWidget(scale,2,0,1,2)
        grid.addLayout(gain_row,3,0,1,2)
        grid.addWidget(self.detail,4,0,1,2)
        grid.setRowStretch(4,1)
        self.set_peak(0, False)

    def set_state(self, text, color="#627181"):
        self.state_color = color
        color = status_color(color,self.dark)
        self.state.setText(text)
        self.state.setStyleSheet(f"font-weight: 600; color: {color};")

    def set_input_peak(self, peak, enabled=True):
        self.last_input = (peak,enabled)
        if not enabled or peak is None:
            self.input_level.setText(f"{self.input_name}: –")
            self.input_level.setStyleSheet("")
        else:
            text = dbfs(peak).replace("-", "−")
            self.input_level.setText(f"{self.input_name}: {text} dBFS")
            self.input_level.setStyleSheet("color:"+status_color("#b34a25",self.dark) if peak >= 29205 else "")

    def set_peak(self, peak, enabled=True):
        self.last_peak = (peak,enabled)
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
            color = self.accent
        if getattr(self,"bar_color",None)!=color:
            self.bar_color=color
            self.bar.setStyleSheet("QProgressBar::chunk {background:"+color+";width:5px;margin-right:2px;}")
        self.value.setToolTip("Spitzenpegel ab −1 dBFS" if level>=-1 else "Spitzenpegel")
        self.bar.setValue(max(0, min(60, round(level + 60))))


class MainWindow(QMainWindow):
    def __init__(self, settings=None, device_api=API, runner=engine.run, parent=None,
                 keyer_runner=keyer_session.run, port_reader=vspe.enumerate_ports):
        super().__init__(parent)
        self.settings = settings if settings is not None else QSettings("OE9SAU", APP_NAME)
        self.device_api = device_api
        self.runner = runner
        self.keyer_runner = keyer_runner
        self.port_reader = port_reader
        self.keyer_thread = None
        self.keyer_failed = False
        # Migrate previous user preferences once, without modifying the old client.
        if settings is None and not self.settings.contains("migrated_vban"):
            old = QSettings("OE9SAU", "SAUBerry9 VBAN Client")
            for key in old.allKeys():
                if not self.settings.contains(key):
                    self.settings.setValue(key, old.value(key))
            self.settings.setValue("migrated_vban", True)
        self.thread = None
        self.closing = False
        self.failed = False
        self.rx_devices = {}
        self.tx_devices = {}
        self.setWindowTitle(f"{APP_NAME} v{VERSION}")
        self.setWindowIcon(application_icon())
        self.dark = bool(self.read_int("dark",1,0,1))
        self.compact = bool(self.read_int("compact",0,0,1))
        self.folded = bool(self.read_int("folded",0,0,1))
        self.cw_color = self.connection_color = "#647485"
        root = QWidget()
        root.setObjectName("root")
        self.setCentralWidget(root)
        layout = QVBoxLayout(root)
        layout.setContentsMargins(14, 12, 14, 12)
        layout.setSpacing(8)

        header = QHBoxLayout()
        logo = QLabel()
        logo.setPixmap(application_icon().pixmap(40,40))
        header.addWidget(logo)
        titles = QVBoxLayout()
        titles.setSpacing(1)
        title = QLabel(APP_NAME)
        title.setObjectName("title")
        subtitle = QLabel(f"VBAN · WinKeyer · v{VERSION} · OE9SAU")
        subtitle.setObjectName("subtitle")
        titles.addWidget(title)
        titles.addWidget(subtitle)
        header.addLayout(titles, 1)
        # Shared controls: the IP belongs to both services, not to the
        # VBAN-only group. Keep it locked while either connection is active.
        self.peer = QLineEdit()
        self.peer.setPlaceholderText(engine.DEFAULT_PEER)
        self.peer.setMaxLength(15)
        self.peer.setAccessibleName("SAUBerry9 IPv4")
        self.peer.setFixedWidth(136)
        ip_label = QLabel("Pi-IP")
        header.addWidget(ip_label)
        header.addWidget(self.peer)
        self.log_button = QPushButton("Diagnose …")
        self.audio_panel = QWidget()
        channels = QHBoxLayout(self.audio_panel)
        channels.setContentsMargins(0, 0, 0, 0)
        channels.setSpacing(12)
        self.cards = []
        self.full_widgets = []
        self.rx_meter, self.monitor_meter, self.tx_meter = [LevelMeter(n) for n in ("RX","Monitor","TX")]
        self.listen_slider = self.monitor_meter.gain_slider
        self.listen_value = self.monitor_meter.gain_value
        self.listen_bar = self.monitor_meter.bar
        self.listen_status = self.monitor_meter.state
        self.listen_slider.setAccessibleName("Mithörlautstärke")
        self.listen_mute = QCheckBox("Mute")
        self.listen_slider.valueChanged.connect(self.listen_changed)
        self.listen_mute.toggled.connect(self.listen_changed)
        self.rx_combo, self.listen_combo, self.tx_combo = QComboBox(), QComboBox(), QComboBox()
        self.listen_enable = QCheckBox("Mithören")
        self.listen_combo.setEnabled(False)
        self.listen_enable.toggled.connect(self.listen_combo.setEnabled)
        self.tx_enable = QCheckBox("TX-Audio senden")
        self.tx_enable.setToolTip("Sendet Audio kontinuierlich. Keine PTT-/CAT-Steuerung.")
        self.refresh = QPushButton("Geräte aktualisieren")
        self.advanced_button = QPushButton("Netzwerk")
        self.connection = QLabel("Getrennt")
        self.start_button = QPushButton("Audio verbinden")
        self.start_button.setObjectName("start")
        self.stop_button = QPushButton("Audio trennen")
        self.stop_button.setObjectName("stop")
        self.stop_button.setEnabled(False)
        self.theme_button = QPushButton()
        self.compact_button = QPushButton()
        self.compact_button.clicked.connect(self.toggle_compact)
        self.theme_button.clicked.connect(self.toggle_theme)
        self.full_widgets.extend([title, subtitle, ip_label, self.peer, logo, self.advanced_button, self.theme_button])
        for widget in (self.connection, self.start_button, self.stop_button, self.advanced_button,
                       self.theme_button, self.compact_button):
            header.addWidget(widget)
        layout.addLayout(header)
        for i, (name, caption, combo, meter) in enumerate((
            ("RX · Empfang", "Ausgang für Funksoftware", self.rx_combo, self.rx_meter),
            ("RX · Monitor", "Kopfhörer / Lautsprecher", self.listen_combo, self.monitor_meter),
            ("TX · Sendeaudio", "Eingang von Funksoftware", self.tx_combo, self.tx_meter))):
            card = QFrame()
            card.setObjectName("card")
            self.cards.append(card)
            strip = QVBoxLayout(card)
            strip.setContentsMargins(14,14,14,12)
            strip.setSpacing(9)
            heading = QHBoxLayout()
            meter.name.setText(name)
            heading.addWidget(meter.name)
            heading.addStretch()
            heading.addWidget(meter.state)
            strip.addLayout(heading)
            choose = QWidget()
            if meter is self.rx_meter: self.config = choose
            col = QVBoxLayout(choose)
            col.setContentsMargins(0,4,0,6)
            label = QLabel(caption)
            label.setObjectName("hint")
            combo.setSizeAdjustPolicy(QComboBox.AdjustToMinimumContentsLengthWithIcon)
            combo.setMinimumContentsLength(12)
            combo.setAccessibleName(caption)
            col.addWidget(label)
            col.addWidget(combo)
            strip.addWidget(choose)
            strip.addWidget(meter, 1)
            self.full_widgets.extend([choose, meter.detail, meter.scale])
            buttons = QHBoxLayout()
            if i == 0:
                buttons.addWidget(self.refresh)
            elif i == 1:
                buttons.addWidget(self.listen_enable)
                buttons.addStretch()
                buttons.addWidget(self.listen_mute)
            else:
                buttons.addWidget(self.tx_enable)
            if i != 1:
                buttons.addStretch()
            strip.addLayout(buttons)
            channels.addWidget(card,1)
        layout.addWidget(self.audio_panel,1)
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
        self.meters = (self.rx_meter,self.monitor_meter,self.tx_meter)
        self.monitor_meter.input_name = "VBAN"
        self.monitor_meter.detail.setText("Unabhängig vom RX-Gain")
        self.listen_slider.valueChanged.connect(self.listen_changed)
        self.listen_mute.toggled.connect(self.listen_changed)


        self.stats = QLabel("Puffer: –   |   Under: –   |   Dropframes: –")
        self.stats.setWordWrap(True)
        self.stats.setObjectName("hint")
        self.error_line = QLabel("")
        self.error_line.setWordWrap(True)
        self.error_line.setStyleSheet("color: #a82d32; font-weight: 600;")
        self.error_line.hide()
        self.keyer_config = QWidget()
        kform = QGridLayout(self.keyer_config)
        kform.setContentsMargins(0, 0, 0, 0)
        self.mrp_com = self.spin(1, 256, 70)
        self.bridge_com = self.spin(1, 256, 71)
        self.mrp_com.setPrefix("COM")
        self.bridge_com.setPrefix("COM")
        self.mrp_com.setToolTip("COM-Port in MRP40 einstellen")
        self.bridge_com.setToolTip("Gegenstelle für diese Anwendung")
        self.hang_ms = self.spin(0, 1000, 1000)
        self.hang_ms.setSuffix(" ms")
        self.hang_ms.setSingleStep(100)
        self.hang_ms.setToolTip("Näherungswert; 0 = Original-CAT-Verhalten")
        self.auto_com = QCheckBox("COM-Paar automatisch bereitstellen")
        self.auto_com.setChecked(True)
        self.auto_com.setToolTip("Verwendet vorhandene VSPE-Ports oder erstellt das konfigurierte Paar.")
        self.live_keyer = QCheckBox("HF über CAT freigeben")
        self.live_keyer.setToolTip("Ohne Freigabe: WinKeyer-Simulation ohne Netzwerk und HF.")
        self.keyer_advanced_button = QPushButton("CW / VSPE …")
        self.keyer_panel = QFrame()
        self.keyer_panel.setObjectName("cw")
        cw = QVBoxLayout(self.keyer_panel)
        cw.setContentsMargins(14,10,14,10)
        bar = QHBoxLayout()
        self.fold = QPushButton()
        self.fold.clicked.connect(self.toggle_fold)
        self.keyer_state = QLabel("Getrennt")
        self.keyer_state.setWordWrap(True)
        self.keyer_start = QPushButton("WinKeyer verbinden")
        self.keyer_start.setObjectName("start")
        self.keyer_stop = QPushButton("Stop / Abbruch")
        self.keyer_stop.setObjectName("stop")
        self.keyer_stop.setEnabled(False)
        bar.addWidget(self.fold)
        bar.addWidget(self.keyer_state, 1)
        bar.addWidget(self.live_keyer)
        bar.addWidget(self.keyer_start)
        bar.addWidget(self.keyer_stop)
        cw.addLayout(bar)
        self.port_state = QLabel("COM-Ports: –")
        self.port_state.setWordWrap(True)
        self.port_state.setObjectName("hint")
        self.port_state_refresh = QPushButton("Prüfen")
        for i, (label, widget) in enumerate([("MRP40",self.mrp_com),("Bridge",self.bridge_com),("Hangtime",self.hang_ms)]):
            kform.addWidget(QLabel(label),0,i*2)
            kform.addWidget(widget,0,i*2+1)
        kform.addWidget(self.keyer_advanced_button,0,6)
        kform.addWidget(self.auto_com,1,0,1,3)
        kform.addWidget(self.port_state,1,3,1,3)
        kform.addWidget(self.port_state_refresh,1,6)
        cw.addWidget(self.keyer_config)
        layout.addWidget(self.keyer_panel)
        layout.addWidget(self.error_line)
        footer = QHBoxLayout()
        footer.addWidget(self.stats,1)
        footer.addWidget(self.log_button)
        layout.addLayout(footer)
        self.keyer_advanced = QDialog(self)
        self.keyer_advanced.setWindowTitle("CW / VSPE")
        self.keyer_advanced.setMinimumWidth(440)
        kadvanced = QFormLayout(self.keyer_advanced)
        self.cat_port = self.spin(1, 65535, 19090)
        self.lead_ms = self.spin(150, 1000, 200)
        self.lead_ms.setSuffix(" ms")
        self.default_wpm = self.spin(5, 60, 20)
        self.vspe_exe = QLineEdit()
        self.vspe_exe.setPlaceholderText("Automatisch erkennen")
        browse = QPushButton("…")
        browse.clicked.connect(self.choose_vspe)
        path_row = QHBoxLayout()
        path_row.addWidget(self.vspe_exe, 1)
        path_row.addWidget(browse)
        kadvanced.addRow("CAT-Port:", self.cat_port)
        kadvanced.addRow("PA-Vorlauf:", self.lead_ms)
        kadvanced.addRow("Start-WPM:", self.default_wpm)
        kadvanced.addRow("VSPE-Programm:", path_row)
        tip = QLabel("VSPE muss installiert sein. Automatische Paar-Erstellung benötigt eine registrierte VSPE-Version. Die Portnummern müssen zum selben Paar gehören.")
        tip.setWordWrap(True)
        tip.setObjectName("hint")
        kadvanced.addRow(tip)
        done = QPushButton("Fertig")
        done.clicked.connect(self.keyer_advanced.accept)
        kadvanced.addRow("", done)
        self.keyer_advanced_button.clicked.connect(self.keyer_advanced.exec)
        self.keyer_start.clicked.connect(self.start_keyer)
        self.keyer_stop.clicked.connect(self.stop_keyer)
        self.port_state_refresh.clicked.connect(self.refresh_ports)
        self.mrp_com.valueChanged.connect(self.refresh_ports)
        self.bridge_com.valueChanged.connect(self.refresh_ports)

        self.log_area = QDialog(self)
        self.log_area.setWindowTitle("SAUBerry9 Interface – Diagnose")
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
        self.refresh_ports()
        self.update_tx_choice()
        self.set_connection("Getrennt")
        self.apply_theme()
        self.apply_layout()
        self.restore_layout()

    def lock_devices(self, enabled):
        for widget in (self.config,self.rx_combo,self.listen_enable,self.tx_enable,
                       self.refresh,self.advanced_button,self.tx_combo):
            widget.setEnabled(enabled)
        self.listen_combo.setEnabled(enabled and self.listen_enable.isChecked())

    def apply_theme(self):
        self.theme_button.setText("Hell" if self.dark else "Dunkel")
        palette = QApplication.style().standardPalette()
        if self.dark:
            for role in (QPalette.Base, QPalette.Button, QPalette.Window):
                palette.setColor(role,QColor("#24384b"))
            for role in (QPalette.Text,QPalette.ButtonText,QPalette.WindowText):
                palette.setColor(role,QColor("#edf4fb"))
        self.setPalette(palette)
        self.setStyleSheet(theme_style(self.dark))
        colors = ("#55dbaa","#71caff","#ffab78") if self.dark else ("#087651","#086b9e","#a94d12")
        for card, meter, accent in zip(self.cards,self.meters,colors):
            card.setStyleSheet("QFrame#card {border-top:3px solid "+accent+";}")
            meter.dark = self.dark
            meter.accent = accent
            meter.name.setStyleSheet("color:"+accent)
            meter.gain_slider.setStyleSheet("QSlider::handle:horizontal,QSlider::sub-page:horizontal {background:"+accent+";}")
            meter.set_peak(*meter.last_peak)
            meter.set_input_peak(*meter.last_input)
            meter.set_state(meter.state.text(),meter.state_color)
        self.error_line.setStyleSheet("font-weight:bold;color:"+status_color("#a82d32",self.dark))
        self.set_connection(self.connection.text(),self.connection_color)
        self.set_keyer_state(self.keyer_state.text(),self.cw_color)

    def toggle_theme(self):
        self.dark = not self.dark
        self.apply_theme()

    def apply_layout(self):
        for widget in self.full_widgets:
            widget.setVisible(not self.compact)
        self.keyer_config.setVisible(not (self.folded or self.compact))
        self.compact_button.setText("Vollansicht" if self.compact else "Kompakt")
        self.fold.setText("CW · WinKeyer  +" if self.folded or self.compact else "CW · WinKeyer  −")
        for card in self.cards:
            card.layout().setContentsMargins(*([8 if self.compact else 14]*4))
        self.centralWidget().layout().activate()
        self.layout().invalidate()
        self.layout().activate()

    def toggle_fold(self):
        if self.compact:
            self.folded = False
            self.toggle_compact()
        else:
            self.folded = not self.folded
            self.apply_layout()
            self.resize(self.width(),self.sizeHint().height())

    def toggle_compact(self):
        self.settings.setValue("window_compact" if self.compact else "window_full",self.saveGeometry())
        self.compact = not self.compact
        self.apply_layout()
        self.restore_layout()

    def restore_layout(self):
        saved = self.settings.value("window_compact" if self.compact else "window_full")
        if not saved or not self.restoreGeometry(saved):
            self.resize(790 if self.compact else 1060,self.sizeHint().height())

    @staticmethod
    def spin(low, high, value):
        widget = QSpinBox()
        widget.setRange(low, high)
        widget.setValue(value)
        return widget

    def set_connection(self, text, color="#647485"):
        self.connection_color = color
        color = status_color(color,self.dark)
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
        self.mrp_com.setValue(self.read_int("mrp_com", 70, 1, 256))
        self.bridge_com.setValue(self.read_int("bridge_com", 71, 1, 256))
        self.hang_ms.setValue(self.read_int("hang_ms", 1000, 0, 1000))
        self.cat_port.setValue(self.read_int("cat_port", 19090, 1, 65535))
        self.lead_ms.setValue(self.read_int("lead_ms", 200, 150, 1000))
        self.default_wpm.setValue(self.read_int("default_wpm", 20, 5, 60))
        self.vspe_exe.setText(str(self.settings.value("vspe_exe", "")))
        self.auto_com.setChecked(str(self.settings.value("auto_com", "true")).lower()
                                 in ("true", "1"))
        self.live_keyer.setChecked(False)
        self.saved_listen = str(self.settings.value("listen_name", ""))
        self.listen_enable.setChecked(bool(self.read_int("listen_enabled", 0, 0, 1)))
        self.listen_slider.setValue(self.read_int("listen_db", -18, -40, 0))
        self.listen_mute.setChecked(bool(self.read_int("listen_muted", 0, 0, 1)))
        self.listen_changed()
        self.saved_rx = str(self.settings.value("rx_name", DEFAULT_RX))
        self.saved_tx = str(self.settings.value("tx_name", DEFAULT_TX))

    def save_settings(self):
        self.settings.setValue("window_compact" if self.compact else "window_full",self.saveGeometry())
        fields = {
            "dark":int(self.dark),"compact":int(self.compact),"folded":int(self.folded),
            "peer": self.peer.text().strip(), "peer_port": self.peer_port.value(),
            "listen_port": self.listen_port.value(), "rx_stream": self.rx_stream.text().strip(),
            "tx_stream": self.tx_stream.text().strip(), "reserve": self.reserve.currentData(),
            "queue": self.queue.currentData(),
            "listen_name": self.rx_devices.get(self.listen_combo.currentData(), self.saved_listen),
            "listen_enabled": int(self.listen_enable.isChecked()),
            "listen_muted": int(self.listen_mute.isChecked()),
            "listen_db": self.listen_slider.value(),
            "rx_gain_db": self.rx_meter.gain_slider.value(),
            "tx_gain_db": self.tx_meter.gain_slider.value(),
            "mrp_com": self.mrp_com.value(), "bridge_com": self.bridge_com.value(),
            "auto_com": self.auto_com.isChecked(), "hang_ms": self.hang_ms.value(),
            "cat_port": self.cat_port.value(), "lead_ms": self.lead_ms.value(),
            "default_wpm": self.default_wpm.value(), "vspe_exe": self.vspe_exe.text().strip(),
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
        listen_name = self.rx_devices.get(self.listen_combo.currentData(), self.saved_listen)
        tx_name = self.saved_tx if initial else self.tx_devices.get(tx, self.saved_tx)
        try:
            api = self.device_api()
            outputs = api.devices(False)
            inputs = api.devices(True)
        except Exception as exc:
            self.rx_devices = {}
            self.tx_devices = {}
            self.listen_combo.clear()
            self.rx_combo.clear()
            self.tx_combo.clear()
            self.rx_combo.addItem("Keine Geräte – Windows erforderlich", None)
            self.tx_combo.addItem("Keine Geräte", None)
            self.show_error(str(exc))
            return
        self.error_line.hide()
        self.rx_devices, self.tx_devices = outputs, inputs
        for combo, devices in ((self.rx_combo, outputs), (self.listen_combo, outputs), (self.tx_combo, inputs)):
            combo.clear()
            combo.addItem("Bitte auswählen …", None)
            if combo is self.rx_combo:
                combo.addItem("Nur Netzwerkmonitor (ohne Wiedergabe)", MONITOR)
            for device_id, name in devices.items():
                combo.addItem(f"[{device_id}] {name}", device_id)
        rx_match = MONITOR if rx_name == "@monitor" else matching_device(outputs, rx_name)
        listen_match = matching_device(outputs, listen_name)
        if listen_match is not None:
            self.listen_combo.setCurrentIndex(self.listen_combo.findData(listen_match))
        tx_match = matching_device(inputs, tx_name)
        for combo, identifier in ((self.rx_combo, rx_match), (self.tx_combo, tx_match)):
            if identifier is not None:
                combo.setCurrentIndex(combo.findData(identifier))
        self.append_log(f"Audiogeräte: {len(outputs)} Wiedergabe / {len(inputs)} Aufnahme")
        self.update_tx_choice()

    @Slot()
    def update_tx_choice(self):
        self.tx_enable.setEnabled(self.thread is None and self.keyer_thread is None)
        self.tx_combo.setEnabled(self.thread is None and self.keyer_thread is None
                                 and self.tx_enable.isChecked())
        self.peer.setEnabled(self.thread is None and self.keyer_thread is None)

    def change_gain(self, direction, value):
        if self.thread is not None:
            gain = self.thread.rx_gain if direction == "rx" else self.thread.tx_gain
            gain.set_db(value)
        # Keep last chosen dB values, not the TX enable state.
        self.settings.setValue(direction + "_gain_db", value)

    def listen_changed(self, *_):
        db = self.listen_slider.value()
        muted = self.listen_mute.isChecked()
        self.listen_value.setText(f"{db} dB")
        monitor = self.thread.args.rx_listen if self.thread else None
        if monitor:
            monitor.gain.set_db(db)
            monitor.muted = muted
            if muted:
                self.monitor_meter.set_peak(0,False)
                self.monitor_meter.set_state("Stumm")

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
        if self.keyer_thread is not None and self.tx_enable.isChecked():
            raise ValueError("WinKeyer aktiv: TX-Audio muss ausgeschaltet bleiben.")
        tx = self.tx_combo.currentData() if self.tx_enable.isChecked() else None
        if self.tx_enable.isChecked() and tx not in self.tx_devices:
            raise ValueError("Bitte ein TX-Aufnahmegerät auswählen.")
        # Identical virtual cable endpoints can feed RX straight into TX.
        if tx is not None and rx != MONITOR and self.rx_devices[rx] == self.tx_devices[tx]:
            raise ValueError("RX und TX dürfen nicht dasselbe virtuelle Kabel verwenden.")
        listen = None
        if self.listen_enable.isChecked():
            index = self.listen_combo.currentData()
            if index not in self.rx_devices:
                raise ValueError("Bitte einen Ausgang für RX mithören wählen.")
            name = self.rx_devices[index]
            if index == rx or (tx is not None and name == self.tx_devices[tx]):
                raise ValueError("Separaten Monitorausgang wählen. RX und TX dürfen nicht zurückgekoppelt werden.")
            listen = RxMonitor(index, name, self.listen_slider.value(), self.listen_mute.isChecked())
        return argparse.Namespace(
            rx_listen=listen,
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
        if self.thread is not None or self.closing:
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
        self.lock_devices(False)
        self.peer.setEnabled(False)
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
        monitor = self.thread.args.rx_listen
        if monitor:
            level = monitor.take_peak()
            self.monitor_meter.set_input_peak(s["rx_peak"],s["rx_ok"])
            self.monitor_meter.set_peak(level,s["rx_ok"] and not monitor.error)
            self.monitor_meter.set_state("Fehler" if monitor.error else "Stumm" if monitor.muted
                                         else "Aktiv" if s["rx_ok"] else "Warte",
                                         "#a82d32" if monitor.error else "#226b9b")
            self.listen_status.setToolTip(monitor.error)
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
        self.stats.setStyleSheet("color:"+status_color("#a82d32",self.dark) if s["under"] or s["dropframes"] else "")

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
        self.monitor_meter.set_peak(0,False)
        self.monitor_meter.set_state("Aus")
        self.monitor_meter.set_input_peak(None,False)
        self.listen_status.setToolTip("")
        self.lock_devices(True)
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

    def choose_vspe(self):
        path, _ = QFileDialog.getOpenFileName(self, "VSPEmulator.exe auswählen",
                                               self.vspe_exe.text(), "Programme (*.exe)")
        if path:
            self.vspe_exe.setText(path)

    def pair(self):
        return vspe.PortPair(f"COM{self.mrp_com.value()}", f"COM{self.bridge_com.value()}")

    def refresh_ports(self, *_):
        try:
            pair = self.pair()
            state = vspe.inspect_pair(pair, self.port_reader())
            text = {"ready": "COM-Ports vorhanden (VSPE)",
                    "partial": "Nur ein COM-Port vorhanden",
                    "missing": "COM-Paar noch nicht vorhanden"}[state]
            self.port_state.setText(text)
        except Exception as exc:
            self.port_state.setText(str(exc) or "COM-Ports nicht verfügbar")

    def set_keyer_state(self, text, color="#647485"):
        self.cw_color = color
        color = status_color(color,self.dark)
        self.keyer_state.setText(text)
        self.keyer_state.setStyleSheet("font-weight: 700; color: " + color + ";")

    @Slot()
    def start_keyer(self):
        if self.keyer_thread is not None or self.closing:
            return
        if self.thread is not None and self.thread.args.tx_device is not None:
            self.set_keyer_state("Zuerst Audio trennen, dann WinKeyer verbinden.", "#a82d32")
            return
        try:
            options = keyer_session.Options(
                host=engine.ipv4(self.peer.text().strip()), cat_port=self.cat_port.value(),
                pair=self.pair(), automatic=self.auto_com.isChecked(),
                vspe_exe=self.vspe_exe.text().strip(), live=self.live_keyer.isChecked(),
                wpm=self.default_wpm.value(), lead_ms=self.lead_ms.value(),
                hang_ms=self.hang_ms.value())
        except (ValueError, argparse.ArgumentTypeError) as exc:
            self.set_keyer_state(str(exc), "#a82d32")
            return
        self.tx_enable.setChecked(False)
        self.save_settings()
        self.keyer_failed = False
        worker = KeyerThread(options, self, self.keyer_runner)
        self.keyer_thread = worker
        self.update_tx_choice()
        self.keyer_config.setEnabled(False)
        self.live_keyer.setEnabled(False)
        self.port_state_refresh.setEnabled(False)
        self.keyer_start.setEnabled(False)
        self.keyer_stop.setEnabled(True)
        self.set_keyer_state("Verbinde / COM-Ports prüfen …")
        worker.message.connect(self.append_log)
        worker.snapshot.connect(self.keyer_status)
        worker.ready.connect(self.keyer_ready)
        worker.failure.connect(self.keyer_failure)
        worker.finished.connect(self.keyer_finished)
        worker.start()

    @Slot()
    def keyer_ready(self):
        if self.keyer_thread is None or self.keyer_thread.stop_event.is_set():
            return
        self.refresh_ports()
        mode = "CAT" if self.keyer_thread.options.live else "Simulation"
        self.set_keyer_state(f"{mode}: bereit · warte auf MRP40", "#237c54")

    @Slot(object)
    def keyer_status(self, values):
        if self.keyer_thread is None or self.keyer_thread.stop_event.is_set():
            return
        opened, active, seen_tx, fault, wpm = values
        mode = "CAT" if self.keyer_thread.options.live else "SIM"
        if fault:
            self.set_keyer_state(f"{mode}: Störung · MRP40-Puffer löschen", "#a82d32")
        elif active:
            self.set_keyer_state(f"{mode}: {'TX' if seen_tx else 'Start …'} · {wpm} WPM", "#a82d32")
        elif opened:
            self.set_keyer_state(f"{mode}: MRP40 bereit · {wpm} WPM", "#237c54")
        else:
            self.set_keyer_state(f"{mode}: warte auf MRP40 · {wpm} WPM", "#a47721")

    @Slot(str)
    def keyer_failure(self, error):
        self.keyer_failed = True
        self.set_keyer_state(error, "#a82d32")
        self.append_log("WINKEYER FEHLER: " + error)

    @Slot()
    def stop_keyer(self):
        if self.keyer_thread is not None:
            self.keyer_stop.setEnabled(False)
            self.set_keyer_state("Stoppe / RX-Freigabe …")
            self.keyer_thread.stop()

    @Slot()
    def keyer_finished(self):
        worker = self.keyer_thread
        self.keyer_thread = None
        if worker is not None:
            worker.deleteLater()
        self.keyer_config.setEnabled(True)
        self.live_keyer.setEnabled(True)
        self.port_state_refresh.setEnabled(True)
        self.keyer_start.setEnabled(True)
        self.keyer_stop.setEnabled(False)
        self.update_tx_choice()
        self.live_keyer.setChecked(False)
        if not self.keyer_failed:
            self.set_keyer_state("Getrennt")
        self.refresh_ports()
        self.save_settings()
        if self.closing:
            QTimer.singleShot(0, self.close)

    def closeEvent(self, event):
        if self.thread is not None or self.keyer_thread is not None:
            self.closing = True
            self.stop_session()
            self.stop_keyer()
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
    app.setStyleSheet(theme_style(False))
    window = MainWindow()
    window.show()
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
