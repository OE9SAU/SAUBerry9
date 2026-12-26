# SAUBerry9 VBAN Client

> **New combined application:** [SAUBerry9 Interface v1.0.1](../sauberry9_interface/README.md) adds a virtual WinKeyer / MRP40 support to the VBAN client. Version 0.4.2 remains available as a standalone RX/TX audio client. See the [current Raspberry Pi DATA audio setup](../how-to-install/piHPSDR/current/README.md).

**Version:** 0.4.2  
**Author:** OE9SAU  
**Platform:** Windows 10 / 11

The SAUBerry9 VBAN Client connects digital-mode software on a Windows PC to the SAUBerry9 (Radioberry / piHPSDR) transceiver over the local network.

RX and TX audio are transferred digitally using the VBAN protocol. The client replaces Voicemeeter for this purpose. No additional USB sound card, Digirig or physical audio cable between the PC and the transceiver is required.

**WSJT-X (FT8)** RX/TX has been tested. CAT control with **VarAC** has also been tested; VARA HF uses the same audio routing.

## Features

- Bidirectional VBAN audio at 48 kHz, 16-bit PCM, stereo.
- Independent RX and TX level controls from −40 to 0 dB in 1 dB steps.
- RX and TX audio level meters.
- Selectable Windows audio devices.
- Configurable receive buffer and network settings.
- Connection status and diagnostic window.
- Saved connection, audio device and gain settings.
- TX audio selected by default; transmission of audio begins only after clicking **Connect (Verbinden)**.
- Portable Windows EXE build with a dedicated application icon.

## Audio routing

```text
SAUBerry9 / Raspberry Pi                  Windows PC
-----------------------                  ----------
piHPSDR DATA RX
        |
        v
VBAN TX (SAUBerry_RX) ---- LAN/WLAN ---> VBAN Client RX
                                                |
                                                v
                                       Virtual Audio Cable Line 1
                                                |
                                                v
                                       WSJT-X / VARA HF input

piHPSDR DATA TX
        ^
        |
VBAN RX (SAUBerry_TX) <--- LAN/WLAN ---- VBAN Client TX
                                                ^
                                                |
                                       Virtual Audio Cable Line 2
                                                ^
                                                |
                                       WSJT-X / VARA HF output

piHPSDR CAT server  <---- TCP 19090 ---- WSJT-X / VarAC
```

The DATA-RX audio stream in the SAUBerry9 configuration is independent of the AF volume control. The local speaker volume can be reduced without affecting digital-mode reception.

## Requirements

- SAUBerry9 with the configured VBAN and DATA audio services running.
- Windows PC on the same trusted local network.
- Two separate virtual audio cables, for example Line 1 and Line 2 from Virtual Audio Cable.
- For building or running from source: Python 3.10 or later, PySide6 and, for the EXE build, PyInstaller.

The compiled EXE does not require a separate Python installation. Virtual audio devices must still be installed on Windows.

## Getting started

1. Close Voicemeeter or any other client using UDP port 6980.
2. Start the SAUBerry9 VBAN Client.
3. Enter the Raspberry Pi's IPv4 address.
4. Select the Windows RX playback device and TX recording device.
5. Check the TX audio checkbox if digital-mode transmission is required.
6. Click **Verbinden** (Connect).

Example setup:

| Parameter | Value |
|---|---|
| SAUBerry9 IP address | `192.168.0.100` (example) |
| VBAN UDP port | `6980` |
| RX stream | `SAUBerry_RX` |
| TX stream | `SAUBerry_TX` |
| RX playback device | Line 1 (Virtual Audio Cable) |
| TX recording device | Line 2 (Virtual Audio Cable) |
| RX gain | −6 dB (initial default) |
| TX gain | 0 dB (initial default) |
| RX buffer reserve | 60 ms |
| Windows playback queue | 160 ms |

Configure the VBAN destination on the Raspberry Pi with the IPv4 address of the Windows PC. Allow the appropriate UDP traffic in the Windows firewall for your private network.

