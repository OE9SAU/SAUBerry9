# SAUBerry9 CW Decoder v0.7 – Focus / Hybrid

OE9SAU · 23.12.2026 · KI-unterstützte Entwicklung. Separater Nur-Empfangstest,
auf v0.6 aufgebaut. Die Engine kombiniert den SAUBerry9-DSP mit der
probabilistischen Morse-Erkennung von HamFist.

## Was ist neu?

- **Ein Kanal, automatische Frequenzsuche von 525 bis 675 Hz.** Das ist
  das Fenster um den üblichen CW-Pitch 600 Hz, nicht die Filterbandbreite.
  Die AFC bleibt auch nach der Erfassung innerhalb dieses Fensters.
- Die alte automatische Suche 400–900 Hz ist optional mit `--wide`
  weiterhin verfügbar; eine manuelle Mittenfrequenz ist ebenfalls möglich.
- Bei erkennbarem Tonwechsel werden mehrere konsistente spektrale
  Messfenster verlangt. Zwischengespeicherte Frequenzsweeps werden nicht
  in den alten Decoder zurückgespielt, wenn die Neuakquisition scheitert.
  Bei einer bestätigten Neuakquisition wird der DSP einschließlich
  Geschwindigkeitsmodell und Beam-Decoder frisch aufgebaut.
- Bei längerer Pause bleibt die zuletzt verfolgte Tonfrequenz erhalten,
  damit ein tatsächlich gesendetes sehr kurzes E oder T am Anfang nicht
  verloren geht. Das Timing-Modell wird wie bisher nach langer Pause
  zurückgesetzt. Der nächste andere Ton kann neu erfasst werden.
- Engere spektrale Qualifizierung zur Rauschunterdrückung.
- Die Beam-Suche wartet bis zu sechs Zeitereignisse, bevor sie alternative
  Zeichen-/Wortpfade festschreibt; bei längerer Pause wird ausgegeben.
  Keine nachträgliche Rechtschreib- oder Rufzeichenkorrektur.
- Die ursprüngliche klassische Engine ist weiterhin mit `--classic`
  auswählbar. `--classic --wide` entspricht dem bisherigen DSP-/Suchmodus.

Ein Tonwechsel im Audiostream ist nur ein indirekter Hinweis auf einen
VFO-Wechsel. Wenn zwei Stationen den gleichen hörbaren Ton haben, kann
der Decoder sie ohne VFO-/CAT-Information nicht sicher auseinanderhalten.
Auch sehr starke Nachbarsignale, QSB, Handtasten und Rauschen können immer
noch Fehler verursachen. Beim Abstimmen kann ein nicht abgeschlossener
Zeichen-/Wortrest bewusst verworfen werden.

## Installation

ZIP nach /home/pi kopieren, neben den bisherigen Versionen entpacken.

```bash
clear
cd /home/pi
unzip SAUBerry9_CW_Decoder_v0.7.zip
cd SAUBerry9_CW_Decoder_v0.7
sha256sum -c SHA256SUMS
make
```

Benötigt GCC, G++, Make, libm; für Tests Python 3; für Live-Audio
pactl und parec. Kein sudo, kein Autostart, keine Änderungen an
piHPSDR, Radioberry, CAT/PTT, ATU, PipeWire, VBAN oder RBC.

## Live-Empfang

piHPSDR weiterlaufen lassen: CWL/CWU, CW-Pitch 600 Hz, RX-Filter
zunächst 250 Hz. Die Station mit dem VFO mittig abstimmen.

```bash
clear
cd /home/pi/SAUBerry9_CW_Decoder_v0.7
./run-live.sh --pitch auto --bandwidth 100
```

Audioquelle weiterhin `sauberry_data_rx.monitor` (AF-unabhängig, PCM
S16LE 48 kHz mono). Nur Text, beenden mit Ctrl+C.

Optionen:
- `--wide`: frühere breite Tonsuche, z.B. wenn der CW-Pitch abweicht.
- `--bandwidth 150`: breiterer eigentlicher Decoderfilter.
- `--stats`: TONE, WPM usw. zur Diagnose; OK/UNKNOWN beziehen sich
  auf den internen klassischen Timing-Decoder, nicht auf die Beam-Genauigkeit.
- `--classic --wide --words`: frühere klassische Vergleichserkennung.
- `--pitch 600`: manuelle Mittenfrequenz (wie bisher ohne spektralen
  Automatic-Squelch); für normalen Betrieb wird auto empfohlen.

## Tests

```bash
clear
make test
```

Die mitgelieferten reproduzierbaren synthetischen Tests umfassen
verschiedene Geschwindigkeiten, Rufzeichen, Frequenzwechsel,
nichtgetastete Frequenzsweeps und unerwünschte außerhalb liegende Töne.
Die tatsächlichen Ergebnisse und Vergleiche mit v0.6 stehen in
TESTERGEBNIS.txt. Die alte HF-Aufnahme bleibt weiterhin schwierig;
bei Live-Empfang ist die Verbesserung noch zu prüfen.

Optionale Offline-Vergleiche mit eigenen HF-Aufnahmen:
```bash
clear
./cwdecoder --pitch auto --bandwidth 100 < ~/recordings/CW_HYBRID_TEST_01.raw
./cwdecoder --wide --pitch auto --bandwidth 100 < ~/recordings/CW_HYBRID_TEST_01.raw
```

## Lizenz / Quellcode

SAUBerry9 GPL-3.0-or-later, siehe COPYING. HamFist-Teile (Jonathan P Dawson)
MIT, siehe hamfist/LICENSE-MIT.txt; https://github.com/dawsonjon/HamFist,
Commit 0ee0fb92958355caaffba6c6fe9e1b851101bb46.
Die Rohaufnahmen sind nicht im ZIP enthalten. Alle Quelldateien sind
enthalten, keine vorkompilierten Programme.
