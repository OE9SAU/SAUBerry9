# Modifications by OE9SAU (11/26)

## Current SAUBerry9 firmware – v3.2 (December 2026)

- [filters-interface_v3.2.ino](firmware/filters-interface_v3.2/filters-interface_v3.2.ino), I²C address 0x22.
- Front-panel resistor-ladder button detection and 74HC595 switch control, in addition to the LPF/BPF and TX/PA control.
- `TASTER_MONITOR 0` is the tested standalone setting; button recognition improved without USB. Version number remains 3.2.
- See the [complete SAUBerry9 software configuration](../how-to-install/piHPSDR/current/README.md).

Running only with filters-interface_v2.ino or higher

This version contains mods to 
- interface my own SDR-PreAmp-Filter
- Front panel switch network for different use


## Radioberry beta V3 - Filters Interface companion module
Running with filters-interface_v1.ino

Radioberry project
https://github.com/pa3gsb/Radioberry-2.x

This project interface LPF, HPF and T/R Switch to the radiobery I/O over i2c.
The logic is arduino nano v3 based microcontroller.

![schema](doc/images/radioberry%20filter%20companion%20board.png)

![PCB TOP](doc/images/radioberry%20filter%20companion%20board%20pcb%20front.png)

![PCB BACK](doc/images/radioberry%20filter%20companion%20board%20pcb.png)

Band pass filters module supported:
https://www.ebay.ca/itm/332074659425

Low pass filters module supported:
https://www.ebay.ca/itm/113761898910

T/R Switch module supported:
https://www.qrpkits.com/ezseries.html#eztrsw

Auto Antenna tuner supported:
https://www.ebay.ca/itm/202740242392

Linear PA supported:
https://www.qrp-labs.com/linear.html
