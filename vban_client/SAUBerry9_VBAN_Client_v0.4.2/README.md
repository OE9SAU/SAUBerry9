# SAUBerry9 VBAN Client v0.4.2

**Änderung v0.4.2:** Eigenes SAUBerry9 VBAN-Icon für EXE, Fenster und
Windows-Taskleiste. Die Audiofunktionen und gespeicherten Einstellungen
bleiben unverändert.

**Änderung v0.4.1:** TX-Audio senden ist beim Öffnen der GUI standardmäßig
angehakt. Es wird nicht automatisch verbunden oder gesendet. Beim Trennen
bleibt die während dieser Sitzung gewählte Checkbox-Einstellung erhalten.
Der PTT-/CAT-Hinweis in der Hauptfenster-Fußzeile wurde entfernt;
das Diagnosefenster bleibt verfügbar.

**Autor:** OE9SAU  
**Ziel:** Windows 10 / 11  
**GUI:** PySide6 (Python 3.10+)  
**Audio:** WinMM (ctypes)  
**Build:** PyInstaller

Kompakter VBAN-Audio-Client für SAUBerry9 und WSJT-X ohne Voicemeeter.
Die in v0.2 getestete VBAN- und WinMM-Pufferverwaltung bleibt erhalten.
Die in v0.3 eingeführte GUI ist in v0.4 um zwei unabhängige
Audiopegelregler erweitert. Beide Regler sind im laufenden Betrieb
einstellbar und werden gespeichert.

## Neu in v0.4: RX- und TX-Pegel

| Regler | Bereich | Erster Start | Wirkung |
|---|---|---:|---|
| RX | −40 bis 0 dB | −6 dB | VBAN → Windows-Wiedergabe / WSJT-X |
| TX | −40 bis 0 dB | 0 dB | Windows-Aufnahme / WSJT-X → VBAN |

- 1-dB-Schritte, live einstellbar. 0 dB ist unveränderte PCM-Wiedergabe
  bzw. PCM-Übertragung, kein digitaler Boost.
- Der RX-Balken zeigt den gemessenen Ausgangspegel der eingereihten
  PCM-Blöcke nach dem Regler. Der kleine Wert VBAN zeigt den ursprünglichen
  Empfangspegel vor dem Regler. Nur im Netzwerkmonitor zeigt der Balken
  den ursprünglichen VBAN-Pegel; dort gibt es keine Wiedergabe.
- Der TX-Balken zeigt den Pegel nach dem Regler; der kleine Wert Quelle
  zeigt den ursprünglichen Aufnahmepegel vor dem Regler.
- Eine lokal abgesenkte Anzeige kann bereits vorhandenes Clipping nicht
  beheben. Ist der VBAN-Eingang am Limit, den DATA-RX-Pegel an der Quelle
  (piHPSDR / SAUBerry9) korrigieren; bei übersteuertem TX-Eingang WSJT-X
  oder Windows-Pegel reduzieren.
- RX-Pegel beeinflusst weder AF-Lautstärke noch CW-Decoder am Pi.
  TX-Pegel beeinflusst nur das gesendete PCM-Audio, nicht den CAT/PTT-
  Zustand und nicht direkt den RF-Drive. WSJT-X Pwr und TX-Regler wirken
  zusammen. Die bisherige Kalibrierung entspricht TX-Regler 0 dB.
- Regler wirken auf neu verarbeitete Audioblöcke. Der WinMM-Puffer kann
  Änderungen um seine aktuelle Wartedauer verzögern. Kein AGC, Limiter,
  automatische Pegelanhebung oder zusätzliche Latenz vorgesehen.

## 1. Starten

Voicemeeter Banana und die vorherige VBAN-Konsolenversion schließen;
UDP 6980 darf nur einmal belegt sein. Auf SAUBerry9 müssen die vorhandenen
Dienste weiterlaufen. Keine System- oder Treiberänderung notwendig.

