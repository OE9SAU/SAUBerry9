# SAUBerry9 Interface v1.1.0

**OE9SAU · Windows 10/11 · Python / PySide6**

Gemeinsame Windows-Anwendung für die SAUBerry9:
- VBAN RX/TX-Audio, basierend auf dem erprobten Client v0.4.2.
- Virtueller WinKeyer für MRP40 auf Basis von WinKeyer v0.2.1.
- Automatische Erkennung und Bereitstellung des eingestellten VSPE-Portpaars.
- RX-/TX-Pegelregler, Status, WPM, PA-Vorlauf, CW-Hangtime, gemeinsame Diagnose.
- Vorhandenes Icon und Übernahme der Einstellungen des bisherigen VBAN-Clients.

## Neu in v1.1.0

Drei Audiokanäle nebeneinander mit Pegelanzeige im 100-ms-Takt.
Gelb ab −6 dBFS, rot ab −1 dBFS. Rot warnt vor möglicher Übersteuerung.
Hell/Dunkel und Kompakt/Vollansicht stehen oben rechts zur Wahl.
Fenstergröße und Position werden für beide Ansichten getrennt gespeichert.
Ein Klick auf CW · WinKeyer klappt die Einstellungen ein oder aus.
HF-Freigabe und Stop / Abbruch bleiben sichtbar.

## RX-Monitor seit v1.0.2

Der neue RX-Monitor gibt das empfangene VBAN-Signal zusätzlich über
einen eigenen Windows-Ausgang aus. Die Abzweigung erfolgt vor dem RX-Gain.
Der Monitor hat einen eigenen Ausgabepuffer, Lautstärkeregler und Mute.
Der Raspberry Pi benötigt keine Änderung. Es gibt keinen TX-Mithörweg.

### Erster Test mit Kopfhörer

1. Bisherige Interface-Version schließen und v1.1.0 in einen eigenen Ordner entpacken.
2. Nach Abschnitt 1 starten. Für reinen Empfang bei jedem Start vor dem Verbinden
   das Häkchen bei **TX-Audio senden** entfernen.
3. Bei RX → Wiedergabe das bisherige virtuelle Kabel für WSJT-X oder MRP40 belassen.
4. **RX mithören** aktivieren und einen separaten Kopfhörer- oder Lautsprecherausgang
   wählen. Kein virtuelles TX-Kabel wählen. Kopfhörer zunächst leise stellen.
5. Audio verbinden. Der RX-Monitor startet erstmals mit −18 dB. Regler und
   Mute wirken während des Betriebs nur auf den Mithörton. Die Pegelanzeige
   zeigt den Ausgangspegel nach der Abschwächung.
6. Zum Gerätewechsel Audio trennen. Die Auswahl, der Aktivierungszustand,
   die Lautstärke und Mute werden in den Windows-Einstellungen gespeichert.
   Bei „Fehler“ die Diagnose öffnen. Nach Gerätewechsel die Liste aktualisieren.

Für reines Mithören ohne VAC im ersten RX-Feld „Nur Netzwerkmonitor“
auswählen und den separaten Mithörausgang aktivieren. Kurze Verzögerungen
durch die Audioausgabepuffer sind möglich.

## 1. Voraussetzungen und Start

Vor dem Test den bisherigen VBAN-Client, den separaten WinKeyer und
gegebenenfalls Voicemeeter/VBAN schließen. MRP40 zunächst schließen, damit
der WinKeyer in Ruhe geöffnet werden kann. Die laufende SAUBerry9 bleibt
unverändert.

Im entpackten Projektordner PowerShell öffnen:

```powershell
Clear-Host
py -3 -m pip install -r requirements.txt
py -3 .\gui.py
```

Alternativ `start.cmd` oder nach der Paketinstallation `start_gui.pyw`
für den Start ohne zusätzliche Konsole.

## 2. Standardwerte

| Einstellung | Standard |
|---|---|
| SAUBerry9 IP | 192.168.1.226 |
| VBAN UDP | 6980 |
| RX / TX Stream | SAUBerry_RX / SAUBerry_TX |
| RX Wiedergabe | Line 1 (Virtual Audio Cable) |
| TX Aufnahme | Line 2 (Virtual Audio Cable) |
| RX / TX Pegel | −6 / 0 dB (sofern keine bisherigen Werte gespeichert) |
| CAT | TCP 19090 |
| MRP40 | COM70 |
| Interface / WinKeyer | COM71 |
| Start-WPM | 20 (MRP40 kann diese ändern) |
| PA-Vorlauf | 200 ms |
| CW-Hangtime | 1000 ms, näherungsweise |

