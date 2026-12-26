# SAUBerry9 CW UI v0.1
OE9SAU · 23.12.2026 · Erste piHPSDR-Testintegration des CW-Decoders v0.7

## Funktionsumfang
- Vollbreite Textzeile (800 px am vorhandenen Touchdisplay), direkt unter RX-Panadapter/Wasserfall.
- 32 px Höhe, 20 px Monospace-Schrift, dunkelgrau mit weißem Text.
- Automatisch sichtbar in CWL/CWU bei aktivem RX1 / VFO A. In anderen Betriebsarten verschwindet die Zeile und der Platz wird an die RX-Anzeige zurückgegeben.
- Neueste Zeichen bleiben rechts sichtbar; begrenzter Hintergrundpuffer. Keine WPM-/Ton-/Statistikanzeige, keine Textkorrektur.
- Verwendet den bereits kompilierten, unveränderten Decoder v0.7 mit `--wide --pitch auto --bandwidth 100`. DATA-RX-Monitor, 48 kHz S16LE Mono. AF-unabhängig, kein eigener VBAN-Stream.
- GIO startet und überwacht zwei getrennte Subprozesse (parec und cwdecoder), keine Shell. Nichtblockierender Textabruf alle 100 ms; keine Decoderarbeit im GTK- oder RX-DSP-Thread. Bei Ausfall Wiederanlauf nach 3 Sekunden, bei Moduswechsel Stopp. Während TX bleibt das Layout stabil und es werden keine Zeichen angezeigt, die während TX eingelesen wurden. Das vorhandene DATA-Audio wird wie zuvor bei TX stummgeschaltet.
- Bei Linux-Prozessende sollen beide Kinder auch bei abruptem Abbruch beendet werden (PDEATHSIG). Kein PTT, CAT, Sendelogik oder Keyer hinzugefügt.

## Installation als separate Testversion
Die funktionierende Version `/home/pi/pihpsdr-data-v01-test` und die Originalinstallation bleiben erhalten. Voraussetzung: `/home/pi/SAUBerry9_CW_Decoder_v0.7` mit dem bereits getesteten Quellcode, DATA/VBAN-Dienste und PulseAudio/PipeWire wie bisher. Die bestehende Audio-Auswahl kann übernommen werden; der Patch verändert sie nicht.

ZIP nach /home/pi kopieren.

```bash
clear
cd /home/pi
unzip SAUBerry9_CW_UI_v0.1.zip
cd SAUBerry9_CW_UI_v0.1
sha256sum -c SHA256SUMS
bash prepare-pihpsdr-test.sh
```

Der Patch wird vor dem Kopieren geprüft. Er enthält nur die GUI-/Prozessintegration und Makefile-Abhängigkeiten; ATU, PA-Messung, AF/RBC und DATA-RX bleiben unverändert. Kein make install, kein Autostart-Umschalten. Falls der Build fehlschlägt, bitte die Fehlermeldung posten; das Testverzeichnis wird nicht automatisch überschrieben.

## Start
WSJT-X Enable Tx AUS, vorhandenes piHPSDR regulär schließen, sofern noch offen. Keinen Decoder parallel starten. Anschließend:

```bash
clear
sudo systemctl restart radioberry.service
cd /home/pi/pihpsdr-cw-v01-test
./start-cw-test.sh
```

## Test am echten Gerät
1. USB/LSB/DIGU/DIGL: keine CW-Zeile.
2. CWL/CWU in RX1: Zeile erscheint in voller Breite; die restlichen Regler bleiben sichtbar.
3. CW-Signal bei ca. 600–750 Hz hören und Text prüfen. AF bis Mute verstellen: DATA-Decoder darf davon nicht abhängen.
4. Zurück auf USB: Zeile verschwindet. Erneut CWL: neue Sitzung.
5. Erst nach RX-Test bei zulässigem Betrieb TX/RX mit Taster bzw. Keyer testen. Kein automatischer TX durch Decoder.
6. ATU-Popup, PA-Anzeige, RBC und FT8 erneut prüfen.
7. piHPSDR regulär schließen: kein eigener parec-/cwdecoder-Prozess soll weiterlaufen.

Rückfall: Testversion regulär schließen. Autostart und Desktop-Verknüpfungen bleiben auf der bisherigen Version. Bei Bedarf Radioberry-Dienst neu starten und das bisherige Startscript verwenden.

## Prüfumfang
Der Patch wurde auf lokal vorhandenen Referenzdateien (DATA v0.1 / ATU Popup v0.4) geprüft. Ein vollständiger GTK/WDSP-Build ist erst auf dem Raspberry Pi möglich; in der Entwicklungsumgebung fehlen GTK-/WDSP-Entwicklungsdateien. Display und Modus-/TX-Umschaltung sind noch ein Hardwaretest, keine bestätigte Live-Funktion.
Die Textpuffer-Tests und die v0.7-Regressionstests liefen lokal. Ein synthetischer 747-Hz-CW-Datenstrom durch eine GIO-Pipeline zum unveränderten Decoder ergab exakt CQ CQ DE OE9SAU K. Das testet das Prinzip der Prozess-/Audioverbindung, nicht den live laufenden GTK-C-Code.
