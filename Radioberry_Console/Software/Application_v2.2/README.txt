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
Die bisherige Zuordnung der Startabfragen ZZAG, ZZVB und ZZAR bleibt
erhalten. Ungültige Startwerte werden beim Drehen erneut abgefragt.

Optionaler Simulationstest mit Python 3 unter Linux: python3 test.py
Dafür muss der lokale Port 19090 frei sein. Eine CAT-Fehlermeldung zu NR
ist im Timeout-Test beabsichtigt. Erfolgreicher Abschluss: PASS.