ZIP in einen neuen Ordner entpacken. Falls PySide6 noch nicht vorhanden:

```powershell
Clear-Host
py -3 -m pip install -r requirements.txt
```

Danach aus dem entpackten Projektordner:

```powershell
Clear-Host
py -3 .\gui.py
```

Alternativ per Doppelklick auf `start.cmd` (mit PowerShell/CMD-Fenster
für Fehlerdiagnose), oder `start_gui.pyw` mit installierter passender
Python-Dateizuordnung (ohne Konsole). Beim ersten Test ist der
direkte Start mit `gui.py` vorzuziehen.

## 2. Oberfläche / Einstellungen

| Einstellung | SAUBerry9-Testkonfiguration |
|---|---|
| SAUBerry9 IP | 192.168.1.226 |
| UDP Ziel- und Empfangsport | 6980 |
| RX Stream | SAUBerry_RX |
| TX Stream | SAUBerry_TX |
| RX → Windows-Wiedergabe | Line 1 (Virtual Audio Cable) |
| TX ← Windows-Aufnahme | Line 2 (Virtual Audio Cable) |
| RX-Reserve | 60 ms |
| Windows-Wiedergabepuffer | 160 ms (8 × 20 ms) |
| Audioformat | 48000 Hz, PCM S16LE, Stereo |
| CAT/PTT | wie bisher in WSJT-X, TCP 19090 |

Die Geräte werden über ihre WinMM-Namen ausgewählt. Die bisherigen
Geräte-IDs 6 und 8 können sich auf Windows ändern. Die voreingestellten
Namen werden nur bei eindeutiger Übereinstimmung ausgewählt. Nach einem
Wechsel der Audiogeräte auf **Geräte aktualisieren** klicken.
Bei fehlenden oder mehrdeutigen Namen ist eine manuelle Auswahl nötig.
WinMM begrenzt die Länge der Gerätenamen; bei gleichlautenden Einträgen
die Nummern am PC prüfen.

1. IP und RX-Wiedergabegerät kontrollieren.
2. TX-Aufnahmegerät kontrollieren. **TX-Audio senden** ist standardmäßig
   aktiviert. Für einen reinen RX-Test den Haken vor dem Verbinden entfernen.
3. **Verbinden**. RX und, sofern ausgewählt, TX werden gleichzeitig übertragen.
4. Mit **Trennen** kann die Geräte- oder TX-Auswahl geändert werden.
5. Mit **Trennen** oder Schließen des Fensters endet die Audioübertragung.
   Das GUI wartet dabei auf das Freigeben der Audiogeräte und des Sockets.

Einstellungen werden unter dem Namen OE9SAU / SAUBerry9 VBAN Client
per QSettings gespeichert (unter Windows normalerweise in der Registry
des aktuellen Benutzers). TX-Audio ist bei jedem Programmstart bereits
ausgewählt. Es wird erst nach einem ausdrücklichen Klick auf **Verbinden**
aktiv; beim Trennen endet die Übertragung, die Auswahl bleibt erhalten.
Eine fehlende TX-Geräteauswahl verhindert das Verbinden mit TX.
Es wird nicht automatisch verbunden und die Standard-Audiogeräte werden
nicht umgestellt. Der Konsolenmodus bleibt standardmäßig TX-aus.

**Netzwerk / Puffer …** öffnet die erweiterten Einstellungen.
**Diagnose …** öffnet ein Protokollfenster mit maximal 200 Zeilen;
Kopieren und Leeren sind möglich. Verbinden und Trennen bleiben im
Hauptfenster.

Die RX/TX-Pegel zeigen die höchsten Samples der letzten Sekunde nach dem jeweiligen Regler (außer RX im reinen Netzwerkmonitor).
Grün: unter −6 dBFS; gelb: ab −6 dBFS; rot: ab −1 dBFS.
Diese Farbgrenzen sind Orientierung, keine ALC-Messung und kein
Nachweis von Übersteuerung oder HF-Leistung. TX Audio aktiv bedeutet
nur, dass das Aufnahmegerät geöffnet und der VBAN-Sendeweg freigegeben
ist, nicht dass der Transceiver auf Sendung ist.

