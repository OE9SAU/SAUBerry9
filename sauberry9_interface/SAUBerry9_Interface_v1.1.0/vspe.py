"""Non-destructive VSPE COM-pair preparation using the documented Windows CLI."""
from dataclasses import dataclass
import os
from pathlib import Path
import re
import shutil
import subprocess
import time


class PortError(RuntimeError):
    pass


class Cancelled(RuntimeError):
    pass


@dataclass(frozen=True)
class PortPair:
    host: str = "COM70"
    bridge: str = "COM71"

    def __post_init__(self):
        for name in (self.host, self.bridge):
            if not re.fullmatch(r"COM[1-9][0-9]{0,2}", name) or int(name[3:]) > 256:
                raise ValueError("COM-Port muss COM1 bis COM256 sein.")
        if self.host == self.bridge:
            raise ValueError("MRP40 und WinKeyer benötigen verschiedene COM-Ports.")


def enumerate_ports():
    from serial.tools import list_ports
    return {p.device.upper(): p for p in list_ports.comports()}


def is_vspe(info):
    description = " ".join(str(getattr(info, k, "") or "") for k in
                           ("description", "manufacturer", "hwid")).lower()
    return "eterlogic" in description or "vspe" in description


def inspect_pair(pair, ports):
    """Existing ports must be the configured VSPE endpoints, never physical COMs.

    Enumeration verifies presence and vendor, not the driver's internal wiring.
    The configured endpoints are the user's known paired COM port numbers.
    """
    present = [name for name in (pair.host, pair.bridge) if name in ports]
    for name in present:
        if not is_vspe(ports[name]):
            raise PortError(f"{name} ist belegt, aber kein Eterlogic-VSPE-Port.")
    if len(present) == 1:
        return "partial"
    return "ready" if len(present) == 2 else "missing"


def find_executable(explicit="", env=None):
    if explicit.strip():
        p = Path(explicit.strip().strip('"')).expanduser()
        if p.is_file() and p.name.lower() == "vspemulator.exe":
            return str(p.resolve())
        raise PortError("VSPE-Programmpfad ungültig. VSPEmulator.exe auswählen.")
    env = os.environ if env is None else env
    on_path = shutil.which("VSPEmulator.exe")
    if on_path:
        return str(Path(on_path).resolve())
    # Installer locations vary by VSPE version and Windows architecture.
    if os.name == "nt":
        import winreg
        key = r"SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\VSPEmulator.exe"
        for hive in (winreg.HKEY_CURRENT_USER, winreg.HKEY_LOCAL_MACHINE):
            for view in (0, winreg.KEY_WOW64_64KEY, winreg.KEY_WOW64_32KEY):
                try:
                    with winreg.OpenKey(hive, key, 0, winreg.KEY_READ | view) as k:
                        p = Path(winreg.QueryValueEx(k, None)[0].strip('"'))
                        if p.is_file():
                            return str(p.resolve())
                except OSError:
                    pass
    for root in dict.fromkeys(env.get(k, "") for k in
                              ("ProgramW6432", "ProgramFiles", "ProgramFiles(x86)", "LOCALAPPDATA")):
        if not root:
            continue
        base = Path(root)
        for folder in (base / "Eterlogic", base / "Eterlogic.com", base / "Enterlogic.com",
                       base / "VSPE", base / "Virtual Serial Ports Emulator",
                       base / "Programs" / "Eterlogic", base / "Programs" / "Eterlogic.com",
                       base / "Programs" / "VSPE"):
            if folder.is_dir():
                # Bounded by known installation folders; never recursively scan a drive.
                for path in folder.rglob("VSPEmulator.exe"):
                    if path.is_file():
                        return str(path.resolve())
        direct = base / "VSPEmulator.exe"
        if direct.is_file():
            return str(direct.resolve())
    raise PortError("VSPE nicht gefunden. Installieren oder VSPEmulator.exe in den Einstellungen auswählen.")


def create_command(exe, pair):
    # Source: Eterlogic command-line scenarios / devices initialization.
    # Do NOT use -delete_all, -stop or load an entire shared configuration.
    return [exe, f"-create_device=Pair;{pair.host[3:]};{pair.bridge[3:]};0",
            "-hide_splash", "-minimize"]


def ensure_pair(pair, *, automatic=True, executable="", stop_event,
                message=lambda s: None, ports=enumerate_ports, locate=find_executable,
                launch=subprocess.Popen, timeout=15):
    """Reuse or create ONLY the configured pair. Never delete or stop other devices.

    VSPE command-line pair creation requires a registered version. If that
    fails, the user may configure VSPE autostart once and reuse the pair.
    """
    if stop_event.is_set():
        raise Cancelled()
    state = inspect_pair(pair, ports())
    if state == "ready":
        message(f"VSPE: {pair.host} / {pair.bridge} vorhanden; wird übernommen.")
        return
    if state == "partial":
        raise PortError("Nur ein COM-Port vorhanden. Bestehende VSPE-Konfiguration prüfen; nichts geändert.")
    if not automatic:
        raise PortError("COM-Paar fehlt. Automatische VSPE-Erstellung aktivieren oder Paar in VSPE starten.")
    exe = locate(executable)
    if stop_event.is_set():
        raise Cancelled()
    # Recheck just before launching to avoid duplicates if VSPE autostart completes.
    state = inspect_pair(pair, ports())
    if state == "ready":
        message("COM-Paar inzwischen verfügbar.")
        return
    if state != "missing":
        raise PortError("COM-Paar inzwischen teilweise vorhanden; nichts geändert.")
    message(f"VSPE: Erstelle {pair.host} / {pair.bridge} im Hintergrund.")
    # No shell, no elevation, no driver download/installation.
    process = launch(create_command(exe, pair), cwd=str(Path(exe).parent))
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        if stop_event.is_set():
            raise Cancelled()
        if inspect_pair(pair, ports()) == "ready":
            message("VSPE: Beide COM-Ports verfügbar.")
            return
        if process.poll() not in (None, 0):
            raise PortError(f"VSPE meldet Fehler ({process.returncode}). Lizenz/Installation prüfen.")
        stop_event.wait(.25)
    raise PortError("COM-Paar nicht verfügbar. VSPE-Lizenz/Portbelegung prüfen; bei Bedarf Paar einmalig in VSPE speichern und Autostart aktivieren.")