Die Einstellungen (inkl. COM-Ports und VSPE-Programmpfad) werden in einem
eigenen Windows-QSettings-Bereich gespeichert. Beim ersten Start werden
vorhandene Einstellungen des früheren VBAN-Clients übernommen. Die alte
Software wird nicht verändert. TX-Audio ist wie bisher bei Programmstart
ausgewählt, wird aber erst mit "Audio verbinden" aktiv. Die CAT-HF-Freigabe
ist nach jedem Programmstart und jedem WinKeyer-Stop ausgeschaltet.

## 3. Automatische COM-Ports

VSPE muss bereits installiert sein. Das Interface enthält **keinen eigenen
Windows-Treiber und keine VSPE-Lizenz**. Bei Programmstart wird die
Verfügbarkeit der gewählten Ports angezeigt. Beim Klick auf
"WinKeyer verbinden" erfolgt automatisch die Vorbereitung:

1. Sind COM70 und COM71 als Eterlogic-VSPE-Ports vorhanden, werden sie
   wiederverwendet. VSPE muss dann nicht extra geöffnet werden.
2. Fehlen beide Ports und ist die Automatik aktiviert, sucht das Programm
   nach VSPEmulator.exe (PATH, App Paths, typische Installationsordner).
   Es fordert einmalig per dokumentiertem Kommandozeilenargument
   `-create_device=Pair;70;71;0 -hide_splash -minimize` die Anlage an.
3. Das Interface wartet bis zu 15 Sekunden, bis beide Ports verfügbar sind.
   Erst dann wird COM71 geöffnet. MRP40 benutzt COM70.
4. Existiert nur einer der Ports oder handelt es sich um einen anderen
   Gerätehersteller, wird abgebrochen, ohne vorhandene Ports zu verändern.

Die automatische Neuerstellung per Kommandozeile benötigt laut Hersteller
eine **registrierte VSPE-Version**, die dieses Kommando unterstützt.
Wenn der Programmpfad nicht gefunden wird, unter "CW / VSPE …" die vorhandene
VSPEmulator.exe auswählen. Das Interface lädt keine fremde Konfiguration,
löscht keine Geräte, startet nicht global alle Emulatorgeräte und beendet
VSPE nicht beim Schließen. Je nach VSPE-Version verbleibt das minimierte
VSPE-Fenster im Hintergrund.

### Alternative für ältere/nicht registrierte VSPE-Version

Einmalig in VSPE das richtige **Pair** COM70/COM71 erstellen und starten.
In neueren VSPE-Versionen `File → Autostart → Save as autostart configuration file…`
und Autostart aktivieren. Dann stellt der VSPE-Dienst beim
Windows-Start die Ports bereit. Das Interface übernimmt sie ohne weitere
manuelle VSPE-Bedienung. Falls das bereits eingerichtet ist, muss nichts
geändert werden. Andere VSPE-Geräte nicht löschen.

Die Port-Erkennung prüft die Nummern und den Hersteller, **nicht** die interne
Zuordnung im VSPE-Treiber. Die beiden ausgewählten Ports müssen tatsächlich
zum selben (bereits bekannten oder neu angelegten) Pair gehören.
Keine beliebigen COM-Ports auswählen. Bei Portproblemen den Eintrag im
Geräte-Manager und bei VSPE überprüfen.

Hersteller-Dokumentation:
- https://eterlogic.com/help/vspe/scenario_command_line.html
- https://eterlogic.com/help/vspe/VSPE_API_DevicesPage.html
- https://eterlogic.com/help/vspe/scenario_autostart.html

## 4. Erster Test – ohne HF

1. "HF über CAT freigeben" **aus** lassen.
2. "WinKeyer verbinden" anklicken.
3. MRP40 starten. TX-Einstellung: **Send via WinKeyer**, COM70.
4. Kurzen Text senden und Speed +/- prüfen. Im Interface sollten WPM und
   SIM-Status erscheinen. Nur Simulation: keine CAT-Verbindung, keine HF.
