#!/usr/bin/env python3
"""Erzeugt ATU100 I2C v0.2 aus DL4JAL 1.07, ohne mc.pic zu ueberschreiben.

Aufruf: python3 prepare_atu_v02.py /pfad/zur/originalen/mc.pic
Ausgabe: mc_i2c_v02.pic im selben Verzeichnis.

ACHTUNG: Entwurf, nicht kompiliert oder HF-getestet.
"""
from pathlib import Path
import sys

NEW_ISR = r'''
; ===== SAUBerry9 I2C v0.2 / PIC18F26K22 MSSP2 / Adresse 0x30 =====
; Interrupt, RB1=SCL2 RB2=SDA2, RB0=TUNE.
; Alle neuen Variablen liegen in RAM Bank 5.
atu_i2c_init:
        banksel SSP2CON1
        clrf SSP2CON1,BANKED
        movlw 0x01
        movwf SSP2CON2,BANKED
        clrf SSP2CON3,BANKED
        clrf SSP2STAT,BANKED
        movlw 0x60            ; 7-bit I2C address 0x30
        movwf SSP2ADD,BANKED
        movlw 0xFE
        movwf SSP2MSK,BANKED
        banksel atu_regptr
        clrf atu_regptr,BANKED
        clrf atu_expectreg,BANKED
        clrf atu_state,BANKED
        clrf atu_test,BANKED
        banksel PIR3
        bcf PIR3,SSP2IF,BANKED
        banksel SSP2CON1
        movlw 0x36            ; SSPEN, CKP, 7-bit slave
        movwf SSP2CON1,BANKED
        banksel PIE3
        bsf PIE3,SSP2IE,BANKED
        movlb 0
        return

atu_i2c_isr:
        banksel PIR3
        bcf PIR3,SSP2IF,BANKED
        banksel SSP2CON1
        btfsc SSP2CON1,SSPOV,BANKED
        bra atu_i2c_recover
        btfsc SSP2CON1,WCOL,BANKED
        bra atu_i2c_recover
        btfsc SSP2STAT,R_W,BANKED
        bra atu_i2c_read
        btfss SSP2STAT,BF,BANKED
        bra atu_i2c_release
        movf SSP2BUF,W,BANKED
        movff WREG,atu_rxbyte
        btfss SSP2STAT,D_A,BANKED
        bra atu_i2c_addrwrite
        banksel atu_expectreg
        btfsc atu_expectreg,0,BANKED
        bra atu_i2c_select
        movf atu_regptr,W,BANKED
        xorlw 0x10
        bnz atu_i2c_release
        movff atu_rxbyte,atu_test  ; diagnostic echo only
        bra atu_i2c_release
atu_i2c_addrwrite:
        banksel atu_expectreg
        bsf atu_expectreg,0,BANKED
        bra atu_i2c_release
atu_i2c_select:
        movff atu_rxbyte,atu_regptr
        bcf atu_expectreg,0,BANKED
        bra atu_i2c_release
atu_i2c_read:
        btfsc SSP2STAT,D_A,BANKED
        bra atu_i2c_release
        movf SSP2BUF,W,BANKED
        call atu_i2c_register
        banksel SSP2BUF
        movwf SSP2BUF,BANKED
        bra atu_i2c_release
atu_i2c_recover:
        movf SSP2BUF,W,BANKED
        bcf SSP2CON1,SSPOV,BANKED
        bcf SSP2CON1,WCOL,BANKED
atu_i2c_release:
        banksel SSP2CON1
        bsf SSP2CON1,CKP,BANKED
        return

; Register (je ein Byte lesen, wie in Test v0.1):
; 00 Versionsnummer (.2)
; 01 RB0 Taste 0=losgelassen 1=gedrueckt
; 02 0=idle 1=warte auf Sender 2=tune 3=fertig 4=abbruch 5=TX fehlt
; 03 SWR x100 low, 04 SWR x100 high (swri aus Original)
; 05 L-Relaismaske, 06 C-Relaismaske, 07 LC-Variante
; 08 Vorlauf-ADC low, 09 Vorlauf-ADC high
; 0A Echo des letzten Schreibwertes an Register 10
; 20..24 Power-Float im ORIGINALEM gpmath32-Format (nicht IEEE754!)
atu_i2c_register:
        movff atu_regptr,WREG
        xorlw 0x00
        bz atu_i2c_r_version
        movff atu_regptr,WREG
        xorlw 0x01
        bz atu_i2c_r_button
        movff atu_regptr,WREG
        xorlw 0x02
        bz atu_i2c_r_state
        movff atu_regptr,WREG
        xorlw 0x03
        bz atu_i2c_r_swrlo
        movff atu_regptr,WREG
        xorlw 0x04
        bz atu_i2c_r_swrhi
        movff atu_regptr,WREG
        xorlw 0x05
        bz atu_i2c_r_l
        movff atu_regptr,WREG
        xorlw 0x06
        bz atu_i2c_r_c
        movff atu_regptr,WREG
        xorlw 0x07
        bz atu_i2c_r_lc
        movff atu_regptr,WREG
        xorlw 0x08
        bz atu_i2c_r_fwdlo
        movff atu_regptr,WREG
        xorlw 0x09
        bz atu_i2c_r_fwdhi
        movff atu_regptr,WREG
        xorlw 0x0a
        bz atu_i2c_r_echo
        movff atu_regptr,WREG
        xorlw 0x20
        bz atu_i2c_r_p0
        movff atu_regptr,WREG
        xorlw 0x21
        bz atu_i2c_r_p1
        movff atu_regptr,WREG
        xorlw 0x22
        bz atu_i2c_r_p2
        movff atu_regptr,WREG
        xorlw 0x23
        bz atu_i2c_r_p3
        movff atu_regptr,WREG
        xorlw 0x24
        bz atu_i2c_r_p4
        retlw 0xff
atu_i2c_r_version:
        retlw .2
atu_i2c_r_button:
        btfss PORTB,0,ACCESS
        retlw .1
        retlw .0
atu_i2c_r_state:
        movff atu_state,WREG
        return
atu_i2c_r_swrlo:
        movff swri,WREG
        return
atu_i2c_r_swrhi:
        movff swri+1,WREG
        return
atu_i2c_r_l:
        movff lwert,WREG
        return
atu_i2c_r_c:
        movff cwert,WREG
        return
atu_i2c_r_lc:
        movff lcvariante,WREG
        return
atu_i2c_r_fwdlo:
        movff uvor,WREG
        return
atu_i2c_r_fwdhi:
        movff uvor+1,WREG
        return
atu_i2c_r_echo:
        movff atu_test,WREG
        return
atu_i2c_r_p0:
        movff power,WREG
        return
atu_i2c_r_p1:
        movff power+1,WREG
        return
atu_i2c_r_p2:
        movff power+2,WREG
        return
atu_i2c_r_p3:
        movff power+3,WREG
        return
atu_i2c_r_p4:
        movff power+4,WREG
        return
; ===== END SAUBerry9 I2C v0.2 =====
'''


