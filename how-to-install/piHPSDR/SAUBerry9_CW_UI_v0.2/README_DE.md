# SAUBerry9 CW UI v0.2
OE9SAU · 23.12.2026
Upgrade der auf dem Raspberry Pi kompilierten und sichtbar getesteten CW UI v0.1.

## Änderungen
- Zwei Zeilen über die volle Displaybreite, je 20 px Monospace-Schrift.
- 56 px Gesamthöhe; Wortumbruch, neueste zwei Zeilen sichtbar. Wie bisher dunkelgrau/weiß, kein WPM-/Ton-Zusatz.
- Bei jeder erkannten Änderung der RX-Frequenz VFO A (normal und CTUN) wird der gesamte Textpuffer sofort beim nächsten GUI-Tick gelöscht. Erkennung also unabhängig vom Eingabegerät (RBC-VFO-Encoder, Maus/Touch oder CAT). AF, RF-Gain usw. lösen keinen Reset aus; RIT ist nicht Teil dieses Vergleichs.
- Auch der Wechsel CWL <-> CWU löscht die alte Sitzung.
- Decoder und Audioaufnahme der alten Station werden beendet, damit bereits gepufferte Zeichen nicht erneut erscheinen. Nach 350 ms ohne Frequenzänderung wird die bewährte CW-Engine v0.7 mit neuer Aufnahme gestartet; GUI-Tick 100 ms. Während schnellen Abstimmens bleibt die Zeile leer.
- Aus-/Einblenden bei Nicht-CW/CW, konsequent RX1/VFO A, AF-unabhängiger DATA-Bus und TX-Behandlung bleiben wie bisher.

## Installation – separate Testversion
Voraussetzung: /home/pi/pihpsdr-cw-v01-test (kompilierte erste CW UI) und der kompilierte Decoder v0.7.
ZIP nach /home/pi kopieren, dann:

```bash
clear
cd /home/pi
unzip SAUBerry9_CW_UI_v0.2.zip
cd SAUBerry9_CW_UI_v0.2
sha256sum -c SHA256SUMS
bash prepare-pihpsdr-test.sh
```

Der Patch wird auf der v0.1 geprüft, danach wird nur eine neue Kopie
`/home/pi/pihpsdr-cw-v02-test` verändert und kompiliert. Original,
v0.1, Autostart und Desktop-Verknüpfungen bleiben unverändert.

## Start
Vorher laufendes piHPSDR regulär schließen (RX, WSJT-X Enable Tx AUS).
**Radioberry-Dienst nicht neu starten**, sofern er funktioniert.

```bash
clear
cd /home/pi/pihpsdr-cw-v02-test
./start-cw-test.sh
```

## Test
1. CWL/CWU auf VFO A, Zwei-Zeilen-Bereich erscheint unter dem Wasserfall.
2. Empfang beobachten: Wortumbruch, zweizeilig, bei längerem Text scrollt die obere Zeile weg.
3. VFO-Encoder drehen: beide Zeilen leer. Nach kurzem Stillstand neuer Text.
4. AF drehen: Text bleibt, Decodierung wie zuvor unabhängig vom AF.
5. Auf USB wechseln: Zeilen verschwinden. Danach wieder CWL/CWU.
6. ATU, PA-Messung, RBC und FT8 wie zuvor prüfen, bevor Autostart geändert wird.

## Lokale Prüfung
Patch-Anwendung auf lokalem v0.1-Referenzquellcode und exakter Vergleich
mit der v0.2-Arbeitskopie erfolgreich. VFO-Reset-/Debounce- und
Textpuffertests mit C11 erfolgreich. Pango-Layout mit 20 px Monospace
bei 640, 800 und 1024 px Breite: letzte zwei Zeilen jeweils 48 px,
passend in 56 px mit je 4 px Rand. Vollständiger GTK/WDSP-Build und
Live-Abstimmung erst auf dem Raspberry Pi. Keine Änderung der Decoder-
Algorithmen, keine neue RF/TX-Funktion.
