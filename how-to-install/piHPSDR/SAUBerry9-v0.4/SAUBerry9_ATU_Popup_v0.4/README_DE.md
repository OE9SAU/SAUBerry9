# SAUBerry9 ATU-Popup v0.4
OE9SAU · 19.12.2026

## Neu in v0.4
- Titel **SAUBerry9 ATU**; die Kopfzeile bleibt anfassbar/verschiebbar.
- GTK-Themefarben für den neutralen grauen Hintergrund (bei hellem Theme),
  native Menü-/Fensterfarben und GTK-Buttons statt der blaugrauen Sonderfarben.
- Kontrastreiche Statusfläche: gelb (Warten/Abstimmen), grün (Erfolg), rot (Fehler).
- L in µH (2 Nachkommastellen), C in pF (ganze Zahl).
- LC=0 wird als C–L, LC=1 als L–C angezeigt.
- Dieselbe Berechnung wie `berlgesamt` und `bercgesamt` der dl4jal-Firmware:
  L = L-Maske × 0,06875 µH; C = C-Maske × 15,625 pF.
  Es sind nominale Bauteilsummen, keine direkt gemessenen Induktivitäten/Kapazitäten.
  Keine zusätzlichen I²C-Register; ATU-Firmware 0.3 bleibt unverändert.
  Während TUNE werden Livewerte, nach gültigem Match die letzten Matchwerte genutzt.
- I²C-Fehlerzähler bleiben im Fenster ausgeblendet. Internes Fehlerprotokoll bleibt.
- Position, Abbrechen/Schließen sowie sämtliche TUNE-Abläufe bleiben wie in v0.3.

## Installation: nur eine der beiden Varianten auswählen
Zuerst piHPSDR normal schließen. ZIP nach /home/pi kopieren und dort entpacken
(überspringen, wenn schon entpackt):

    clear
    cd /home/pi
    unzip SAUBerry9_ATU_Popup_v0.4.zip

### A – v0.3 ist bereits in /home/pi/pihpsdr-popup-test installiert
Eigene Testkopie für v0.4; die bisherige v0.3 und die Originalinstallation
bleiben unverändert. Die bereits gespeicherte Popup-Position wird mitkopiert.

    clear
    cd /home/pi
    test ! -e pihpsdr-popup-v04-test && cp -a pihpsdr-popup-test pihpsdr-popup-v04-test && cd pihpsdr-popup-v04-test && git apply --check ~/SAUBerry9_ATU_Popup_v0.4/Update_v0.3_to_v0.4.patch

Nur wenn der vorherige Befehl ohne Fehler abgeschlossen wurde und sich das
Terminal in /home/pi/pihpsdr-popup-v04-test befindet:

    clear
    cd /home/pi/pihpsdr-popup-v04-test && git apply ~/SAUBerry9_ATU_Popup_v0.4/Update_v0.3_to_v0.4.patch && make -j2 PROGRAM=pihpsdr-sauberry9-v04 pihpsdr-sauberry9-v04

### B – v0.3 wurde noch nicht installiert (PA-Test mit ATU v0.2)
Komplettpatch für DL1YCF Commit 77bb7f022156b1360d39d5954edc3f98eabcd7fe
mit den bereits vorgenommenen Patches ATU v0.2 und PA Measurement v0.1.
Ausgangsverzeichnis: /home/pi/pihpsdr-pa-test. Falls die neue Testkopie schon
existiert, keinesfalls erneut in sie kopieren; erst den vorhandenen Stand prüfen.

    clear
    cd /home/pi
    test ! -e pihpsdr-popup-v04-test && cp -a pihpsdr-pa-test pihpsdr-popup-v04-test && cd pihpsdr-popup-v04-test && git apply --check ~/SAUBerry9_ATU_Popup_v0.4/SAUBerry9_ATU_Popup_v0.4.patch

Nur wenn der vorherige Befehl ohne Fehler abgeschlossen wurde und sich das
Terminal in /home/pi/pihpsdr-popup-v04-test befindet:

    clear
    cd /home/pi/pihpsdr-popup-v04-test && git apply ~/SAUBerry9_ATU_Popup_v0.4/SAUBerry9_ATU_Popup_v0.4.patch && make -j2 PROGRAM=pihpsdr-sauberry9-v04 pihpsdr-sauberry9-v04

Kein make install. Der originale Desktop-Link bleibt unverändert.

## Test ohne Sendefreigabe (Monitor)
Nur eine piHPSDR-Instanz gleichzeitig starten.

    clear
    cd /home/pi/pihpsdr-popup-v04-test
    SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=monitor ./pihpsdr-sauberry9-v04

Kurzer ATU-Tastendruck: Titel, Farbe und Verschiebung prüfen. RF-Timeout
abwarten, es wird kein automatischer Träger eingeschaltet. Position wird
in atu_popup_position.ini im Testverzeichnis gespeichert.

## Anschließend Kombinationstest am Dummyload
Monitor-Version vorher schließen. Kleine TUNE-Leistung, 100-W-PA noch nicht
verwenden. Kurzer ATU-Tastendruck. L/C-Werte auf ATU-LCD und im Popup vergleichen.
Beide Abbruchwege und normales unabhängiges piHPSDR-TUNE erneut prüfen.

    clear
    cd /home/pi/pihpsdr-popup-v04-test
    SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 ./pihpsdr-sauberry9-v04

Beispiel: L-Maske 16, C-Maske 42, LC=0 ergibt
L: 1.10 µH   C: 656 pF   C–L.

Optional: mitgelieferten separaten Desktop-Link nach erfolgreichem Test nutzen.

    clear
    cp ~/SAUBerry9_ATU_Popup_v0.4/SAUBerry9-v04-Test.desktop ~/Desktop/
    chmod +x ~/Desktop/SAUBerry9-v04-Test.desktop

## Prüfstand
- Alle 128 L-/C-Masken und beide LC-Varianten, Live-/Last-Auswahl und Rundung getestet.
- Positionstest und bestehende ATU-/PA-Tests bestanden.
- Komplett- und Update-Patch ergeben dieselben Dateien; apply/reverse geprüft.
- I²C-Transport, ATU-Zustandsmaschine, PA-Kalibrierung und Radioanbindung gegenüber
  Popup v0.3 byte-identisch. Der ATU-Treiber und das Registerprotokoll bleiben gleich.
- Vollständige GTK3/WDSP-Kompilierung, tatsächliche Optik im gewählten GTK-Theme
  sowie Drag-/HF-Funktionstest am Raspberry Pi noch nicht ausgeführt.
- Der Ordner src enthält die Popup-Quelldateien und als Testabhängigkeit das
  unveränderte atu_i2c.h. Für die Installation ausschließlich die Patches verwenden.
