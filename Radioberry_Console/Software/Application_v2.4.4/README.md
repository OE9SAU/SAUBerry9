# SAUBerry9 – Radioberry Console Application v2.4.4

20.12.2026 · OE9SAU

## Änderungen gegenüber v2.4.3

- AF-Drucktaster (KM17) schaltet die Lautstärke stumm und stellt beim nächsten Druck den vorherigen Pegel wieder her.
- Aktueller AF-Wert wird mit `ZZAX;` abgefragt, Mute erfolgt mit `ZZAX-40;` (-40 dB, Minimum der SAUBerry9-AF-Skalierung).
- Drehung am AF-Encoder verwirft den Restore-Wert und regelt ab dem aktuellen Pegel. Ohne bekannten Restore-Wert wird bei bereits erreichtem Minimum keine willkürliche Lautstärke eingestellt.
- Legacy-Modus `-l` für ZZAG bleibt verfügbar.
- Bestehende Tastenbelegung und GPIO20 bleiben unverändert.

Voraussetzung für die dB-Steuerung ist die bereits installierte [SAUBerry9 piHPSDR AF-Gain-Erweiterung](../../../how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md). Für den neuen Drucktaster wird die passende [Pico-Firmware AF_Mute_v0.1](../Firmware/AF_Mute_v0.1/README.md) benötigt. GPIO21 (Pico-Pin 27) gegen GND (Pin 28).

## Installation und Test

Die bisherige Anwendung v2.4.3 und die bisher verwendete UF2 als Rückfallebene behalten. Einen Checkout des Repositories anlegen, falls noch nicht vorhanden:

```bash
clear
cd /home/pi
git clone https://github.com/OE9SAU/SAUBerry9.git
```

Bei vorhandenem Checkout stattdessen den neuen Stand mit Git holen. Den neuen Anwendungsordner getrennt von der laufenden Version ablegen, z. B. so (Zielordner muss noch frei sein):

```bash
clear
cd /home/pi
cp -a SAUBerry9/Radioberry_Console/Software/Application_v2.4.4 rbc_comm_v2.4.4
cd rbc_comm_v2.4.4
sha256sum -c SHA256SUMS
sh tests/run.sh
make -B rbc_comm
./rbc_comm -v
```

Vor dem Firmwarewechsel den Dienst stoppen. Die fertige [RadioBerry_Console_v2.4.4.uf2](../Firmware/bin/RadioBerry_Console_v2.4.4.uf2) herunterladen und gemäß Firmware-README flashen; alternativ selbst kompilieren. piHPSDR mit aktivem RIGCTL auf TCP-Port 19090 weiterlaufen lassen.

```bash
clear
sudo systemctl stop rbc-comm.service
cd /home/pi/rbc_comm_v2.4.4
./rbc_comm -d
```

Nach Funktionstest mit Ctrl+C beenden und erst dann den Dienst umstellen. Für den separat installierten Ordner oben beispielsweise ein eigenes Drop-in `/etc/systemd/system/rbc-comm.service.d/91-af-v244.conf` verwenden. Bei dem bereits getesteten ZIP-Paket lautet der Anwendungsordner stattdessen `/home/pi/SAUBerry9_RBC_v2.4.4/application`; dann beide Pfade entsprechend anpassen.

```ini
[Service]
WorkingDirectory=/home/pi/rbc_comm_v2.4.4
ExecStart=
ExecStart=/usr/bin/stdbuf -oL -eL /home/pi/rbc_comm_v2.4.4/rbc_comm -d
```

```bash
clear
sudo systemctl daemon-reload
sudo systemctl restart rbc-comm.service
systemctl status rbc-comm.service --no-pager -l
```

Rückfall: nur das neue Drop-in entfernen (sofern es wie beschrieben angelegt wurde), vorherige UF2 wieder flashen, systemd neu laden und den bisherigen Dienst starten. Die vorhandene v2.4.3-Installation und deren Drop-in bleiben erhalten.

## Teststand

- Hosttests einschließlich Mute/Restore, extern geänderten Pegels, Drehencoder, Legacy-Modus, CAT-Fehler, KM01–KM17 und unveränderter A>B-/RF-/AGC-Befehle erfolgreich.
- Anwendung und Pico-Firmware auf dem Raspberry Pi kompiliert. Pico geflasht.
- Am SAUBerry9 am 20.12.2026 mehrfach erfolgreich getestet: -21 dB → -40 dB → -21 dB. Logauszug in [TESTERGEBNIS.txt](TESTERGEBNIS.txt).
- Vollständiger Hardware-Regressionscheck der übrigen Tasten/Encoder und dauerhafte Dienstumstellung noch nicht separat dokumentiert.
- Der aktuelle Mute beeinflusst auch den Audio-Monitor. Unabhängiger DATA-Audioabgriff bleibt eine separate spätere Erweiterung.