def replace_once(text, old, new, description):
    count=text.count(old)
    if count!=1:
        raise ValueError(f'{description}: Suchmuster {count}x statt genau 1x gefunden')
    return text.replace(old,new,1)


def patch(text):
    if 'SAUBerry9 I2C v0.2' in text:
        raise ValueError('Die Datei scheint bereits modifiziert zu sein')
    if 'processor\tp18f26k22' not in text:
        raise ValueError('Erwarte die DL4JAL 1.07-Firmware fuer PIC18F26K22')
    text=replace_once(text,
        'var5\t\t\tudata\t0x500\t; BSR RAM\n',
        'var5\t\t\tudata\t0x500\t; BSR RAM\n'
        'atu_regptr:\tres\t1\natu_rxbyte:\tres\t1\natu_expectreg:\tres\t1\n'
        'atu_state:\tres\t1\natu_test:\tres\t1\n',
        'Variablen')
    text=replace_once(text,
        '\tcall\tclrram\t\t\t;\n',
        '\tcall\tclrram\t\t\t;\n\tcall\tatu_i2c_init\t\t; I2C MSSP2 0x30\n',
        'Initialisierung')
    # Bei der physischen TUNE-Bedienung (kurz) den piHPSDR-Request setzen.
    text=replace_once(text,
        '\tcall\tmbefehl\t\t\t;      1 mbefehl Match Voll\n',
        '\tmovlw\t.1\n\tmovff\tWREG,atu_state\t\t; Tune Request an Host\n'
        '\tcall\tmbefehl\t\t\t;      1 mbefehl Match Voll\n',
        'Full Match Start')
    text=replace_once(text,
        '\tcall\trbefehl\t\t\t;      0 rbefehl ReMatch Nachtunen\n',
        '\tmovlw\t.1\n\tmovff\tWREG,atu_state\t\t; Tune Request an Host\n'
        '\tcall\trbefehl\t\t\t;      0 rbefehl ReMatch Nachtunen\n',
        'Rematch Start')
    text=replace_once(text,
        '\tbc\tmb01\t\t\t;ENDE(1) ADC-Wert > 1000 oder Taste\n',
        '\tbc\tmb01\t\t\t;ENDE(1) ADC-Wert > 1000 oder Taste\n'
        '\tmovlw\t.2\n\tmovff\tWREG,atu_state\t\t; HF liegt an: Abstimmung laeuft\n',
        'Full Match RF Detected')
    text=replace_once(text,
        '\tbc\trbef01\t\t\t;ENDE(1) ADC-Wert > adcmin oder Taste\n',
        '\tbc\trbef01\t\t\t;ENDE(1) ADC-Wert > adcmin oder Taste\n'
        '\tmovlw\t.2\n\tmovff\tWREG,atu_state\t\t; HF liegt an: Abstimmung laeuft\n',
        'Rematch RF Detected')
    text=replace_once(text,
        'btxaus:\t\t\t\t\t;  === BREAK TX aus\n',
        'btxaus:\t\t\t\t\t;  === BREAK TX aus\n'
        '\tmovlw\t.5\n\tmovff\tWREG,atu_state\t\t; TX verloren\n',
        'TX Lost')
    text=replace_once(text,
        'befabbruch:\t\t\t\t;===Abbruch mit Taste\n',
        'befabbruch:\t\t\t\t;===Abbruch mit Taste\n'
        '\tmovlw\t.4\n\tmovff\tWREG,atu_state\t\t; Taste: Abbruch\n',
        'Manual Abort')
    text=replace_once(text,
        '\tcall\tlcdswrpw\t\t;Werte anzeigen\n\trcall\twartentxoff\t\t;warten TX off\n',
        '\tcall\tlcdswrpw\t\t;Werte anzeigen\n'
        '\t; Nur bei Normalabschluss DONE setzen; ABORT/TX-LOST erhalten.\n'
        '\tmovff\tatu_state,WREG\n'
        '\txorlw\t.4\n'
        '\tbz\tatu_wtx_status_ok\n'
        '\tmovff\tatu_state,WREG\n'
        '\txorlw\t.5\n'
        '\tbz\tatu_wtx_status_ok\n'
        '\tmovlw\t.3\n'
        '\tmovff\tWREG,atu_state\t\t; Host darf jetzt TX stoppen\n'
        'atu_wtx_status_ok:\n'
        '\trcall\twartentxoff\t\t;warten TX off\n',
        'Matching finish before TX off')
    text=replace_once(text,
        'interrupt1:\t\t\t\t;\n\tmovff\tFSR0H, FSR0H_TEMP\t;FSR0 sichern\n\tmovff\tFSR0L, FSR0L_TEMP\t;\n',
        'interrupt1:\t\t\t\t;\n\tmovff\tFSR0H, FSR0H_TEMP\t;FSR0 sichern\n\tmovff\tFSR0L, FSR0L_TEMP\t;\n'
        '\t; MSSP2-Interrupt zuerst bedienen, um Clock Stretching kurz zu halten.\n'
        '\tbanksel\tPIR3\n'
        '\tbtfss\tPIR3,SSP2IF,BANKED\n'
        '\tbra\tatu_irq_continue\n'
        '\tcall\tatu_i2c_isr\n'
        '\tbra\tir99\n'
        'atu_irq_continue:\n'
        '\tmovlb\t0\t\t\t; Timer-ISR arbeitet mit Access-RAM\n',
        'ISR')
    text=replace_once(text,
        ';########################################\n;########################################\n;########################################\n;$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$\n',
        NEW_ISR+'\n;########################################\n;########################################\n;########################################\n;$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$\n',
        'I2C Routinen')
    return text


def main():
    if len(sys.argv)!=2:
        print(__doc__)
        raise SystemExit(2)
    src=Path(sys.argv[1]).resolve()
    if src.name != 'mc.pic':
        raise SystemExit('Bitte die originale mc.pic als Eingabedatei angeben.')
    original=src.read_bytes()
    newline=b'\r\n' if b'\r\n' in original else b'\n'
    data=patch(original.decode('latin-1').replace('\r\n','\n'))
    out=src.with_name('mc_i2c_v02.pic')
    if out.exists():
        raise SystemExit(f'Zieldatei existiert bereits: {out}')
    out.write_bytes(data.replace('\n','\r\n' if newline==b'\r\n' else '\n').encode('latin-1'))
    print(f'Erzeugt: {out}')
    print('Original mc.pic unveraendert. V0.2 IST NOCH NICHT KOMPILIERT ODER GETESTET!')

if __name__=='__main__':
    main()
