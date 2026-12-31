# SAUBerry9 – Web-Control v0.7.0

**Browser-based remote control for Radioberry and piHPSDR**

Developed by OE9SAU as part of the SAUBerry9 project.

## Overview

SAUBerry9 Web-Control provides a convenient browser-based interface for remotely controlling piHPSDR. Transceiver control is handled via TCP/CAT, while live spectrum and waterfall data are transmitted via UDP.

## Features

- Graphical transceiver control interface
- VFO frequency control using the mouse wheel and keyboard
- Operating mode and filter selection
- Live RX1 spectrum and waterfall
- Spectrum and waterfall zoom (1×, 2×, 4×, 8×)
- Automatic or manual waterfall level adjustment
- Adjustable waterfall scrolling speed
- Native filter overlay in the spectrum and waterfall
- Native VFO marker in the spectrum
- Expanded spectrum display
- CAT connection status
- Integrated hover tooltips

## System Requirements

### Raspberry Pi

- Radioberry SDR
- SAUBerry9 piHPSDR with Web-Spectrum extension
- Enabled TCP/CAT interface
- SB9X support for native filter and VFO positioning

### Windows PC

- Python 3.10+
- Modern web browser
- Network connection to the Raspberry Pi

Online location lookup sends selected callsigns and, in All Spots, listed senders to HamQTH. Disable Online-Standorte to use local data only. Telnet sends login callsigns in plain text.

## Installation and Startup

1. Download and extract the [Windows ZIP](https://raw.githubusercontent.com/OE9SAU/SAUBerry9/sauberry9-web-control-v0.7.0/web-control/v0.7.0/SAUBerry9-Web-Control-v0.7.0.zip).
2. Run `Start.cmd`.
3. Configure the Raspberry Pi IP address and CAT port.
4. Enable the CAT connection.
5. Enable RX1 spectrum streaming.

Additional information is available in `Anleitung.txt`.

## Communication

| Interface | Protocol | Default Port |
|---|---|---:|
| Transceiver control | TCP/CAT | 19090 |
| Spectrum and waterfall | UDP | 19091 |

Spectrum streaming is activated on demand. The UDP subscription is periodically renewed via TCP/CAT.

## SB9X Packet Format

The extended SB9X protocol transmits the actual filter boundaries and VFO position directly from piHPSDR, together with the spectrum data.

| Offset | Length | Description |
|---:|---:|---|
| 0 | 4 bytes | SB9X identifier |
| 4 | 4 bytes | Start frequency in Hz |
| 8 | 4 bytes | Frequency span in Hz |
| 12 | 768 bytes | Spectrum data |
| 780 | 4 bytes | Lower filter boundary |
| 784 | 4 bytes | Upper filter boundary |
| 788 | 4 bytes | VFO position |
| **Total** | **792 bytes** | |

Position values are transmitted as signed 32-bit integers normalized to 1,000,000. Multibyte fields use network byte order (big-endian).

Spectrum samples are encoded as unsigned 8-bit values using a +200 dB offset.

This approach eliminates the need for separate filter position calculations and CW frequency corrections within the web interface.

Backward compatibility with the original 780-byte SB9W packet format is maintained.

## File Structure

| File | Description |
|---|---|
| `SAUBerry9.html` | Graphical web interface |
| `bridge.py` | TCP/CAT, UDP and HTTP bridge |
| `locations.py` | RBN and HamQTH locator cache |
| `dxcluster.py` | DX and RBN Telnet clients |
| `Start.cmd` | Windows startup script |
| `Anleitung.txt` | Detailed instructions |
| `Pi-Spektrum.py` | piHPSDR spectrum extension |
| `Pi-Tasten.py` | piHPSDR button extension |
| `Konsole-Test.py` | Console test utility |
| `Spektrum-Test.py` | UDP spectrum test utility |
| `Spektrum-Test.cmd` | Spectrum test startup script |
| `Spektrum-Test.txt` | Spectrum test documentation |

**Important:** If your existing SAUBerry9 piHPSDR installation already supports SB9X, the Raspberry Pi patch scripts do not need to be executed again.

## Changelog

### v0.7.0

- Click **CALL** in the last five spots or **Alle Spots** to tune VFO A to the reported frequency. Enable CAT control and unlock the VFO first.
- **Mode übernehmen** optionally follows the RBN mode independently of the DX Cluster setting. It defaults to off.
- Click a **Skimmer** callsign to use it as the RBN filter without retuning.
- The RBN menu bar keeps its connection indicator. All counters remain inside the menu.
- Spectrum and waterfall settings are unchanged.

### v0.6.10


- RBN shows the distance and initial bearing from the transmitter to each skimmer. The HamQTH lookup now recognizes locators with or without a “Locator” label, including OE9SAU. Earlier empty cache entries are retried on demand.
- Separate messages distinguish an unknown locator from a failed lookup. Audio, DX and RBN use blue checkboxes.
- Since v0.6.1, DX and RBN have independent Telnet connections, collapsible settings and optional startup login. RBN supports callsign and mode filters, five recent spots and up to 100 entries in All Spots.



### v0.5.5

- VFO operating instructions integrated into a hover tooltip
- Consistent tooltip appearance across all controls
- Cleaner front panel layout

### v0.5.4

- CAT feedback moved to the upper connection status area
- Improved placement of operating instructions

### v0.5.3

- Added support for the new SB9X protocol
- Native filter and VFO positions received directly from piHPSDR
- Filter overlay in both spectrum and waterfall
- Red VFO marker displayed exclusively in the spectrum
- Correct filter and VFO positioning at all zoom levels

### v0.5.2

- Combined RX1 and waterfall settings menu
- Separate zoom menu

### v0.5.1

- Improved menu structure
- Added filter overlay

### v0.5

- Spectrum and waterfall zoom
- Adjustable waterfall levels and scrolling speed
- Corrected filter adjustment direction

### v0.4

- Live spectrum and waterfall via UDP
- On-demand RX1 spectrum streaming controlled via TCP/CAT

## Development Status

| | |
|---|---|
| Version | 0.7.0 |
| Release date | December 31, 2026 |
| Status | Development release |
| Target platform | SAUBerry9 piHPSDR CW-Web-v05 |

## Project Repository

https://github.com/OE9SAU/SAUBerry9

---

**73 de OE9SAU – Sauti**