5. Text-Echo sowie Abbruch testen. "Stop / Abbruch" beendet die Bridge.
   MRP40 ggf. schließen und nach dem nächsten Start wieder öffnen.

Die Bridge nutzt 1200 Baud, 8N2, keine Flusssteuerung. Intern erzeugte stumme
Vorlauf-/Hangtime-Leerzeichen werden nicht als zusätzliche Zeichen an MRP40
gemeldet. Tatsächliche Host-Leerzeichen werden wie bei v0.2.1 bestätigt.

## 5. CW mit SAUBerry9

Zunächst Dummyload und niedrigen Drive, in piHPSDR CWL/CWU, RX, Split/TUNE/VOX
aus. Die unveränderte stabile piHPSDR-Installation verwenden. MRP40
zunächst schließen.

1. "HF über CAT freigeben" aktivieren, "WinKeyer verbinden" anklicken.
2. TX-Audio wird automatisch abgewählt und blockiert, solange der WinKeyer
   läuft. Falls TX-Audio schon läuft, zuerst "Audio trennen".
3. Für Empfang zusätzlich "Audio verbinden" wählen (RX-only).
4. MRP40 auf COM70 öffnen. Text senden. piHPSDR erzeugt CW und steuert TX
   selbst über CAT KY. Kein MOX, kein zusätzlicher TX-Audioton.
5. "Stop / Abbruch" oder MRP40 Clear Buffer prüfen. Erst nach beendeter Bridge
   kann TX-Audio wieder freigegeben werden.

Die CAT-CW-Hangtime ist durch stumme Abstände und den bestehenden
piHPSDR-CAT-Timeout angenähert und von WPM abhängig. 1000 ms ist ein
Zielwert, keine millisekundengenaue Garantie. Break-in am TRX wie beim
vorherigen erfolgreichen Test belassen. Keine lokale piHPSDR-Hangtime-
Patch-Version notwendig. Bereits übertragene Zeichen können bei
Verbindungsverlust noch abgearbeitet werden; der CAT-Abbruch ist Best
Effort. Lokaler RX/MOX-Abbruch am TRX bleibt erreichbar.

Die WK2-Emulation ist kein vollständiger Hardware-WinKeyer: z. B. kein
Paddle-Eingang, EEPROM, Dauerträger oder vollständige WK2-Sonderbefehle.
Zeichen-Echos sind Timing-Schätzungen. Details siehe WinKeyer v0.2.1.

## 6. FT8 / VARA / VarAC

WinKeyer getrennt lassen. TX-Audio aktivieren, RX = Line 1, TX = Line 2,
"Audio verbinden". Externe Digitalsoftware verwendet die beiden passenden
VAC-Endpunkte und den bisherigen CAT-Zugang zur SAUBerry9. Das Interface
übernimmt **keine** PTT für Digitalmodi. Beide Audiowege werden wie im
VBAN-Client v0.4.2 verarbeitet.

## 7. Windows-EXE

```powershell
Clear-Host
py -3 -m pip install pyinstaller
.\build-exe.cmd
```

Ergebnis: `dist\SAUBerry9_Interface_v1.1.0.exe`

Die Debug-Version (mit Konsole): `.\build-debug.cmd`.
Die Python-Abhängigkeiten werden in die EXE eingebunden. VSPE und
virtuelle Audiokabel müssen auf dem Ziel-PC weiterhin installiert sein.

## 8. Prüfung / Diagnose

```powershell
Clear-Host
py -3 -m unittest discover -s tests -v
```

Die Tests simulieren CAT und serielle Schnittstellen; sie senden keine HF.
Siehe TESTERGEBNIS.txt. Die integrierte GUI, VSPE-Neuanlage und der
gemeinsame Live-Betrieb müssen noch auf dem Windows-PC geprüft werden.

Bei Fehlern "Diagnose …" öffnen, Log kopieren. Für die Kontrolle der
Ports zusätzlich:

```powershell
py -3 -m serial.tools.list_ports -v
```

**Sicherheitsprinzip:** keine automatische Aussendung beim Programmstart,
keine Treiberinstallation, kein Löschen vorhandener COM-Ports, keine
automatische HF-Freigabe, keine Änderungen an der SAUBerry9. CAT nur in einem
vertrauenswürdigen lokalen Netz verwenden.

73 de OE9SAU
