# SAUBerry9 – Radioberry-based SDR transceiver

![Case front draft](pics/SAUBerry_front_v1.1.png)
By OE9SAU · Current software status: 31.12.2026

SAUBerry9 is my own transceiver project based on [Radioberry by PA3GSB](https://github.com/pa3gsb/Radioberry-2.x), with a Raspberry Pi 4, touch display, hardware console, RF filters, ATU and PA measurement.

## Current software

| Component | Current version / documentation |
| --- | --- |
| Web Control for Windows | [v0.7.0 – CAT, spectrum, DX Cluster and RBN](web-control/README.md) · [Download ZIP](https://raw.githubusercontent.com/OE9SAU/SAUBerry9/sauberry9-web-control-v0.7.0/web-control/v0.7.0/SAUBerry9-Web-Control-v0.7.0.zip) · [Release notes](https://github.com/OE9SAU/SAUBerry9/releases/tag/sauberry9-web-control-v0.7.0) |
| Raspberry Pi / piHPSDR | [Installation and tested configuration](how-to-install/piHPSDR/current/README.md) |
| piHPSDR ATU and PA | [ATU v0.2 / PA Measure v0.1 / Popup v0.4](how-to-install/piHPSDR/SAUBerry9-v0.4/README.md) |
| AF control | [AF Gain in 1 dB steps](how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md) |
| DATA and network audio | [DATA RX v0.1](how-to-install/piHPSDR/SAUBerry9_DATA_v0.1/README.md) / [persistent DATA bus](how-to-install/piHPSDR/SAUBerry9_DATA_Bus/README.md) |
| CW | [Decoder v0.7](cw_decoder/README.md) / [two-line CW UI v0.2](how-to-install/piHPSDR/SAUBerry9_CW_UI_v0.2/README.md) |
| Hardware console | [RBC Application v2.4.7 / Pico firmware v2.4.6](Radioberry_Console/README.md) |
| Tuner | [ATU-100 I²C v0.3](atu-100/README.md) |
| Filter interface | [Arduino v3.2](Radioberry-I-O-Interface-master/README.md) |
| Windows | [SAUBerry9 Interface v1.0.1 (VBAN + WinKeyer)](sauberry9_interface/README.md) |
| Standalone Windows audio | [VBAN Client v0.4.2](vban_client/README.md) |

The two-line CW UI is the active piHPSDR build. The local CW decoder and
network audio receive their AF-independent audio from the same internal DATA
bus. The Windows interface supports digital-mode audio and MRP40 via a virtual
WinKeyer / CAT. [Audio v0.2](how-to-install/piHPSDR/SAUBerry9_Audio_v0.2/README.md)
is a separate piHPSDR test branch.

## Hardware

- [Radioberry on Raspberry Pi 4](https://github.com/pa3gsb/Radioberry-2.x)
- [Power Latcher by OE9SAU](pwr_latcher/)
- [VSWR, temperature and current measurement bridge](vswr_extension_bridge/)
- [Radioberry Console by VU2DLE, extended by OE9SAU](Radioberry_Console/)
- [ATU-100 by DL4JAL](atu-100/)
- [SDR PreAmp Filter by OE9SAU](https://github.com/OE9SAU/SDR_PreAmp_Filter)
- [Radioberry Filters Interface by cinosh07, extended by OE9SAU](Radioberry-I-O-Interface-master/)
- [BPF Filterboard](bpf_filterboard/)
- [Housing](housing/) and [3D parts](3d_stuff/)
- 50/100 W PA and LPF filterboard (in progress)

## Installation and development

Start with the [installation overview and current build chain](how-to-install/piHPSDR/current/README.md).
The [original installation guide](how-to-install/README.md) remains available
for the Radioberry base system. Earlier releases and development packages are
retained for reproducibility. The public repository contains sources, patches,
documentation and selected firmware/EXEs, not a private Raspberry Pi system backup.

ATU automation, PA indications, AF/encoder operation, DATA audio and integrated
CW display have been tested on the SAUBerry9. Further work includes HF
calibration/protection, I²C reliability and completing the PA/filter/antenna
hardware. These are development releases, not a guarantee of safe unattended TX.

![Case front draft](pics/front_draft.png)
![Console](pics/console.png)

73 de OE9SAU
