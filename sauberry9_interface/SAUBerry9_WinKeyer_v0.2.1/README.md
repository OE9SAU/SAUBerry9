# SAUBerry9 WinKeyer v0.2.1 – OE9SAU

**Experimenteller Konsolentest für Windows 10/11 / Python 3** – 25.12.2026.

Ziel: MRP40 über einen virtuellen WinKeyer an den CAT-CW-Keyer von piHPSDR anbinden.
Kein TX-Audio, kein VOX, keine neue GPIO-Hardware. Der bestehende VBAN Client
v0.4.2 bleibt unverändert; für RX-Audio kann er wie bisher laufen.

## Korrektur v0.2.1 – MRP40 Eingabezeile

Die vorherige Bridge hat bei aktiviertem Zeichen-Echo Buchstaben,
aber keine vom Host empfangenen Leerzeichen zurückbestätigt.
Damit konnte die Host-Eingabezeile gegenüber den tatsächlich
gesendeten Zeichen zurückbleiben. Nun werden auch echte Leerzeichen
in der richtigen Reihenfolge jeweils einmal bestätigt. Führende
Leerzeichen werden ohne HF bestätigt. Verwendet die Bridge selbst
stumme Pausen für PA-Vorlauf oder Hangtime, erscheinen diese nicht als
Zeichen-Echos an den Host. RF-/CAT-Timing und Hangtime unverändert.

Start mit dem zuletzt verwendeten Hangtime-Zielwert:

```powershell
Clear-Host
py -3 .\main.py --com COM71 --host 192.168.1.226 --hang-ms 1000 --live --trace
```

MRP40 auf COM70. Erst im Simulationsmodus (ohne --live) oder am
Dummyload prüfen, ob die Eingabezeile nach CQ CQ vollständig geleert
wird. Im Trace steht nun auch WK >> 20 für jedes echte Host-Leerzeichen.
Die Echo-Zeit bleibt geschätzt, keine HF-Bestätigung. Die Ursache der
MRP40-Anzeige ist erst nach dem Live-Test bestätigt.

## 1. Vorbereitung auf Windows

Python 3 und pyserial benötigen wir auf dem PC. Im Projektordner PowerShell öffnen:

```powershell
Clear-Host
py -3 -m pip install -r requirements.txt
py -3 .\main.py --list
```

Virtuelles serielles Nullmodem-Portpaar (z. B. COM70 / COM71) erstellen.
Falls bereits ein geeignetes virtuelles Paar existiert, dieses benutzen, sofern es
frei ist. Andernfalls z. B. com0com mit einem für das eigene Windows zulässigen
signierten Treiber. Windows-Sicherheitsfunktionen nicht abschalten.
Beide Ports müssen im Geräte-Manager fehlerfrei vorhanden sein.

- MRP40: COM70 (Beispiel)
- WinKeyer Bridge: COM71 (Beispiel)
- Die beiden Ports gehören zum **selben** Portpaar, niemals denselben Port in
  beiden Anwendungen öffnen.
- 1200 Baud, 8 Datenbits, keine Parität, 2 Stopbits, keine Flusssteuerung.
- Portnamen können angepasst werden.

Links:
- https://com0com.sourceforge.net/
- https://docklight.de/manual/virtualnullmodem.html

## 2. MRP40 ohne HF-Ausgabe testen (Standard)

```powershell
Clear-Host
py -3 .\main.py --com COM71 --hang-ms 500 --trace
```

Diese Betriebsart simuliert den CW-Keyer und **öffnet keine Netzwerkverbindung**.
MRP40: Options / TX Settings / Send via WinKeyer; COM70 wählen, speichern.
Für den ersten Test möglichst „Use Sendbutton (TX type ahead mode)“ aktivieren.
Kein Send via Soundcard.

Im Terminal sollte nach dem Öffnen u. a. erscheinen:

```text
READY - open MRP40 WinKeyer on other COM port | Ctrl+C stops
WK ADMIN 02
WK HOST OPEN (revision 23)
```

Danach 20 WPM und einen kurzen Text einstellen, z. B. CQ CQ DE OE9SAU.
Beim Senden zeigt die Bridge die Simulations-CAT-Kommandos, Status- und Echo-Bytes.
Keine tatsächliche HF. Zum Beenden zuerst MRP40 schließen bzw. WinKeyer
deaktivieren; danach Ctrl+C.

Falls MRP40 den WinKeyer nicht erkennt, den vollständigen Terminal-Log mit
`--trace` bereitstellen. v0.2 emuliert nur einen Teil des WK2-Protokolls.

