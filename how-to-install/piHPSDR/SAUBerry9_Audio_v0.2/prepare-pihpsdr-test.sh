#!/bin/sh
set -eu
cd "$(dirname "$0")"
package=$(pwd)
base="$HOME/pihpsdr-data-v01-test"
dest="$HOME/pihpsdr-audio-v02-test"
program=pihpsdr-sauberry9-audio-v02
if [ -e "$dest" ]; then
    echo "Ziel $dest existiert bereits; wird NICHT überschrieben." >&2
    exit 1
fi
test -x "$base/pihpsdr-sauberry9-data-v01"
grep -qF '#include "sauberry_data_rx.h"' "$base/src/receiver.c"
(cd "$base"; git apply --check "$package/piHPSDR_Audio_v0.2.patch")
cp -a "$base" "$dest"
cd "$dest"
git apply --check "$package/piHPSDR_Audio_v0.2.patch"
git apply "$package/piHPSDR_Audio_v0.2.patch"
sh "$package/tests/run.sh" "$dest/src"
make -j2 PROGRAM="$program" "$program"
ldd "./$program" | grep 'libpulse-simple'
if ldd "./$program" | grep -q 'not found'; then
    echo 'Fehlende Shared Libraries; nicht starten.' >&2
    exit 1
fi
echo "Testversion gebaut: $dest/$program"
echo "Autostart, Desktop, Dienste und ursprüngliche Installation unverändert."
