
# v1.0 fork by OE9SAU 

**Current integration (December 2026):** The MAX11613 at I²C address 0x34 is read via the Radioberry daemon. The [PA Measure v0.1 patch and calibration notes](../how-to-install/piHPSDR/SAUBerry9-v0.4/SAUBerry9_PA_Measure_v0.1/README_DE.md) provide the piHPSDR power/SWR/temperature display (AIN0 REV, AIN1 TEMP, AIN2 IPA, AIN3 FWD). The final PA/current calibration remains open. See the [current software configuration](../how-to-install/piHPSDR/current/README.md).
add the temp. sensor and current measurement from master preamp pcb to my own small vswr bridge pcb

![vswr temp bridge by OE9SAU](vswr_extension_bridge.png)

VSWR - Module
==============================================

## Project:

For the radioberry this module gives the possibility for getting information about the vswr during transmit.

The module contains the possibility to measure the REF and FORWARD power.

Using a low speed i2c module makes it possible to read the data using the raspberry pi.

I have plans to add the reading:

-) to a seperate program to showing the measured data.
-) in the hpsdr emulator
-) in the pihpsdr plugin. 


Something about the setup.

The original design appeared in 1989 / 1990 SPRAT Magazine G-QRP
Also in the famous dutch QRP nieuwsbrief (NB 62) if found the article: "SWR METER ZONDER AFREGELING" door PAoWDW
I found it also in the openhpsdr ALEX project.

I did add the slow ADC i2c (as seen in the hermeslite version 2 design) 

## KICAD
Used KICAD to make the scheme and PCB.

Beside all this iam learning KICAD (stepped over from EAGLE). 
I like the KICAD program, much to learn, used start drawing a scheme. 
Add footprints and creating a PCB.

## Ordering
I ordered 6 January 2018 10 pcb at elecrow.

In the Netherlands it is possible to order at https://muxtronics.nl/ the components using the ShopCart from farnell.


