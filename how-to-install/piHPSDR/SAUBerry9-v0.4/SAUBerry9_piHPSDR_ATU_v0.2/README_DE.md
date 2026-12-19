# SAUBerry9 – piHPSDR / ATU-100 Integration v0.2
OE9SAU · 18.12.2026 · Testversion für DL1YCF/piHPSDR

## Hardware und Ablauf

- Raspberry Pi übernimmt direkt die Kommunikation mit dem ATU-100 (PIC FW 0.3).
- /dev/i2c-1, 7-Bit-Adresse 0x30, vorhandener 3,3/5-V-Pegelwandler
  und Pull-ups, erprobte Busgeschwindigkeit 50 kHz.
- Filters-Interface v3.2 (0x22), MAX11613 (0x34), RBC und PIC-Firmware
  bleiben unverändert. Kein neuer Arduino, kein zusätzlicher GPIO.
- Das ATU-LCD/OLED und seine originalen langen Tastendrücke bleiben erhalten.
- Der kurze Frontplattentaster erzeugt REQUEST_RF + neue Ereignisnummer.
- piHPSDR prüft den vollständigen Snapshot und zeigt ein nichtmodales Popup.
- Im Automatikmodus startet nur dieses neue Ereignis den vorhandenen TUNE-Träger.
  Die Leistung stammt unverändert aus den piHPSDR-TX/TUNE-Einstellungen.
- Bei DONE, MATCH_FAILED, ABORT, TX_LOST oder RF_TIMEOUT: eigener Träger AUS,
  Ergebnis anzeigen, Popup nach 5 Sekunden ausblenden. Bei DONE/MATCH_FAILED
  werden LAST_SWR und LAST_P statt der nach TX-Off auf 0 fallenden Live-Werte gezeigt.
- Die normale piHPSDR-TUNE-Schaltfläche startet den ATU nicht.
- Keine Statusquittierung oder Relaisbefehle durch piHPSDR nötig.

## 1. Vor dem Test

Testmaster auf dem Pi und am Arduino beenden! Nur ein ATU-Snapshot-Master
gleichzeitig. Andere Geräte am Bus dürfen weiterlaufen.
Prüfe, dass der Linux-Benutzer Zugriff auf /dev/i2c-1 hat:

    ls -l /dev/i2c-1
    id

Falls die Gruppe i2c fehlt und das Device dieser Gruppe gehört:

    sudo usermod -aG i2c pi

Danach Benutzer ab- und wieder anmelden. piHPSDR nicht als root starten.

## 2. Ausschließlich in der unabhängigen Testkopie installieren

Original: /home/pi/pihpsdr/pihpsdr
Test: /home/pi/pihpsdr-atu-test/pihpsdr-atu
Die .props-Dateien sind relativ zum Arbeitsverzeichnis. Deshalb beim
Start immer zuerst in das Testverzeichnis wechseln. Die Originalversion
mit eigener Konfiguration und unveränderter Binärdatei bleibt erhalten.
Niemals beide Instanzen gleichzeitig betreiben.

Falls noch keine Testkopie existiert:

    clear
    cd /home/pi
    cp -a pihpsdr pihpsdr-atu-test

ZIP nach /home/pi kopieren und entpacken:

    clear
    cd /home/pi
    unzip SAUBerry9_piHPSDR_ATU_v0.2.zip
    cd /home/pi/pihpsdr-atu-test
    git status --short
    git rev-parse HEAD
    git apply --check ~/SAUBerry9_piHPSDR_ATU_v0.2/SAUBerry9_ATU_v0.2.patch

Geprüfte Basis: dl1ycf/pihpsdr, Commit
77bb7f022156b1360d39d5954edc3f98eabcd7fe (src/-Verzeichnis).
Lokale Änderungen bleiben erhalten, sofern die Patch-Kontexte passen.
Wenn git apply --check fehlschlägt, keinesfalls erzwingen.

Nur wenn die Prüfung erfolgreich war:

    clear
    cd /home/pi/pihpsdr-atu-test
    git apply ~/SAUBerry9_piHPSDR_ATU_v0.2/SAUBerry9_ATU_v0.2.patch
    make -j2 PROGRAM=pihpsdr-atu pihpsdr-atu

Die bisherigen Makefile-Optionen für Radioberry verwenden.
Der Zielname pihpsdr-atu betrifft nur die Testkopie. Kein make install.
Falls Compileroptionen geändert wurden, ist ein clean rebuild NUR in der
Testkopie sinnvoll. Das Original nicht anfassen.

## 3. Zuerst Monitor-Modus (kein automatischer Träger)

Die bisherige piHPSDR-Instanz normal schließen.
Dann aus dem Terminal auf dem Desktop des Pi starten:

    clear
    cd ~/pihpsdr-atu-test
    SAUBERRY9_ATU=monitor ./pihpsdr-atu

Die Radioberry wie sonst auswählen. Nach Start ca. 2 Sekunden warten,
dann den kurzen ATU-TUNE-Taster betätigen. Popup erscheint:
"Warte auf HF … (Monitor)". Ohne manuelle HF folgt das PIC-RF_TIMEOUT
nach ca. 10 Sekunden. Das Popup schließt sich etwa 5 Sekunden danach.
Langer Tastendruck/Setup darf kein Popup auslösen.

Im Monitor-Modus wird NIEMALS radio_set_tune(1) aufgerufen, auch Abbrechen schaltet
keinen manuell eingeschalteten Träger ab. Optional kann man nach dem
kurzen Tastendruck piHPSDR-TUNE selbst einschalten, Daten beobachten und
manuell wieder ausschalten (insbesondere bei Ende/Fehler).

