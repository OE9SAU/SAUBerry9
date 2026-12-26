# SAUBerry9 – AF Gain in 1-dB-Schritten v0.1

> Teil der [aktuellen SAUBerry9-Patchkette](../current/README.md). RBC v2.4.3 ist eine frühere Stufe; aktuell wird [RBC v2.4.7](../../../Radioberry_Console/Software/Application_v2.4.7/README.md) eingesetzt.

OE9SAU · 20.12.2026 · Auf Raspberry Pi getestet

Erweiterung des bewährten [SAUBerry9 piHPSDR v0.4](../SAUBerry9-v0.4/README.md)
mit [RBC Application v2.4.3](../../../Radioberry_Console/Software/Application_v2.4.3/README.md).

## Ursache und Lösung

Das ursprüngliche CAT-Kommando ZZAG überträgt ganzzahlige 0–100 linear;
piHPSDR rechnet diese logarithmisch auf −40 bis 0 dB um. Kleine Werte
überspringen mehrere dB. Der vorhandene Mausregler kann bereits 1 dB.
Der neue lokale CAT-Befehl ZZAX arbeitet direkt in dB und ist in der
verwendeten DL1YCF-Basis `77bb7f022156b1360d39d5954edc3f98eabcd7fe`
und der OE9SAU-RF-Gain-Anpassung unbenutzt.

| CAT | Funktion |
| --- | --- |
| `ZZAX;` | AF RX1 auslesen, z. B. `ZZAX-24;` |
| `ZZAXU;` | +1 dB, maximal 0 dB |
| `ZZAXD;` | −1 dB, minimal −40 dB |
| `ZZAX-24;` | Direkt auf −24 dB setzen |
| `ZZAX+00;` | Direkt auf 0 dB setzen |

Absolute SET-Kommandos verlangen Vorzeichen und zwei Ziffern im Bereich
−40…0. Die relative Regelung rundet bei nicht ganzzahligem Ausgangswert
auf ganze dB und fügt dann einen Schritt hinzu. Sie arbeitet direkt mit
dem aktuellen Lautstärkewert des Radios (set_af_gain), ohne AF-Zielcache
auf der Konsole. Standardkommandos ZZAG/AG bleiben unverändert. Keine
Änderung an RF, AGC, ATU, PA-Messung, FPGA, PIC oder Arduino.

## Getestete Pfade auf dem RPi

| Komponente | Ausgang / Rückfallebene | AF-Erweiterung |
| --- | --- | --- |
| piHPSDR | `/home/pi/pihpsdr-popup-v04-test` | `/home/pi/pihpsdr-af-test` |
| Binary | `pihpsdr-sauberry9-v04` | `pihpsdr-sauberry9-af-test` |
| RBC | `/home/pi/rbc_comm` (2.4.2) | `/home/pi/rbc_comm_v2.4.3` |

Originalinstallation `/home/pi/pihpsdr` ebenfalls unverändert behalten.
Nur ein laufender piHPSDR- und ein RBC-Prozess. Die `.props` und
Popup-Position gehören zur jeweiligen Arbeitskopie.

## Reproduzierbarer Build

Die folgenden Beispiele setzen voraus, dass die beiden Patches aus
GitHub unter `/home/pi/AF-Patches/` abgelegt wurden. Bereits vorhandene
Testordner nicht überschreiben. Erst alle laufenden Instanzen normal
beenden, damit die `.props` gespeichert sind. Bei einem Patchfehler
abbrechen – nicht erzwingen.

```bash
clear
(
    set -e
    cd /home/pi
    test ! -e pihpsdr-af-test
    cp -a pihpsdr-popup-v04-test pihpsdr-af-test
    cd pihpsdr-af-test
    git apply --check ~/AF-Patches/piHPSDR_AF_dB.patch
    git apply ~/AF-Patches/piHPSDR_AF_dB.patch
    make -j2 PROGRAM=pihpsdr-sauberry9-af-test pihpsdr-sauberry9-af-test
)
```

