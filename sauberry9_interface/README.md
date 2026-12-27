# SAUBerry9 Interface – Windows

OE9SAU · aktueller Quellstand v1.1.0

Kombiniert VBAN-Audio RX/TX mit separatem RX-Monitor und den virtuellen CAT-WinKeyer in einem
Querformat-Fenster. Der eigenständige [VBAN Client v0.4.2](../vban_client/README.md)
bleibt als Alternative erhalten. Der [WinKeyer v0.2.1](SAUBerry9_WinKeyer_v0.2.1/README.md)
steht auch separat als Konsolenprogramm zur Verfügung.

- [Interface v1.1.0 – Quellcode, Bedienung und Build](SAUBerry9_Interface_v1.1.0/README.md)
- [Aktueller Raspberry-Pi-Stand](../how-to-install/piHPSDR/current/README.md)

## Start / Windows-EXE

PowerShell im Ordner `sauberry9_interface/SAUBerry9_Interface_v1.1.0` öffnen:

```powershell
Clear-Host
py -3 -m pip install -r requirements.txt
py -3 .\gui.py
```

```powershell
Clear-Host
py -3 -m pip install pyinstaller
.\build-exe.cmd
```

Ergebnis: `dist\SAUBerry9_Interface_v1.1.0.exe`. Der Quellstand,
Icon und die Buildskripte sind vorhanden. Diese Ablage enthält keine
neu auf Windows erstellte EXE. VSPE und virtuelle Audiokabel müssen
separat installiert sein; keine Treiber oder Lizenzen enthalten.

## Betriebsarten

| Anwendung | Audio | Steuerung |
|---|---|---|
| WSJT-X / FT8 | VBAN RX+TX, VAC Line 1/2 | CAT TCP 19090, Fake It |
| VarAC / VARA HF | VBAN RX+TX, VAC Line 1/2 | TS-2000 CAT-Profil |
| MRP40 CW | optional VBAN RX, TX-Audio aus | WinKeyer über VSPE Pair COM70/71, CAT KY |

Die Portnummern sind Beispiele der getesteten Installation. Wenn VSPE
COM70/71 bereits bereitstellt, muss die VSPE-Oberfläche nicht offen bleiben.
Bei nicht vorhandenen Ports hängt die automatische Erzeugung von der
registrierten VSPE-Version ab; kein eigener virtueller COM-Treiber enthalten.

CW: am Radio CWL/CWU, **CW handled in Radio aus**, Break-In ein
(100 ms), CW Pitch 600 Hz. Im Interface Start-WPM 20, PA-Vorlauf 200 ms,
Hangtime-Ziel 1000 ms; an die tatsächliche Anlage anpassen. HF-Freigabe
ist standardmäßig aus. Vor Sendetest Dummyload, niedriger Drive und keine
parallel sendenden Programme. Hangtime ist näherungsweise; der Keyer
übernimmt keinen garantierten Hardware-TX-Inhibit.

Status: Einzelkomponenten und MRP40-Textübergabe wurden am Gerät
erprobt, GUI-Layout vom Anwender akzeptiert. Der kombinierte Windows-Build
wurde nicht in dieser Entwicklungsumgebung ausgeführt. Siehe paketbezogene
Testprotokolle.