## 3. CAT separat prüfen (nur lesen)

Der bisherige piHPSDR CAT-Port 19090 wird verwendet. Raspberry Pi ggf. IP
anpassen. SAUBerry9 auf CWU/CWL, Split aus, RX, Tune und VOX aus stellen.

```powershell
Clear-Host
py -3 .\main.py --check-cat --host 192.168.1.226
```

Erwartet: ID019, CW/TX/SPLIT (True, False, False), KS020 (oder aktuelle
Geschwindigkeit), KY0 (freier Puffer). Achtung: KY0 bedeutet im tatsächlichen
piHPSDR-Code **Platz frei**, KY1 bedeutet voll. Der Kommentar im Quellcode ist
an dieser Stelle widersprüchlich.

## 4. HF-Test erst nach erfolgreichem Simulationstest

**Dummyload, niedriger Drive, keine große PA**, lokaler Zugriff auf den TRX
und keine parallel sendenden Programme. CW Weight = 50, normaler CW-Modus,
Split, TUNE und VOX aus. VBAN Client nur für RX-Audio benutzen, TX-Audio
abschalten. Im piHPSDR kein Audio-VOX für CW verwenden.

```powershell
Clear-Host
py -3 .\main.py --com COM71 --host 192.168.1.226 --hang-ms 500 --live --trace
```

Erst wenn der normale RX mit der unveränderten piHPSDR-Version wieder stabil ist,
HF-Tests durchführen. MRP40: TxSpeed=RxSpeed deaktivieren, falls die
Geschwindigkeit über +/- einstellbar sein soll. Die in der v0.1-Speed-Testdatei
bewährte Antwort mit direktem WPM-Wert ist hier integriert.

Das Flag `--live` ist zwingend für HF-Ausgabe. Jetzt MRP40 wie oben öffnen.
Erst kurzen Testtext „TEST“ senden, anschließend etwas längeren Text und Abbruch
prüfen. Nicht manuell MOX oder PTT einschalten.

Zuerst am Scope prüfen, dass PA-Freigabe/Relais vor dem ersten HF-Impuls
erfolgen. Kein realer PA-Timing-Test wurde hier durchgeführt. Nach erfolgreicher
Messung bei 20 WPM auch andere Geschwindigkeiten messen.

### Vorgehensweise beim PA-Vorlauf

Für die erste CAT-Nachricht wird vor dem eigentlichen Text mindestens eine
CW-Leerstelle gesendet. Im untersuchten piHPSDR-CAT-Code startet sie den
automatischen TX und repräsentiert 6 Dit-Zeiten ohne Tastung. Die Anzahl ist so
gewählt, dass die nominale Leerpause mindestens 200 ms (und ggf. der angeforderte
WinKey-Lead-in bis 1000 ms) beträgt. Bei 20 WPM ergibt ein Leerzeichen 360 ms.
Bei 60 WPM ergeben zwei Leerzeichen 240 ms. Die Leerzeichen sind keine
Audio-Töne. Es gibt keinen eigenständigen TX-Befehl, der bei einer
unterbrochenen Verbindung den Sender ohne CW-Text in MOX halten könnte.
`--lead-ms 300` ist bei Bedarf möglich (150..1000 ms).

piHPSDR entscheidet selbst über das Ende des TX. Die Bridge sendet niemals
`TX;` oder einen Dauerträger. Bei langen Nachrichten werden kleine Blöcke
mit max. 24 CAT-Zeichen nachgefüllt. Zusammenhängenden Text per Sendbutton
senden, nicht langsam einzelne Buchstaben eintippen: bei einer leeren
Warteschlange schaltet das Original-piHPSDR automatisch wieder auf RX.

## 5. CAT-CW-Hangtime direkt im WinKeyer (neu in v0.2)

Die unveränderte piHPSDR-Version `pihpsdr-cw-v02-test` verwenden. Kein Patch
und keine Neukompilierung am Raspberry Pi. Die Bridge nutzt am Ende eines
CW-Textblocks begrenzte, stumme CAT-Leerzeichen (`KY  ;` einzeln pro
Leerzeichen). piHPSDR taktet jedes mit null Key-down-Samples und sechs Dits
Pause. Ein separater TX-Befehl wird nicht verwendet; die Radio-CW-Steuerung
beendet die Aussendung wieder nach ihrem regulären Timeout.

