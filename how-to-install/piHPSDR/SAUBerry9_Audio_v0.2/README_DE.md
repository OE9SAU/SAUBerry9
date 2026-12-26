# SAUBerry9 Audio v0.2
OE9SAU · 23.12.2026 · Aufbau auf der funktionierenden DATA v0.1

## Änderungen
- RX-Auswahl: USB-Soundkarte, Built-in Audio, SAUBerry9 DATA RX (VBAN).
  Alle sonstigen normalen Wiedergabegeräte bleiben ebenfalls sichtbar.
  Der interne DATA-Bus und alte `sauberry_data_*`-Testgeräte sind ausgeblendet.
- TX-Auswahl: lokale Mikrofone und SAUBerry9 DATA TX (VBAN), sofern
  vorhanden. Alle Monitor-Quellen werden via PulseAudio-Monitor-Metadaten
  sowie `.monitor`-Suffix ausgeblendet. Interne DATA-Quellen werden ebenfalls
  nicht als Mikrofon angeboten.
- Alte gespeicherte RX-Quellen, die nicht mehr auswählbar sind, werden
  bei geöffnetem Local Audio Output auf ein verfügbares Nicht-VBAN-Gerät
  zurückgeführt (USB bevorzugt). Keine heimliche TX-Quellenwahl: ungültige
  lokale TX-Quelle wird abgelehnt. Beim Start/Öffnen des TX-Menüs bitte
  manuell eine gültige Quelle wählen und Local Microphone prüfen.
- Bei ausgewähltem RX-VBAN und aktivem SAUBERRY9_DATA_RX=1 wird bewusst kein
  zweiter RX-0-Stream geöffnet; das vorhandene AF-unabhängige DATA-Audio
  wird bereits per Loopback an VBAN weitergeleitet. Local Audio Output auf
  VBAN bedeutet somit: kein zusätzlicher Lautsprecherausgang; PC-Audio
  bleibt wie bisher AF-unabhängig, nicht über den AF-Regler einstellbar.
  Nur RX1 (interne Receiver-ID 0) speist den DATA-Bus. RX2 darf bei aktivem
  DATA nicht zusätzlich auf dasselbe VBAN-Gerät spielen. Ohne aktiviertes
  DATA kann VBAN wie ein gewöhnlicher Ausgang benutzt werden.
- Kein Betriebsartenwechsel für TX, keine Änderung an CW-Decoder, CAT,
  PTT, ATU, PA, RBC, DATA-Pegel oder PipeWire/VBAN-Systemdiensten. Keine
  manuelle Umstellung des RX-Geräts für FT8 erforderlich. Der DATA-Stream
  läuft unabhängig von der Local-Audio-Auswahl.

## Installieren, ohne die laufende Version zu ändern

ZIP nach /home/pi kopieren und entpacken:

```bash
clear
cd /home/pi
unzip SAUBerry9_Audio_v0.2.zip
cd SAUBerry9_Audio_v0.2
sha256sum -c SHA256SUMS
./prepare-pihpsdr-test.sh
```

Das Skript prüft den Patch gegen die tatsächliche v0.1-Basis, kopiert
`/home/pi/pihpsdr-data-v01-test` in `/home/pi/pihpsdr-audio-v02-test`,
prüft die neue Routing-Logik und baut `pihpsdr-sauberry9-audio-v02`.
Ein bereits vorhandener Zielordner wird nicht überschrieben. Kein `sudo`,
kein `make install`; der alte Desktop-Link und labwc-Autostart bleiben
unverändert. Bei einem Build-Fehler die Ausgabe schicken; keine Originaldateien
ändern.

## Teststart

RX sicherstellen, WSJT-X Enable Tx deaktivieren. Die laufende piHPSDR-Instanz
normal über die GUI beenden. Im Terminal der Pi-Desktop-Sitzung oder in der
bisher funktionierenden SSH-GUI-Umgebung:

```bash
clear
cd /home/pi/SAUBerry9_Audio_v0.2
./start-audio-test.sh
```

Das Startskript prüft die bestehende DATA->VBAN-Topologie und lädt den
bekannten DATA-Pegel -6 dB (bei Bedarf per SAUBERRY9_DATA_RX_DB überschreiben).
Es startet keine zweite piHPSDR-Instanz und installiert keine Dienste.

## Prüfen

1. RX-Auswahl öffnen: USB, Built-in, VBAN; kein internes DATA-Gerät.
2. USB wählen und Local Audio Output aktivieren. Normales RX-Audio prüfen.
3. TX-Menü öffnen: keine Monitor-Einträge; VBAN und vorhandene Mikrofone
   sichtbar. Wenn kein USB-Mikrofon existiert, wird auch keines angezeigt.
   Die zuvor funktionierende TX-Quelle prüfen und manuell wählen. TX auslassen.
4. Routing prüfen:

```bash
clear
pactl list short sinks
pactl list short sources
pactl list sink-inputs | grep -E 'Sink Input #|Sink:|media.name'
```

Erwartet: `RX-0` an USB, `SAUBerry9 DATA RX` am internen DATA-Sink,
ein Loopback zum VBAN-Sink. Monitor-Quellen bleiben in `pactl` technisch
vorhanden (dies ist beabsichtigt), nur piHPSDR blendet sie aus.
5. VBAN im RX-Menü auswählen: `RX-0` verschwindet, DATA und Loopback bleiben.
   Keine zweite Einspeisung in VBAN. Kein Audio am USB-Lautsprecher in diesem
   Auswahlzustand; AF beeinflusst den DATA-Pegel nicht. Wieder USB wählen.
6. CW-Decoder und FT8-Empfang mit unverändertem DATA-Bus prüfen. Erst nach
   erfolgreichem RX-Test einen kontrollierten DATA-/Mikrofon-TX-Test an der
   geeigneten Last mit niedriger Leistung durchführen.
7. Umstellung von Desktop und Autostart erst nach Freigabe, nicht Teil dieses
   Pakets. Bei Bedarf Testversion normal schließen und alten Desktop-Link nutzen.

## Teststand / Grenzen
- Patch-Anwendbarkeit auf die im vorigen DATA-v0.1-Paket verwendete
  PulseAudio-Quelldatei geprüft; Policy-Tests auf Entwicklungsrechner 26/26.
- Vollständiger piHPSDR-Build und Live-Routing-Test auf dem RPi stehen aus.
  Entwicklungsumgebung hat keine GTK/PulseAudio-Entwicklungsbibliotheken.
- Die Auswahl verhindert doppelte Streams, die piHPSDR selbst öffnet. Keine
  Kontrolle extern manuell verschobener PipeWire-/PulseAudio-Streams oder
  zusätzlicher fremder Loopbacks. Bestehende Audio-Services nicht verändern.
- Keine neue TX-Sicherheitslogik oder automatische Eingangsumschaltung.

GPL-3.0-or-later, siehe COPYING.piHPSDR.
