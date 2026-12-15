#!/bin/bash
# 14.12.2026 | OE9SAU | Nur RA abfragen, keine Werte setzen
set -eu
for pair in 14:43 48:99; do
    read -rp "RF am Touch auf ${pair%:*} dB stellen und Enter drücken. "
    exec 3<>/dev/tcp/127.0.0.1/19090
    printf 'RA;' >&3
    IFS= read -r -t 2 -d ';' reply <&3 || { echo "Keine vollständige CAT-Antwort"; exit 1; }
    exec 3>&-
    echo "Ist: $reply;  Soll: RA${pair#*:}00;"
done
