# SAUBerry9 – Radioberry Console Application v2.4.5

23.12.2026 · OE9SAU

## VFO encoder sensitivity

The VFO encoder now sends `ZZZD01;` (EALE, down) and `ZZZU01;`
(EARI, up) instead of `ZZAE01;` and `ZZAF01;`. The direction and
one-command-per-event behavior are unchanged. The relative VFO action
in piHPSDR respects its existing **VFO Encoder Divisor** setting
(Menu → Radio, range 1–60).

The relative action operates the active receiver rather than always
VFO A. With a single receiver the behavior is identical.

AF mute, AF gain (1 dB steps), RF gain, AGC, RIT and other buttons retain
the v2.4.4 implementation. The [Pico firmware v2.4.4](../Firmware/bin/RadioBerry_Console_v2.4.4.uf2)
is unchanged; no reflashing or piHPSDR rebuild is needed on the tested SAUBerry9
configuration.

## Installation alongside the existing application

The following example assumes the existing Git checkout is at
`/home/pi/SAUBerry9`, has the Radioberry_Console folder checked out and
has already been updated to this version. Use your actual checkout path.
Do not overwrite a working installation.

```bash
clear
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.5
sha256sum -c SHA256SUMS && sh tests/run.sh && make && ./rbc_comm -v
```

With piHPSDR running in RX and CAT enabled on TCP port 19090, stop the
old console service and test the newly built application:

```bash
clear
sudo systemctl stop rbc-comm.service
cd /home/pi/SAUBerry9/Radioberry_Console/Software/Application_v2.4.5
./rbc_comm -d
```

In Menu → Radio, compare VFO Encoder Divisor 1, 2 and 4 (or higher)
at the same tuning step. Verify both directions, VFO lock and the
other encoders. The divisor counts Pico events, which may not correspond
one-to-one to mechanical detents. Residual events may cancel when changing
direction.

Stop the foreground test with Ctrl+C. To keep the old version, simply
restart its service. After a successful test, the service can be
redirected to the new executable by a separate systemd drop-in.
For example, the tested SAUBerry9 installation uses
`/etc/systemd/system/rbc-comm.service.d/92-v245.conf`:

```ini
[Service]
WorkingDirectory=/home/pi/SAUBerry9_RBC_v2.4.5/application
ExecStart=
ExecStart=/usr/bin/stdbuf -oL -eL /home/pi/SAUBerry9_RBC_v2.4.5/application/rbc_comm -d
```

Adjust both paths to the actual compiled application before applying.

```bash
clear
sudo systemctl daemon-reload
sudo systemctl restart rbc-comm.service
systemctl status rbc-comm.service --no-pager -l
```

To roll back on the tested setup, remove only the v2.4.5 drop-in
(after checking its content) and reload/restart the service. Retain the
previous application and its service configuration. No Radioberry restart
is required for this application-only update.

## Compatibility and tests

Tested with the SAUBerry9 piHPSDR configuration based on
DL1YCF commit `77bb7f022156b1360d39d5954edc3f98eabcd7fe`.
Other piHPSDR versions must support the same CAT and VFO actions.
See [test results](TESTERGEBNIS.txt) and the [previous application](../Application_v2.4.4/README.md).

- [Radio menu / VFO Encoder Divisor](https://github.com/dl1ycf/pihpsdr/blob/77bb7f022156b1360d39d5954edc3f98eabcd7fe/src/radio_menu.c#L589-L598)
- [ZZZD](https://github.com/dl1ycf/pihpsdr/blob/77bb7f022156b1360d39d5954edc3f98eabcd7fe/src/rigctl.c#L3261-L3283)
- [ZZZU](https://github.com/dl1ycf/pihpsdr/blob/77bb7f022156b1360d39d5954edc3f98eabcd7fe/src/rigctl.c#L4084-L4106)
- [VFO action and divisor](https://github.com/dl1ycf/pihpsdr/blob/77bb7f022156b1360d39d5954edc3f98eabcd7fe/src/actions.c#L1634-L1644)
