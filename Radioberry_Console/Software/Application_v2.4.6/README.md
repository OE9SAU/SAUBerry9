# SAUBerry9 – Radioberry Console Application v2.4.6

23.12.2026 · OE9SAU

Hardware-tested on SAUBerry9. Builds on Application v2.4.5 (VFO Encoder
Divisor) and adds three encoder push functions using the
[Pico firmware v2.4.6](../Firmware/Encoder_Push_v2.4.6/README.md).
The previous versions remain available.

## Encoder controls

| Encoder | Rotation | Push | Pico GPIO | Event |
|---|---|---|---:|---|
| VFO | Frequency | – | – | – |
| AF | Audio level | Mute / restore | 21 | KM17 |
| AGC | AGC gain | AGC speed | 22 | KM18 |
| RF Gain | Receiver gain | Reduce by 12 dB / restore | 26 | KM19 |
| RIT | RX offset | Clear RIT to 0 Hz | 27 | KM20 |

- AGC cycles SLOW → MEDIUM → FAST → LONG → SLOW. From OFF, the
  first press selects SLOW. OFF can still be selected in the radio menu.
  The current mode is read via `ZZGT;` on each push.
- RF Gain: reduce the current gain by 12 dB, clamped to −12 dB minimum.
  Next push restores the previous integer-dB level if the reduced value
  is still active. Manual rotation cancels the stored restore value.
  External changes to a different gain become the next starting point.
  No arbitrary increase when already at minimum with no saved setting.
  The compile-time setting `RF_REDUCTION_DB` defaults to 12.
  Restore state is not persisted across process restarts.
- RIT: `ZZRC;` invokes the native RIT_CLEAR action for the active receiver;
  sets the offset to zero and deactivates RIT without changing VFO frequency.
- AF mute, VFO sensitivity and the original 16 matrix keys remain unchanged.

## piHPSDR compatibility

The RF function is designed specifically for the SAUBerry9 Radioberry /
HermesLite RX-gain range −12…+48 dB and the
[OE9SAU RA CAT modification of 14.12.2026](../../../how-to-install/piHPSDR/rigctl.c)
which uses `lround()` in both directions. The integer conversion in
v2.4.6 matches that implementation for all 100 RA codes and 61 gain
levels. It replaces the initial draft based on upstream truncation,
which could reject valid readbacks such as RA2500.

No piHPSDR rebuild is needed on the tested SAUBerry9 system.
Do not use the RF push with an attenuation-only RA implementation or
unmodified upstream RA truncation. Same-value external changes cannot
be distinguished without periodic queries.

## Build and test

Example: using an updated Git checkout at /home/pi/SAUBerry9. Adjust
this path if the checkout is elsewhere.

```bash
clear
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.6
sha256sum -c SHA256SUMS && sh tests/run.sh && make && ./rbc_comm -v
```

With piHPSDR in RX, CAT enabled on TCP port 19090 and the new Pico
firmware flashed, stop the old console service. Test in the foreground:

```bash
clear
sudo systemctl stop rbc-comm.service
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.6
./rbc_comm -d
```

Verify the four push buttons, existing encoder movements and matrix
buttons. For example RF Gain +20 → +8 → +20 dB; test also at low gain.
End the foreground process with Ctrl+C before starting the service.

## Permanent installation

The tested separate installation on SAUBerry9 uses
`/home/pi/SAUBerry9_RBC_v2.4.6/application`, and the drop-in
`/etc/systemd/system/rbc-comm.service.d/93-v246.conf`:

```ini
[Service]
WorkingDirectory=/home/pi/SAUBerry9_RBC_v2.4.6/application
ExecStart=
ExecStart=/usr/bin/stdbuf -oL -eL /home/pi/SAUBerry9_RBC_v2.4.6/application/rbc_comm -d
```

Use the actual compiled application's path on your installation.
Then reload the service:

```bash
clear
sudo systemctl daemon-reload
sudo systemctl restart rbc-comm.service
systemctl status rbc-comm.service --no-pager -l
```

For rollback, remove only the v2.4.6 drop-in after checking it, then
reload/restart the service to use v2.4.5 again. If required, restore
the previous v2.4.4 Pico UF2. No restart of Radioberry or piHPSDR is
needed for a console-only update.

See [test results](TESTERGEBNIS.txt) and
[Application v2.4.5](../Application_v2.4.5/README.md).
