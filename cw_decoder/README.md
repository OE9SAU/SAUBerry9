# SAUBerry9 CW Decoder

OE9SAU · aktueller Stand v0.7 · 23.12.2026

Lokaler CW-Empfangsdecoder (C/C++) mit SAUBerry9-DSP und HamFist-
Beam-Erkennung. Ein Empfangskanal, automatische Tonsuche, Wort-/Zeichenausgabe.
Keine TX-Funktion. Die Erkennung ist abhängig von Signal, Störungen und
Tastqualität; die Dekodierung ist nicht fehlerfrei.

- [Quellcode, Lizenz, Tests und Originalanleitung v0.7](SAUBerry9_CW_Decoder_v0.7/README_DE.md)
- [piHPSDR CW UI v0.2 (zweizeilig, VFO-Reset)](../how-to-install/piHPSDR/SAUBerry9_CW_UI_v0.2/README.md)
- [Aktueller Installationsstand](../how-to-install/piHPSDR/current/README.md)

Für einen alleinigen Konsolentest, nicht parallel zur GUI-Decoderanzeige:
```bash
clear
cd ~/SAUBerry9/cw_decoder/SAUBerry9_CW_Decoder_v0.7
sha256sum -c SHA256SUMS
make -j2
./run-live.sh --wide --pitch auto --bandwidth 100
```

CWL/CWU, CW-Pitch 600 Hz, Station mittig abstimmen. Audio vom lokalen
Monitor `sauberry_data_rx.monitor`, nicht von USB/AF und nicht von VBAN.
Die GUI-Integration erwartet den kompilierten Decoder unter
`/home/pi/SAUBerry9_CW_Decoder_v0.7/cwdecoder`; siehe Installationsstand.