## piHPSDR configuration

- Use the dedicated DATA RX bus for the network audio stream.
- Select **SAUBerry9 DATA TX (VBAN)** as the TX audio source.
- Start with MIC Gain at 0 dB, as tested on SAUBerry9.
- Use USB or DIGU as appropriate for the digital-mode application.
- Enable the TCP CAT server, port 19090 in the SAUBerry9 configuration.

The local loudspeaker audio output can remain assigned to the USB sound card.

## WSJT-X configuration

| Setting | Value |
|---|---|
| Audio Input | Line 1 (Virtual Audio Cable) |
| Audio Output | Line 2 (Virtual Audio Cable) |
| Rig control | piHPSDR-compatible CAT via TCP |
| Network server | `192.168.0.100` (example) |
| PTT method | CAT |
| Split operation | Fake It |

Use the piHPSDR-compatible rig model available in your WSJT-X version. Check **Test CAT** and **Test PTT** before enabling transmission.

## VarAC / VARA HF configuration

The Kenwood TS-2000 CAT profile has been successfully tested with SAUBerry9.

**VarAC – RIG settings**

| Setting | Value |
|---|---|
| PTT configuration | CAT |
| Radio | Kenwood TS-2000 |
| CAT connection | TCP |
| Host | `192.168.0.100` (example) |
| Port | `19090` |
| Frequency control | CAT, Kenwood TS-2000 |
| Mode | USB |

**VARA HF – Sound card**

| Setting | Value |
|---|---|
| Input | Line 1 (Virtual Audio Cable) |
| Output | Line 2 (Virtual Audio Cable) |

The VBAN Client only transfers audio. CAT and PTT remain under the control of WSJT-X or VarAC. It never keys the transmitter itself.

## Audio levels

Use the RX gain control to adjust the input level of your digital-mode application. Use the TX gain control together with the digital-mode application's audio output level and the radio's RF drive.

Avoid clipping at the audio source. Attenuation in the VBAN Client cannot undo clipping that has already occurred. The level meters display digital peak levels, not RF power or ALC.

On the SAUBerry9 test setup, WSJT-X produced approximately 7.4 W via VBAN compared with 7.6 W using the radio's internal TUNE function, with MIC Gain set to 0 dB. These are example measurements, not guaranteed power settings for other transmitters.

Always test TX audio at low RF power into a suitable dummy load first.

## Run from source or build the Windows EXE

If using the Python source, open PowerShell in the source directory.

Install the dependencies:

```powershell
Clear-Host
py -3 -m pip install -r requirements.txt
py -3 -m pip install pyinstaller
```

Run the client from source:

```powershell
Clear-Host
py -3 .\gui.py
```

Build the single-file Windows EXE:

```powershell
Clear-Host
.\build-exe.cmd
```

The EXE is created in:

```text
dist\SAUBerry9_VBAN_Client_v0.4.2.exe
```

For troubleshooting, use `build-debug.cmd` to build a version with a console window. The icon files must remain in the source directory for building; the finished EXE includes the icon.

## Development status

- v0.1 – VBAN console prototype.
- v0.2 – improved receive and playback buffering.
- v0.3 – graphical user interface.
- v0.4 – independent RX and TX audio gain controls.
- v0.4.1 – updated TX checkbox default and simplified footer.
- v0.4.2 – dedicated EXE, window and taskbar icon; audio processing unchanged.

WSJT-X RX/TX and VarAC CAT operation have been tested on SAUBerry9. The v0.4.2 local test suite completed 29 tests successfully; nine GUI tests were skipped because PySide6 was unavailable in the test environment. The Windows icon build and extended stability tests remain to be verified.

VBAN uses UDP and has no authentication in this client. Use it only on a trusted local network. Wireless packet loss may affect audio quality.

## Project

Part of the [SAUBerry9 project by OE9SAU](https://github.com/OE9SAU/SAUBerry9), based on [Radioberry by PA3GSB](https://github.com/pa3gsb/Radioberry-2.x).

73, OE9SAU
