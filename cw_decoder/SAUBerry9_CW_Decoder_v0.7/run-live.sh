#!/bin/bash
set -euo pipefail

DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE=${SAUBERRY9_CW_SOURCE:-sauberry_data_rx.monitor}

if [[ ! -x "$DIR/cwdecoder" ]]; then
    echo "Bitte zuerst in $DIR make ausführen." >&2
    exit 1
fi
if ! command -v parec >/dev/null || ! command -v pactl >/dev/null; then
    echo "parec/pactl fehlen (Paket pulseaudio-utils)." >&2
    exit 1
fi
if ! pactl list short sources | awk -v src="$SOURCE" '$2==src {found=1} END{exit !found}'; then
    echo "Audioquelle $SOURCE fehlt. sauberry9-data.service prüfen." >&2
    exit 1
fi
echo "SAUBerry9 CW Decoder v0.7: RX von $SOURCE" >&2
parec --raw --device="$SOURCE" --rate=48000 --channels=1 --format=s16le |
    "$DIR/cwdecoder" "$@"
