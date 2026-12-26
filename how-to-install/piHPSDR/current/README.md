# SAUBerry9 – aktueller Softwarestand und Wiederaufbau

OE9SAU · 26.12.2026 · Raspberry Pi 4 / Radioberry

Am 26.12.2026 wurde die aktive CW UI v0.2 nach Verlust ihres Testordners
aus der vorhandenen v0.1 wieder aufgebaut. Desktop und labwc-Autostart
funktionierten nach Neustart wieder. Die folgenden Quellen, Patches und
Startdateien dokumentieren diese Installation; das vollständige private
Systembackup ist bewusst nicht Teil des öffentlichen Repositories.

## Versionsübersicht

| Baustein | Stand / Quelle |
|---|---|
| piHPSDR Basis | [DL1YCF 77bb7f022 (Rel-2.3) + RF-CAT-Korrektur](../README.md) |
| ATU | [PIC I²C v0.3](../../../atu-100/ATU100_I2C_v0.3/README_DE.md) |
| ATU/PA/Popup | [ATU v0.2, PA Measure v0.1, Popup v0.4](../SAUBerry9-v0.4/README.md) |
| AF | [AF Gain v0.1 (ZZAX, 1-dB-Schritte)](../SAUBerry9-AF-Gain-v0.1/README.md) |
| DATA | [DATA RX v0.1 / VBAN](../SAUBerry9_DATA_v0.1/README.md), [permanenter DATA-Bus](../SAUBerry9_DATA_Bus/README.md) |
| CW | [Decoder v0.7](../../../cw_decoder/README.md), [CW UI v0.1](../SAUBerry9_CW_UI_v0.1/README.md) → [CW UI v0.2](../SAUBerry9_CW_UI_v0.2/README.md) |
| RBC | [Application v2.4.7](../../../Radioberry_Console/Software/Application_v2.4.7/README.md), [Pico v2.4.6](../../../Radioberry_Console/Software/Firmware/Encoder_Push_v2.4.6/README.md) |
| Filter-I/O | [Arduino v3.2](../../../Radioberry-I-O-Interface-master/firmware/filters-interface_v3.2/filters-interface_v3.2.ino), Taster-Monitor aus |
| Windows | [SAUBerry9 Interface v1.0.1](../../../sauberry9_interface/README.md); eigenständiger [VBAN Client v0.4.2](../../../vban_client/README.md) weiterhin verfügbar |

**Separater Entwicklungszweig:** [Audio v0.2](../SAUBerry9_Audio_v0.2/README.md)
filtert die Audio-Auswahlmenüs. Er wird von DATA v0.1 abgeleitet, ist aber
nicht Teil der hier nachweisbaren CW-UI-v0.2-Patchkette. Nicht zusätzlich
auf die laufende Installation patchen. Die früheren experimentellen
CAT-CW-Hangtime-Patches werden nicht eingesetzt: Hangtime liegt im
Windows-WinKeyer.

## Patchkette

```text
DL1YCF Rel-2.3 + OE9SAU RF CAT
  -> ATU / PA / Popup v0.4
  -> AF Gain v0.1
  -> DATA RX v0.1
       |-> Audio v0.2 (separater Testzweig)
       -> CW UI v0.1 -> CW UI v0.2 (aktiver Stand)
```

Der CW-Decoder ist ein separat gebauter Prozess. Sämtliche folgenden
Vorbereitungen werden nur in neuen Arbeitsordnern durchgeführt; vorhandene
Ordner und ihre Einstellungen niemals überschreiben. Die Anleitung
beschreibt die Kette, kein neu auf Hardware durchgeführter Komplettaufbau.

## Installation / Wiederherstellung

1. [Basisinstallation](../../README.md) befolgen und die funktionierende
   Originalbasis inklusive [RF-CAT-Korrektur](../README.md) in
   `/home/pi/pihpsdr` bereitstellen. Die alte Anleitung beschreibt einen
   früheren Stand; keine zweite XDG-/labwc-Autostart-Instanz aktivieren.
