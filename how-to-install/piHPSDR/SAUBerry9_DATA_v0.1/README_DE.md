# SAUBerry9 – Netzwerk-DATA v0.1
OE9SAU · 20.12.2026 · Testversion auf der bewährten AF-Version

## Umfang

1. **VBAN dauerhaft**: eigener systemd-Benutzerdienst, der die beiden
   zuvor interaktiv in pw-cli getesteten Module startet. Kein zweites SSH-Fenster
   zum Offenhalten; kein Eingriff in die globale PipeWire-Konfiguration.
   Der Dienst wartet auf eine IP-Route und PipeWire und versucht bei fehlenden
   Audiogeräten oder geändertem Routing erneut zu starten. Start bei Anmeldung
   des Benutzers pi (wie bei der bestehenden Desktop-Autostart-Installation).
2. **DATA RX unabhängig von AF**: Der WDSP-Panel-Gain für RX1 wird bei
   eingeschalteter Funktion auf 1 gesetzt. Nach dem DSP wird die bisherige
   AF-dB-Abschwächung auf alle normalen Audioausgänge angewendet, während
   der DATA-Stream vor dieser Abschwächung abgezweigt wird. -40 dB bedeutet
   weiterhin echte Lautsprecher-Stummschaltung. RX2 bleibt wie bisher.
   DATA nimmt den linken Kanal von RX1 und dupliziert ihn auf L/R des
   getesteten VBAN-Stereoformats. Bei TX wird DATA-Audio stummgeschaltet.
   Ein getrennter PulseAudio-Worker mit begrenztem FIFO (8192 Frames)
   hält Netzwerk-/Soundserver-Wartezeiten aus dem RX-DSP-Thread heraus.
   Bei vollem FIFO werden alte Samples verworfen, nicht der RX blockiert.
3. **DATA-Pegel**: Default -6 dB, getrennt von AF; beim Start über
   SAUBERRY9_DATA_RX_DB im Bereich -60 bis 0 dB einstellbar. In Voicemeeter
   kann zusätzlich B1 angepasst werden. Eine neue Menü-/Slider-Oberfläche
   ist noch nicht enthalten.

TX-Audioauswahl, CAT/PTT, ATU, PA-Messung, RBC und der übrige
bestehende Funktionsumfang werden nicht geändert. Automatische TX-Quellenwahl,
HF-Sicherheit bei Verbindungsabbruch und Integration in den produktiven
Autostart sind weitere Schritte. Kein automatischer TX bei Netzwerkfehlern
neu implementiert; vorläufig nicht unbeaufsichtigt senden.

## Vorhandene getestete Daten

| Parameter | Einstellung |
|---|---|
| RPi | 192.168.1.226 |
| Windows-PC | 192.168.1.235 |
| RX VBAN | SAUBerry_RX |
| TX VBAN | SAUBerry_TX |
| UDP-Port | 6980 in beide Richtungen |
| CAT | 192.168.1.226:19090 |
| Format | 48000 Hz, PCM 16 Bit, Stereo (TX/RX auf dem LAN) |
| Pulse DATA-Sink | sauberry_vban_rx |
| Pulse DATA-Source | sauberry_vban_tx |

Das LAN-Format bleibt zunächst wie im tatsächlich funktionierenden Test
Stereo; piHPSDR nimmt TX weiterhin mit 48 kHz Mono auf (PipeWire konvertiert).
B1 empfängt RX, B2 wird ausschließlich mit dem Voicemeeter AUX-Eingang
für TX versorgt. Windows-Default-Wiedergabe bleibt die normale Soundkarte.

## 1. ZIP kopieren und entpacken

In /home/pi wie gewohnt entpacken:

```bash
clear
cd /home/pi
unzip SAUBerry9_DATA_v0.1.zip
cd SAUBerry9_DATA_v0.1
sha256sum -c SHA256SUMS
```

## 2. Bisherige temporäre VBAN-Testverbindung aufräumen

RX sicherstellen, WSJT-X Enable Tx deaktivieren, piHPSDR normal schließen.
Voicemeeter darf laufen. Kein Raspberry-Pi-Neustart erforderlich. In SSH 2
nur den vorherigen TEST-Loopback mit Ziel sauberry_vban_rx entfernen:

```bash
clear
pactl list short modules | awk '$2=="module-loopback" && /sauberry_vban_rx/ {print $1}' |
while read -r id; do
    pactl unload-module "$id"
done
```

In SSH 1 bei pw-cli anschließend `quit` eingeben, um die beiden
temporären VBAN-Geräte freizugeben. Danach in SSH 2 überprüfen:

```bash
clear
pactl list short sinks
pactl list short sources
pactl get-default-sink
pactl get-default-source
```

Die früheren temporären Null-Sinks sauberry_data_rx und sauberry_data_tx
sind in dieser Ausbaustufe nicht notwendig. Optional können genau diese
zwei Test-Module mit folgendem Befehl entfernt werden; die normalen
C-Media-Geräte bleiben bestehen:

```bash
clear
pactl list short modules | awk '$2=="module-null-sink" && /sink_name=sauberry_data_(rx|tx)( |$)/ {print $1}' |
while read -r id; do
    pactl unload-module "$id"
done
```

Nur bei Bedarf Standardgeräte wiederherstellen (entsprechend der
bisherigen tatsächlichen Hardware):

```bash
clear
pactl set-default-sink alsa_output.usb-C-Media_Electronics_Inc._USB_Audio_Device-00.analog-stereo
pactl set-default-source alsa_input.usb-C-Media_Electronics_Inc._USB_Audio_Device-00.mono-fallback
```

## 3. Dauerhaften VBAN-Dienst installieren

Als pi, NICHT sudo:

```bash
clear
cd /home/pi/SAUBerry9_DATA_v0.1
./install-vban.sh 192.168.1.235
```

Der Installer legt drei Dateien unter ~/.local/lib bzw. ~/.config an
und startet noch nichts. Anders als bei der globalen PipeWire-
Konfiguration wird bei noch nicht verfügbarem WLAN der normale Audio-
Server nicht auf die Netzwerkroute warten müssen. Das getestete pw-cli
wird stattdessen in einer eigenen PTY vom Benutzerdienst betrieben.
Die Adresse des Windows-PCs muss stabil bleiben (DHCP-Reservierung
empfohlen) oder in ~/.config/sauberry9/vban.env angepasst werden.

Start und Autostart des neuen VBAN-Dienstes erst jetzt aktivieren:

```bash
clear
systemctl --user enable --now sauberry9-vban.service
sleep 5
systemctl --user status sauberry9-vban.service --no-pager -l
pactl list short sinks
pactl list short sources
pactl get-default-sink
pactl get-default-source
```

Erwartet: sauberry_vban_rx und sauberry_vban_tx, C-Media bleibt Default.
Der Dienst meldet beim Neustart automatisch Verbindungsversuche.
Bei Problemen: `journalctl --user -u sauberry9-vban.service -n 80 --no-pager`.
Der Dienst darf nur im vertrauenswürdigen LAN betrieben werden. VBAN ist
nicht authentifiziert; die PipeWire-1.2.7-Empfangsimpl. bindet bei
Unicast den Port an alle lokalen Adressen. Keine Portweiterleitung aus
dem Internet, für externe Netze zusätzliche Netz-/Firewallbeschränkung.
Der Dienst richtet keine neue Firewallregel ein.

## 4. Separate piHPSDR-Testversion bauen

Basis ist /home/pi/pihpsdr-af-test (ATU/PA/AF+Mute), neue Kopie
/home/pi/pihpsdr-data-v01-test. Kein make install, kein Umpointen des
Desktops oder Autostarts. Der Installer verweigert bereits vorhandene
Zielordner und prüft zunächst den Patch gegen die tatsächliche Basis.

```bash
clear
cd /home/pi/SAUBerry9_DATA_v0.1
./prepare-pihpsdr-test.sh
```

Vorhandene Buildoptionen müssen mit der funktionierenden PulseAudio-
Version übereinstimmen. Das Skript kontrolliert nach dem Build
die libpulse-simple-Verknüpfung. Bei einem Fehler nichts an der
Originalinstallation ändern; Ausgabe zur Diagnose schicken.