## 3. WSJT-X / SAUBerry9

- WSJT-X Input: Line 1 (Virtual Audio Cable)
- WSJT-X Output: Line 2 (Virtual Audio Cable)
- CAT wie bisher, TCP Port 19090, Split Fake It
- piHPSDR: DIGU, TX-Audioquelle SAUBerry9 DATA TX (VBAN)
- piHPSDR MIC Gain: 0 dB (für den bisherigen Aufbau getestet).
- RX-DATA-Bus bleibt unabhängig vom AF-Regler.

RX und TX benötigen zwei getrennte virtuelle Kabel.
Nicht RX auf TX zurückführen. Der Client enthält keine CAT/PTT-Befehle
und schaltet niemals selbst auf Sendung. Der Client ersetzt nicht
die virtuellen Audiotreiber.

Zuerst FT8 im Empfangsbetrieb testen, Enable TX aus.
Danach mit Dummyload und niedrigem Drive den WSJT-X-Tune-Ton testen;
TX-Pegel und HF-Leistung entsprechend dem vorgesehenen Betrieb
einstellen. Im bisherigen Hardwaretest waren die TUNE-Leistungen
7,6 W (intern) und 7,4 W (WSJT-X via VBAN), mit MIC Gain 0 dB.

## 4. Windows-EXE

Die bereits vorhandenen Python-Pakete PySide6 und PyInstaller können
weiterverwendet werden. Optional installieren:

```powershell
Clear-Host
py -3 -m pip install PySide6 pyinstaller
```

Im Projektordner ausführen:

```powershell
Clear-Host
py -3 -m PyInstaller --onefile --windowed --clean --noconfirm --icon="icon.ico" --add-data "icon.png;." --name "SAUBerry9_VBAN_Client_v0.4.2" gui.py
```

Oder `build-exe.cmd` benutzen. `icon.ico` enthält sieben Auflösungen
(16–256 Pixel), `icon.png` wird als Fenster- und Taskleistenicon eingebunden.
Beide Dateien müssen im Projektordner bleiben; nach dem Build genügt die EXE. Ergebnis bei erfolgreichem Build:

`dist\SAUBerry9_VBAN_Client_v0.4.2.exe`

Die fertige EXE hat kein zusätzliches Konsolenfenster und benötigt
auf einem kompatiblen Windows-PC kein separates Python.
Die Programmdatei kann nach einem realen Windows-Test kopiert werden.
Die EXE ist noch nicht enthalten; der Build muss unter Windows erfolgen.
Wenn das Programm nicht startet, `build-debug.cmd` verwenden
(Konsolenversion der GUI mit Fehlermeldungen).

## 5. Konsolenmodus als Rückfalloption

Der bisherige Konsolenmodus bleibt vollständig erhalten; PySide6 wird
für diesen Modus nicht benötigt:

```powershell
Clear-Host
py -3 .\main.py --list-devices
py -3 .\main.py --rx-device 6 --tx-device 8 --rx-gain-db -6 --tx-gain-db 0
```

Alternativ `start-console.cmd --rx-device 6 --tx-device 8`.
IDs gegebenenfalls anpassen. Die Konsolen-Pegeloptionen sind optional
und stehen ohne Angabe auf 0 dB. Nicht gleichzeitig mit der GUI ausführen.

```powershell
py -3 .\main.py --monitor
py -3 .\main.py --help
py -3 -m unittest discover -s tests -v
```

## 6. Diagnose / Grenzen

