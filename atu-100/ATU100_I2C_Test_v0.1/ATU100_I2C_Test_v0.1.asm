        processor p18f26k22
        #include <p18f26k22.inc>
        CONFIG FOSC=INTIO67, WDTEN=OFF, LVP=ON, PBADEN=OFF
        CONFIG MCLRE=INTMCLR, XINST=OFF, BOREN=OFF
        CONFIG FCMEN=OFF, IESO=OFF, DEBUG=OFF
; Standalone test: no RF or relay switching. GPASM absolute mode.
; RB0 active low, RB1 SCL2, RB2 SDA2. Single-byte register reads.
        cblock 0x20
regptr
rxbyte
reply
state
expectreg
        endc
        org 0x0000
        goto init
        org 0x0008
        retfie
        org 0x0018
        retfie
init:
        clrf INTCON,ACCESS
        movlw 0x70
        movwf OSCCON,ACCESS
        clrf OSCTUNE,ACCESS
        banksel ANSELA
        clrf ANSELA,BANKED
        clrf ANSELB,BANKED
        clrf ANSELC,BANKED
        clrf LATA,ACCESS
        clrf LATB,ACCESS
        clrf LATC,ACCESS
        movlw 0x03
        movwf TRISA,ACCESS
        movlw 0x07
        movwf TRISB,ACCESS
        clrf TRISC,ACCESS
        clrf regptr,ACCESS
        clrf state,ACCESS
        clrf expectreg,ACCESS
        banksel SSP2CON1
        clrf SSP2CON1,BANKED
        movlw 0x01 ; SEN: receive clock stretching
        movwf SSP2CON2,BANKED
        clrf SSP2CON3,BANKED
        clrf SSP2STAT,BANKED
        movlw 0x60 ; 7-bit address 0x30
        movwf SSP2ADD,BANKED
        movlw 0xFE
        movwf SSP2MSK,BANKED
        banksel PIR3
        bcf PIR3,SSP2IF,BANKED
        banksel SSP2CON1
        movlw 0x36 ; SSPEN, CKP, 7-bit slave
        movwf SSP2CON1,BANKED
poll:
        banksel PIR3
        btfss PIR3,SSP2IF,BANKED
        bra poll
        bcf PIR3,SSP2IF,BANKED
        banksel SSP2CON1
        btfsc SSP2CON1,SSPOV,BANKED
        bra recover
        btfsc SSP2CON1,WCOL,BANKED
        bra recover
        btfsc SSP2STAT,R_W,BANKED
        bra read_event
        btfss SSP2STAT,BF,BANKED
        bra release
        movf SSP2BUF,W,BANKED
        movwf rxbyte,ACCESS
        btfss SSP2STAT,D_A,BANKED
        bra write_address
        btfsc expectreg,0,ACCESS
        bra select_reg
        movf regptr,W,ACCESS
        xorlw 0x10
        bnz release
        movf rxbyte,W,ACCESS
        andlw 0x01
        movwf state,ACCESS
        bra release
write_address:
        bsf expectreg,0,ACCESS
        bra release
select_reg:
        movff rxbyte,regptr
        bcf expectreg,0,ACCESS
        bra release
read_event:
        btfsc SSP2STAT,D_A,BANKED
        bra release ; master ends single-byte read with NACK
        movf SSP2BUF,W,BANKED ; discard address
        call get_register
        banksel SSP2BUF
        movwf SSP2BUF,BANKED
        bra release
recover:
        movf SSP2BUF,W,BANKED
        bcf SSP2CON1,SSPOV,BANKED
        bcf SSP2CON1,WCOL,BANKED
release:
        bsf SSP2CON1,CKP,BANKED
        bra poll
get_register:
        movf regptr,W,ACCESS
        bz version
        xorlw 0x01
        bz button
        movf regptr,W,ACCESS
        xorlw 0x02
        bz status_reg
        movf regptr,W,ACCESS
        xorlw 0x03
        bz swr_reg
        movf regptr,W,ACCESS
        xorlw 0x04
        bz power_reg
        retlw 0xFF
version: retlw 1
button:
        btfss PORTB,0,ACCESS
        retlw 1
        retlw 0
status_reg:
        movf state,W,ACCESS
        return
swr_reg: retlw .150 ; simulated SWR x100
power_reg: retlw .50 ; simulated watts x10
        end
