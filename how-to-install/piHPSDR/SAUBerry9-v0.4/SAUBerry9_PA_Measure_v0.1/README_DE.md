# SAUBerry9 PA-Messbrücke – piHPSDR-Testprofil v0.1
OE9SAU · 19.12.2026

## Stand und Zuordnung

Basis: DL1YCF/piHPSDR, Commit 77bb7f022156b1360d39d5954edc3f98eabcd7fe.
Getestet auch mit SAUBerry9_ATU_v0.2.patch.

Der ADC an 0x34 wird weiterhin ausschließlich vom Radioberry-Dienst gelesen.
Native Protocol-1-Rohwerte:

| SAUBerry9 ADC | Signal | Variable in piHPSDR |
|---|---|---|
| AIN0 | REV | alex_forward_power |
| AIN1 | TEMP | exciter_power |
| AIN2 | Vipa | ADC0 |
| AIN3 | FWD | alex_reverse_power |

Die Vorlauf-/Rücklaufzuordnung wird explizit korrigiert, statt die native
HL2-Heuristik "REV > FWD → tauschen" zu verwenden. Die normale piHPSDR-
Feinkalibrierung (PA → Watt Meter Calibrate), SWR-Formel und Schutzlogik
bleiben bestehen. Keine Änderung der TX-Ansteuerung oder des ATU-Codes.
Nur für lokales Protocol 1, DEVICE_HERMES_LITE2 und explizit gesetztes
SAUBERRY9_MEASURE=1.

## Vorläufige Kalibrierung der Messbrücke

FWD: P = 0.00002372 * max(ADC - 4, 0)^2.
ADC 420 = 4.1049 W (ATU: 4.0 W), ADC 570 = 7.5988 W (ATU: 7.6 W).
Referenz ist die ATU-Leistungsanzeige, kein absolutes Leistungsnormal.

REV: vorläufig derselbe Koeffizient, kein Nullpunktabzug
(REV-Ruherohwert ca. 16). Damit wird eine Reflexion nicht durch einen
ungeprüften Nullpunktabzug unterschätzt. Die tatsächliche REV-Kennlinie
sowie SWR müssen noch mit geeigneten Lasten kalibriert werden.
Die vorhandene piHPSDR-Wattmeter-Kennlinie wird auf beide Leistungen
angewendet; idealerweise zunächst lineare/default pa_trim-Werte benutzen.
SWR ist erst oberhalb der vorhandenen 0,25 W Schwelle verfügbar.
Eine zuverlässige Schutzabschaltung ist noch nicht bestätigt.

TEMP: MCP9700, (5.0 * ADC / 4096 - 0.5) / 0.01.
Bei ADC 588 ca. 21.8 C. Die effektive Referenzspannung 5.0 V ist bislang
eine Annahme aus plausiblen Messwerten, mit Multimeter bestätigen.
Bei nicht initialisiertem ADC kann Radioberry die CPU-Temperatur statt
der PA-Temperatur senden. Vor dem Test mit dem laufenden Rohdatentest
bestätigen, dass die externe Messbrücke aktiv ist.
PA-Strom unverändert, da Vipa im aktuellen Aufbau bei TX etwa 0 meldet
und die eigentliche Stromkalibrierung noch nicht überprüft wurde.
Die native Temperaturabschaltgrenze im Radioberry-Daemon ist unverändert
und muss separat an die reale Hardware angepasst/verifiziert werden.

## Installation – bestehende Original- und ATU-Version nicht verändern

ZIP nach /home/pi kopieren und entpacken. Falls schon entpackt, den
unzip-Schritt überspringen.

    clear
    cd /home/pi
    unzip SAUBerry9_PA_Measure_v0.1.zip

Neue Arbeitskopie von der funktionsfähigen ATU-v0.2-Version erzeugen:

    clear
    cd /home/pi
    if [ ! -e pihpsdr-pa-test ]; then cp -a pihpsdr-atu-test pihpsdr-pa-test; fi
    cd /home/pi/pihpsdr-pa-test
    git apply --check ~/SAUBerry9_PA_Measure_v0.1/SAUBerry9_PA_Measure_v0.1.patch

Nur wenn keine Fehlermeldung erscheint:

    clear
    cd /home/pi/pihpsdr-pa-test
    git apply ~/SAUBerry9_PA_Measure_v0.1/SAUBerry9_PA_Measure_v0.1.patch
    make -j2 PROGRAM=pihpsdr-pa pihpsdr-pa

Kein make install, kein Update/Reset des Git-Repositories.
Im Original und in der ATU-Referenz müssen keine Dateien geändert werden.

## Erster Test

Original normal beenden und TX aus. Kein zweiter piHPSDR-Prozess.
Die neue Version im Desktop-Terminal aus ihrer eigenen Arbeitsmappe starten:

    clear
    cd /home/pi/pihpsdr-pa-test
    SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=monitor ./pihpsdr-pa

ATU im Monitor-Modus, erster PA-Test mit geeignetem Dummyload und
geringer Leistung; 100-W-PA noch nicht verwenden. Falls der ADC nicht
initialisiert ist, piHPSDR schließen und Radioberry-Dienst neu starten.
Keine weiteren I2C-Abfrageskripte während der Messung erforderlich.
In der Konsole beim ersten TX das Profil-Log prüfen:
SAUBerry9 PA measurement v0.1: bridge profile enabled...
Bei bekannten Referenzpunkten etwa 4.1W und 7.6W sowie 22°C erwarten,
sofern die bisherigen Kalibrierpunkte linear sind.
SWR mit ATU vergleichen; Abweichung aufgrund vorläufiger REV-Kalibrierung
und unterschiedlicher Messposition möglich. Kein Betrieb mit absichtlich
gefährlicher Fehlanpassung. Die Werte sind noch nicht für PA-Schutz validiert.
Die native TX-SWR-Warnung/SWR-Protection nutzt die neu berechneten
Messwerte; deren Schaltlogik ist unverändert, aber nicht als zuverlässiger
unabhängiger Hardware-Schutz anzusehen.

Nach bestandenem Test kann man die bewährte automatische ATU-Steuerung
zusätzlich aktivieren:

    clear
    cd /home/pi/pihpsdr-pa-test
    SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 ./pihpsdr-pa

Optional danach den mitgelieferten zweiten Desktop-Link kopieren.
Er verwendet für den ersten Test weiterhin ATU-Monitor-Modus und
die separate Arbeitsmappe. Der Original-Desktop-Link bleibt unberührt.

    clear
    cp ~/SAUBerry9_PA_Measure_v0.1/SAUBerry9-PA-Test.desktop ~/Desktop/
    chmod +x ~/Desktop/SAUBerry9-PA-Test.desktop

Rückkehr zur Originalanzeige in der neuen Testkopie: Start ohne
SAUBERRY9_MEASURE=1. Rückkehr zum Originalprogramm: vorhandenen
piHPSDR-Desktop-Link verwenden, nachdem die Testversion geschlossen ist.

## Prüfstand
tests/run.sh: echte Berechnungsfunktionen mit GCC strict warnings.
Patch anwenden und rückgängig machen auf exakt dem genannten Commit
plus ATU v0.2 geprüft. Die acht ATU-Quelldateien bleiben byte-identisch.
Komplette Kompilierung und HF-Test stehen auf RPi aus.