2. [ATU-/PA-/Popup-v0.4-Anleitung](../SAUBerry9-v0.4/README.md) verwenden.
   Buildordner `/home/pi/pihpsdr-popup-v04-test`. Für die dortigen
   Befehle das Paket aus dem Git-Checkout an den angegebenen Ort kopieren.
   Erst Empfang, PA und ATU im Monitor-Modus prüfen.
3. [AF-Patch](../SAUBerry9-AF-Gain-v0.1/README.md) in einer neuen Kopie
   anwenden. Buildordner `/home/pi/pihpsdr-af-test`. RBC v2.4.3 ist
   eine frühere Stufe; für den finalen Betrieb v2.4.7 verwenden.
4. DATA v0.1 bauen und die beiden Benutzer-Audiodienste installieren.
   Windows-IP anpassen. Nur als Benutzer pi, nicht mit sudo, und nur
   wenn noch keine entsprechende Installation vorhanden ist. Die
   ursprüngliche DATA-v0.1-README zeigt direkte VBAN-Ausgabe; der
   aktuelle CW-Betrieb benutzt den separaten DATA-Bus.

```bash
clear
P="$HOME/SAUBerry9/how-to-install/piHPSDR"
bash "$P/SAUBerry9_DATA_v0.1/prepare-pihpsdr-test.sh"
# Beispiel-IP des Windows-PCs, passend zum eigenen Netz ändern:
bash "$P/SAUBerry9_DATA_v0.1/install-vban.sh" 192.168.1.235
bash "$P/SAUBerry9_DATA_Bus/install-data.sh"
systemctl --user enable --now sauberry9-vban.service sauberry9-data.service
```

5. Decoder aus dem Checkout in den von den Startskripten erwarteten
   Home-Ordner kopieren und bauen (nur falls der Ordner noch nicht existiert):

```bash
clear
(
  set -e
  cd "$HOME"
  test ! -e SAUBerry9_CW_Decoder_v0.7
  cp -a SAUBerry9/cw_decoder/SAUBerry9_CW_Decoder_v0.7 .
  cd SAUBerry9_CW_Decoder_v0.7
  sha256sum -c SHA256SUMS
  make -j2
  make test
)
```

6. [CW UI v0.1](../SAUBerry9_CW_UI_v0.1/README.md) und danach
   [CW UI v0.2](../SAUBerry9_CW_UI_v0.2/README.md) bauen.
   Für Wiederherstellung von v0.2 bei bereits vorhandenem v0.1-Ordner
   genügt der zweite Installer.

```bash
clear
P="$HOME/SAUBerry9/how-to-install/piHPSDR"
bash "$P/SAUBerry9_CW_UI_v0.1/prepare-pihpsdr-test.sh" &&
bash "$P/SAUBerry9_CW_UI_v0.2/prepare-pihpsdr-test.sh"
```

7. Vor manuellem Start alle anderen piHPSDR-Instanzen regulär schließen,
   RX sicherstellen und externe digitale Sendefreigaben ausschalten.
   Auf dem SAUBerry9 wurde ein Neustart des Radioberry-Dienstes vor dem
   manuellen Start benötigt. Falls er nicht aktiv wird, zunächst den
   Dienstfehler diagnostizieren, nicht weitere Instanzen starten.

```bash
clear
sudo systemctl restart radioberry.service
sleep 3
systemctl is-active radioberry.service &&
cd /home/pi/pihpsdr-cw-v02-test &&
./start-cw-test.sh
```

Am Desktop oder in der bereits funktionierenden SSH-GUI-Umgebung ausführen.

8. Nach dem RX-Test [RBC v2.4.7 installieren](../../../Radioberry_Console/Software/Application_v2.4.7/README.md).
   Die getestete Installation nutzt `/home/pi/SAUBerry9_RBC_v2.4.7/application`
   und Drop-in `94-v247.conf`. Das Pico-UF2 v2.4.6 bleibt gleich.

## Radio- und Audioeinstellungen

