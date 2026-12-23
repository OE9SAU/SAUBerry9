# SAUBerry9 – Radioberry Console Application v2.4.7

23.12.2026 · OE9SAU

Hardware-tested on SAUBerry9. Based on [Application v2.4.6](../Application_v2.4.6/README.md).
The [Pico firmware v2.4.6](../Firmware/Encoder_Push_v2.4.6/README.md)
and all wiring remain unchanged. No piHPSDR or Radioberry rebuild or restart is required.

## Changes

AGC encoder push (GPIO22 / KM18) now cycles through all five AGC modes:

**OFF → LONG → SLOW → MEDIUM → FAST → OFF**

The current mode is read via `ZZGT;` each time. The next mode is
`(current + 1) % 5`, using the native piHPSDR CAT mapping.
Invalid or failed readbacks cause no AGC set command.

All other encoder and matrix-button behavior is unchanged, including
AF mute/restore, RF gain reduction/restore by 12 dB, RIT clear and the VFO
encoder divisor. The same SAUBerry9-specific RA compatibility requirements
described in the v2.4.6 README apply.

## Build and test

Example for a Git checkout at /home/pi/SAUBerry9:

```bash
clear
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.7
sha256sum -c SHA256SUMS && sh tests/run.sh && make -B && ./rbc_comm -v
```

With piHPSDR running in RX and CAT port 19090 enabled, stop the old
console service and run the test in the foreground:

```bash
clear
sudo systemctl stop rbc-comm.service
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.7
./rbc_comm -d
```

Test all five AGC states, AF mute/restore, RF gain and RIT. End with Ctrl+C.

## Permanent installation

The tested installation on SAUBerry9 uses
`/home/pi/SAUBerry9_RBC_v2.4.7/application` and the drop-in
`/etc/systemd/system/rbc-comm.service.d/94-v247.conf`:

```ini
[Service]
WorkingDirectory=/home/pi/SAUBerry9_RBC_v2.4.7/application
ExecStart=
ExecStart=/usr/bin/stdbuf -oL -eL /home/pi/SAUBerry9_RBC_v2.4.7/application/rbc_comm -d
```

Adjust both paths to the actual compiled application directory. Keep the
earlier drop-ins and versions for rollback.

```bash
clear
sudo systemctl daemon-reload
sudo systemctl restart rbc-comm.service
systemctl status rbc-comm.service --no-pager -l
```

For rollback, remove only 94-v247.conf, reload systemd and restart
rbc-comm.service. No Pico reflash or Radioberry restart is required.

See [test results](TESTERGEBNIS.txt).
