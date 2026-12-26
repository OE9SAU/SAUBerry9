# piHPSDR für RBC 2.4.2

> **Aktueller Stand:** [Installation CW UI v0.2 / RBC 2.4.7 / DATA-Audio](current/README.md). Die nachstehende RA-Rundung ist weiterhin Voraussetzung der Patchkette; der restliche Leitfaden dokumentiert die ursprüngliche Basis.

15.12.2026 | OE9SAU | RA liest RX1-Gain aus und rundet in beiden Richtungen.
Basis [DL1YCF Rel-2.3, 77bb7f0](https://github.com/dl1ycf/pihpsdr/blob/77bb7f0/src/rigctl.c).
Die Änderung betrifft nur die RF-Gain-Umrechnung in rigctl.c.

## Installation auf dem Raspberry Pi 4

piHPSDR schließen. Im Hauptordner von SAUBerry9 ausführen.

```bash
cd how-to-install/piHPSDR
sudo systemctl stop rbc-comm.service
bash install.sh
```

Der Installer benötigt eine gebaute Installation unter /home/pi/pihpsdr
und deren Build-Abhängigkeiten. Er akzeptiert die originale rigctl.c
oder die beiliegende Fassung. Bei anderen Änderungen zuerst vergleichen.
Das Skript sichert den Programmordner und vorhandene Benutzereinstellungen
unter ~/backup_RF_DATUM_UHRZEIT_XXXX. Es baut eine separate Kopie mit
`make -j2 GPIO=OFF SATURN=OFF` und übernimmt nach erfolgreichem Build
src/rigctl.c und pihpsdr. RBC und Autostart bleiben unverändert.

## Test

piHPSDR starten, Empfang prüfen und CAT auf Port 19090 aktivieren.
Im selben Terminal ausführen.

```bash
bash pruefen.sh
sudo systemctl start rbc-comm.service
```

Bei 14 dB muss RA4300; erscheinen, bei 48 dB RA9900;.
Anschließend bei 14 dB eine Raste nach rechts drehen und 15 dB prüfen.

## Rückweg

piHPSDR schließen. Den ausgegebenen Sicherungspfad bei der Abfrage einfügen.

```bash
read -r -p "Sicherungspfad " b
cd /home/pi/pihpsdr &&
cp -p "$b/pihpsdr/src/rigctl.c" src/rigctl.c &&
cp -p "$b/pihpsdr/pihpsdr" ./pihpsdr
```

Danach piHPSDR starten und bei Bedarf den RBC-Dienst wieder starten.
