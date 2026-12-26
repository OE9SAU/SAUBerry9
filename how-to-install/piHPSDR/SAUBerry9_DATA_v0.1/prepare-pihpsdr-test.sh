#!/bin/sh
set -eu
cd "$(dirname "$0")"
package=$(pwd)
base="$HOME/pihpsdr-af-test"
dest="$HOME/pihpsdr-data-v01-test"
test -d "$base/src"
test -f "$base/src/receiver.c"
test -f "$base/src/pulseaudio.c"
if [ -e "$dest" ]; then
    echo "$dest existiert bereits; wird NICHT überschrieben." >&2
    exit 1
fi
# Check before copying, since all other current modifications must survive.
(cd "$base"; git apply --check "$package/piHPSDR_DATA_RX_v0.1.patch")
cp -a "$base" "$dest"
cd "$dest"
git apply --check "$package/piHPSDR_DATA_RX_v0.1.patch"
git apply "$package/piHPSDR_DATA_RX_v0.1.patch"
make -j2 PROGRAM=pihpsdr-sauberry9-data-v01 pihpsdr-sauberry9-data-v01
ldd ./pihpsdr-sauberry9-data-v01 | grep 'libpulse-simple'
echo "Testversion gebaut: $dest/pihpsdr-sauberry9-data-v01"
