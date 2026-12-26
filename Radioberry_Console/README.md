<p align="center">
<img src="Photo/Heading.png" />
</p>

Radioberry Controller is very simple standalone console for piHPSDR, which is designed only for RadioBerry SDR project. A simple way to control piHPSDR using hardware controls mounted in front panel. Both software and hardware initial version is ready to use, but still development is progressing, new features may get added and bugs being fixed. 

My sincere thanks to Johan for the RadioBerry SDR project, John Melton for piHPSDR.
Rama VU3RDD and Deepu VU3TLD for suggestions and design reviews from the beginning of this project.


## AGC OFF update – v2.4.7 (23.12.2026)

Current SAUBerry9 configuration: [piHPSDR CW UI v0.2, DATA audio, AF/CAT and autostart](../how-to-install/piHPSDR/current/README.md). For new SAUBerry9 installations use the v2.4.7 application and the v2.4.6 Pico firmware. The original controller instructions further below are historical.

- [Radioberry Console Application v2.4.7 – all five AGC modes](Software/Application_v2.4.7/README.md)
- AGC encoder push cycles OFF → LONG → SLOW → MEDIUM → FAST → OFF.
- Hardware-tested by OE9SAU; v2.4.7 active on SAUBerry9. Pico firmware v2.4.6 and all other controls remain unchanged.

## Encoder push update – v2.4.6 (23.12.2026)

- [Radioberry Console Application v2.4.6 – AGC speed, RF gain reduce/restore and RIT clear](Software/Application_v2.4.6/README.md)
- [Pico firmware source v2.4.6 – encoder push inputs GPIO21, GPIO22, GPIO26 and GPIO27](Software/Firmware/Encoder_Push_v2.4.6/README.md)
- [Ready-to-flash Pico firmware v2.4.6](Software/Firmware/bin/RadioBerry_Console_v2.4.6.uf2)
- RF gain is reduced by 12 dB relative to the current setting and restored on the next press; matches the SAUBerry9 RA CAT rounding modification.
- Hardware-tested by OE9SAU. Application v2.4.6 remains available as a fallback.

## VFO encoder sensitivity update (23.12.2026)

- [Radioberry Console Application v2.4.5 – adjustable VFO encoder sensitivity](Software/Application_v2.4.5/README.md)
- Uses the existing piHPSDR **VFO Encoder Divisor** (Menu → Radio); relative tuning follows the active receiver.
- Tested on SAUBerry9 by OE9SAU. The [Pico firmware v2.4.4](Software/Firmware/bin/RadioBerry_Console_v2.4.4.uf2) and previous applications remain unchanged.

## AF encoder mute update (20.12.2026)

- [Radioberry Console Application v2.4.4 – AF mute and previous-volume restore](Software/Application_v2.4.4/README.md)
- [Pico firmware AF_Mute_v0.1 – GPIO21 / KM17](Software/Firmware/AF_Mute_v0.1/README.md)
- [Ready-to-flash Pico firmware v2.4.4](Software/Firmware/bin/RadioBerry_Console_v2.4.4.uf2)
- Successfully hardware-tested by OE9SAU: -21 dB → -40 dB → -21 dB. Previous application and firmware retained.
  
## AF gain update (20.12.2026)

- [Radioberry Console Application v2.4.3 – 1 dB AF gain steps](Software/Application_v2.4.3/README.md)
- [Required piHPSDR AF gain CAT patch for SAUBerry9 v0.4](../how-to-install/piHPSDR/SAUBerry9-AF-Gain-v0.1/README.md)

## Code Modifications by OE9SAU (10/2025) – v2.1
* This version contains several enhancements and bug fixes for the piHPSDR Controller for Radioberry. The focus was on improving CAT command handling, gain control logic, and ensuring proper encoder behavior.
* Reversed encoder direction for all gain controls
* Audio Gain: limited to 0–100
* AGC Gain: limited to 0–140, CAT output offset by -20
* RX Gain: changed to signed int, limited to -12–120. Negative values now supported

 ```ruby
cd /home/pi/
mkdir rbc_main
cd rbc_main
git clone --depth 1 --filter=blob:none --sparse https://github.com/OE9SAU/SAUBerry9.git
git -C SAUBerry9 sparse-checkout set Radioberry_Console
```

## SAUBerry9 – AF Mute update (20.12.2026)

* [Application v2.4.4](Software/Application_v2.4.4/README.md): AF mute/restore using the AF encoder push switch.
* [Pico firmware AF_Mute_v0.1](Software/Firmware/AF_Mute_v0.1/README.md): GPIO21 to GND, internal pull-up, debounced KM17 event.
* [Ready-to-flash RadioBerry_Console_v2.4.4.uf2](Software/Firmware/bin/RadioBerry_Console_v2.4.4.uf2).
* Tested on SAUBerry9: -21 dB → -40 dB → -21 dB. Previous versions remain available.
* [Application v2.4.3](Software/Application_v2.4.3/README.md): 1 dB AF gain steps.

