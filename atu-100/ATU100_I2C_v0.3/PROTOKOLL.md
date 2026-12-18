# SAUBerry9 ATU100 I²C v0.3

## Transport

7-Bit-Adresse **0x30**, 100 kHz, MSSP2, Clock Stretching. Register einzeln
wie in v0.2: Registeradresse schreiben, Repeated START, genau ein Byte lesen,
NACK/STOP. Kein Auto-Increment. Mehrbytewerte sind little-endian.

## Register

| Reg. hex | R/W | Inhalt |
|---|---|---|
| 00 | R | Protokollversion = 3 |
| 01 | R | Taster: 0 losgelassen, 1 gedrückt (Rohpegel, kein Startsignal) |
| 02 | R | Status, siehe unten |
| 03–04 | R | Live-SWR ×100 |
| 05 | R | L-Relaismaske der letzten veröffentlichten Messung |
| 06 | R | C-Relaismaske der letzten veröffentlichten Messung |
| 07 | R | LC-Variante (0/1) |
| 08–09 | R | Korrigierter Vorlauf-ADC (Summe, nicht Volt/Watt) |
| 0A | R | Diagnose-Echo |
| 0B–0C | R | Live-Vorlaufleistung in 0,1 W (unsigned 16 Bit, Sättigung 65535) |
| 0D | R | Flags (siehe unten) |
| 0E–0F | R | Letztes Match SWR ×100, gültig bei Flags Bit 1 |
| 10 | W | Echo-Test (ein beliebiges Byte); Lesen: 0 |
| 11 | W | Snapshot-Steuerung: 1..255 einfrieren mit Token, 0 freigeben; Lesen: 0 |
| 12 | W | 0xA5 quittiert Endstatus, nur wenn BUSY=0; Lesen: 0 |
| 13–14 | R | Letztes Match Leistung ×10, gültig bei Flags Bit 1 |
| 15 | R | Letztes Match L-Maske |
| 16 | R | Letztes Match C-Maske |
| 17 | R | Letztes Match LC-Variante |
| 18 | R | Letztes Match Ergebnis (3 oder 6), wenn Bit 1 gesetzt |
| 19 | R | Ereignisnummer, zählt pro neuem kurzem Tastendruck modulo 256 |
| 1A–1D | R | Reserviert, 0 |
| 1E | R | Snapshot-Token, nur im eingefrorenen Abbild; sonst 0 |
| 1F | R | Snapshot-Summe modulo 256 über Register 00..1E; sonst 0 |
| 20–24 | R | Originales GPmath32-Leistungsformat, 5 Byte, nur Diagnose |
| sonst | R | 0xFF |

Alle anderen Schreibzugriffe sind ohne Funktion. Es gibt keinen I²C-Befehl
zum Abstimmen, zur PTT oder zur Relaisumschaltung.

Flags (0D):
- Bit 0 RF: Live-SWR/Leistung aus ausreichend starkem HF-Signal.
- Bit 1 LAST_VALID: Ergebnisregister 0E/0F, 13..18 gültig.
- Bit 2 READY: Initialisierung und Start-Tasterfreigabe abgeschlossen.
- Bit 3 BUSY: Originaler Abstimm-, Nachlauf-, Reset- oder Setup-Ablauf läuft.
- Bit 4–7 reserviert, 0.

Status (02):
| Dezimal | Name | Bedeutung |
|---|---|---|
| 0 | IDLE | Keine offene/gespeicherte Meldung |
| 1 | REQUEST_RF | Physischer kurzer Tastendruck, wartet auf Träger |
| 2 | TUNING | Träger erkannt, Originalalgorithmus stimmt ab |
| 3 | DONE | Abschluss, SWR 1,00–1,50 |
| 4 | ABORT | Tasterabbruch |
| 5 | TX_LOST | HF zu klein/verloren |
| 6 | MATCH_FAILED | Abgeschlossen mit HF, aber SWR außerhalb 1,00–1,50 |
| 7 | RF_TIMEOUT | Keine ausreichende HF innerhalb ca. 10 s ab Request |

BUSY kann nach Endstatus noch 1 sein, insbesondere in `wartentxoff`.
Der Host muss den eigenen Träger bereits bei Endstatus abschalten,
nicht erst bei BUSY=0. Eine erfolgreiche Quittierung setzt nur STATUS auf
IDLE; LAST und EVENT werden nicht verändert. I²C-ACK auf den Schreibzugriff
bestätigt nicht, dass die Statusquittierung angenommen wurde – Status
erneut auslesen. Statusquittierung ohne BUSY ist optional; neuer kurzer
Tastendruck ersetzt den Status ohnehin.

## Snapshot-Beispiel

1. Host sendet [0x11, beliebiges Token 1..255], STOP.
2. PIC kopiert das konsistent veröffentlichte Registerbild. Read 0x01 ist
   dabei der Tastenzustand zur Snapshot-Zeit; Status/Busy/READY/Ereignisnummer
   werden ebenfalls zu diesem Zeitpunkt gelesen.
3. Host liest 0x00 bis 0x1F einzeln.
4. Host sendet [0x11,0], STOP (auch nach Fehler).
5. Host akzeptiert den gesamten Datensatz nur wenn sämtliche Lesezugriffe
   erfolgreich waren, Version=3, Token passt, Summe stimmt und Werte plausibel
   sind. Andernfalls Datensatz verwerfen und erneut versuchen.

Das eingefrorene Abbild bleibt gültig, bis es ersetzt oder freigegeben wird.
Die 8-Bit-Summe ist eine einfache Übertragungsprüfung, keine CRC und kein
Ersatz für HF- oder Fail-Safe-Schutz. 20..24 sind nicht in der Summe
enthalten. Direkte Einzelregisterleser wie v0.2 funktionieren grundsätzlich
weiter, liefern aber kein garantiert kohärentes Mehrbytebild.

Beispiele: SWR 1,35 = 135 = 0x0087: Low 0x87, High 0x00.
8,3 W = 83 = 0x0053; 9,6 W = 96 = 0x0060;
100,0 W = 1000 = 0x03E8: Low 0xE8, High 0x03.

Die Leistungsangabe ist die Vorlaufleistung am ATU-Messkoppler, keine
Nettoleistung nach Abzug der zurücklaufenden Leistung. Die Kalibrierung
ist wie beim Original-LCD von wdg und dem Messkoppler abhängig.
