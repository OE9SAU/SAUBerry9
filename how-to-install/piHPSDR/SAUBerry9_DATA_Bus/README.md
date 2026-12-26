# SAUBerry9 – permanenter DATA-Audio-Bus

OE9SAU · 26.12.2026

Die beiden Dateien `data-audio.sh` und `sauberry9-data.service` entsprechen
dem am 26.12.2026 aus dem funktionierenden Raspberry Pi ausgelesenen Stand.
Der zusätzliche Installer kopiert diese Dateien, ohne den laufenden
Audiobetrieb umzustellen. Er wurde syntaktisch, nicht am Pi getestet.

## Audioaufbau

- piHPSDR DATA RX → `sauberry_data_rx` (48 kHz, Stereo).
- CW-Decoder liest `sauberry_data_rx.monitor` lokal, unabhängig von VBAN.
- Ein Loopback (100 ms) führt denselben DATA-Bus nach `sauberry_vban_rx`.
- VBAN-TX vom PC kommt als Mikrofonquelle `sauberry_vban_tx` an.
- Normale RX-Wiedergabe bleibt getrennt an der USB-Soundkarte. AF/Mute
  ändern den Pegel des DATA-Busses nicht. Keine zweite RX-0-Einspeisung.

## Installation

Voraussetzung ist [DATA v0.1 / VBAN](../SAUBerry9_DATA_v0.1/README.md).
Nur als Desktop-Benutzer `pi`, nicht mit sudo ausführen. Die USB-Karte
im Skript entspricht dem SAUBerry9-Aufbau; bei abweichender Hardware vor
Installation die Variable USB anhand von `pactl list short sinks` anpassen.
Keine gleichnamigen manuellen Test-Sinks/Loopbacks parallel betreiben:
Der Dienst verwaltet und entfernt Module mit genau diesen DATA-Namen.
Bei bestehender Installation nichts überschreiben.

```bash
clear
cd ~/SAUBerry9/how-to-install/piHPSDR/SAUBerry9_DATA_Bus
sha256sum -c SHA256SUMS
bash install-data.sh
systemctl --user enable --now sauberry9-data.service
```

Prüfen:
```bash
clear
systemctl --user is-active sauberry9-vban.service sauberry9-data.service
pactl list short sinks
pactl list short sources
pactl list short modules | grep -E 'sauberry_data_rx|sauberry_vban_rx'
```

Die [aktuelle piHPSDR-Startdatei](../SAUBerry9_CW_UI_v0.2/start-cw-test.sh)
wartet auf beide Audiogeräte und den Loopback. Den alten direkten
VBAN-Start aus DATA v0.1 nicht parallel dazu verwenden.
Zum Rückweg zuerst piHPSDR regulär schließen, dann den DATA-Dienst
deaktivieren (`systemctl --user disable --now sauberry9-data.service`).
Keine automatische PTT- oder HF-Funktion.