- `--hang-ms 500`: Standard-Zielwert, ab letztem HF-Element.
- `--hang-ms 700`: längere Pause.
- `--hang-ms 0`: neue Hangtime-Funktion deaktiviert, ursprüngliches CAT-Verhalten.
- Einstellbereich: 0 bis 1000 ms, als Startparameter auf Windows.
- Der Zielwert ist **näherungsweise**, nicht millisekundengenau. Der
  reguläre CAT-Timeout (~250 ms) und die WPM-abhängigen Dit-Schritte
  bestimmen die tatsächliche Haltezeit. Es wird die nächstliegende
  verfügbare Zeit gewählt, mindestens eine stumme Pause.
- Beispiele für 500 ms Ziel bei 10 / 15 / 20 / 30 WPM: nominal etwa
  610 / 490 / 430 / 610 ms. Bei sehr langsamer Geschwindigkeit kann
  die kleinste wirksame Pause länger sein als der gewählte Zielwert.
- Die Bridge versucht, die Pause erst kurz vor Ende des Textes und
  nur bei bestätigtem CW-TX anzuhängen. Zusätzlicher Text hat Vorrang,
  solange die Pause noch nicht übertragen ist. Schon übertragene Pausen
  können nicht aus dem Radio-Puffer gelöscht werden.
- Keine Hangtime im RX-Leerlauf, kein zusätzliches Morsezeichen, keine
  künstlichen Zeichen-Echos an MRP40. Abbruch wie bisher per RX-Befehl.
- CAT-Abbruch/Verbindungsverlust: bereits übertragene Zeichen/Pausen
  können noch abgearbeitet werden; der Radio-CAT-Keyer beendet sie
  selbstständig. Keine unbegrenzte MOX-Haltefunktion.
- Je nach tatsächlichem Netzwerk-, DSP- und CAT-Timing kann die
  Hangtime bei schnellem/nachtröpfelndem Text verfehlt werden. Zeitpunkt
  der RX-Umschaltung und letztes HF-Element am Dummyload messen.
- Konsolenausgabe: `CW HANG target=500 ms, 1 silent space(s), nominal 430 ms`
  (Beispiel für 20 WPM). Die tatsächliche RX-Rückmeldung folgt als
  `radio reports RX`.

## Umfang und Grenzen v0.2

- WK2-Host-Open/-Close, Echo-Test, Speed, grundlegende Initialisierungsbefehle,
  Status, Zeichen-Echo, Clear Buffer, Backspace für noch nicht übertragene
  Zeichen, gängige Prosigns, XOFF-Schwelle und Pufferbegrenzung.
- Mode/Speed-Konfiguration verarbeitet; WPM 5–60, Änderungen während einer
  Nachricht werden erst für die nächste Sendung wirksam.
- Zeichen-Echos zeitlich geschätzt (keine echte HF-Quittierung).
- Kein vollständiger WinKeyer: keine Paddle-Unterstützung, EEPROM,
  direkte PTT/Dauerträgersteuerung, präzise Pause, native WK2-Tail-Konfiguration,
  Farnsworth, Gewichtung oder beliebige gepufferte Sonderbefehle.
  Nicht implementierte Steueraktionen werden protokolliert.
- Aktiver oder fremder TX, Nicht-CW bzw. Split verhindern den Sendestart.
- Abbruch leert den lokalen Puffer und sendet bei aktiver Bridge `RX;`
  (Best Effort). Bei CAT-Ausfall können bereits übertragene Zeichen weiterlaufen;
  lokale RX/MOX-Bedienung sowie PA-Abschaltung müssen erreichbar bleiben.
- Pausen zwischen langsam getippten Zeichen können erneute TX/RX-Wechsel
  bewirken. Bereits gesendete stumme Tail-Pausen können ein nachfolgendes
  Zeichen verzögern. Die Bridge hält die PA nicht dauerhaft aktiv.
- Die vorherige v0.1 wurde mit MRP40 und SAUBerry9 getestet. Die neue
  v0.2-Hangtime ist bislang nur automatisiert simuliert (31 Tests), noch
  nicht am realen TRX oder mit MRP40 geprüft. Erst danach GUI-Integration.
- Nur vertrauenswürdiges lokales Netz verwenden, CAT-Port nicht aus dem
  Internet freigeben.

## Tests

```powershell
Clear-Host
py -3 -m unittest discover -s tests -v
```

## Referenzen

- K1EL WK2-Protokoll: https://k1elsystems.com/files/WK2_Datasheet_v23.pdf
- MRP40: https://www.polar-electric.com/Morse/MRP40-EN/MRP40_Help/Pages/TX_Settings.html
- Untersuchte piHPSDR-Basis: https://github.com/dl1ycf/pihpsdr/blob/77bb7f022156b1360d39d5954edc3f98eabcd7fe/src/rigctl.c
