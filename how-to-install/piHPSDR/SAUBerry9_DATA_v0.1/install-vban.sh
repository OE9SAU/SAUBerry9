#!/bin/sh
# Install only. Does not stop, restart or modify the existing audio system.
set -eu
cd "$(dirname "$0")"
peer=${1:-192.168.1.235}
python3 -c 'import ipaddress,sys; print("VBAN peer:", ipaddress.IPv4Address(sys.argv[1]))' "$peer"
case "$(id -u)" in 0) echo "Als Benutzer pi, ohne sudo ausführen." >&2; exit 1;; esac
for x in python3 pw-cli pactl ip systemctl; do command -v "$x" >/dev/null; done
mkdir -p "$HOME/.local/lib/sauberry9" "$HOME/.config/systemd/user" "$HOME/.config/sauberry9"
# Refuse to silently overwrite a different existing installation.
check_file() {
    if [ -e "$2" ] && ! cmp -s "$1" "$2"; then
        echo "Abweichende Datei vorhanden: $2 (bitte zuerst sichern/prüfen)" >&2; exit 1
    fi
}
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT HUP INT TERM
printf 'SAUBERRY9_VBAN_PEER=%s\n' "$peer" > "$tmp"
check_file vban/vban_service.py "$HOME/.local/lib/sauberry9/vban_service.py"
check_file vban/sauberry9-vban.service "$HOME/.config/systemd/user/sauberry9-vban.service"
check_file "$tmp" "$HOME/.config/sauberry9/vban.env"
install -m 755 vban/vban_service.py "$HOME/.local/lib/sauberry9/vban_service.py"
install -m 644 vban/sauberry9-vban.service "$HOME/.config/systemd/user/sauberry9-vban.service"
install -m 600 "$tmp" "$HOME/.config/sauberry9/vban.env"
systemctl --user daemon-reload
echo "Installiert, noch NICHT gestartet. Test-pw-cli und Loopback zuerst beenden."