| Status | Bedeutung |
|---|---|
| RX verbunden / Warte auf RX | Gültige Pakete vorhanden / nicht vorhanden |
| Verlust | UDP-Sequenzlücken (einschließlich nicht empfangener Pakete) |
| Reset | Neu-Synchronisierung nach Unterbrechung/großer Lücke |
| Under / Dropframes | RX-FIFO-Unterlauf / verworfene Frames |
| Puffer | RX-FIFO-Füllstand + noch eingereihte WinMM-Blöcke, nicht End-to-End-Latenz |
| TX Fehler | Lokale UDP-Sendefehler, keine Empfangsbestätigung |

Jeder gültige VBAN-Paketeingang wird auf die konfigurierte IP und den
Stream-Namen geprüft. Keine Authentifizierung; nur im vertrauenswürdigen
lokalen Netz verwenden. Andere Sampleformate als PCM16 bei 48000 Hz
werden nicht konvertiert. Mono-RX wird auf Stereo dupliziert.
Kleinere Paketlücken werden mit Stille überbrückt, größere führen zur
Synchronisierung. Keine adaptive Clock-Drift-Kompensation bzw.
Paket-Reordering. Die Puffer sind begrenzt. Gelegentliche frühere
WLAN-Verluste und Dropframes bei längeren Tests sind noch im
Langzeittest zu beobachten. Windows-Firewall nur im privaten Netz
gezielt freigeben, nicht abschalten.

Bei UDP-Port-Konflikt andere VBAN-Clients beenden. Werden keine Pakete
empfangen, zuerst die IP-Adresse und Pi-Zieladresse prüfen.
Der Raspberry Pi bleibt unverändert; für den Wechsel der Windows-Clients
ist kein Neustart von Radioberry notwendig.

## 7. Inhalt und Tests

- `gui.py`: Oberfläche, Qt-Thread, Einstellungen, Status/Pegel
- `main.py`: ursprüngliche Konsole und gemeinsamer VBAN-Session-Loop
- `vban.py`: VBAN-Protokoll / PCM / FIFO (unverändert aus v0.2)
- `win_audio.py`: WinMM-Backend mit PCM-Gain-Hook vor Wiedergabe
- `audio_gain.py`: unabhängige PCM16-Pegelregler
- `start.cmd` / `start_gui.pyw` / `start-console.cmd`: Startoptionen
- `build-exe.cmd` / `build-debug.cmd`: Windows-Build
- `icon.ico` / `icon.png`: eigenes Programm-/EXE-Icon
- `tests/`: 38 automatisierte Tests, einschließlich Icon-/Build-Prüfung, PySide6-GUI,
  simulierten Audiogeräten, PCM-Pegeltests und echten lokalen UDP-Paketen
- `TESTERGEBNIS.txt` / `SHA256SUMS`: Prüfergebnis und Dateihashes

Tests der Vorversion v0.4.1: PySide6 6.12.1 unter Linux offscreen, GUI-Layout und
Start/Trennen/Fehler/Schließen, Einstellungen und Gerätewechsel,
Netzwerk- und Protokolltests sowie WinMM-Header-Mock. Kein echter
Windows-Audiotest oder Windows-EXE-Build in dieser Umgebung möglich.
Der Benutzer hat v0.4 unter Windows erfolgreich mit RX-Pegelregelung
und TX-Pegelregelung an der Dummyload getestet (0 dB: 7,4 W; −8 dB: 1,4 W).
Der Benutzer hat v0.4.1 und den EXE-Build erfolgreich getestet.
Windows-Test und EXE-Build der neuen Icon-Version v0.4.2 sowie Langzeittest
stehen noch aus. v0.4.1 bleibt eine unabhängige Rückfallebene.
Aktuelle lokale Tests v0.4.2: 29 bestanden, 9 GUI-Tests übersprungen
(PySide6 in der aktuellen Testumgebung nicht verfügbar). Python-Syntax,
Icon-Auflösungen, Build-Parameter und Audio-/Netzwerktests geprüft.
Details siehe TESTERGEBNIS.txt.

Quellen: VBAN-Spezifikation von VB-Audio; Windows WinMM API;
SAUBerry9: https://github.com/OE9SAU/SAUBerry9
