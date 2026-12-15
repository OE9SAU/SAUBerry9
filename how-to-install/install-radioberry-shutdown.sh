#!/usr/bin/env bash
# 15.12.2026 | OE9SAU | Bluetooth und UART auf GPIO14/15 deaktivieren
set -euo pipefail

exec python3 - "$@" <<'PY'
import argparse
import os
import pwd
import re
import shutil
import stat
import subprocess
import tempfile
import xml.etree.ElementTree as ET
from datetime import datetime
from pathlib import Path

START = "# BEGIN Radioberry GPIO shutdown"
END = "# END Radioberry GPIO shutdown"
GPIO_LINES = [
    "dtoverlay=disable-bt",
    "enable_uart=0",
    "dtoverlay=gpio-shutdown,gpio_pin=14,active_low=1,gpio_pull=up",
    "gpio=15=op,dl",
    "dtoverlay=gpio-poweroff,gpiopin=15",
]
OLD_LINES = {
    *GPIO_LINES,
    "dtoverlay=gpio-key,gpio=14,active_low=1,gpio_pull=2,keycode=408,label=KEY_RESTART",
}
BOOT_OPTIONS = ("plymouth.enable=0", "ignore_loglevel", "systemd.show_status=1")


def boot_config(original):
    lines = original.splitlines()
    if any(line.strip().startswith((START, END)) for line in lines):
        if lines.count(START) != 1 or lines.count(END) != 1 or lines.index(START) >= lines.index(END):
            raise ValueError("Unvollständiger Radioberry-Block in config.txt.")
        del lines[lines.index(START):lines.index(END) + 1]

    kept = []
    for line in lines:
        directive = re.sub(r"\s+", "", line.partition("#")[0])
        if directive.split(",")[0] in ("dtoverlay=miniuart-bt", "dtoverlay=pi3-miniuart-bt", "dtoverlay=uart0") or directive == "enable_uart=1":
            raise ValueError("UART-Konflikt. GPIO14/15 müssen für den Ausschalter frei sein.")
        if directive in OLD_LINES:
            continue
        if directive.startswith("dtoverlay=gpio-poweroff"):
            raise ValueError("Anderer gpio-poweroff-Eintrag vorhanden. Bitte config.txt prüfen.")
        kept.append(line)
    while kept and not kept[-1].strip():
        kept.pop()
    return "\n".join([*kept, "", START, "[all]", *GPIO_LINES, END]) + "\n"


def boot_cmdline(original):
    lines = original.strip().splitlines()
    if len(lines) != 1:
        raise ValueError("cmdline.txt muss genau eine Zeile mit Boot-Parametern enthalten.")
    if any(arg.split(",")[0] in ("console=serial0", "console=ttyAMA0", "console=ttyS0") for arg in lines[0].split()):
        raise ValueError("Serielle Konsole zuerst über raspi-config deaktivieren.")
    replaced = {"quiet", "splash", "plymouth.enable", "ignore_loglevel", "loglevel", "systemd.show_status"}
    args = [arg for arg in lines[0].split() if arg.partition("=")[0] not in replaced]
    if "console=tty1" not in args:
        args.append("console=tty1")
    return " ".join([*args, *BOOT_OPTIONS]) + "\n"


def labwc_config(original):
    parser = ET.XMLParser(target=ET.TreeBuilder(insert_comments=True))
    root = ET.fromstring(original, parser=parser)
    namespace = root.tag.partition("}")[0][1:] if root.tag.startswith("{") else ""
    if namespace:
        ET.register_namespace("", namespace)

    def tag(name):
        return f"{{{namespace}}}{name}" if namespace else name

    if root.tag not in (tag("openbox_config"), tag("labwc_config")):
        raise ValueError("Unbekanntes Labwc-XML-Format.")

    for parent in root.iter():
        for binding in parent.findall(tag("keybind")):
            if binding.get("key") == "XF86PowerOff":
                parent.remove(binding)
    keyboard = root.find(tag("keyboard"))
    if keyboard is None:
        keyboard = ET.SubElement(root, tag("keyboard"))
    binding = ET.SubElement(keyboard, tag("keybind"), key="XF86PowerOff", onRelease="yes")
    action = ET.SubElement(binding, tag("action"), name="Execute")
    ET.SubElement(action, tag("command")).text = "systemctl poweroff"
    ET.indent(root, space="  ")
    return '<?xml version="1.0" encoding="UTF-8"?>\n' + ET.tostring(root, encoding="unicode") + "\n"


def shutdown_hook(delay):
    return (
        "#!/bin/sh\n"
        '[ "$1" = poweroff ] || exit 0\n'
        "timeout 2 chvt 1 2>/dev/null || true\n"
        f"echo 'Strom aus in {delay} Sekunden.' > /dev/tty1\n"
        f"sleep {delay}\n"
    )


