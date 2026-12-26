#!/bin/bash

BUS=sauberry_data_rx
VBAN=sauberry_vban_rx
USB=alsa_output.usb-C-Media_Electronics_Inc._USB_Audio_Device-00.analog-stereo

find_module() {
    pactl list short modules 2>/dev/null |
        awk -v type="$1" -v arg="$2" \
        '$2==type && index($0,arg) {print $1}'
}

remove_loopback() {
    for id in $(find_module module-loopback "source=$BUS.monitor "); do
        pactl unload-module "$id" 2>/dev/null || true
    done
}

cleanup() {
    remove_loopback
    for id in $(find_module module-null-sink "sink_name=$BUS "); do
        pactl unload-module "$id" 2>/dev/null || true
    done
}

trap cleanup EXIT
trap 'exit 0' TERM INT

LAST_VBAN=""

while true; do
    if ! pactl info >/dev/null 2>&1; then
        sleep 3
        continue
    fi

    if ! pactl list short sinks | awk -v n="$BUS" \
        '$2==n {ok=1} END {exit !ok}'; then
        pactl load-module module-null-sink \
            sink_name="$BUS" rate=48000 channels=2 \
            sink_properties=device.description=SAUBerry9_DATA_RX
    fi

    DEFAULT=$(pactl get-default-sink)
    if [[ "$DEFAULT" == "$BUS" || "$DEFAULT" == "$VBAN" ]]; then
        pactl set-default-sink "$USB"
    fi

    VBAN_ID=$(pactl list short sinks | awk -v n="$VBAN" '$2==n {print $1; exit}')

    if [[ "$VBAN_ID" != "$LAST_VBAN" ]]; then
        remove_loopback
        LAST_VBAN="$VBAN_ID"
    fi

    if [[ -n "$VBAN_ID" ]] &&
       [[ -z "$(find_module module-loopback "source=$BUS.monitor ")" ]]; then
        pactl load-module module-loopback \
            source="$BUS.monitor" \
            sink="$VBAN" \
            latency_msec=100 \
            source_dont_move=true \
            sink_dont_move=true
    fi

    sleep 3
done