```bash
clear
(
    set -e
    cd /home/pi
    test ! -e rbc_comm_v2.4.3
    cp -a rbc_comm rbc_comm_v2.4.3
    cd rbc_comm_v2.4.3
    git apply --check ~/AF-Patches/RBC_v2.4.3.patch
    git apply ~/AF-Patches/RBC_v2.4.3.patch
    make -B rbc_comm
    ./rbc_comm -v
)
```

Der RBC-Patch liegt im [Application_v2.4.3-Ordner](../../../Radioberry_Console/Software/Application_v2.4.3/).
Die vollständigen RBC-Quelldateien liegen dort ebenfalls.
Kein `make install`; vorhandene lokale Buildoptionen beibehalten.

## Test im Empfang

```bash
clear
sudo systemctl stop rbc-comm
cd /home/pi/pihpsdr-af-test
SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=monitor ./pihpsdr-sauberry9-af-test
```

Im zweiten Terminal:

```bash
clear
cd /home/pi/rbc_comm_v2.4.3
./rbc_comm -d
```

AF-Encoder und Mausregler vergleichen. Die beiden Ränder −40/0 dB,
Schritte bei −24 und −30 dB sowie RF/AGC überprüfen. Erst danach den
Dauerbetrieb umstellen. Der Monitor-Modus erlaubt kein automatisches
ATU-Senden. Für den normalen Betrieb gelten die bisherigen ATU- und
PA-Sicherheits-/Kalibrierhinweise im v0.4-README.

## Dauerbetrieb und Rückweg

Nach erfolgreichem Test die manuelle RBC-Instanz beenden. Die bestehende
systemd-Service-Datei bleibt unangetastet. Unter
`/etc/systemd/system/rbc-comm.service.d/90-af-v243.conf` eine eigene
Ergänzung anlegen (vorhandene andere Drop-ins nicht löschen):

```ini
[Service]
WorkingDirectory=/home/pi/rbc_comm_v2.4.3
ExecStart=
ExecStart=/usr/bin/stdbuf -oL -eL /home/pi/rbc_comm_v2.4.3/rbc_comm -d
```

`sudo systemctl daemon-reload` und RBC-Dienst neu starten, sobald der
CAT-Port 19090 bereit ist. Die bisherige ExecStartPre-Prüfung, Gruppen,
Restart- und Timeout-Einstellungen bleiben unverändert. Die Testversion
ist zunächst als separate Referenz verfügbar.

Sowohl Desktop-Verknüpfung als auch labwc-Autostart müssen auf die neue
Arbeitsmappe und die neue Binärdatei zeigen; zuvor alte Starter sichern.
Automatikbetrieb (nicht Monitor):

    SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 /home/pi/pihpsdr-af-test/pihpsdr-sauberry9-af-test

Arbeitsverzeichnis `/home/pi/pihpsdr-af-test` nicht vergessen.
Nicht neu starten, solange Dienst und piHPSDR-Starter auf inkompatible
Versionen zeigen. Die ursprüngliche v0.4 kann weiter verwendet werden,
wenn der RBC-Dienst auf 2.4.2 zurückgestellt wird oder RBC 2.4.3 mit `-l`
gestartet wird. Zum Rückweg nur das neue Drop-in `90-af-v243.conf`
entfernen und die gesicherten Starter zurückkopieren. Die eigentlichen
alten Programmdateien bleiben erhalten.

## Prüfung am 20.12.2026

- Alle 41 Sollwerte (−40…0 dB), beide Richtungen, Grenzen, SET/READ,
  ungültige Kommandos, fehlender RX und simulierte Mausänderung: bestanden.
- Patch anwenden und zurücknehmen auf Basis und OE9SAU-RF-Anpassung geprüft.
- Kompilierung beider Programme und gemeinsamer Funktionstest auf dem RPi
  von OE9SAU bestätigt. Der anschließende Autostart-/Diensttest ist separat.

```bash
clear
python3 tests/test_af.py
```

Die Patches erhalten die Lizenz des piHPSDR-Originals (GPL-2.0 bzw. spätere
Version, soweit in der jeweiligen Datei erlaubt). Siehe COPYING.piHPSDR.
