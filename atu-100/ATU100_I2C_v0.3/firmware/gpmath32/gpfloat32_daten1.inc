;::::::::::::::::::::::::::::::::::::::::
;::::::::::::::::::::::::::::::::::::::::
;Teil1 Zellen fuer Mathematik und LCD	;
;........................................
LCDByte:		res	1	;Zwischenspeicher fuer LCD-Ausgabe
LCDByte2:		res	1	;Zwischenspeicher fuer Stringausgabe
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ifndef	vouttyp
vouttyp			equ	0	;
	endif
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	ifndef	ktrenner
ktrenner		equ	a' '	;
	endif
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;mlaenge kann nur 5 sein
mlg			equ	d'5'	;Operatorlaenge
;........................................
	if mlg != d'5' 
	error "laenge fuer IEEE zu gross oder zu klein"
	endif
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
mathschl		res	4	;Schleifenzaehler nur für Mathe
ergebnis:		res	mlg*2	;
					;ergebnis fuer mathe-funktion
op1:			res	mlg	;Operant 1
op2:			res	mlg	;Operant 2
expop1			res	2	;Exponent Operant 1
expop2			res	2	;Exponent Operant 2
expergebnis		res	2	;Exponent ergebnis
opfloat			res	mlg	;allgemeiner operant ieee
op1float		res	mlg	;operant 1 ieee
op2float		res	mlg	;operant 2 ieee
laenge:			res	1	;fuer Stringausgabe
komma:			res	1	;fuer Stringausgabe
expbcd			res	1	;Exponent fuer bcd printfexp
mflag1			res	1	;BITs fuer Mathe
mflag2			res	1	;BITs fuer Mathe
outtyp:			res	1	;Ausgabetyp fuer PRINTF
#define bspace		mflag1,0	;Bit fuer fuehrende Null als Space bei PRINTF
#define	bergebisminus	mflag1,1	;Flag Ergebnis ist Minus
#define bvorzeichen	mflag1,2	;PRINTF mit Vorzeichen ausgeben
#define LCDr		mflag1,3	;Statusspeicher fuer LCD beim Busylesen
#define	brs232		mflag1,4	;Charausgabe auf RS232
#define	bop1minus	mflag1,5	;op1 fp minus
#define	bop2minus	mflag1,6	;op2 fp minus
#define	bergminus	mflag1,7	;ergebnis fp minus
#define	bsticky		mflag2,0	;BIT fuer Zahl nicht darstellbar
#define	bbcdminus	mflag2,1	;BIT minus fuer BCD
#define	bnull		mflag2,2	;BIT unbedingte NULLausgabe
#define	btrenner	mflag2,3	;BIT Trennzeichen tausend, million usw.
#define	bweiter		mflag2,4	;BIT weiter rechnen
#define	bueberlauf	mflag2,5	;BIT weiter rechnen
#define	bunterlauf	mflag2,6	;BIT weiter rechnen
#define	bmok		mflag2,7	;BIT Wandlung OK
;::::::::::::::::::::::::::::::::::::::::
;ENDE Teil1 Zellen fuer Mathematik und LCD;
;::::::::::::::::::::::::::::::::::::::::
