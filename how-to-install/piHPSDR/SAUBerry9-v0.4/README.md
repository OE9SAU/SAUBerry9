# SAUBerry9 – stabiler piHPSDR-Stand v0.4

> Diese Version ist die erprobte ATU/PA-Basis. Der [aktuelle Gesamtstand vom 26.12.2026](../current/README.md) ergänzt AF, DATA/VBAN und die zweizeilige CW UI. Die folgenden Versionen und Rückwege bleiben erhalten.

**OE9SAU · 19.12.2026 · Raspberry Pi 4 / Radioberry**

Dieser Stand wurde am SAUBerry9 praktisch getestet. Das ATU-Popup, seine
Messwertanzeige und die automatische Abstimmung einschließlich Abbruch
funktionieren laut Rückmeldung von OE9SAU. Hier werden die dazu verwendeten
Patches, Quellmodule und Tests gesichert, nicht eine Kopie des laufenden
Raspberry-Pi-Dateisystems.

## Versionen

| Komponente | Stand | Beschreibung |
| --- | --- | --- |
| piHPSDR | [DL1YCF 77bb7f022156b1360d39d5954edc3f98eabcd7fe](https://github.com/dl1ycf/pihpsdr/tree/77bb7f022156b1360d39d5954edc3f98eabcd7fe) | Basis; vorhandene RBC-2.4.2-/rigctl-Anpassung aus [dem Installationsordner](../README.md) bleibt erhalten |
| ATU-100 PIC18F26K22 | [I²C v0.3](../../../atu-100/ATU100_I2C_v0.3) | Original dl4jal v1.07 mit binärem Registerprotokoll |
| piHPSDR-ATU-Steuerung | [v0.2](SAUBerry9_piHPSDR_ATU_v0.2/) | Physischer ATU-Taster startet kontrolliertes TUNE |
| PA-Messung | [v0.1](SAUBerry9_PA_Measure_v0.1/) | MAX11613-Messbrücke, Vorlauf/Rücklauf/SWR/Temperatur |
| ATU-Popup | [v0.4](SAUBerry9_ATU_Popup_v0.4/) | Menüfarben, Titel SAUBerry9 ATU, verschiebbar, gespeicherte Position, L/C in µH/pF, C–L/L–C |

Die Paket-README-Dateien dokumentieren auch ihre ursprünglichen Testphasen.
Die späteren praktischen Rückmeldungen sind unten zusammengefasst.

## I²C-Architektur

Der Raspberry Pi nutzt `/dev/i2c-1` mit 50 kHz (am Gerät erprobt):

```ini
dtparam=i2c_arm=on,i2c_arm_baudrate=50000
```

| Adresse (7 Bit) | Teilnehmer | Zugriff |
| --- | --- | --- |
| 0x22 | Arduino Filters-Interface | bestehender Radioberry-Pfad |
| 0x30 | ATU-100, FW v0.3 | piHPSDR direkt; Snapshot + Prüfsumme |
| 0x34 | MAX11613 PA-Messbrücke | Radioberry-Daemon; Messwerte über Protocol 1 |

3,3-/5-V-Pegelwandler, geeignete Pull-ups und gemeinsame Masse sind Voraussetzung.
Keinen separaten ATU-Testmaster parallel zu piHPSDR betreiben. Der MAX11613
wird weiterhin nur vom Radioberry-Daemon gelesen. Keine zusätzlichen GPIOs,
UARTs, Arduino- oder PIC-Änderungen für das Popup v0.4 erforderlich.

ATU-Taster kurz: REQUEST_RF → TUNING → DONE/Fehler. Bei einem neuen gültigen
Ereignis und Automatikfreigabe startet piHPSDR seinen TUNE-Träger und beendet
nur den eigenen Träger bei Abschluss/Abbruch/Fehler. Normales piHPSDR-TUNE
startet den ATU nicht. Lange ATU-Tastendrücke und Setup bleiben lokal.

Das Popup wandelt die übertragenen L-/C-Relaismasken wie die Originalfirmware
in Nennwerte um: L × 0,06875 µH, C × 15,625 pF. LC=0: C–L; LC=1: L–C.
Es werden keine zusätzlichen Register benötigt. Das letzte gültige Match
bleibt mit SWR, Leistung, L, C und LC auch nach HF-Aus sichtbar. I²C-Fehler
werden weiterhin intern behandelt und protokolliert, nicht als Zähler im Popup.

## Wiederherstellung aus dem bekannten Original

Voraussetzung ist die funktionierende, gebaute Originalinstallation
`/home/pi/pihpsdr` mit den zu dieser Basis passenden lokalen RBC-Anpassungen.
Nur in einer neuen Kopie arbeiten; vorhandene Ordner nicht überschreiben.
Alle piHPSDR-Instanzen vorher normal beenden. Das folgende Beispiel setzt
voraus, dass dieser Ordner aus dem SAUBerry9-Repository als
`/home/pi/SAUBerry9-v0.4` verfügbar ist. Pfad andernfalls anpassen.

1. Prüfsummen der archivierten Patches kontrollieren:

   ```bash
   clear
   cd /home/pi/SAUBerry9-v0.4
   sha256sum -c SHA256SUMS
   ```

2. Neue separate Kopie erstellen und Patches nacheinander anwenden. Bei
   einem Fehler abbrechen und die Basis prüfen – nichts erzwingen.

   ```bash
   clear
   (
       set -e
       cd /home/pi
       test ! -e pihpsdr-popup-v04-test
       cp -a pihpsdr pihpsdr-popup-v04-test
       cd pihpsdr-popup-v04-test
       git rev-parse HEAD
       for patch in \
           /home/pi/SAUBerry9-v0.4/SAUBerry9_piHPSDR_ATU_v0.2/SAUBerry9_ATU_v0.2.patch \
           /home/pi/SAUBerry9-v0.4/SAUBerry9_PA_Measure_v0.1/SAUBerry9_PA_Measure_v0.1.patch \
           /home/pi/SAUBerry9-v0.4/SAUBerry9_ATU_Popup_v0.4/SAUBerry9_ATU_Popup_v0.4.patch
       do
           git apply --check "$patch"
           git apply "$patch"
       done
       make -j2 PROGRAM=pihpsdr-sauberry9-v04 pihpsdr-sauberry9-v04
   )
   ```

   Die vorhandenen Radioberry-Buildoptionen beibehalten (siehe [RBC-Installation](../README.md)).
   Kein `make install`. Der Komplettpatch v0.4 beinhaltet die Änderungen aus
   Popup v0.3; v0.3 nicht zusätzlich anwenden. Wer bereits v0.3 verwendet,
   nutzt ausschließlich `Update_v0.3_to_v0.4.patch` in einer Kopie davon.
   Der separate v0.3-Patch bleibt hier zur historischen Nachvollziehbarkeit.

3. Monitor-Modus prüfen (kein automatischer Träger):

   ```bash
   clear
   cd /home/pi/pihpsdr-popup-v04-test
   SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=monitor ./pihpsdr-sauberry9-v04
   ```

4. Erst nach erfolgreichem Monitortest am ausreichend belastbaren Dummyload
   mit geringer TUNE-Leistung und ohne 100-W-PA den Automatikmodus prüfen:

   ```bash
   clear
   cd /home/pi/pihpsdr-popup-v04-test
   SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 ./pihpsdr-sauberry9-v04
   ```

   Immer nur eine piHPSDR-Instanz betreiben. Nie die ursprüngliche
   Programmdatei durch die neue Binärdatei ersetzen.

## Desktop und Rückweg

Produktiv-Starter `Exec=/usr/bin/env SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 /home/pi/pihpsdr-popup-v04-test/pihpsdr-sauberry9-v04`,
`Path=/home/pi/pihpsdr-popup-v04-test`. Vorlage: [SAUBerry9.desktop](SAUBerry9.desktop).
Vor dem Umstellen vorhandenen Starter als `piHPSDR-Original.desktop` sichern
und den ursprünglichen `Exec`/`Path` belassen.
Rückkehr zur Originalinstallation: neue Version normal schließen und
Original-Starter starten. Die ursprüngliche Installation und `.props` bleiben
unverändert. `atu_popup_position.ini` wird im Arbeitsordner der jeweiligen
Instanz gespeichert. Persönliche `.props`, lokale Kalibrierparameter,
Binärdateien und Popup-Koordinaten gehören in eine **lokale** Sicherung,
nicht in dieses öffentliche Repository.

## Praktische Tests vom 18.–19.12.2026

- PIC v0.3: Arduino- und Raspberry-Pi-Kommunikation, RF-Timeout, Echo,
  Manueller Abbruch und Statusquittierung; lange Tastendrücke und Setup erhalten.
- 50-kHz-I²C-Bus: deutlich weniger Übertragungsfehler als vorher; vereinzelte
  fehlerhafte Snapshots wurden verworfen. Keine fehlerfreie Dauerübertragung behauptet.
- ATU-Automatik: manuelles TUNE am ATU, Träger-EIN/AUS, Abbruch am ATU und im
  Popup; normales piHPSDR-TUNE unabhängig, Setup ohne automatisches Senden.
- PA-Messung: Leistungsanzeige bei vergleichbarer Messung 8,9 W (piHPSDR)
  zu 8,5 W (ATU), Temperatur rund 22 °C. Diese Vergleiche sind kein kalibriertes
  Leistungsnormal; REV-Kennlinie, PA-Strom und Temperaturreferenz noch zu prüfen.
- Popup v0.4: kompiliert und am Gerät gestartet; Design/Position akzeptiert;
  L-/C-Werte passend zum ATU-LCD; Abbruchfunktion ebenfalls bestätigt.
- Lokaler Prüfstand: alle vorhandenen ATU-, PA-, Positions- und L/C-Tests
  bestanden. Die drei Patches ergeben nacheinander den gleichen Quellstand
  wie v0.3 plus Update v0.4. Patch-Kontexte und Rücknahme geprüft.

## Grenzen und nächste Schritte

Dieser Stand bedeutet einen praktisch erprobten Softwarestand, keine Freigabe
für unbeaufsichtigten HF-Betrieb oder eine validierte Schutzabschaltung.
TUNE-Leistung, Hardware-TX-Inhibit, Relais- und PA-Schutz sowie geeignete Last
müssen unabhängig geprüft werden. Software-Timeouts sind kein Hardware-Watchdog.

Offen: ANT1/ANT2-Umschaltung, BPF/LPF und Integration der 100-W-PA,
Kalibrierung der endgültigen PA-Messbrücke inklusive PA-Strom. Die Firmware
und Hardware dieser Baugruppen werden mit diesem piHPSDR-Stand nicht geändert.

Quelländerungen und Patches stehen unter der jeweiligen Lizenz der Originale;
piHPSDR: GPL-2.0 (bzw. spätere Version, soweit in der jeweiligen Datei erlaubt).
