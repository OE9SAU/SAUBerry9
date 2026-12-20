# SAUBerry9 – Pico-Firmware AF_Mute_v0.1

20.12.2026 · OE9SAU

Getestete AF-Mute-Erweiterung für Raspberry Pi Pico 1 (RP2040)
und [rbc_comm v2.4.4](../../Application_v2.4.4/README.md).

## Verdrahtung und Funktion

- AF-Drucktaster zwischen GPIO21 (Pico-Pin 27) und GND (Pin 28).
- Interner Pull-up, aktiv LOW; keine externe Spannung einspeisen.
- Software-Entprellung 30 ms; pro Druck ein `KM17`, bei gehaltenem Taster keine Wiederholung, auch nicht beim Einschalten.
- GPIO20, Tastenmatrix und Drehencoder unverändert.
- Basis ist der bisherige Repository-Quelltext [rb_controller.c](../src/rb_controller.c), Original-Header V1.0.
  Die exakte Übereinstimmung dieses Basisquelltexts mit der alten v2.1-UF2 wurde nicht nachgewiesen; alte Firmware behalten und übrige Bedienelemente nach dem Flashen prüfen.

## Fertige Firmware

[RadioBerry_Console_v2.4.4.uf2](../bin/RadioBerry_Console_v2.4.4.uf2) – von OE9SAU im Repository hinterlegte Firmware (51.712 Bytes). Die AF-Mute-Funktion wurde am SAUBerry9 erfolgreich getestet. Für die Verwendung der fertigen UF2 ist kein erneuter Build erforderlich.

## Build (optional)

Die Quelltexte wurden auf dem Raspberry Pi mit Pico SDK 1.5.1 kompiliert. Der lokale Build erzeugt die Datei `RadioBerry_Console_Mute_Test.uf2`.

Bei bereits vorhandenem Pico SDK direkt zum Build springen. Falls noch keines vorhanden ist:

```bash
clear
sudo apt update
sudo apt install git cmake python3 build-essential gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib
git clone --branch 1.5.1 --depth 1 https://github.com/raspberrypi/pico-sdk.git "$HOME/pico-sdk-1.5.1"
git -C "$HOME/pico-sdk-1.5.1" submodule update --init lib/tinyusb
```

Im neuen Firmwareordner (Beispiel für einen Checkout unter /home/pi):

```bash
clear
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Firmware/AF_Mute_v0.1
sha256sum -c SHA256SUMS
sh tests/run.sh
cmake -S . -B build-pico -DPICO_BOARD=pico -DPICO_SDK_PATH="$HOME/pico-sdk-1.5.1"
cmake --build build-pico -j2
ls -l build-pico/RadioBerry_Console_Mute_Test.uf2
```

Vor dem Flashen die tatsächlich bisher verwendete UF2 sichern und
`sudo systemctl stop rbc-comm.service` ausführen. Den Pico mit BOOTSEL
in den USB-Massenspeichermodus versetzen und die heruntergeladene
`RadioBerry_Console_v2.4.4.uf2` (alternativ die selbst kompilierte
`RadioBerry_Console_Mute_Test.uf2`) auf das Laufwerk RPI-RP2 kopieren.
Anschließend den Pico anschließen und die Anwendung v2.4.4 testen.
Die bisherige Firmware im Ordner [bin](../bin) bleibt unverändert.

Hosttests: Entprellung, Störimpulse, lange Betätigung, Loslassen und beim
Booten gehaltener Taster erfolgreich. Hardwaretest: KM17 und AF-Mute/Restore
mehrfach erfolgreich, siehe [Anwendungs-Testprotokoll](../../Application_v2.4.4/TESTERGEBNIS.txt).
