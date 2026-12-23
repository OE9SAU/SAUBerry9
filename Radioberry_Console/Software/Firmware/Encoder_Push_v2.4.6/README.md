# SAUBerry9 – Pico encoder push firmware v2.4.6

23.12.2026 · OE9SAU

Extends the working v2.4.4 AF mute firmware with three additional
independent encoder push switches. The matching
[Application v2.4.6](../../Application_v2.4.6/README.md) implements
the CAT actions. Existing encoder rotation and matrix wiring remain unchanged.

## Wiring (RP2040 / Raspberry Pi Pico)

| Encoder | GPIO | Physical Pico pin | Event | Push |
|---|---:|---:|---|---|
| AF | 21 | 27 | KM17 | Mute / restore |
| AGC | 22 | 29 | KM18 | AGC speed |
| RF Gain | 26 | 31 | KM19 | Reduce / restore |
| RIT | 27 | 32 | KM20 | Clear RIT |

Each switch connects the indicated GPIO to GND (e.g. physical pin
28 or 33). Wire with power off; do not apply external voltage.
Internal pull-ups, active low, independent non-blocking 30 ms debounce.
One event per debounced press; no repeated event when held, and no
initial press event if a switch is held at startup. GPIO20 is not used.

Suggested single-line front-panel legends, above each encoder (rotation/push):
`VFO`, `AF/MUTE`, `AGC/SPEED`, `RF/−12dB`, `RIT/CLR`.
The RF push reduces by 12 dB relative to the starting gain, not to
a fixed −12 dB unless the minimum is reached.

## Compile

Using an updated Git checkout at /home/pi/SAUBerry9 and the Pico SDK
1.5.1 already installed on SAUBerry9:

```bash
clear
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Firmware/Encoder_Push_v2.4.6
sha256sum -c SHA256SUMS && sh tests/run.sh
cmake -S . -B build-pico -DPICO_BOARD=pico -DPICO_SDK_PATH="$HOME/pico-sdk-1.5.1"
cmake --build build-pico -j2
ls -lh build-pico/RadioBerry_Console_v2.4.6.uf2
```

Keep the known-good [v2.4.4 UF2](../bin/RadioBerry_Console_v2.4.4.uf2).
Stop rbc-comm.service, enter BOOTSEL mode, copy the new UF2 to the
identified RPI-RP2 mass-storage volume and wait for /dev/ttyACM0 to
reappear. Test the new application before permanently changing the service.

## Validation

Compiled using Pico SDK 1.5.1 on SAUBerry9 and flashed by OE9SAU.
The user confirmed all four push functions, existing controls and
service operation. Host debounce tests pass. The [tested, ready-to-flash UF2](../bin/RadioBerry_Console_v2.4.6.uf2)
was built on the Raspberry Pi and uploaded by OE9SAU.
The repository source can be built with the instructions above.
