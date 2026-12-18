# SAUBerry9 – ATU-100 I²C v0.3
**OE9SAU · 18.12.2026 · PIC18F26K22 · LCD-Ausführung**

Auf Basis des originalen DL4JAL-Firmwarestands 1.07 und der vom Anwender
bereits am ATU-100 mit HF getesteten I²C v0.2.
Quelle: https://github.com/OE9SAU/SAUBerry9/tree/main/atu-100
(Original-Blob: a6a3729c3f3984afabe1176a201c53a783d7f282;
v0.2-Blob: 9dc20dcf6a926c71405487ce866a548c02d195b7).
Die Urhebervermerke und Originalquellen bleiben erhalten.

## Inhalt

- `firmware/ATU100_N7DCC_dl4jal/mc_i2c_v03.pic`: fertige neue PIC-Quelle.
- `firmware/ATU100_N7DCC_dl4jal/mc_i2c_v03.hex`: fertig gebautes PIC-Image
  für die LCD-Variante (wie v0.2). **Enthält die originalen EEPROM-Defaults.**
- `firmware/ATU100_N7DCC_dl4jal/mc_i2c_v03.map`: Linker-Map zur Diagnose.
- `firmware/ATU100_N7DCC_dl4jal/mc.pic` und `mc_i2c_v02.pic`: unveränderte
  Referenzquellen; alle benötigten Includes im Original-Verzeichnislayout.
- `ATU100_I2C_Master_v0_3/ATU100_I2C_Master_v0_3.ino`: neuer UNO-Testmaster.
- `arduino_build/ATU100_I2C_Master_v0_3_UNO.hex`: gebauter UNO-Testmaster (ohne Bootloader).
- `tests/`: Host-Test der Snapshot-Auswertung (simulierte Telegramme).
- `build.ps1`, `build.sh`: erneutes Erzeugen von HEX und Map.
- `PROTOKOLL.md`: vollständige I²C-Schnittstelle für das spätere Filter-Interface.
- `PRUEFUNG.md`: Build- und Teststatus.

## Neu in v0.3

1. **Echte Vorlaufleistung** in 0,1 W, nicht simuliert. Die originale
   DL4JAL-Routine `berpower` liefert Watt auf Grundlage der ADC-Messung, der
   Diodenkorrektur und der im Setup hinterlegten Windungszahl (wdg).
   `mulf10` + `float2intr` geben daraus einen gerundeten 16-Bit-Wert zurück.
   Keine neue Kalibrierung, keine Änderungen an der Leistungsformel.
2. **Live SWR und Leistung** aus derselben vollständigen ADC-Messung.
   Unterhalb der originalen HF-Schwelle (kadcmin = 500, korrigierte ADC-Summe)
   wird RF=0 und SWR/P=0 übertragen. Das ist keine Aussage über einen
   tatsächlichen 0,00-SWR-Wert. Bei RF=1 gilt die original berechnete Messung.
3. **Letztes abgeschlossenes Matching mit HF**: SWR, Leistung, L, C, LC und
   Ergebnis werden in RAM gehalten, auch wenn HF danach ausgeschaltet wird.
   Ein neuer normal abgeschlossener Versuch ersetzt die Werte (auch wenn das
   SWR-Ziel verfehlt wurde). Abbruch, HF-Verlust und RF-Timeout erhalten das
   vorherige Ergebnis; Reset, Setup und Neustart löschen es. Keine zusätzlichen
   EEPROM-Schreibvorgänge; die alte EEPROM-Speicherlogik der L/C-Werte bleibt.
4. **Status:** DONE nur bei SWR 1,00 bis einschließlich 1,50; MATCH_FAILED
   bei Abschluss mit HF und außerhalb dieses Messbereichs. Beim Warten auf
   einen Träger endet REQUEST_RF nach ca. 10 Sekunden mit RF_TIMEOUT.
   Der Status bleibt sichtbar, bis quittiert oder eine neue Aktion ausgelöst wird.
5. **Konsistentes Registerbild (Snapshot)** mit Token und einfacher
   8-Bit-Summenprüfung. Bei einem Fehler verwirft der Testmaster den ganzen
   Datensatz statt unvollständige Einzelwerte zu zeigen.
6. READY, BUSY und Ereigniszähler (je kurzer Tastendruck). Kein automatischer
   ATU-Start aus dem I²C-Bus; ein kurzer Druck auf den physischen Taster
   bleibt der einzige Auslöser in diesem Teststand.
7. Originale LCD-/Setup-/Ein-Taster-Bedienung (kurz Match/ReMatch, lang
   L/C-Reset, sehr lang Setup) bleibt erhalten. Ein beim Einschalten
   gehaltener Taster wird erst nach Loslassen freigegeben. Abbruchflags
   beim letzten Rematch-Schritt werden zusätzlich ausgewertet.
   Die eigentliche Suchroutine und Relaisbelegung bleiben unverändert.

## Anschluss

| PIC18F26K22 | Arduino UNO |
|---|---|
| RB1 / SCL2 | A5 / SCL |
| RB2 / SDA2 | A4 / SDA |
| GND | GND |

- 7-Bit-I²C-Adresse: 0x30, 100 kHz.
- SDA und SCL je 4,7 kΩ Pull-up nach 5 V (5-V-UNO und 5-V-PIC).
- Der originale TUNE-Taster bleibt an RB0 gegen GND (definierter High-Pegel
  bei losgelassenem Taster). LCD bleibt am originalen Anschluss.
- ATU-Versorgung und Relaisversorgung gemäß vorhandener ATU-Hardware.
  Der 5-V-UNO darf nicht versehentlich eine 12-V-Relaisversorgung treiben.
