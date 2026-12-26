#!/bin/bash
# Install only; start explicitly after checking the existing audio routing.
set -euo pipefail
cd "$(dirname "$0")"
if [[ $(id -u) == 0 ]]; then
    echo "Als Desktop-Benutzer, ohne sudo ausführen." >&2
    exit 1
fi
command -v pactl >/dev/null
command -v systemctl >/dev/null
lib="$HOME/.local/lib/sauberry9"
units="$HOME/.config/systemd/user"
for pair in "data-audio.sh:$lib/data-audio.sh" "sauberry9-data.service:$units/sauberry9-data.service"; do
    src=${pair%%:*}
    dst=${pair#*:}
    if [[ -e "$dst" || -L "$dst" ]]; then
        if ! cmp -s -- "$src" "$dst"; then
            echo "Abweichende Datei $dst vorhanden; erst sichern und vergleichen." >&2
            exit 1
        fi
    fi
done
mkdir -p "$lib" "$units"
install -m 755 data-audio.sh "$lib/data-audio.sh"
install -m 644 sauberry9-data.service "$units/sauberry9-data.service"
systemctl --user daemon-reload
echo 'Installiert, noch nicht gestartet. Erst das Audio-Routing prüfen.'