## Version V1.0 Features
* VFO controlled by single optical encoder
* AF, AGC, RX GAIN and RIT controlled by 4 mechanical encoders
* Push Switch controls for
  * Band+, Band–
  * Mode+, Mode-
  * Step+, Step–
  * Filter+, Filter–
  * Noise functions: NB, NR ANF and SNB
  * VFO functions: VFO A to B, VFO B to A, VFO swap and Lock

## How it works
Radioberry Controller (RBC) PCB and Raspberry Pi Pico (Pico) works from the Raspberry Pi's (RPI) USB power. Pico is the part of RBC, and connects to the RPI using a USB cable. RBC takes 5V from the USB, so no need of external DC power. RBC reads the user events like switch press and movement of rotary encoder via GPIO's of the Pico. These user inputs are processed by Pico and send to Raspberry Pi via USB interface.
In RPI, application software rbc_comm, which receives the user response commands (like clicking switches or rotation of vfo encoder) via USB and send appropriate CAT commands to piHPSDR. USB serial adapter may appear as /dev/ttyACM0 in RPI, after pluging in Pico via USB cable.
<p align="center">
<img src="Photo/How_it_works.png" width="75%" />
</p>

## Hardware
Hardware is very simple. Solder the 4 mechanical encoder and 16 push buttons switch on the top of the PCB, also place the 10K resistors.
<p align="center">
<img src="Photo/PCB_Top.jpg" />
</p>
At the bottom, use appropriate PCB Receptacles Female Box Header Connector for placing the Raspberry Pi Pico. Luckily, I got cheap inexpensive connectors from local shop. Take 2 sets of, 18 way 1 row straight PCB female socket, through hole type. Carefully bend the leads 90degree and solder them.
<p align="center">
<img src="Photo/PCB_Bottom.jpg" />
</p>

### Completely assembled PCB with optical rotary encoder
<p align="center">
<img src="Photo/PCB_V10.jpg" />
</p>

## Software Installation
Create a directory in your raspberry pi under the /home/pi. 
Open a command window and executing the following commands:
```ruby
cd /home/pi/
mkdir rbc_main
cd rbc_main
git clone https://github.com/VU2DLE/Radioberry_Console.git
```
### Step1: Flashing the firmware
Flashing the firmware in Pico is simple. Easy method is, if you hold down the BOOTSEL button when you plug in your Pico, it will appear as a drive onto which you can drag UF2 file. The binary file: rb_controller.uf2, is available in the folder rbc_main \Radioberry_Console\Software\Firmware\bin.
### Step2: Building the Application
Go to the folder “Application”
```ruby
cd /home/pi/rbc_main/Radioberry_Console/Software/Application/
make clean
make
```
### Step3: Rebuild the piHPSDR
There are few changes I have done in the rigctl.c of the piHPSDR, which is essential. since my pull request is not yet part of the /g0orx/pihpsdr, you can use the forked pihpsdr from my github.
Simple method to rebuild the piHPSDR is by editing pihpsdr_install.sh from Johan. Follow the steps of Johan for installing piHPSDR sofware.
Before executing “sudo chmod +x pihpsdr_install.sh”, open the pihpsdr_install.sh in any editor you are familiar, then remove line “git clone https://github.com/g0orx/pihpsdr.git”. Add “git clone https://github.com/VU2DLE/pihpsdr.git”. Save and close the pihpsdr_install.sh and continue remaining steps.

### Now software installation is completed.
Before executing the rbc_comm, make sure that radioberry is running and also pihpsdr. In pihpsdr, goto Menu->RIGCTL. rbc_comm program communicate piHPSDR via this TCP Port number 19090. Select Rigctl Enable tick mark and Rigctl Port Number is 19090.

Now Open a command window and execute the program
```ruby
cd /home/pi/rbc_main/Radioberry_Console/Software/Application/
./rbc_comm
```
Now you see the following output in the command window
```ruby
/*******************************************/
/**          W E L C O M E                **/
/**               T O                     **/
/**  piHPSDR Controller for Radioberry    **/
/**               V1.0                    **/
/**-------------------------------------- **/
/**          DE VU2DLE Dileep             **/
/*******************************************/
```

[![Radioberry_Console](https://img.youtube.com/vi/Wp12q2RIvMo/0.jpg)](https://www.youtube.com/watch?v=Wp12q2RIvMo)


Enjoy and Happy Homebrewing….

Many 73s
DE VU2DLE Dileep
