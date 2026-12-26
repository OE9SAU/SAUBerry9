#!/bin/sh
set -eu
cd "$HOME/pihpsdr-audio-v02-test"
if pgrep -a '^pihpsdr'; then
    echo 'Bitte zuerst die laufende piHPSDR-Instanz normal schließen (RX, WSJT-X Enable Tx AUS).' >&2
    exit 1
fi
export SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 SAUBERRY9_DATA_RX=1
export SAUBERRY9_DATA_RX_SINK=sauberry_data_rx
export SAUBERRY9_DATA_RX_DB="${SAUBERRY9_DATA_RX_DB:--6}"
i=0
while [ "$i" -lt 30 ]; do
    if pactl list short sinks | awk '$2=="sauberry_data_rx"{d=1} $2=="sauberry_vban_rx"{v=1} END{exit !(d&&v)}' &&
       pactl list short sources | awk '$2=="sauberry_vban_tx"{v=1} END{exit !v}' &&
       pactl list short modules | awk '$2=="module-loopback" && /source=sauberry_data_rx\.monitor( |$)/ && /sink=sauberry_vban_rx( |$)/ {ok=1} END{exit !ok}'; then
        exec ./pihpsdr-sauberry9-audio-v02
    fi
    i=$((i+1)); sleep 1
done
echo 'DATA/VBAN-Geräte oder DATA->VBAN-Loopback fehlen. Keine Testinstanz gestartet.' >&2
exit 1
