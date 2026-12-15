#!/bin/bash
# 15.12.2026 | OE9SAU | RA-Korrektur sichern, separat bauen und installieren
set -euo pipefail
pkg=$(cd "$(dirname "$0")" && pwd)
cd "${1:-/home/pi/pihpsdr}"
test -x ./pihpsdr && test -f src/rigctl.c || { echo "piHPSDR-Installation fehlt"; exit 1; }
if pgrep -x pihpsdr >/dev/null; then echo "Bitte piHPSDR schließen"; exit 1; fi
if ! cmp -s src/rigctl.c "$pkg/rigctl.c" && [[ $(git hash-object src/rigctl.c) != 8499a24a11ec0365f9238df2dbd99c317a611cf3 ]]; then
 echo "rigctl.c weicht von 77bb7f0 ab. Abbruch zum Schutz lokaler Änderungen."
 exit 1
fi
b=$(mktemp -d "$HOME/backup_RF_$(date +%Y%m%d_%H%M%S)_XXXX")
echo "Sicherung $b"
cp -a . "$b/pihpsdr"
if [[ -d "$HOME/.config/pihpsdr" ]]; then cp -a "$HOME/.config/pihpsdr" "$b/config"; fi
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cp -a "$b/pihpsdr" "$tmp/build"
(
 cd "$tmp/build"
 cp "$pkg/rigctl.c" src/rigctl.c
 make clean GPIO=OFF SATURN=OFF
 make -j2 GPIO=OFF SATURN=OFF
 test -x ./pihpsdr
)
if pgrep -x pihpsdr >/dev/null; then echo "piHPSDR läuft wieder, Abbruch"; exit 1; fi
cmp src/rigctl.c "$b/pihpsdr/src/rigctl.c"
cp "$tmp/build/src/rigctl.c" src/rigctl.c
cp -p "$tmp/build/pihpsdr" ./pihpsdr
echo "Fertig. piHPSDR starten und pruefen.sh ausführen."
