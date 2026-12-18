# ATU100 – SAUBerry9 I²C v0.2 (Entwurf)

**Quelle geprüft:** https://github.com/OE9SAU/SAUBerry9/tree/main/atu-100

Ausgangsbasis: `atu-100/ATU100_N7DCC_dl4jal_fw_1_07/ATU100_N7DCC_dl4jal/mc.pic` (DL4JAL 1.07, PIC18F26K22).
Die funktionierende Testversion `ATU100_I2C_Test_v0.1.asm` bleibt unverändert.

## Enthalten

- `prepare_atu_v02.py`: Erzeugt aus der echten Original-`mc.pic` eine **separate** `mc_i2c_v02.pic` im gleichen Verzeichnis. Verändert die originale `mc.pic` nicht.
- `ATU100_I2C_Master_v0_2/ATU100_I2C_Master_v0_2.ino`: Arduino-UNO-Testmaster für neue Register.

## Erzeugen

Repository lokal herunterladen/klonen (oder bestehende lokale Kopie verwenden). Danach aus dem Verzeichnis, in dem das Python-Skript liegt:

```bash
clear
python3 prepare_atu_v02.py /PFAD/SAUBerry9/atu-100/ATU100_N7DCC_dl4jal_fw_1_07/ATU100_N7DCC_dl4jal/mc.pic
```

Windows (Beispiel, PowerShell):

```powershell
py -3 .\prepare_atu_v02.py "D:\HAM\DIY\SAUBerry9\atu-100\ATU100_N7DCC_dl4jal_fw_1_07\ATU100_N7DCC_dl4jal\mc.pic"
```

Die Quelldatei `mc_i2c_v02.pic` liegt dann neben `mc.pic`. Sie nutzt wie bisher die `../makros_pic18.inc` und `../gpmath32/`-Includes.

## Kompilieren (nur lokale Prüfung)

Mit installierten gputils und korrekt eingerichteter DL4JAL-Toolchain aus dem Original-Unterverzeichnis:

```bash
clear
gpasm -c -w1 mc_i2c_v02.pic
gplink -o mc_i2c_v02.hex -c -a inhx32 -s /usr/share/gputils/lkr/18f26k22_g.lkr -m mc_i2c_v02.o
```

Linkerscript-Pfad gegebenenfalls an die eigene gputils-Installation anpassen (`pathconfig` in der Originalquelle).

**Status: Unkompiliert und ungetestet. Nicht vor einem erfolgreichen Compile, einer ASM-Review und einem sicheren Labortest als produktive Firmware flashen.** Insbesondere vor HF-/Relaisbetrieb Schaltverhalten, Interrupt-Latenz und Abbruchpfade kontrollieren.

## I²C

PIC18F26K22: RB1/SCL2, RB2/SDA2, RB0/physischer TUNE-Taster. I²C 100 kHz, 7-bit-Adresse `0x30`. Arduino UNO A5/SCL und A4/SDA. 4,7-kΩ-Pullups an 5 V, gemeinsame Masse. **Raspberry Pi nicht direkt an den 5-V-I²C-Bus:** Pegelwandler verwenden.

Die Ausgabe erfolgt **ohne neue Relaiskommandos über I²C**. Nur der physische TUNE-Taster löst ein ATU-Matching aus. Der normale TUNE-Knopf in piHPSDR bleibt vom ATU unabhängig.

| Register | Funktion |
|---|---|
| `0x00` | Version: 2 |
| `0x01` | RB0-Taster 0=losgelassen 1=gedrückt |
| `0x02` | Status: 0=IDLE, 1=REQUEST_RF, 2=TUNING, 3=DONE, 4=ABORT, 5=TX_LOST |
| `0x03` | SWR ×100, Low-Byte (`swri`) |
| `0x04` | SWR ×100, High-Byte (`swri+1`) |
| `0x05` | L-Relaismaske (`lwert`) |
| `0x06` | C-Relaismaske (`cwert`) |
| `0x07` | LC-Variante (`lcvariante`) |
| `0x08..09` | ADC Vorlauf (`uvor`) Low/High |
| `0x0A` | Rücklesen Diagnose-Echo |
| `0x10` | Schreibregister Diagnose-Echo (ohne Auswirkung auf ATU) |
| `0x20..24` | Originales 5-Byte-Format der Leistung (`power`), noch nicht in Watt umgerechnet |

**Achtung:** Im Gegensatz zu v0.1 ist die Adresse `0x04` hier das SWR-High-Byte und nicht simulierte Leistung. Die v0.2-UNO-Firmware verwenden.

## Protokollablauf

1. Physischer TUNE-Knopf startet originale Ein-Taster-Bedienung (kurz: Vollmatch oder Rematch, lang: Reset/Setup gemäß Original).
2. Status `REQUEST_RF`: piHPSDR kann für diesen Vorgang einen reduzierten Träger einschalten.
3. Original erkennt HF: `TUNING`.
4. Originalalgorithmus läuft unverändert.
5. Vor `wartentxoff` meldet die Firmware `DONE`, `ABORT` oder `TX_LOST`.
6. piHPSDR schaltet nur den *von der ATU-Anforderung gestarteten* TUNE-Träger ab. Die Firmware kann danach `wartentxoff` verlassen.

Der Status `DONE` bedeutet zunächst **Ablauf abgeschlossen**, nicht automatisch `SWR OK`. piHPSDR wertet `SWR ×100` gegen den gewünschten Grenzwert aus. Für robuste Integration werden später Timeouts, Statusquittierung, ein gesichertes Registersnapshot und eine saubere Watt-Kalibrierung ergänzt.

## Noch offen

- Mit gputils wirklich kompilieren, mögliche GPASM-/Linkerprobleme beseitigen.
- Sicheren Labortest mit relaisloser bzw. strombegrenzter Versorgung.
- Prüfung, ob originale Interrupts bei I²C-Last weiterhin störungsfrei laufen.
- Sicherung der Originalfirmware/EEPROM und ggf. Backup der vom ATU gespeicherten LC-Parameter.
- piHPSDR-Protokoll / Popup-Integration.
