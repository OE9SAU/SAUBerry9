ATU100 I2C Test v0.1 -- standalone, not original firmware.
Build: gpasm -p18f26k22 ATU100_I2C_Test_v0.1.asm
No compiler validation performed. PIC firmware uses polling, not interrupts.
Save original HEX and EEPROM before flashing. Disconnect RF and relay supply.
RB1 -> Nano A5, RB2 -> Nano A4, common GND. 4.7k pullups to 5V if both 5V.
RB0 requires pullup to PIC VDD (e.g. 10k), button to GND.
Do not connect separate supply rails. Serial 115200. Send 1 or 0 to change simulated status.
Protocol: write register pointer then STOP; read exactly one byte. Write 0x10 followed by 0 or 1.
No actual tuning, LCD, or RF measurement. No multi-byte reads.
