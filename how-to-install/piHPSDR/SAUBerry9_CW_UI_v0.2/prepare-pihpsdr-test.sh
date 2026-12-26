#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
package=$PWD
base="$HOME/pihpsdr-cw-v01-test"
dest="$HOME/pihpsdr-cw-v02-test"
program=pihpsdr-sauberry9-cw-v02
decoder="$HOME/SAUBerry9_CW_Decoder_v0.7"
if [[ -e "$dest" ]]; then
    echo "$dest existiert bereits; wird NICHT überschrieben." >&2
    exit 1
fi
test -x "$base/pihpsdr-sauberry9-cw-v01"
grep -qF '#include "sauberry_data_rx.h"' "$base/src/receiver.c"
grep -qF 'atu_popup_wrap(fixed)' "$base/src/radio.c"
command -v parec >/dev/null
command -v pactl >/dev/null
pkg-config --exists gtk+-3.0 gio-2.0
test -x "$decoder/cwdecoder"
(cd "$base"; git apply --check "$package/piHPSDR_CW_UI_v0.2.patch")
cp -a "$base" "$dest"
cd "$dest"
git apply "$package/piHPSDR_CW_UI_v0.2.patch"
test_bin=$(mktemp /tmp/sb9-cw-text.XXXXXX)
trap 'rm -f -- "$test_bin"' EXIT
cc -std=c11 -O2 -Wall -Wextra -Werror -I src "$package/tests/test_text.c" -o "$test_bin"
"$test_bin"
cc -std=c11 -O2 -Wall -Wextra -Werror -I src "$package/tests/test_tune.c" -o "$test_bin"
"$test_bin"
# The copied object cache is retained as in the previous test builds.
make -j2 PROGRAM="$program" "$program"
if ldd "./$program" | grep -q 'not found'; then
    echo 'Fehlende Shared Libraries, nicht starten.' >&2
    exit 1
fi
install -m 755 "$package/start-cw-test.sh" "$dest/start-cw-test.sh"
echo "Testversion gebaut: $dest/$program"
echo 'Original, Autostart, Desktop und Dienste unverändert.'
