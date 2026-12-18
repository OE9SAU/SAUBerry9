# Prüfbericht – ATU100 I²C v0.3

**18.12.2026** – Firmware und Testmaster für den Labortest.

## Erfolgreich geprüft

- GitHub-Original 1.07 und erzeugte v0.2 als Ausgangsbasis, eigene v0.3
  als separate Quelldatei; Referenzquellen unverändert.
- PIC18F26K22, LCD-Variante: gpasm 1.5.2 #1325 und gplink 1.5.2 #1325.
  Assemblierung mit `-c -w1` sowie Linken mit dem originalen
  `18f26k22_g.lkr`: Exitcodes 0, keine ausgegebenen Fehler oder Warnungen.
- Programmbereich der HEX: 16.850 belegte Bytes, höchste Flashadresse
  0x41E1 (32 KiB adressierbarer Flash des Zielcontrollers).
  Zusätzlicher Bank-5-Bereich laut Map: 0x500–0x552, 83 Bytes,
  einschließlich Live- und Snapshot-Register. Keine Überschneidungen
  im Linker-Map.
- Intel-HEX-Prüfsummen und EOF geprüft. Config- und EEPROM-Daten sind
  gegenüber einer aus derselben GitHub-v0.2-Quelle mit derselben
  Toolchain neu gebauten HEX bytegleich.
- Arduino-Testmaster: AVR-G++ 14.2.0, Arduino AVR Core 1.8.7,
  ATmega328P, 16 MHz, Arduino UNO, erfolgreich kompiliert und gelinkt.
  7.692 Bytes Flash (text + data), 451 Bytes statischer RAM (data + bss).
  Testmaster-HEX ohne Bootloader: `arduino_build/ATU100_I2C_Master_v0_3_UNO.hex`.
  Der übliche Weg bleibt das Hochladen des Sketches über die Arduino IDE,
  mit dem vom Nutzer bereits verwendeten MiniCore/UNO-Profil.
- Hostseitiger C++-Test mit Wire-Testdouble: korrekter Snapshot, 16-Bit-
  Werte und Token-Rollover akzeptiert; falscher Token, fehlerhafte Summe,
  partieller Lesezugriff, unzulässiger Status, falsche Version und
  inkonsistente Flags/Last-Status verworfen.
  Test lokal wiederholen (Linux/PC mit g++):
  ```bash
  clear
  g++ -std=c++11 -Wall -Wextra -Werror -Itests tests/test_snapshot.cpp -o test_snapshot
  ./test_snapshot
  ```
  (Dies testet den Parser mit simulierten Telegrammen, nicht den PIC-I²C-Bus.)

## Noch offen (Hardware)

- Neuer PIC-Code wurde nicht auf physischer Hardware ausgeführt. Vor dem
  ersten HF-Einsatz: v0.2 zurückflashbar halten, EEPROM sichern, dann
  LCD/Setup und Taster ohne HF prüfen.
- I²C-Stabilität/Clock-Stretching, Snapshot im realen Betrieb, Timeoutdauer,
  Abbruch während der Relaisfolge und Verhalten bei RF-Ausfall verifizieren.
- Leistung (Watt) mit LCD und bekanntem Messgerät vergleichen; keine
  Nachkalibrierung ohne Messung vorgenommen.
- READY/BUSY, MATCH_FAILED und DONE, Last-Werte nach HF-Abschaltung und
  Quittierung sowie lange Tastendrücke prüfen.
- Das eigentliche Matching hat wie im Original keine eigenständige
  Sicherheitszeitbegrenzung während des Sendens. Bei der späteren
  Host-Integration sind eine Sendefreigabe, maximale Tune-Dauer, kontrollierte
  RF-Abschaltung und Kommunikations-Watchdog notwendig.

Der positive Build- und Parser-Test ist **kein Beleg für einen erfolgreichen
HF-Test der v0.3**.