- Später an 3,3-V-I²C niemals direkt 5-V-Pull-ups anschließen:
  geeigneten bidirektionalen I²C-Pegelwandler verwenden.

## Firmware laden und testweise betreiben

1. Original-Firmware bzw. funktionierende v0.2 und insbesondere **EEPROM
   sichern** (wdg/Kalibrierung, Flags, L/C). Die v0.3-HEX enthält dieselben
   Default-EEPROM-Einträge wie die Originalsoftware. Beim Programmieren
   Daten-EEPROM beibehalten, wenn der Programmer dies unterstützt, ansonsten
   vorher sichern und anschließend wiederherstellen. Kein programmerabhängiges
   Erhalten des EEPROM wird durch die HEX allein garantiert.
2. Vor dem Flashen alle HF-Quellen trennen bzw. deaktivieren. Danach
   `mc_i2c_v03.hex` auf PIC18F26K22 programmieren; nach dem Flashen prüfen,
   ob ursprüngliche LCD- und Setupwerte korrekt sind.
3. UNO-Testmaster in Arduino IDE öffnen, ATmega328P/UNO (16 MHz) auswählen
   bzw. denselben MiniCore-Boardaufbau wie bei v0.2 verwenden. Hochladen.
4. Seriellen Monitor bei **115200 Baud** öffnen.
5. Ohne HF: READY=1, IDLE, RF=0, SWR=0.00 P=0.0W, LAST=---.
   Kurzer Tastendruck: REQUEST_RF; ohne HF nach ca. 10 s RF_TIMEOUT.
   Zweiter Tastendruck während des Wartens: ABORT.
   Mit `a` (erst BUSY=0) quittieren, mit `1`/`0` Echo prüfen.
6. Lange Tastenaktion: ursprünglicher L/C-Reset bzw. Setup, kein REQUEST_RF.
7. Erst danach kontrollierter HF-Test mit reduzierter Leistung (z.B. die
   bereits getesteten ca. 5–10 W, geeignete Last, vorhandene HF- und
   PA-Schutzmaßnahmen). Über SWR und Watt im seriellen Monitor und LCD
   vergleichen, während der Abstimmung und nachdem HF abgeschaltet wurde.
   Bei DONE/MATCH_FAILED/ABORT/TX_LOST/RF_TIMEOUT RF manuell abschalten.
   Das UNO-Programm schaltet keinerlei HF oder PTT!
8. Nach dem Ausschalten muss LIVE auf 0 gehen und LAST (nach einem
   abgeschlossenen Versuch) weiter angezeigt werden. ERR-Zähler beobachten.
   RF-Ausfall während der Suche ebenfalls prüfen; der ursprüngliche
   Algorithmus prüft RF/Taste an seinen bestehenden Prüfpunkten, nicht als
   harter Echtzeit-Sicherheitsinterlock.

Beispielausgabe nach erfolgreichem Matching, mit **Beispielwert** für die
Leistung (kein v0.3-Hardware-Messprotokoll):

```text
FW=0.3 TUNE=RELEASED STATUS=TUNING READY=1 BUSY=1 RF=1 SWR=1.35 P=8.3W ...
FW=0.3 TUNE=RELEASED STATUS=DONE READY=1 BUSY=1 RF=1 SWR=1.35 P=8.3W ... LAST_SWR=1.35 LAST_P=8.3W ...
FW=0.3 TUNE=RELEASED STATUS=DONE READY=1 BUSY=0 RF=0 SWR=0.00 P=0.0W ... LAST_SWR=1.35 LAST_P=8.3W ...
```

Die Live-Werte werden im Hauptloop und an den Mess-/LCD-Punkten der
Abstimmung veröffentlicht, nicht bei jedem einzelnen Relais-Schritt.
Wegen des originalen LCD-Ablaufs sowie der Relais-/EEPROM-Wartezeiten
können Status, Live-Werte und BUSY verzögert aktualisiert werden.

## Selbst kompilieren

Windows PowerShell (im entpackten Hauptordner):
```powershell
.\build.ps1
```
Alternativ im PIC-Quellordner:
```powershell
gpasm -c -w1 mc_i2c_v03.pic
gplink -o mc_i2c_v03.hex -c -a inhx32 -m mc_i2c_v03.o
```
Linux mit installiertem gputils:
```bash
clear
bash build.sh
```

## Spätere Integration SAUBerry9

Die ATU-Telemetrie soll über das Filter-Interface bzw. dessen Host-Anbindung
zu piHPSDR weitergereicht werden. Nicht über rbc_comm als zusätzlichen
ATU-Controller. Das Filter-Interface der aktuellen Hardware ist noch nicht
geändert: Die I²C-Master/Slave-Rollen mit 0x22 und 0x30 sind bei der
späteren Integration zu prüfen (bei gemeinsamem Bus nicht ungeprüft zwei
Master betreiben). Der normale piHPSDR-TUNE bleibt getrennt.

Ein Host darf nur für einen neuen physischen REQUEST_RF (READY=1, BUSY=1;
neue Ereignisnummer) nach seinen eigenen Freigabeprüfungen einen reduzierten
Tune-Träger einschalten. Bei einem Endstatus oder Kommunikationsausfall muss
er den *selbst gestarteten* ATU-Träger ausschalten. Zusätzlich braucht er
einen eigenen maximalen Sendetimer und eine sichere HF/PTT-Abschaltung.
Die PIC-RF-Wartezeit ersetzt das nicht. Die Host-Steuerung und piHPSDR-Popups
sind in v0.3 ausdrücklich nicht implementiert.