```bash
clear
cd /home/pi/SAUBerry9_DATA_v0.1
sh tests/run.sh /home/pi/pihpsdr-data-v01-test/src
```

## 5. Testversion manuell starten

Vor dem Start alle anderen piHPSDR-Instanzen über die Oberfläche
normal beenden. Im Terminal der Raspberry-Pi-Desktop-Sitzung
(oder mit der schon vorher funktionierenden SSH-GUI-Umgebung):

```bash
clear
cd /home/pi/SAUBerry9_DATA_v0.1
./start-data-test.sh
```

Das Skript setzt SAUBERRY9_MEASURE=1, SAUBERRY9_ATU=1,
SAUBERRY9_DATA_RX=1, DATA-Sink sauberry_vban_rx und Standard-DATA-Pegel
-6 dB. Bei Bedarf beim nächsten Start z. B. einen kleineren Pegel wählen:

```bash
clear
cd /home/pi/SAUBerry9_DATA_v0.1
SAUBERRY9_DATA_RX_DB=-12 ./start-data-test.sh
```

Normales RX-Audio weiterhin explizit auf C-Media USB einstellen.
Das DATA-Gerät nicht als normalen Local Audio Output auswählen.
TX-Quellenwahl im TX-Menü weiterhin manuell (DATA TX = neue VBAN-Quelle).
Der bisherige Mikrofon-/DATA-Test hat die Mikrofoneinstellung ggf. bereits
geändert: beim normalen Sprechfunk C-Media-Mikrofon wieder auswählen.

## 6. RX-Test

- WSJT-X Input = Voicemeeter B1; Output = Voicemeeter AUX Input.
- Empfang wie zuvor, TX deaktiviert.
- Im Terminal der Testversion muss "SAUBerry9 DATA RX: connected to
  sauberry_vban_rx" erscheinen.
- Unter `pactl list sink-inputs` muss der unabhängige Stream
  "SAUBerry9 DATA RX" auftauchen, zusätzlich zum normalen RX-Stream.
- AF von -20 auf -30 und -40 dB ändern; PC-DATA-Pegel muss dabei
  gleich bleiben (bei gleichem Empfangssignal).
- Mute-Taster mehrfach drücken: lokale Lautsprecher stumm, FT8-Wasserfall
  und Decodierung unverändert. Mouse-AF und RBC-Encoder prüfen.
- DATA-Bus in Voicemeeter auf passenden WSJT-X-Pegel einstellen.
- Die alte Monitor-Loopback-Verbindung darf nicht mehr aktiv sein:
  sonst würde zusätzlich das AF-abhängige Audio in den VBAN-Sender gemischt.
- Reboot-/Anmeldetest erst nach erfolgreichem manuellen RX-Test:
  `systemctl --user status sauberry9-vban.service` und Audio-Geräte prüfen.
  Der bisherige piHPSDR-Autostart bleibt bis zur Freigabe auf der alten Version.

## Rückfall

Testversion schließen, VBAN-Dienst bei Bedarf deaktivieren:

```bash
clear
systemctl --user disable --now sauberry9-vban.service
pactl get-default-sink
pactl get-default-source
```

Über die bestehende Desktop-Verknüpfung die alte AF-Version wieder starten.
Den Mikrofoneingang bei Bedarf auf C-Media zurückstellen. Kein ursprünglicher
Anwendungsordner wird gelöscht; kein systemweiter Dienst wurde geändert.
VBAN kann später wieder mit `systemctl --user enable --now sauberry9-vban.service`
aktiviert werden.

## Teststand

Gesamter ursprünglicher VBAN-Prototyp (RX, FT8, CAT/PTT, TX und HF-Test)
am Gerät erfolgreich. Neues Paket: Patch gegen DL1YCF 77bb7f022 und die
Makefile-Datei des bisherigen Popup-v0.4-Stands geprüft. C-Tests für AF,
Mute, DATA, Clipping und FIFO sowie Python-Tests für die Service-Logik
und simulierte PTY-Sitzung bestanden. Der vollständige ARM/piHPSDR-Build
und Betrieb des neuen systemd-Dienstes wurden hier nicht am Gerät
ausgeführt. Vor produktiver Übernahme sind diese Zieltests erforderlich.
