# Radioberry Console – Application v2.4.3

OE9SAU · 20.12.2026 · Getestet am SAUBerry9

## Änderungen gegenüber v2.4.2

- AF Gain in 1-dB-Schritten von −40 bis 0 dB statt linearer ZZAG-Skalierung.
- Der AF-Encoder sendet relative CAT-Befehle `ZZAXU;` / `ZZAXD;`; piHPSDR
  ändert den aktuellen Wert direkt. Damit bleibt die Regelung unabhängig
  vom zuvor per Maus/Touch gesetzten Wert.
- Startwert in dB über `ZZAX;`. Die bisherige RF-/AGC-Regelung, Tasten,
  Serial- und TCP-Konfiguration bleiben unverändert.
- `-l` aktiviert die bisherige ZZAG-Regelung für ältere piHPSDR-Versionen.
  Die neuen CAT-Kommandos sind eine lokale SAUBerry9-Erweiterung, kein
  allgemeiner Standardbefehl. In älteren Versionen ist der neue AF-Modus
  nicht verfügbar.

**Voraussetzung für die neue Regelung:** [piHPSDR AF-Gain-Patch](../../../how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md)
auf dem bekannten [SAUBerry9 v0.4](../../../how-to-install/piHPSDR/SAUBerry9-v0.4/README.md).
Die bisherige Version [2.4.2](../Application_v2.4.2/) bleibt erhalten.

## Build auf dem Raspberry Pi

In einem separaten Verzeichnis, z.B. `/home/pi/rbc_comm_v2.4.3`:

```bash
clear
make -B rbc_comm
./rbc_comm -v
```

Alternativ vorhandene v2.4.2 in ein neues Verzeichnis kopieren und
`RBC_v2.4.3.patch` dort mit `git apply --check` prüfen und anwenden.
Bei lokalen Änderungen die Patch-Prüfung nicht erzwingen.

## Start und Optionen

Nur eine Controller-Instanz gleichzeitig betreiben. Der serielle
Standardport ist `/dev/ttyACM0`, 115200 8N1; CAT TCP Port 19090 auf localhost.
Der Benutzer benötigt Zugriff auf die serielle Schnittstelle (dialout).

```bash
clear
./rbc_comm -d
```

| Option | Wirkung |
| --- | --- |
| `-v` | Version ausgeben und beenden |
| `-d` | Live-Log in stderr |
| `-n` | Nur Startwerte lesen, keine regelmäßige Synchronisation |
| `-s` | Periodische Synchronisation über zweite CAT-Verbindung |
| `-l` | Legacy-AF über ZZAG bei älterem piHPSDR |

Die neue relative AF-Regelung arbeitet direkt in piHPSDR; für RF und AGC
bleibt der Abgleich nach 500 ms Drehpause wie in 2.4.2. Die bestehende
Konfiguration des RBC-Dienstes kann weiter genutzt werden; siehe
[Installationsanleitung](../../../how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md).

## Prüfungen

- C-Build mit `-Wall -Wextra -Werror` und Version geprüft.
- Echter Dispatch mit Socketpair simuliert: beide AF-Richtungen, signed
  Readback, RF/AGC und Legacy-Modus.
- Kompilierung und gemeinsamer Funktionstest von RBC und gepatchtem
  piHPSDR auf dem RPi von OE9SAU am 20.12.2026 bestätigt.

```bash
clear
sh tests/run.sh
```

Alte Programmdatei bzw. Dienst nicht überschreiben. Bei Rückkehr zu einer
älteren piHPSDR-Version die RBC v2.4.2 wieder verwenden oder die neue RBC
mit `-l` starten.