def apply(path, content, owner, mode, boot_file=False):
    if path.exists() and path.read_text() == content:
        if boot_file or stat.S_IMODE(path.stat().st_mode) == mode:
            print(f"Bereits eingerichtet: {path}")
            return

    if path.exists():
        stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
        backup = path.with_name(path.name + ".bak-" + stamp)
        shutil.copy2(path, backup)
        if not boot_file:
            attrs = path.stat()
            os.chown(backup, attrs.st_uid, attrs.st_gid)
            os.chmod(backup, stat.S_IMODE(attrs.st_mode) & 0o666)
        print(f"Sicherung: {backup}")

    fd, temporary = tempfile.mkstemp(prefix=".radioberry-", dir=path.parent)
    try:
        with os.fdopen(fd, "w") as out:
            out.write(content)
            out.flush()
            if not boot_file:
                os.fchmod(out.fileno(), mode)
                os.fchown(out.fileno(), *owner)
            os.fsync(out.fileno())
        os.replace(temporary, path)
    finally:
        Path(temporary).unlink(missing_ok=True)
    print(f"Eingerichtet: {path}")


def disable_bluetooth():
    units = ("bluetooth.service", "hciuart.service")
    states = []
    for unit in units:
        state = subprocess.run(["systemctl", "is-enabled", unit], capture_output=True, text=True)
        active = subprocess.run(["systemctl", "is-active", unit], capture_output=True, text=True)
        states.append(f"{unit} {state.stdout.strip() or 'unknown'} {active.stdout.strip() or 'unknown'}")
    with tempfile.NamedTemporaryFile(mode="w", dir="/root", prefix=datetime.now().strftime("bluetooth-%Y%m%d-%H%M%S-"), delete=False) as out:
        print(*states, sep="\n", file=out)
        print(f"Bluetooth-Dienstestatus gesichert in {out.name}")
    for unit in units:
        if subprocess.check_output(["systemctl", "show", "-p", "LoadState", "--value", unit], text=True).strip() == "loaded":
            subprocess.run(["systemctl", "disable", "--now", unit], check=True)
        subprocess.run(["systemctl", "mask", unit], check=True)


def main():
    parser = argparse.ArgumentParser(description="Bluetooth abschalten, GPIO-Ausschalten und Bootmeldungen für den Radioberry-Pi.")
    parser.add_argument("--delay", type=int, default=5, choices=range(1, 61), metavar="SEKUNDEN",
                        help="Pause am Ende des Ausschaltens, 1 bis 60 Sekunden (Standard: 5)")
    parser.add_argument("--user", default=os.environ.get("SUDO_USER"), help="Labwc-Benutzer (Standard: sudo-Aufrufer)")
    args = parser.parse_args()
    if os.geteuid() != 0:
        parser.error("Bitte mit sudo starten.")
    if not args.user or args.user == "root":
        parser.error("Bitte mit --user den Desktop-Benutzer angeben, z. B. --user pi.")

    user = pwd.getpwnam(args.user)
    owner = (user.pw_uid, user.pw_gid)
    boot = next((p for p in (Path("/boot/firmware"), Path("/boot"))
                 if (p / "config.txt").is_file() and (p / "cmdline.txt").is_file()), None)
    if boot is None:
        raise ValueError("config.txt und cmdline.txt für Raspberry Pi OS wurden nicht gefunden.")
    config = boot / "config.txt"
    cmdline = boot / "cmdline.txt"

    desktop = Path(user.pw_dir) / ".config" / "labwc" / "rc.xml"
    default = Path("/etc/xdg/labwc/rc.xml")
    if not default.is_file():
        raise ValueError("Die Labwc-Systemkonfiguration fehlt. Bitte zuerst Raspberry Pi OS mit Labwc einrichten.")
    hook = Path("/lib/systemd/system-shutdown/radioberry-hdmi-pause")
    earlier_hook = hook.with_name("hdmi-pause")
    if earlier_hook.is_file():
        if hook.exists():
            raise ValueError("Zwei HDMI-Pausen vorhanden. Bitte /lib/systemd/system-shutdown prüfen.")
        hook = earlier_hook
        expected = earlier_hook.read_text()
        if not ("chvt 1" in expected and re.search(r"^sleep \d+$", expected, re.M)):
            raise ValueError(f"{earlier_hook} existiert bereits und wurde nicht als bisherige HDMI-Pause erkannt.")

    # Alle Eingaben prüfen, bevor eine Datei geschrieben wird.
    if not (boot / "overlays/disable-bt.dtbo").is_file():
        raise ValueError("Das Boot-Overlay disable-bt.dtbo fehlt.")
    config_text = boot_config(config.read_text())
    cmdline_text = boot_cmdline(cmdline.read_text())
    try:
        desktop_text = labwc_config((desktop if desktop.exists() else default).read_text())
    except ET.ParseError as error:
        raise ValueError(f"Ungültiges XML in der Labwc-Konfiguration: {error}") from error

    for folder in (desktop.parent.parent, desktop.parent):
        if not folder.exists():
            folder.mkdir()
            os.chown(folder, *owner)
    apply(desktop, desktop_text, owner, 0o644)
    apply(hook, shutdown_hook(args.delay), (0, 0), 0o755)
    apply(cmdline, cmdline_text, None, None, boot_file=True)
    apply(config, config_text, None, None, boot_file=True)
    disable_bluetooth()
    print(f"Fertig. Ausschaltpause: {args.delay} Sekunden. Einmal mit sudo reboot neu starten.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, ValueError, subprocess.CalledProcessError) as error:
        raise SystemExit(f"Installation abgebrochen: {error}")
PY