## 4. Automatikmodus (erst nach bestandenem Monitortest)

Mit ausreichend belastbarem 50-Ohm-Dummyload, geringer TUNE-Leistung,
kontrollierter PA/Filter-Umschaltung, geeignetem Band und Aufsicht testen.
100-W-Endstufe für den ersten Test deaktivieren. Die HF-Leistung in
piHPSDR bereits vorher überprüfen; die Erweiterung begrenzt sie nicht.
TX-Menü: "Tune use drive" entsprechend der gewünschten Einstellung,
ansonsten das separate TUNE-Leistungsfeld. Keine Leistungskalibrierung geändert.

    clear
    cd ~/pihpsdr-atu-test
    SAUBERRY9_ATU=1 ./pihpsdr-atu

1. Zwei Sekunden warten, kurzer ATU-Tastendruck.
2. piHPSDR startet TUNE. ATU meldet REQUEST_RF → TUNING → DONE.
3. Der Träger muss bereits bei DONE ausgehen, unabhängig von BUSY.
4. Ergebnis bleibt 5 s sichtbar; der letzte Match-Wert bleibt im PIC.
5. Manuelle normale TUNE-Taste bleibt eigenständig.
6. Abbruch während der Abstimmung am ATU, per Popup oder piHPSDR-TUNE prüfen.
7. Ohne HF bzw. bei unterbrochener ATU-Kommunikation: Träger muss ausgehen.
   I²C nicht unter Spannung mechanisch abziehen; kontrollierten Testaufbau
   mit RF aus bzw. Dummyload und geeigneter Signalunterbrechung verwenden.
8. Testweise piHPSDR neu starten, während ein alter REQUEST_RF vorliegt:
   dieser darf keinen neuen Träger auslösen.

Ohne gesetzte Variable SAUBERRY9_ATU bleibt die Erweiterung aus.
Testversion nur für lokale Protocol-1-Radios mit TX-Funktion; kein Remote-Modus.

## Schutzlogik und Grenzen

Nur vollständige und geprüfte Snapshots (Token, Prüfsumme, Plausibilität)
werden verwendet. Pollintervall 150 ms, GTK-Controller alle 50 ms.
Snapshots älter als 350 ms werden nicht verwendet. Ab 750 ms ohne
brauchbares Snapshot-Abbild stoppt der eigene Träger. 30 s absolutes
Software-Zeitlimit. RX/TX-Frequenz und Mode sowie MOX/VOX werden überwacht.
Bei eingeschaltetem Out-of-band Override, TX-Inhibit oder aktiviertem
piHPSDR-eigenen Hermes-AutoTune wird ATU-Auto-TUNE verweigert.
Ein normales manuelles TUNE/MOX wird nicht übernommen; bei MOX-Anforderung
wird ein eigener ATU-Träger vorher ausgeschaltet. Die vorhandene piHPSDR-VOX-Sperre während TUNE bleibt unverändert. Externes TUNE-Aus löscht die
Eigentümerschaft, damit ein anschließend manuell gestarteter Träger
nicht durch ein altes ATU-Ereignis ausgeschaltet wird.
Abbrechen im Popup beendet nur den eigenen Träger; das PIC kann danach
TX_LOST oder RF_TIMEOUT melden. Kein fernsteuerbarer ATU-Abbruch vorhanden.
Kein automatisches Wiederanlaufen nach Verbindungsfehlern oder Programmstart.
Peak-Leistung, Hardware-TX-Inhibit und PA-Schutz bleiben Aufgabe der Hardware.
Die Zeitlimits sind Software-Schutz im laufenden Hauptthread, kein
Hardware-Watchdog und keine Garantie bei Absturz, blockiertem GUI-Thread
oder Hardwarefehler. Hardware-Failsafe und beaufsichtigter Test sind nötig.

## Rückkehr zum Original

Testversion normal schließen; Original wie gewohnt starten, z.B.:

    clear
    cd /home/pi/pihpsdr
    ./pihpsdr

Kein Restore nötig. Der Patch und alle neuen Objekte sind nur in der Testkopie.
Falls der Patch dort zurückgenommen werden soll:

    clear
    cd /home/pi/pihpsdr-atu-test
    git apply -R --check ~/SAUBerry9_piHPSDR_ATU_v0.2/SAUBerry9_ATU_v0.2.patch
    git apply -R ~/SAUBerry9_piHPSDR_ATU_v0.2/SAUBerry9_ATU_v0.2.patch

Die Tests in tests/run.sh prüfen den tatsächlichen Transport und Ablauf mit
simulierten Snapshots; sie greifen nicht auf Hardware zu.
Die mitgelieferten src-Dateien sind identisch mit den neuen Dateien im Patch.
Neue Module GPL-2.0-or-later (kompatibel mit der GPL-3.0-or-later-piHPSDR-Basis).

## Teststand

- Lokale C-Tests mit GCC, -Wall -Wextra -Wpedantic -Werror: bestanden.
- Linux-I2C: Original-Snapshot sowie Fehler an allen 34 Einzeltransfers getestet.
- Ablauf: neue Ereignisse, Init/Reconnect, DONE trotz BUSY, sämtliche Endstatus,
  manuelle Bedienung, Linkverlust, Zeitlimit, Monitor-Modus und Ereignisüberlauf.
- Patch gegen die oben genannte Basis geprüft.
- Vollständige piHPSDR-Kompilierung / GTK-Laufzeit und echter HF-Test
  stehen auf dem Raspberry Pi aus (GTK/WDSP-Entwicklungsumgebung fehlt hier).
