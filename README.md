# Based on the Radioberry projekt from pa3gsb i currently build up my own project called "SAUBerry9"

Whats inside?
- RadioBerry on a RPI4 with 7" touch
- [Power Latcher by OE9SAU](https://github.com/OE9SAU/SAUBerry9/tree/main/pwr_latcher)
- [vswr temp bridge by OE9SAU](https://github.com/OE9SAU/SAUBerry9/tree/main/vswr_extension_bridge)
- [Radioberry_Console by VU2DLE/modded by OE9SAU](https://github.com/OE9SAU/SAUBerry9/tree/main/Radioberry_Console)
- ATU-100 (in progress)
- 50W or 100W PA (in progress)
- [SDR_PreAmp_Filter by OE9SAU](https://github.com/OE9SAU/SDR_PreAmp_Filter)
- LPF filterboard by ?? (in progress)
- Radioberry-Filters-Interface by cinosh07 (in progress)
- and some other stuff

-> Hope to get complete TRX-SDR running!

![CaseFront](/pics/front_draft.png)
![CaseFront](/pics/console.png)

## Tested SAUBerry9 software (19.12.2026)

- [piHPSDR stable v0.4 – ATU automation, PA measurement, patches, tests and installation](how-to-install/piHPSDR/SAUBerry9-v0.4/README.md)
- [ATU-100 I²C firmware v0.3](atu-100/ATU100_I2C_v0.3)

### AF gain update (20.12.2026)

- [Radioberry Console Application v2.4.3 – 1 dB AF gain steps](Radioberry_Console/Software/Application_v2.4.3/README.md)
- [Required piHPSDR AF gain CAT patch for SAUBerry9 v0.4](how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md)

### AF encoder mute update (20.12.2026)

- [Radioberry Console Application v2.4.4 – AF mute and previous-volume restore](Radioberry_Console/Software/Application_v2.4.4/README.md)
- [Pico firmware AF_Mute_v0.1 – GPIO21 / KM17](Radioberry_Console/Software/Firmware/AF_Mute_v0.1/README.md)
- [Ready-to-flash Pico firmware v2.4.4](Radioberry_Console/Software/Firmware/bin/RadioBerry_Console_v2.4.4.uf2)
- Successfully hardware-tested by OE9SAU: -21 dB → -40 dB → -21 dB. Previous application and firmware retained.
