Änderungsindex | 14.12.2026 | OE9SAU | 2.4.2
Abgleich bei Bedarf und Optionen dokumentiert.

Alte Instanz beenden. Im neuen Verzeichnis make -B ausführen.
./rbc_comm -d   Live-Log ohne regelmäßige Abfragen (Standard)
./rbc_comm -s -d   Periodische Synchronisation wie 2.4.1 (zweite Verbindung)
./rbc_comm -n   Nur Startwerte, keine regelmäßige Synchronisation

Im Standardbetrieb liest der erste Dreh pro Regler nach mindestens 500 ms
Pause den aktuellen Wert ein. Es gibt keine feste Wartezeit von 500 ms.
Bei fehlender Antwort wird der Schritt ausgelassen. Bei sehr schnellem
Wechsel zwischen Touch und Encoder kann der alte Wert weiter gelten.
Test: python3 test_idle.py

Änderungsindex | 14.12.2026 | OE9SAU | 2.4.1
RF übernimmt nach dem Start nur geänderte RA-Rückmeldungen.
Bleibt RA konstant, können Encoderziel und Gerät voneinander abweichen.
Eine Touch-Bewegung auf denselben Rückmeldewert ist nicht erkennbar.
Test mit freiem Port 19090: python3 test_rf.py

Änderungsindex | 14.12.2026 | OE9SAU | 2.4
- Startwerte und Abgleich mit piHPSDR dokumentiert.

In einem neuen Ordner make -B ausführen. Alte Instanz vorher beenden.
./rbc_comm -s -d zeigt Startwerte und Änderungen (SYNC).
Nur mit -s: Alle 250 ms nach dem letzten Durchlauf liest eine zweite CAT-Verbindung
AF (ZZAG, 0..100), AGC (ZZAR, -20..120) und RF (RA, 0..99).
RF ist ein normierter CAT-Wert, je nach Gerät auch für den Abschwächer.
Die Umrechnung in dB und die Anzeige übernimmt piHPSDR.
SYNC kann auch Rundungen oder Änderungen durch andere Programme anzeigen.
Bei schnellem Wechsel zwischen Touch und Encoder kann bis zum nächsten
Abgleich noch der alte Wert gelten. Nach einem Dreh pausiert die Abfrage
des jeweiligen Reglers für 120 ms. Bei fehlender zweiter Verbindung
./rbc_comm -d -n verwenden (nur Startwerte, kein laufender Abgleich).
Zusätzlicher Test mit freiem Port 19090: python3 test_sync.py

Änderungsindex | 14.12.2026 | OE9SAU | 2.3
- Bedienung des Live-Logs und der Versionsabfrage ergänzt.

./rbc_comm -v                     Version anzeigen und beenden
./rbc_comm -d                     Live-Log im Terminal
./rbc_comm -d /dev/ttyACM1        Anderes Gerät
./rbc_comm -d 2>&1 | tee cat.log  Zusätzlich in cat.log speichern

KEY und ENC zeigen die gerade verarbeitete Eingabe. TX bedeutet gesendet,
RX eine während einer Abfrage gelesene Antwort mit Zeit seit dem Senden.
Reine Stellbefehle erwarten keine Antwort. ERR zeigt Fehler. Das Log läuft
auf stderr. Bei langsamer Terminalausgabe für den Normalbetrieb -d weglassen.

Änderungsindex | 14.12.2026 | OE9SAU
- Bauanleitung, seriellen Anschluss, CAT-Zeitlimit und Testlauf dokumentiert.

Radioberry / piHPSDR – Controller für Linux

ZIP in ein neues Verzeichnis entpacken. Den bisherigen Controller beenden.
piHPSDR mit CAT auf 127.0.0.1:19090 starten. Im entpackten Verzeichnis:
    make
    ./rbc_comm
Alternatives Gerät: ./rbc_comm /dev/ttyACM1
Standard: /dev/ttyACM0, 115200 8N1. Der Benutzer braucht Zugriff auf
das Gerät (auf Raspberry Pi OS meist Gruppe dialout). Ende mit Strg+C.
Benötigt C-Compiler und make. Linux termios ersetzt wiringPi.

Der Eingabethread wartet schlafend auf Daten und puffert vollständige
Ereignisse in einer begrenzten Pipe. Der Hauptthread führt Befehle in
Reihenfolge aus. Bei dauerhaftem Rückstau kann die Pipe voll werden.
TIMEOUT_MS in rbc_comm.c gilt pro CAT-Abfrage inklusive Verbindungsaufbau.
KM02 braucht zwei Abfragen. Bei Timeout entfällt die aktuelle Aktion.
Der nächste Befehl öffnet eine neue Verbindung. Keine automatische
Wiederholung von Schaltbefehlen. Bei häufigen Zeitüberschreitungen
TIMEOUT_MS erhöhen und make ausführen.
Optionaler Simulationstest mit Python 3 unter Linux: python3 test.py
Dafür muss der lokale Port 19090 frei sein. Eine CAT-Fehlermeldung zu NR
ist im Timeout-Test beabsichtigt. Erfolgreicher Abschluss: PASS.