| Einstellung | Testwert |
|---|---|
| CAT TCP | 19090 |
| I²C | /dev/i2c-1, 50 kHz |
| DATA RX | sauberry_data_rx, −6 dB als Ausgangswert |
| CW Decoder | wide 400–900 Hz, Auto-Pitch, BW 100 Hz |
| CW Pitch / Break-In | 600 Hz / 100 ms, Break-In ein |
| CW handled in Radio | **aus** (cw_keyer_internal=0); bei falscher Einstellung wurde unerwünschtes TX beim Moduswechsel beobachtet |
| WinKeyer | 200 ms PA-Vorlauf, 1000 ms Ziel-Hangtime (näherungsweise) |
| FT8 | WSJT-X CAT, Fake It, VAC Line 1/2, bei DATA-TX MIC Gain 0 dB als getesteter Startwert |

RX Local Audio: USB-Soundkarte. DATA RX wird unabhängig davon abgegriffen.
TX Local Microphone: für digitale Aussendungen `sauberry_vban_tx`,
für Sprechfunk gewünschtes lokales Mikrofon. Im CAT-CW-Betrieb VBAN nur
für Empfang, kein TX-Audio und kein manuelles MOX. Vor jedem HF-Test
geeignete Last, geringe Leistung, lokale Abbruchmöglichkeit. Keine
unbeaufsichtigte Aussendung.

## Desktop / Autostart

Nach erfolgreichem manuellen Start die bisherige Desktop-Datei sichern,
dann die [Desktop-Vorlage](SAUBerry9.desktop) als
`/home/pi/Desktop/piHPSDR.desktop` installieren. Die aktive Version startet
über `/home/pi/pihpsdr-cw-v02-test/start-cw-test.sh`.

Die [labwc-Vorlage](labwc-autostart.snippet) ersetzt ausschließlich den
vorherigen piHPSDR-Block in `~/.config/labwc/autostart`. Andere Zeilen
unverändert lassen. Prüfen, dass ein früherer XDG-Autostart oder zweiter
labwc-Starter nicht ebenfalls piHPSDR startet.

```bash
clear
cat ~/.config/labwc/autostart
grep -E '^(Name|Exec|Path)=' ~/Desktop/piHPSDR.desktop
ls -l ~/pihpsdr-cw-v02-test/start-cw-test.sh
systemctl is-active radioberry.service rbc-comm.service
systemctl --user is-active sauberry9-vban.service sauberry9-data.service
pgrep -af 'pihpsdr-sauberry9-cw-v02|rbc_comm'
```

## Backup und Wiederherstellung

Privat sichern: vollständigen Backupstand (inkl. Radio-Props,
ATU-Popup-Position, Dienst-/Startdateien, Quell- und Buildverzeichnisse)
plus Prüfsumme getrennt vom Pi aufbewahren. Am 26.12.2026 wurde ein
1,7-GB-TAR-Archiv erfolgreich gelesen und gehasht, ein Restore wurde
nicht durchgeführt. Ein TAR-Archiv ersetzt kein bootfähiges SD-Image.
Keine private `.props`, SSH-Schlüssel, Zugangsdaten, Logs, vollständigen
System-Backups oder Funkaufnahmen in Git veröffentlichen.

## Verifizierter Stand und offen

Am Gerät bestätigt: ATU-Popup, PA-Leistungs-/Temperaturanzeige,
Encoder-Funktionen, FT8 RX/TX per VBAN, lokaler CW-Decoder und zweizeilige
CW-UI mit VFO-Reset; Neustart/Autostart nach CW-v0.2-Wiederaufbau.
Die MRP40/WinKeyer-Zeichenübertragung wurde ebenfalls erprobt.
Keine Garantie für fehlerfreie Decodierung oder I²C-Übertragung.
Offen: vollständiger Neuaufbau aus Git auf frischem System,
Audio-Menü-Patch in CW-Branch, weitere HF-Kalibrierung/PA-Schutz,
I²C-Prüfsummenfehler sowie die übrigen Hardwarearbeiten.
