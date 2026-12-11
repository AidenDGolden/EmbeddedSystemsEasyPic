subtitle "Microchip MPLAB XC8 C Compiler v4.00 build 20260614213421 Og1 "

pagewidth 120
	processor	18F45K22
include "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc\18f45k22.cgen.inc"
getbyte	macro	val,pos
	(((val) >> (8 * pos)) and 0xff)
endm
byte0	macro	val
	(getbyte(val,0))
endm
byte1	macro	val
	(getbyte(val,1))
endm
byte2	macro	val
	(getbyte(val,2))
endm
byte3	macro	val
	(getbyte(val,3))
endm
byte4	macro	val
	(getbyte(val,4))
endm
byte5	macro	val
	(getbyte(val,5))
endm
byte6	macro	val
	(getbyte(val,6))
endm
byte7	macro	val
	(getbyte(val,7))
endm
getword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffff)
endm
word0	macro	val
	(getword(val,0))
endm
word1	macro	val
	(getword(val,2))
endm
word2	macro	val
	(getword(val,4))
endm
word3	macro	val
	(getword(val,6))
endm
gettword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffff)
endm
tword0	macro	val
	(gettword(val,0))
endm
tword1	macro	val
	(gettword(val,3))
endm
tword2	macro	val
	(gettword(val,6))
endm
getdword	macro	val,pos
	(((val) >> (8 * pos)) and 0xffffffff)
endm
dword0	macro	val
	(getdword(val,0))
endm
dword1	macro	val
	(getdword(val,4))
endm
clrc   macro
	bcf	status,0
endm
setc   macro
	bsf	status,0
endm
clrz   macro
	bcf	status,2
endm
setz   macro
	bsf	status,2
endm
skipnz macro
	btfsc	status,2
endm
skipz  macro
	btfss	status,2
endm
skipnc macro
	btfsc	status,0
endm
skipc  macro
	btfss	status,0
endm
pushw macro
	movwf postinc1
endm
pushf macro arg1
	movff arg1, postinc1
endm
popw macro
	movf postdec1,f
	movf indf1,w
endm
popf macro arg1
	movf postdec1,f
	movff indf1,arg1
endm
popfc macro arg1
	movff plusw1,arg1
	decfsz fsr1,f
endm
skiprom24 macro arg1
	btfsc arg1,7
endm
	global	__ramtop
	global	__accesstop
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
# 38 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELA equ 0F38h ;# 
# 83 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELB equ 0F39h ;# 
# 133 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELC equ 0F3Ah ;# 
# 184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELD equ 0F3Bh ;# 
# 246 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ANSELE equ 0F3Ch ;# 
# 278 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD2 equ 0F3Dh ;# 
# 316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD1 equ 0F3Eh ;# 
# 381 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PMD0 equ 0F3Fh ;# 
# 458 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON2 equ 0F40h ;# 
# 463 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON1 equ 0F40h ;# 
# 560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON1 equ 0F41h ;# 
# 565 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DACCON0 equ 0F41h ;# 
# 680 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
VREFCON0 equ 0F42h ;# 
# 685 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FVRCON equ 0F42h ;# 
# 774 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICON equ 0F43h ;# 
# 779 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUICONH equ 0F43h ;# 
# 924 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONL equ 0F44h ;# 
# 929 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON1 equ 0F44h ;# 
# 1078 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCONH equ 0F45h ;# 
# 1083 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CTMUCON0 equ 0F45h ;# 
# 1190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON1 equ 0F46h ;# 
# 1252 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SRCON0 equ 0F47h ;# 
# 1323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS1 equ 0F48h ;# 
# 1375 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPTMRS0 equ 0F49h ;# 
# 1449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T6CON equ 0F4Ah ;# 
# 1520 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR6 equ 0F4Bh ;# 
# 1540 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR6 equ 0F4Ch ;# 
# 1560 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5GCON equ 0F4Dh ;# 
# 1655 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T5CON equ 0F4Eh ;# 
# 1764 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5 equ 0F4Fh ;# 
# 1771 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5L equ 0F4Fh ;# 
# 1791 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR5H equ 0F50h ;# 
# 1811 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T4CON equ 0F51h ;# 
# 1882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR4 equ 0F52h ;# 
# 1902 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR4 equ 0F53h ;# 
# 1922 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP5CON equ 0F54h ;# 
# 1986 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5 equ 0F55h ;# 
# 1993 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5L equ 0F55h ;# 
# 2013 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR5H equ 0F56h ;# 
# 2033 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP4CON equ 0F57h ;# 
# 2097 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4 equ 0F58h ;# 
# 2104 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4L equ 0F58h ;# 
# 2124 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR4H equ 0F59h ;# 
# 2144 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR3CON equ 0F5Ah ;# 
# 2220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP3AS equ 0F5Bh ;# 
# 2225 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3AS equ 0F5Bh ;# 
# 2462 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM3CON equ 0F5Ch ;# 
# 2532 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP3CON equ 0F5Dh ;# 
# 2614 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3 equ 0F5Eh ;# 
# 2621 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3L equ 0F5Eh ;# 
# 2641 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR3H equ 0F5Fh ;# 
# 2661 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SLRCON equ 0F60h ;# 
# 2705 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WPUB equ 0F61h ;# 
# 2767 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IOCB equ 0F62h ;# 
# 2806 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR2CON equ 0F63h ;# 
# 2946 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP2AS equ 0F64h ;# 
# 2951 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2AS equ 0F64h ;# 
# 3188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM2CON equ 0F65h ;# 
# 3258 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP2CON equ 0F66h ;# 
# 3340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2 equ 0F67h ;# 
# 3347 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2L equ 0F67h ;# 
# 3367 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR2H equ 0F68h ;# 
# 3387 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON3 equ 0F69h ;# 
# 3449 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2MSK equ 0F6Ah ;# 
# 3519 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON2 equ 0F6Bh ;# 
# 3664 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2CON1 equ 0F6Ch ;# 
# 3784 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2STAT equ 0F6Dh ;# 
# 4184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2ADD equ 0F6Eh ;# 
# 4254 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP2BUF equ 0F6Fh ;# 
# 4274 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON2 equ 0F70h ;# 
# 4279 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD2CON equ 0F70h ;# 
# 4536 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA2 equ 0F71h ;# 
# 4541 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2STA equ 0F71h ;# 
# 4824 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA2 equ 0F72h ;# 
# 4829 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2STA equ 0F72h ;# 
# 5076 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG2 equ 0F73h ;# 
# 5081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX2REG equ 0F73h ;# 
# 5114 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG2 equ 0F74h ;# 
# 5119 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC2REG equ 0F74h ;# 
# 5152 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG2 equ 0F75h ;# 
# 5157 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRG equ 0F75h ;# 
# 5190 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH2 equ 0F76h ;# 
# 5195 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP2BRGH equ 0F76h ;# 
# 5228 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON1 equ 0F77h ;# 
# 5233 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM12CON equ 0F77h ;# 
# 5350 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON0 equ 0F78h ;# 
# 5355 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM2CON equ 0F78h ;# 
# 5630 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON0 equ 0F79h ;# 
# 5635 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CM1CON equ 0F79h ;# 
# 6052 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE4 equ 0F7Ah ;# 
# 6084 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR4 equ 0F7Bh ;# 
# 6116 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR4 equ 0F7Ch ;# 
# 6156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE5 equ 0F7Dh ;# 
# 6188 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR5 equ 0F7Eh ;# 
# 6220 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR5 equ 0F7Fh ;# 
# 6266 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTA equ 0F80h ;# 
# 6551 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTB equ 0F81h ;# 
# 6821 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTC equ 0F82h ;# 
# 7128 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTD equ 0F83h ;# 
# 7371 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PORTE equ 0F84h ;# 
# 7546 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATA equ 0F89h ;# 
# 7658 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATB equ 0F8Ah ;# 
# 7770 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATC equ 0F8Bh ;# 
# 7882 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATD equ 0F8Ch ;# 
# 7994 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LATE equ 0F8Dh ;# 
# 8046 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISA equ 0F92h ;# 
# 8051 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRA equ 0F92h ;# 
# 8268 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISB equ 0F93h ;# 
# 8273 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRB equ 0F93h ;# 
# 8490 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISC equ 0F94h ;# 
# 8495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRC equ 0F94h ;# 
# 8712 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISD equ 0F95h ;# 
# 8717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRD equ 0F95h ;# 
# 8934 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TRISE equ 0F96h ;# 
# 8939 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
DDRE equ 0F96h ;# 
# 9050 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCTUNE equ 0F9Bh ;# 
# 9120 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
HLVDCON equ 0F9Ch ;# 
# 9125 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
LVDCON equ 0F9Ch ;# 
# 9400 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE1 equ 0F9Dh ;# 
# 9477 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR1 equ 0F9Eh ;# 
# 9554 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR1 equ 0F9Fh ;# 
# 9631 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE2 equ 0FA0h ;# 
# 9717 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR2 equ 0FA1h ;# 
# 9803 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR2 equ 0FA2h ;# 
# 9889 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIE3 equ 0FA3h ;# 
# 9999 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PIR3 equ 0FA4h ;# 
# 10077 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
IPR3 equ 0FA5h ;# 
# 10155 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON1 equ 0FA6h ;# 
# 10221 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EECON2 equ 0FA7h ;# 
# 10241 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEDATA equ 0FA8h ;# 
# 10261 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
EEADR equ 0FA9h ;# 
# 10331 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA1 equ 0FABh ;# 
# 10336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCSTA equ 0FABh ;# 
# 10340 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1STA equ 0FABh ;# 
# 10787 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA1 equ 0FACh ;# 
# 10792 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXSTA equ 0FACh ;# 
# 10796 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1STA equ 0FACh ;# 
# 11162 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG1 equ 0FADh ;# 
# 11167 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TXREG equ 0FADh ;# 
# 11171 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TX1REG equ 0FADh ;# 
# 11240 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG1 equ 0FAEh ;# 
# 11245 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCREG equ 0FAEh ;# 
# 11249 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RC1REG equ 0FAEh ;# 
# 11318 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG1 equ 0FAFh ;# 
# 11323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRG equ 0FAFh ;# 
# 11327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRG equ 0FAFh ;# 
# 11396 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH1 equ 0FB0h ;# 
# 11401 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SPBRGH equ 0FB0h ;# 
# 11405 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SP1BRGH equ 0FB0h ;# 
# 11474 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3CON equ 0FB1h ;# 
# 11582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3 equ 0FB2h ;# 
# 11589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3L equ 0FB2h ;# 
# 11609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR3H equ 0FB3h ;# 
# 11629 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T3GCON equ 0FB4h ;# 
# 11724 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCP1AS equ 0FB6h ;# 
# 11729 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ECCPAS equ 0FB6h ;# 
# 12106 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWM1CON equ 0FB7h ;# 
# 12111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PWMCON equ 0FB7h ;# 
# 12360 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON1 equ 0FB8h ;# 
# 12365 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCON equ 0FB8h ;# 
# 12369 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUDCTL equ 0FB8h ;# 
# 12373 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BAUD1CON equ 0FB8h ;# 
# 13034 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTR1CON equ 0FB9h ;# 
# 13039 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PSTRCON equ 0FB9h ;# 
# 13184 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T2CON equ 0FBAh ;# 
# 13255 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PR2 equ 0FBBh ;# 
# 13275 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR2 equ 0FBCh ;# 
# 13295 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCP1CON equ 0FBDh ;# 
# 13377 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1 equ 0FBEh ;# 
# 13384 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1L equ 0FBEh ;# 
# 13404 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
CCPR1H equ 0FBFh ;# 
# 13424 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON2 equ 0FC0h ;# 
# 13495 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON1 equ 0FC1h ;# 
# 13563 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADCON0 equ 0FC2h ;# 
# 13688 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRES equ 0FC3h ;# 
# 13695 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESL equ 0FC3h ;# 
# 13715 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
ADRESH equ 0FC4h ;# 
# 13735 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON2 equ 0FC5h ;# 
# 13740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON2 equ 0FC5h ;# 
# 14089 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON1 equ 0FC6h ;# 
# 14094 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON1 equ 0FC6h ;# 
# 14327 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1STAT equ 0FC7h ;# 
# 14332 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPSTAT equ 0FC7h ;# 
# 14957 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1ADD equ 0FC8h ;# 
# 14962 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPADD equ 0FC8h ;# 
# 15211 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1BUF equ 0FC9h ;# 
# 15216 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPBUF equ 0FC9h ;# 
# 15265 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1MSK equ 0FCAh ;# 
# 15270 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPMSK equ 0FCAh ;# 
# 15403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSP1CON3 equ 0FCBh ;# 
# 15408 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
SSPCON3 equ 0FCBh ;# 
# 15525 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1GCON equ 0FCCh ;# 
# 15620 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T1CON equ 0FCDh ;# 
# 15733 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1 equ 0FCEh ;# 
# 15740 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1L equ 0FCEh ;# 
# 15760 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR1H equ 0FCFh ;# 
# 15780 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
RCON equ 0FD0h ;# 
# 15913 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WDTCON equ 0FD1h ;# 
# 15941 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON2 equ 0FD2h ;# 
# 15998 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
OSCCON equ 0FD3h ;# 
# 16081 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
T0CON equ 0FD5h ;# 
# 16151 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0 equ 0FD6h ;# 
# 16158 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0L equ 0FD6h ;# 
# 16178 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TMR0H equ 0FD7h ;# 
# 16198 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STATUS equ 0FD8h ;# 
# 16269 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2 equ 0FD9h ;# 
# 16276 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2L equ 0FD9h ;# 
# 16296 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR2H equ 0FDAh ;# 
# 16303 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW2 equ 0FDBh ;# 
# 16323 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC2 equ 0FDCh ;# 
# 16343 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC2 equ 0FDDh ;# 
# 16363 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC2 equ 0FDEh ;# 
# 16383 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF2 equ 0FDFh ;# 
# 16403 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
BSR equ 0FE0h ;# 
# 16410 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1 equ 0FE1h ;# 
# 16417 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1L equ 0FE1h ;# 
# 16437 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR1H equ 0FE2h ;# 
# 16444 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW1 equ 0FE3h ;# 
# 16464 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC1 equ 0FE4h ;# 
# 16484 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC1 equ 0FE5h ;# 
# 16504 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC1 equ 0FE6h ;# 
# 16524 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF1 equ 0FE7h ;# 
# 16544 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
WREG equ 0FE8h ;# 
# 16582 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0 equ 0FE9h ;# 
# 16589 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0L equ 0FE9h ;# 
# 16609 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
FSR0H equ 0FEAh ;# 
# 16616 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PLUSW0 equ 0FEBh ;# 
# 16636 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PREINC0 equ 0FECh ;# 
# 16656 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTDEC0 equ 0FEDh ;# 
# 16676 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
POSTINC0 equ 0FEEh ;# 
# 16696 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INDF0 equ 0FEFh ;# 
# 16716 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON3 equ 0FF0h ;# 
# 16808 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON2 equ 0FF1h ;# 
# 16878 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
INTCON equ 0FF2h ;# 
# 16995 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PROD equ 0FF3h ;# 
# 17002 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODL equ 0FF3h ;# 
# 17022 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PRODH equ 0FF4h ;# 
# 17042 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TABLAT equ 0FF5h ;# 
# 17064 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTR equ 0FF6h ;# 
# 17071 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRL equ 0FF6h ;# 
# 17091 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRH equ 0FF7h ;# 
# 17111 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TBLPTRU equ 0FF8h ;# 
# 17142 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLAT equ 0FF9h ;# 
# 17149 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PC equ 0FF9h ;# 
# 17156 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCL equ 0FF9h ;# 
# 17176 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATH equ 0FFAh ;# 
# 17196 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
PCLATU equ 0FFBh ;# 
# 17203 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
STKPTR equ 0FFCh ;# 
# 17309 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOS equ 0FFDh ;# 
# 17316 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSL equ 0FFDh ;# 
# 17336 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSH equ 0FFEh ;# 
# 17356 "C:/Program Files/Microchip/MPLABX/v6.35/packs/Microchip/PIC18F-K_DFP/1.16.308/xc8\pic\include\proc/pic18f45k22.h"
TOSU equ 0FFFh ;# 
	debug_source C
	FNCALL	_main,_Buttons_Init
	FNCALL	_main,_Buttons_Task
	FNCALL	_main,_Heating_Init
	FNCALL	_main,_Heating_Update
	FNCALL	_main,_LCD_Init
	FNCALL	_main,_LM35_Init
	FNCALL	_main,_LM35_ReadCelsius10
	FNCALL	_main,_Menu_Init
	FNCALL	_main,_Menu_Task
	FNCALL	_main,_RTC_Init
	FNCALL	_main,_RTC_Task
	FNCALL	_main,_SevenSeg_Init
	FNCALL	_main,_SevenSeg_SetValue
	FNCALL	_main,_SevenSeg_Task
	FNCALL	_SevenSeg_Task,___lwdiv
	FNCALL	_SevenSeg_Task,___lwmod
	FNCALL	_RTC_Task,_I2C_Read
	FNCALL	_RTC_Task,_I2C_RepeatedStart
	FNCALL	_RTC_Task,_I2C_Start
	FNCALL	_RTC_Task,_I2C_Stop
	FNCALL	_RTC_Task,_I2C_Write
	FNCALL	_RTC_Task,_bcd2dec
	FNCALL	_RTC_Init,_I2C_GetLastAck
	FNCALL	_RTC_Init,_I2C_Init
	FNCALL	_RTC_Init,_I2C_Start
	FNCALL	_RTC_Init,_I2C_Stop
	FNCALL	_RTC_Init,_I2C_Write
	FNCALL	_RTC_Init,_RTC_ReadRegister
	FNCALL	_RTC_Init,_RTC_SetDate
	FNCALL	_RTC_Init,_RTC_SetTime
	FNCALL	_RTC_Init,_RTC_WriteRegister
	FNCALL	_RTC_Init,_bcd2dec
	FNCALL	_RTC_Init,_dec2bcd
	FNCALL	_RTC_SetTime,_I2C_Start
	FNCALL	_RTC_SetTime,_I2C_Stop
	FNCALL	_RTC_SetTime,_I2C_Write
	FNCALL	_RTC_SetTime,_RTC_WriteRegister
	FNCALL	_RTC_SetTime,_dec2bcd
	FNCALL	_RTC_WriteRegister,_I2C_Start
	FNCALL	_RTC_WriteRegister,_I2C_Stop
	FNCALL	_RTC_WriteRegister,_I2C_Write
	FNCALL	_RTC_SetDate,_I2C_Start
	FNCALL	_RTC_SetDate,_I2C_Stop
	FNCALL	_RTC_SetDate,_I2C_Write
	FNCALL	_RTC_SetDate,_dec2bcd
	FNCALL	_dec2bcd,___awdiv
	FNCALL	_dec2bcd,___awmod
	FNCALL	_RTC_ReadRegister,_I2C_Read
	FNCALL	_RTC_ReadRegister,_I2C_RepeatedStart
	FNCALL	_RTC_ReadRegister,_I2C_Start
	FNCALL	_RTC_ReadRegister,_I2C_Stop
	FNCALL	_RTC_ReadRegister,_I2C_Write
	FNCALL	_I2C_Write,_I2C_Wait
	FNCALL	_I2C_Stop,_I2C_Wait
	FNCALL	_I2C_Start,_I2C_Wait
	FNCALL	_I2C_RepeatedStart,_I2C_Wait
	FNCALL	_I2C_Read,_I2C_Wait
	FNCALL	_Menu_Task,_Button_AdjustPressed
	FNCALL	_Menu_Task,_Button_ModePressed
	FNCALL	_Menu_Task,_Heating_IsOn
	FNCALL	_Menu_Task,_LCD_Char
	FNCALL	_Menu_Task,_LCD_Clear
	FNCALL	_Menu_Task,_LCD_Goto
	FNCALL	_Menu_Task,_LCD_Print
	FNCALL	_Menu_Task,_LCD_PrintTemperature
	FNCALL	_Menu_Task,_RTC_GetRawSeconds
	FNCALL	_Menu_Task,_RTC_GetTime
	FNCALL	_Menu_Task,___awdiv
	FNCALL	_Menu_Task,___awmod
	FNCALL	_LCD_PrintTemperature,_LCD_Char
	FNCALL	_LCD_PrintTemperature,_LCD_Print
	FNCALL	_LCD_PrintTemperature,___lwdiv
	FNCALL	_LCD_PrintTemperature,___lwmod
	FNCALL	_LCD_Print,_LCD_Char
	FNCALL	_LCD_Char,_LCD_Send
	FNCALL	_LCD_Goto,_LCD_Cmd
	FNCALL	_Menu_Init,_LCD_Clear
	FNCALL	_LCD_Clear,_LCD_Cmd
	FNCALL	_LM35_ReadCelsius10,_LM35_ReadRaw
	FNCALL	_LM35_ReadCelsius10,___lmul
	FNCALL	_LCD_Init,_LCD_Cmd
	FNCALL	_LCD_Init,_LCD_Nibble
	FNCALL	_LCD_Cmd,_LCD_Send
	FNCALL	_LCD_Send,_LCD_Nibble
	FNCALL	_LCD_Nibble,_LCD_Strobe
	FNCALL	_Heating_Update,_Heating_IsDaytime
	FNCALL	_Heating_IsDaytime,_RTC_GetTime
	FNROOT	_main
	FNCALL	intlevel2,_ISR
	global	intlevel2
	FNROOT	intlevel2
	global	_settings
	global	_lastAck
	global	_prevAdjust
	global	_prevMode
psect	idataCOMRAM,class=CODE,space=0,delta=1,noexec
global __pidataCOMRAM
__pidataCOMRAM:
	file	"settings.c"
	line	11

;initializer for _settings
	db	low(018h)
	db	low(012h)
	db	low(07h)
	db	low(0)
	db	low(016h)
	db	low(0)
	db	low(01h)
	file	"i2c.c"
	line	12

;initializer for _lastAck
	db	low(01h)
	file	"buttons.c"
	line	16

;initializer for _prevAdjust
	db	low(01h)
	line	15

;initializer for _prevMode
	db	low(01h)
	global	_seg_code
psect	smallconst,class=SMALLCONST,space=0,reloc=2,noexec
global __psmallconst
__psmallconst:
	db	0
	file	"sevenseg.c"
	line	14
_seg_code:
	db	low(03Fh)
	db	low(06h)
	db	low(05Bh)
	db	low(04Fh)
	db	low(066h)
	db	low(06Dh)
	db	low(07Dh)
	db	low(07h)
	db	low(07Fh)
	db	low(06Fh)
	global __end_of_seg_code
__end_of_seg_code:
	global	_digit_select
psect	smallconst
	file	"sevenseg.c"
	line	28
_digit_select:
	db	low(08h)
	db	low(04h)
	db	low(02h)
	db	low(01h)
	global __end_of_digit_select
__end_of_digit_select:
	global	_seg_code
	global	_digit_select
	global	_displayValue
	global	_tick1msFlag
	global	RTC_Task@divider
	global	_rtcReady
	global	_heatingOn
	global	_currentScreen
	global	_adjustEvent
	global	_modeEvent
	global	_rtc
	global	_ANSELCbits
_ANSELCbits	set	0xF3A
	global	_ANSELC
_ANSELC	set	0xF3A
	global	_ANSELB
_ANSELB	set	0xF39
	global	_ANSELD
_ANSELD	set	0xF3B
	global	_ANSELA
_ANSELA	set	0xF38
	global	_ANSELE
_ANSELE	set	0xF3C
	global	_T0CONbits
_T0CONbits	set	0xFD5
	global	_RCONbits
_RCONbits	set	0xFD0
	global	_INTCON2bits
_INTCON2bits	set	0xFF1
	global	_INTCONbits
_INTCONbits	set	0xFF2
	global	_TMR0L
_TMR0L	set	0xFD6
	global	_TMR0H
_TMR0H	set	0xFD7
	global	_T0CON
_T0CON	set	0xFD5
	global	_SSP1BUF
_SSP1BUF	set	0xFC9
	global	_SSP1CON2bits
_SSP1CON2bits	set	0xFC5
	global	_SSP1ADD
_SSP1ADD	set	0xFC8
	global	_SSP1STAT
_SSP1STAT	set	0xFC7
	global	_SSP1CON1
_SSP1CON1	set	0xFC6
	global	_SSP1STATbits
_SSP1STATbits	set	0xFC7
	global	_SSP1CON2
_SSP1CON2	set	0xFC5
	global	_PORTCbits
_PORTCbits	set	0xF82
	global	_LATCbits
_LATCbits	set	0xF8B
	global	_TRISCbits
_TRISCbits	set	0xF94
	global	_PORTAbits
_PORTAbits	set	0xF80
	global	_TRISAbits
_TRISAbits	set	0xF92
	global	_TRISB
_TRISB	set	0xF93
	global	_LATB
_LATB	set	0xF8A
	global	_LATD
_LATD	set	0xF8C
	global	_LATA
_LATA	set	0xF89
	global	_TRISD
_TRISD	set	0xF95
	global	_TRISA
_TRISA	set	0xF92
	global	_ADRESL
_ADRESL	set	0xFC3
	global	_ADRESH
_ADRESH	set	0xFC4
	global	_ADCON0bits
_ADCON0bits	set	0xFC2
	global	_ADCON0
_ADCON0	set	0xFC2
	global	_ADCON2
_ADCON2	set	0xFC0
	global	_ADCON1
_ADCON1	set	0xFC1
	global	_TRISEbits
_TRISEbits	set	0xF96
	global	_OSCCONbits
_OSCCONbits	set	0xFD3
	
STR_16:
	db	67	;'C'
	db	117	;'u'
	db	114	;'r'
	db	114	;'r'
	db	101	;'e'
	db	110	;'n'
	db	116	;'t'
	db	32
	db	84	;'T'
	db	105	;'i'
	db	109	;'m'
	db	101	;'e'
	db	0
	
STR_18:
	db	67	;'C'
	db	117	;'u'
	db	114	;'r'
	db	114	;'r'
	db	101	;'e'
	db	110	;'n'
	db	116	;'t'
	db	32
	db	68	;'D'
	db	97	;'a'
	db	116	;'t'
	db	101	;'e'
	db	0
	
STR_3:
	db	72	;'H'
	db	101	;'e'
	db	97	;'a'
	db	116	;'t'
	db	105	;'i'
	db	110	;'n'
	db	103	;'g'
	db	32
	db	67	;'C'
	db	116	;'t'
	db	114	;'r'
	db	108	;'l'
	db	0
	
STR_20:
	db	82	;'R'
	db	84	;'T'
	db	67	;'C'
	db	32
	db	82	;'R'
	db	65	;'A'
	db	87	;'W'
	db	32
	db	83	;'S'
	db	69	;'E'
	db	67	;'C'
	db	0
	
STR_10:
	db	78	;'N'
	db	105	;'i'
	db	103	;'g'
	db	104	;'h'
	db	116	;'t'
	db	32
	db	83	;'S'
	db	116	;'t'
	db	97	;'a'
	db	114	;'r'
	db	116	;'t'
	db	0
	
STR_6:
	db	78	;'N'
	db	105	;'i'
	db	103	;'g'
	db	104	;'h'
	db	116	;'t'
	db	32
	db	84	;'T'
	db	101	;'e'
	db	109	;'m'
	db	112	;'p'
	db	0
	
STR_8:
	db	68	;'D'
	db	97	;'a'
	db	121	;'y'
	db	32
	db	83	;'S'
	db	116	;'t'
	db	97	;'a'
	db	114	;'r'
	db	116	;'t'
	db	0
	
STR_4:
	db	68	;'D'
	db	97	;'a'
	db	121	;'y'
	db	32
	db	84	;'T'
	db	101	;'e'
	db	109	;'m'
	db	112	;'p'
	db	0
	
STR_12:
	db	72	;'H'
	db	101	;'e'
	db	97	;'a'
	db	116	;'t'
	db	105	;'i'
	db	110	;'n'
	db	103	;'g'
	db	0
	
STR_1:
	db	84	;'T'
	db	101	;'e'
	db	109	;'m'
	db	112	;'p'
	db	58	;':'
	db	32
	db	0
	
STR_13:
	db	79	;'O'
	db	78	;'N'
	db	32
	db	0
	
STR_14:
	db	79	;'O'
	db	70	;'F'
	db	70	;'F'
	db	0
STR_2	equ	STR_1+5
STR_5	equ	STR_1+5
STR_7	equ	STR_1+5
STR_9	equ	STR_1+5
STR_11	equ	STR_1+5
STR_15	equ	STR_1+5
STR_17	equ	STR_1+5
STR_19	equ	STR_1+5
STR_21	equ	STR_1+5
; #config settings
	config pad_punits      = on
	config apply_mask      = off
	config ignore_cmsgs    = off
	config default_configs = off
	config default_idlocs  = off
	config FOSC = "HSMP"
	config PLLCFG = "OFF"
	config PRICLKEN = "ON"
	config FCMEN = "OFF"
	config IESO = "OFF"
	config PWRTEN = "OFF"
	config BOREN = "OFF"
	config WDTEN = "OFF"
	config PBADEN = "OFF"
	config MCLRE = "INTMCLR"
	config LVP = "OFF"
	file	"dist/default/production\test.X.production.s"
	line	#
psect	cinit,class=CODE,delta=1,reloc=2
global __pcinit
__pcinit:
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pbssCOMRAM
__pbssCOMRAM:
_displayValue:
       ds      2
_tick1msFlag:
       ds      1
RTC_Task@divider:
       ds      1
_rtcReady:
       ds      1
_heatingOn:
       ds      1
_currentScreen:
       ds      1
_adjustEvent:
       ds      1
_modeEvent:
       ds      1
_rtc:
       ds      7
psect	dataCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pdataCOMRAM
__pdataCOMRAM:
	file	"settings.c"
	line	11
	global	_settings
_settings:
       ds      7
psect	dataCOMRAM
	file	"i2c.c"
	line	12
_lastAck:
       ds      1
psect	dataCOMRAM
	file	"buttons.c"
	line	16
_prevAdjust:
       ds      1
psect	dataCOMRAM
	file	"buttons.c"
	line	15
_prevMode:
       ds      1
	file	"dist/default/production\test.X.production.s"
	line	#
psect	cinit
; Initialize objects allocated to COMRAM (10 bytes)
	global __pidataCOMRAM
	; load TBLPTR registers with __pidataCOMRAM
	movlw	low (__pidataCOMRAM)
	movwf	tblptrl
	movlw	high(__pidataCOMRAM)
	movwf	tblptrh
	movlw	low highword(__pidataCOMRAM)
	movwf	tblptru
	lfsr	0,__pdataCOMRAM
	lfsr	1,10
	copy_data0:
	tblrd	*+
	movff	tablat, postinc0
	movf	postdec1,w
	movf	fsr1l,w
	bnz	copy_data0
	line	#
; Clear objects allocated to COMRAM (16 bytes)
	global __pbssCOMRAM
lfsr	0,__pbssCOMRAM
movlw	16
clear_0:
clrf	postinc0,c
decf	wreg
bnz	clear_0
psect cinit,class=CODE,delta=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
	bcf int$flags,0,c ;clear compiler interrupt flag (level 1)
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	GLOBAL	__Lmediumconst
	movlw	low highword(__Lmediumconst)
	movwf	tblptru
movlb 0
goto _main	;jump to C main() function
psect	cstackCOMRAM,class=COMRAM,space=1,noexec,lowdata
global __pcstackCOMRAM
__pcstackCOMRAM:
?_LM35_Init:	; 1 bytes @ 0x0
?_SevenSeg_Init:	; 1 bytes @ 0x0
?_LCD_Init:	; 1 bytes @ 0x0
?_Buttons_Init:	; 1 bytes @ 0x0
?_Heating_Init:	; 1 bytes @ 0x0
?_RTC_Init:	; 1 bytes @ 0x0
?_Menu_Init:	; 1 bytes @ 0x0
?_Buttons_Task:	; 1 bytes @ 0x0
?_RTC_Task:	; 1 bytes @ 0x0
?_SevenSeg_Task:	; 1 bytes @ 0x0
?_SevenSeg_SetValue:	; 1 bytes @ 0x0
?_Heating_IsOn:	; 1 bytes @ 0x0
?_RTC_GetTime:	; 1 bytes @ 0x0
?_RTC_GetRawSeconds:	; 1 bytes @ 0x0
?_I2C_Start:	; 1 bytes @ 0x0
?_I2C_Write:	; 1 bytes @ 0x0
?_I2C_Stop:	; 1 bytes @ 0x0
?_I2C_RepeatedStart:	; 1 bytes @ 0x0
?_I2C_Read:	; 1 bytes @ 0x0
?_I2C_Init:	; 1 bytes @ 0x0
?_I2C_GetLastAck:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_LCD_Strobe:	; 1 bytes @ 0x0
?_LCD_Nibble:	; 1 bytes @ 0x0
?_LCD_Cmd:	; 1 bytes @ 0x0
?_LCD_Char:	; 1 bytes @ 0x0
?_LCD_Clear:	; 1 bytes @ 0x0
?_Button_ModePressed:	; 1 bytes @ 0x0
?_Button_AdjustPressed:	; 1 bytes @ 0x0
?_Heating_IsDaytime:	; 1 bytes @ 0x0
?_dec2bcd:	; 1 bytes @ 0x0
?_bcd2dec:	; 1 bytes @ 0x0
?_RTC_ReadRegister:	; 1 bytes @ 0x0
?_I2C_Wait:	; 1 bytes @ 0x0
?_ISR:	; 1 bytes @ 0x0
	global	?___awdiv
?___awdiv:	; 2 bytes @ 0x0
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x0
	global	?_LM35_ReadRaw
?_LM35_ReadRaw:	; 2 bytes @ 0x0
	global	?___lmul
?___lmul:	; 4 bytes @ 0x0
	global	Buttons_Task@modeNow
Buttons_Task@modeNow:	; 1 bytes @ 0x0
	global	SevenSeg_SetValue@value
SevenSeg_SetValue@value:	; 2 bytes @ 0x0
	global	___awdiv@dividend
___awdiv@dividend:	; 2 bytes @ 0x0
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x0
	global	___lmul@multiplier
___lmul@multiplier:	; 4 bytes @ 0x0
??_LM35_Init:	; 1 bytes @ 0x0
??_SevenSeg_Init:	; 1 bytes @ 0x0
??_Buttons_Init:	; 1 bytes @ 0x0
??_Heating_Init:	; 1 bytes @ 0x0
??_Buttons_Task:	; 1 bytes @ 0x0
??_Heating_IsOn:	; 1 bytes @ 0x0
??_RTC_GetRawSeconds:	; 1 bytes @ 0x0
??_I2C_Init:	; 1 bytes @ 0x0
??_I2C_GetLastAck:	; 1 bytes @ 0x0
??_LCD_Strobe:	; 1 bytes @ 0x0
??_LCD_Nibble:	; 1 bytes @ 0x0
??_Button_ModePressed:	; 1 bytes @ 0x0
??_Button_AdjustPressed:	; 1 bytes @ 0x0
??_bcd2dec:	; 1 bytes @ 0x0
??_I2C_Wait:	; 1 bytes @ 0x0
??_ISR:	; 1 bytes @ 0x0
	ds   1
	global	LCD_Nibble@n
LCD_Nibble@n:	; 1 bytes @ 0x1
	global	Buttons_Task@adjustNow
Buttons_Task@adjustNow:	; 1 bytes @ 0x1
	global	bcd2dec@val
bcd2dec@val:	; 1 bytes @ 0x1
	global	I2C_Read@timeout
I2C_Read@timeout:	; 4 bytes @ 0x1
??_I2C_Start:	; 1 bytes @ 0x1
??_I2C_Stop:	; 1 bytes @ 0x1
??_I2C_RepeatedStart:	; 1 bytes @ 0x1
??_I2C_Read:	; 1 bytes @ 0x1
	ds   1
?_LCD_Send:	; 1 bytes @ 0x2
	global	LCD_Send@rs
LCD_Send@rs:	; 1 bytes @ 0x2
	global	___awdiv@divisor
___awdiv@divisor:	; 2 bytes @ 0x2
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x2
??_SevenSeg_SetValue:	; 1 bytes @ 0x2
??_RTC_GetTime:	; 1 bytes @ 0x2
??_LM35_ReadRaw:	; 1 bytes @ 0x2
??_Heating_IsDaytime:	; 1 bytes @ 0x2
	ds   1
	global	LCD_Send@value
LCD_Send@value:	; 1 bytes @ 0x3
??_LCD_Send:	; 1 bytes @ 0x3
	ds   1
	global	LCD_Cmd@cmd
LCD_Cmd@cmd:	; 1 bytes @ 0x4
	global	_Heating_IsDaytime$719
_Heating_IsDaytime$719:	; 1 bytes @ 0x4
	global	___awdiv@counter
___awdiv@counter:	; 1 bytes @ 0x4
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x4
	global	___lmul@multiplicand
___lmul@multiplicand:	; 4 bytes @ 0x4
??___awdiv:	; 1 bytes @ 0x4
??___lwdiv:	; 1 bytes @ 0x4
??_LCD_Cmd:	; 1 bytes @ 0x4
	ds   1
?_LCD_Goto:	; 1 bytes @ 0x5
	global	LCD_Goto@col
LCD_Goto@col:	; 1 bytes @ 0x5
	global	_Heating_IsDaytime$720
_Heating_IsDaytime$720:	; 1 bytes @ 0x5
	global	I2C_Read@ack
I2C_Read@ack:	; 1 bytes @ 0x5
	global	___awdiv@sign
___awdiv@sign:	; 1 bytes @ 0x5
??_LCD_Init:	; 1 bytes @ 0x5
??_LCD_Clear:	; 1 bytes @ 0x5
	ds   1
	global	LCD_Goto@row
LCD_Goto@row:	; 1 bytes @ 0x6
	global	Heating_IsDaytime@now
Heating_IsDaytime@now:	; 1 bytes @ 0x6
	global	I2C_Read@data
I2C_Read@data:	; 1 bytes @ 0x6
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x6
	global	___awdiv@quotient
___awdiv@quotient:	; 2 bytes @ 0x6
??_Menu_Init:	; 1 bytes @ 0x6
??_LCD_Goto:	; 1 bytes @ 0x6
	ds   1
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x7
	global	LCD_Goto@base
LCD_Goto@base:	; 1 bytes @ 0x7
	global	Heating_IsDaytime@dayStart
Heating_IsDaytime@dayStart:	; 2 bytes @ 0x7
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x7
	ds   1
	global	?___awmod
?___awmod:	; 2 bytes @ 0x8
	global	___awmod@dividend
___awmod@dividend:	; 2 bytes @ 0x8
	global	___lmul@product
___lmul@product:	; 4 bytes @ 0x8
??___lmul:	; 1 bytes @ 0x8
	ds   1
	global	Heating_IsDaytime@nightStart
Heating_IsDaytime@nightStart:	; 2 bytes @ 0x9
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x9
	ds   1
	global	___awmod@divisor
___awmod@divisor:	; 2 bytes @ 0xA
	ds   1
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0xB
	global	Heating_IsDaytime@curMin
Heating_IsDaytime@curMin:	; 2 bytes @ 0xB
??___lwmod:	; 1 bytes @ 0xB
	ds   1
	global	?_LM35_ReadCelsius10
?_LM35_ReadCelsius10:	; 2 bytes @ 0xC
	global	___awmod@counter
___awmod@counter:	; 1 bytes @ 0xC
??_SevenSeg_Task:	; 1 bytes @ 0xC
??___awmod:	; 1 bytes @ 0xC
	ds   1
?_Heating_Update:	; 1 bytes @ 0xD
	global	___awmod@sign
___awmod@sign:	; 1 bytes @ 0xD
	global	Heating_Update@currentTemp10
Heating_Update@currentTemp10:	; 2 bytes @ 0xD
	ds   1
	global	LCD_Char@c
LCD_Char@c:	; 1 bytes @ 0xE
	global	LM35_ReadCelsius10@raw
LM35_ReadCelsius10@raw:	; 2 bytes @ 0xE
	global	SevenSeg_Task@digits
SevenSeg_Task@digits:	; 4 bytes @ 0xE
??_LM35_ReadCelsius10:	; 1 bytes @ 0xE
??_LCD_Char:	; 1 bytes @ 0xE
??_dec2bcd:	; 1 bytes @ 0xE
	ds   1
?_LCD_Print:	; 1 bytes @ 0xF
	global	LCD_Print@text
LCD_Print@text:	; 1 bytes @ 0xF
	global	Heating_Update@targetTemp10
Heating_Update@targetTemp10:	; 2 bytes @ 0xF
??_Heating_Update:	; 1 bytes @ 0xF
	ds   1
?_LCD_PrintTemperature:	; 1 bytes @ 0x10
	global	dec2bcd@val
dec2bcd@val:	; 1 bytes @ 0x10
	global	LCD_PrintTemperature@temp10
LCD_PrintTemperature@temp10:	; 2 bytes @ 0x10
??_LCD_Print:	; 1 bytes @ 0x10
	ds   1
	global	I2C_Write@data
I2C_Write@data:	; 1 bytes @ 0x11
	global	_Heating_Update$743
_Heating_Update$743:	; 2 bytes @ 0x11
??_I2C_Write:	; 1 bytes @ 0x11
	ds   1
?_Menu_Task:	; 1 bytes @ 0x12
?_RTC_SetDate:	; 1 bytes @ 0x12
?_RTC_WriteRegister:	; 1 bytes @ 0x12
	global	SevenSeg_Task@position
SevenSeg_Task@position:	; 1 bytes @ 0x12
	global	RTC_WriteRegister@value
RTC_WriteRegister@value:	; 1 bytes @ 0x12
	global	RTC_ReadRegister@reg
RTC_ReadRegister@reg:	; 1 bytes @ 0x12
	global	RTC_SetDate@month
RTC_SetDate@month:	; 1 bytes @ 0x12
	global	RTC_Task@raw_min
RTC_Task@raw_min:	; 1 bytes @ 0x12
	global	Menu_Task@temperature10
Menu_Task@temperature10:	; 2 bytes @ 0x12
??_RTC_Task:	; 1 bytes @ 0x12
??_LCD_PrintTemperature:	; 1 bytes @ 0x12
??_RTC_ReadRegister:	; 1 bytes @ 0x12
	ds   1
	global	Heating_Update@targetC
Heating_Update@targetC:	; 1 bytes @ 0x13
	global	RTC_WriteRegister@reg
RTC_WriteRegister@reg:	; 1 bytes @ 0x13
	global	RTC_ReadRegister@value
RTC_ReadRegister@value:	; 1 bytes @ 0x13
	global	RTC_SetDate@year
RTC_SetDate@year:	; 1 bytes @ 0x13
	global	RTC_Task@raw_hr
RTC_Task@raw_hr:	; 1 bytes @ 0x13
??_RTC_WriteRegister:	; 1 bytes @ 0x13
	ds   1
?_RTC_SetTime:	; 1 bytes @ 0x14
	global	RTC_SetTime@minute
RTC_SetTime@minute:	; 1 bytes @ 0x14
	global	RTC_SetDate@day
RTC_SetDate@day:	; 1 bytes @ 0x14
	global	RTC_Task@raw_wk
RTC_Task@raw_wk:	; 1 bytes @ 0x14
??_Menu_Task:	; 1 bytes @ 0x14
??_RTC_SetDate:	; 1 bytes @ 0x14
	ds   1
	global	Menu_Task@raw
Menu_Task@raw:	; 1 bytes @ 0x15
	global	RTC_SetTime@second
RTC_SetTime@second:	; 1 bytes @ 0x15
	global	RTC_Task@raw_day
RTC_Task@raw_day:	; 1 bytes @ 0x15
	ds   1
	global	Menu_Task@t
Menu_Task@t:	; 1 bytes @ 0x16
	global	RTC_SetTime@hour
RTC_SetTime@hour:	; 1 bytes @ 0x16
	global	RTC_Task@raw_mon
RTC_Task@raw_mon:	; 1 bytes @ 0x16
??_RTC_SetTime:	; 1 bytes @ 0x16
	ds   1
	global	Menu_Task@t_585
Menu_Task@t_585:	; 1 bytes @ 0x17
	global	RTC_Task@raw_yr
RTC_Task@raw_yr:	; 1 bytes @ 0x17
??_RTC_Init:	; 1 bytes @ 0x17
	ds   1
	global	RTC_Init@ctrl1
RTC_Init@ctrl1:	; 1 bytes @ 0x18
	global	RTC_Task@raw_sec
RTC_Task@raw_sec:	; 1 bytes @ 0x18
	ds   1
	global	RTC_Init@ctrl2
RTC_Init@ctrl2:	; 1 bytes @ 0x19
	ds   1
	global	RTC_Init@raw_hr
RTC_Init@raw_hr:	; 1 bytes @ 0x1A
	ds   1
	global	main@scans
main@scans:	; 1 bytes @ 0x1B
??_main:	; 1 bytes @ 0x1B
	ds   1
	global	main@temperature10
main@temperature10:	; 2 bytes @ 0x1C
	ds   2
;!
;!Data Sizes:
;!    Strings     116
;!    Constant    14
;!    Data        10
;!    BSS         16
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMRAM           94     30      56
;!    BANK0           160      0       0
;!    BANK1           256      0       0
;!    BANK2           256      0       0
;!    BANK3           256      0       0
;!    BANK4           256      0       0
;!    BANK5           256      0       0

;!
;!Pointer List with Targets:
;!
;!    Heating_IsDaytime@now	PTR struct . size(1) Largest target is 7
;!		 -> rtc(COMRAM[7]), 
;!
;!    LCD_Print@text	PTR const unsigned char  size(1) Largest target is 13
;!		 -> STR_1(CODE[7]), STR_10(CODE[12]), STR_11(CODE[2]), STR_12(CODE[8]), 
;!		 -> STR_13(CODE[4]), STR_14(CODE[4]), STR_15(CODE[2]), STR_16(CODE[13]), 
;!		 -> STR_17(CODE[2]), STR_18(CODE[13]), STR_19(CODE[2]), STR_2(CODE[2]), 
;!		 -> STR_20(CODE[12]), STR_21(CODE[2]), STR_3(CODE[13]), STR_4(CODE[9]), 
;!		 -> STR_5(CODE[2]), STR_6(CODE[11]), STR_7(CODE[2]), STR_8(CODE[10]), 
;!		 -> STR_9(CODE[2]), 
;!
;!    Menu_Task@t	PTR struct . size(1) Largest target is 7
;!		 -> rtc(COMRAM[7]), 
;!
;!    Menu_Task@t_585	PTR struct . size(1) Largest target is 7
;!		 -> rtc(COMRAM[7]), 
;!
;!    sp__RTC_GetTime	PTR struct . size(1) Largest target is 7
;!		 -> rtc(COMRAM[7]), 
;!


;!
;!Critical Paths under _main in COMRAM
;!
;!    _main->_RTC_Init
;!    _SevenSeg_Task->___lwmod
;!    _RTC_Task->_I2C_Write
;!    _RTC_Init->_RTC_SetTime
;!    _RTC_SetTime->_RTC_WriteRegister
;!    _RTC_WriteRegister->_I2C_Write
;!    _RTC_SetDate->_I2C_Write
;!    _dec2bcd->___awmod
;!    _RTC_ReadRegister->_I2C_Write
;!    _I2C_Write->_dec2bcd
;!    _I2C_Stop->_I2C_Wait
;!    _I2C_Start->_I2C_Wait
;!    _I2C_RepeatedStart->_I2C_Wait
;!    _I2C_Read->_I2C_Wait
;!    _Menu_Task->_LCD_PrintTemperature
;!    ___awmod->___awdiv
;!    _LCD_PrintTemperature->_LCD_Print
;!    ___lwmod->___lwdiv
;!    _LCD_Print->_LCD_Char
;!    _LCD_Char->___awmod
;!    _LCD_Goto->_LCD_Cmd
;!    _Menu_Init->_LCD_Clear
;!    _LCD_Clear->_LCD_Cmd
;!    _LM35_ReadCelsius10->___lmul
;!    _LCD_Init->_LCD_Cmd
;!    _LCD_Cmd->_LCD_Send
;!    _LCD_Send->_LCD_Nibble
;!    _Heating_Update->_Heating_IsDaytime
;!    _Heating_IsDaytime->_RTC_GetTime
;!
;!Critical Paths under _ISR in COMRAM
;!
;!    None.
;!
;!Critical Paths under _main in BANK0
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK2
;!
;!    None.
;!
;!Critical Paths under _main in BANK3
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK3
;!
;!    None.
;!
;!Critical Paths under _main in BANK4
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK4
;!
;!    None.
;!
;!Critical Paths under _main in BANK5
;!
;!    None.
;!
;!Critical Paths under _ISR in BANK5
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 3     3      0    7251
;!                                             27 COMRAM     3     3      0
;!                       _Buttons_Init
;!                       _Buttons_Task
;!                       _Heating_Init
;!                     _Heating_Update
;!                           _LCD_Init
;!                          _LM35_Init
;!                 _LM35_ReadCelsius10
;!                          _Menu_Init
;!                          _Menu_Task
;!                           _RTC_Init
;!                           _RTC_Task
;!                      _SevenSeg_Init
;!                  _SevenSeg_SetValue
;!                      _SevenSeg_Task
;! ---------------------------------------------------------------------------------
;! (1) _SevenSeg_Task                                        7     7      0     595
;!                                             12 COMRAM     7     7      0
;!                            ___lwdiv
;!                            ___lwmod
;! ---------------------------------------------------------------------------------
;! (1) _SevenSeg_SetValue                                    2     0      2      46
;!                                              0 COMRAM     2     0      2
;! ---------------------------------------------------------------------------------
;! (1) _SevenSeg_Init                                        0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _RTC_Task                                             7     7      0     210
;!                                             18 COMRAM     7     7      0
;!                           _I2C_Read
;!                  _I2C_RepeatedStart
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;!                            _bcd2dec
;! ---------------------------------------------------------------------------------
;! (1) _RTC_Init                                             4     4      0    2981
;!                                             23 COMRAM     4     4      0
;!                     _I2C_GetLastAck
;!                           _I2C_Init
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;!                   _RTC_ReadRegister
;!                        _RTC_SetDate
;!                        _RTC_SetTime
;!                  _RTC_WriteRegister
;!                            _bcd2dec
;!                            _dec2bcd
;! ---------------------------------------------------------------------------------
;! (2) _bcd2dec                                              2     2      0      30
;!                                              0 COMRAM     2     2      0
;! ---------------------------------------------------------------------------------
;! (2) _RTC_SetTime                                          3     1      2    1012
;!                                             20 COMRAM     3     1      2
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;!                  _RTC_WriteRegister
;!                            _dec2bcd
;! ---------------------------------------------------------------------------------
;! (3) _RTC_WriteRegister                                    2     1      1      70
;!                                             18 COMRAM     2     1      1
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;!                            _dec2bcd (ARG)
;! ---------------------------------------------------------------------------------
;! (2) _RTC_SetDate                                          3     1      2     993
;!                                             18 COMRAM     3     1      2
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;!                            _dec2bcd
;! ---------------------------------------------------------------------------------
;! (3) _dec2bcd                                              3     3      0     702
;!                                             14 COMRAM     3     3      0
;!                            ___awdiv
;!                            ___awmod
;! ---------------------------------------------------------------------------------
;! (2) _RTC_ReadRegister                                     2     2      0      90
;!                                             18 COMRAM     2     2      0
;!                           _I2C_Read
;!                  _I2C_RepeatedStart
;!                          _I2C_Start
;!                           _I2C_Stop
;!                          _I2C_Write
;! ---------------------------------------------------------------------------------
;! (4) _I2C_Write                                            1     1      0      15
;!                                             17 COMRAM     1     1      0
;!                           _I2C_Wait
;!                            _dec2bcd (ARG)
;! ---------------------------------------------------------------------------------
;! (4) _I2C_Stop                                             0     0      0       0
;!                           _I2C_Wait
;! ---------------------------------------------------------------------------------
;! (4) _I2C_Start                                            0     0      0       0
;!                           _I2C_Wait
;! ---------------------------------------------------------------------------------
;! (3) _I2C_RepeatedStart                                    0     0      0       0
;!                           _I2C_Wait
;! ---------------------------------------------------------------------------------
;! (3) _I2C_Read                                             6     6      0      45
;!                                              1 COMRAM     6     6      0
;!                           _I2C_Wait
;! ---------------------------------------------------------------------------------
;! (5) _I2C_Wait                                             1     1      0       0
;!                                              0 COMRAM     1     1      0
;! ---------------------------------------------------------------------------------
;! (2) _I2C_Init                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _I2C_GetLastAck                                       0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _Menu_Task                                            6     4      2    2431
;!                                             18 COMRAM     6     4      2
;!               _Button_AdjustPressed
;!                 _Button_ModePressed
;!                       _Heating_IsOn
;!                           _LCD_Char
;!                          _LCD_Clear
;!                           _LCD_Goto
;!                          _LCD_Print
;!               _LCD_PrintTemperature
;!                  _RTC_GetRawSeconds
;!                        _RTC_GetTime
;!                            ___awdiv
;!                            ___awmod
;! ---------------------------------------------------------------------------------
;! (4) ___awmod                                              6     2      4     320
;!                                              8 COMRAM     6     2      4
;!                            ___awdiv (ARG)
;! ---------------------------------------------------------------------------------
;! (4) ___awdiv                                              8     4      4     324
;!                                              0 COMRAM     8     4      4
;! ---------------------------------------------------------------------------------
;! (2) _RTC_GetRawSeconds                                    0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _LCD_PrintTemperature                                 2     0      2     756
;!                                             16 COMRAM     2     0      2
;!                           _LCD_Char
;!                          _LCD_Print
;!                            ___lwdiv
;!                            ___lwmod
;! ---------------------------------------------------------------------------------
;! (3) ___lwmod                                              5     1      4     171
;!                                              7 COMRAM     5     1      4
;!                            ___lwdiv (ARG)
;! ---------------------------------------------------------------------------------
;! (3) ___lwdiv                                              7     3      4     172
;!                                              0 COMRAM     7     3      4
;! ---------------------------------------------------------------------------------
;! (3) _LCD_Print                                            1     0      1     206
;!                                             15 COMRAM     1     0      1
;!                           _LCD_Char
;! ---------------------------------------------------------------------------------
;! (4) _LCD_Char                                             1     1      0     140
;!                                             14 COMRAM     1     1      0
;!                           _LCD_Send
;!                            ___awdiv (ARG)
;!                            ___awmod (ARG)
;!                            ___lwdiv (ARG)
;!                            ___lwmod (ARG)
;! ---------------------------------------------------------------------------------
;! (2) _LCD_Goto                                             3     2      1     233
;!                                              5 COMRAM     3     2      1
;!                            _LCD_Cmd
;! ---------------------------------------------------------------------------------
;! (2) _Heating_IsOn                                         0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _Button_ModePressed                                   0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _Button_AdjustPressed                                 0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _Menu_Init                                            0     0      0     140
;!                          _LCD_Clear
;! ---------------------------------------------------------------------------------
;! (2) _LCD_Clear                                            1     1      0     140
;!                                              5 COMRAM     1     1      0
;!                            _LCD_Cmd
;! ---------------------------------------------------------------------------------
;! (1) _LM35_ReadCelsius10                                   4     2      2     117
;!                                             12 COMRAM     4     2      2
;!                       _LM35_ReadRaw
;!                             ___lmul
;! ---------------------------------------------------------------------------------
;! (2) ___lmul                                              12     4      8      94
;!                                              0 COMRAM    12     4      8
;! ---------------------------------------------------------------------------------
;! (2) _LM35_ReadRaw                                         4     2      2       0
;!                                              0 COMRAM     4     2      2
;! ---------------------------------------------------------------------------------
;! (1) _LM35_Init                                            0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _LCD_Init                                             1     1      0     169
;!                                              5 COMRAM     1     1      0
;!                            _LCD_Cmd
;!                         _LCD_Nibble
;! ---------------------------------------------------------------------------------
;! (3) _LCD_Cmd                                              1     1      0     140
;!                                              4 COMRAM     1     1      0
;!                           _LCD_Send
;! ---------------------------------------------------------------------------------
;! (5) _LCD_Send                                             2     1      1     111
;!                                              2 COMRAM     2     1      1
;!                         _LCD_Nibble
;! ---------------------------------------------------------------------------------
;! (6) _LCD_Nibble                                           2     2      0      29
;!                                              0 COMRAM     2     2      0
;!                         _LCD_Strobe
;! ---------------------------------------------------------------------------------
;! (7) _LCD_Strobe                                           0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _Heating_Update                                       7     5      2     409
;!                                             13 COMRAM     7     5      2
;!                  _Heating_IsDaytime
;! ---------------------------------------------------------------------------------
;! (2) _Heating_IsDaytime                                   11    11      0     316
;!                                              2 COMRAM    11    11      0
;!                        _RTC_GetTime
;! ---------------------------------------------------------------------------------
;! (3) _RTC_GetTime                                          2     0      2       0
;!                                              0 COMRAM     2     0      2
;! ---------------------------------------------------------------------------------
;! (1) _Heating_Init                                         0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _Buttons_Task                                         2     2      0      60
;!                                              0 COMRAM     2     2      0
;! ---------------------------------------------------------------------------------
;! (1) _Buttons_Init                                         0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 7
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (8) _ISR                                                  0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 8
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _Buttons_Init
;!   _Buttons_Task
;!   _Heating_Init
;!   _Heating_Update
;!     _Heating_IsDaytime
;!       _RTC_GetTime
;!   _LCD_Init
;!     _LCD_Cmd
;!       _LCD_Send
;!         _LCD_Nibble
;!           _LCD_Strobe
;!     _LCD_Nibble
;!   _LM35_Init
;!   _LM35_ReadCelsius10
;!     _LM35_ReadRaw
;!     ___lmul
;!   _Menu_Init
;!     _LCD_Clear
;!       _LCD_Cmd
;!   _Menu_Task
;!     _Button_AdjustPressed
;!     _Button_ModePressed
;!     _Heating_IsOn
;!     _LCD_Char
;!       _LCD_Send
;!       ___awdiv (ARG)
;!       ___awmod (ARG)
;!         ___awdiv (ARG)
;!       ___lwdiv (ARG)
;!       ___lwmod (ARG)
;!         ___lwdiv (ARG)
;!     _LCD_Clear
;!     _LCD_Goto
;!       _LCD_Cmd
;!     _LCD_Print
;!       _LCD_Char
;!     _LCD_PrintTemperature
;!       _LCD_Char
;!       _LCD_Print
;!       ___lwdiv
;!       ___lwmod
;!     _RTC_GetRawSeconds
;!     _RTC_GetTime
;!     ___awdiv
;!     ___awmod
;!   _RTC_Init
;!     _I2C_GetLastAck
;!     _I2C_Init
;!     _I2C_Start
;!       _I2C_Wait
;!     _I2C_Stop
;!       _I2C_Wait
;!     _I2C_Write
;!       _I2C_Wait
;!       _dec2bcd (ARG)
;!         ___awdiv
;!         ___awmod
;!     _RTC_ReadRegister
;!       _I2C_Read
;!         _I2C_Wait
;!       _I2C_RepeatedStart
;!         _I2C_Wait
;!       _I2C_Start
;!       _I2C_Stop
;!       _I2C_Write
;!     _RTC_SetDate
;!       _I2C_Start
;!       _I2C_Stop
;!       _I2C_Write
;!       _dec2bcd
;!     _RTC_SetTime
;!       _I2C_Start
;!       _I2C_Stop
;!       _I2C_Write
;!       _RTC_WriteRegister
;!         _I2C_Start
;!         _I2C_Stop
;!         _I2C_Write
;!         _dec2bcd (ARG)
;!       _dec2bcd
;!     _RTC_WriteRegister
;!     _bcd2dec
;!     _dec2bcd
;!   _RTC_Task
;!     _I2C_Read
;!     _I2C_RepeatedStart
;!     _I2C_Start
;!     _I2C_Stop
;!     _I2C_Write
;!     _bcd2dec
;!   _SevenSeg_Init
;!   _SevenSeg_SetValue
;!   _SevenSeg_Task
;!     ___lwdiv
;!     ___lwmod
;!
;! _ISR (ROOT)
;!

;!Address spaces:

;!Name               Size   Autos  Total    Usage
;!BIGRAM            1535      0       0      0.0%
;!BITBANK5           256      0       0      0.0%
;!BANK5              256      0       0      0.0%
;!BITBANK4           256      0       0      0.0%
;!BANK4              256      0       0      0.0%
;!BITBANK3           256      0       0      0.0%
;!BANK3              256      0       0      0.0%
;!BITBANK2           256      0       0      0.0%
;!BANK2              256      0       0      0.0%
;!BITBANK1           256      0       0      0.0%
;!BANK1              256      0       0      0.0%
;!BITBANK0           160      0       0      0.0%
;!BANK0              160      0       0      0.0%
;!BITCOMRAM           94      0       0      0.0%
;!COMRAM              94     30      56     59.6%
;!BITBIGSFRlll        67      0       0      0.0%
;!BITBIGSFRh          61      0       0      0.0%
;!BITBIGSFRlh         45      0       0      0.0%
;!BITBIGSFRllh        19      0       0      0.0%
;!STACK                0      0       0      0.0%
;!DATA                 0      0      56      0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 34 in file "newmain.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  temperature1    2   28[COMRAM] unsigned int 
;;  scans           1   27[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels required when called: 6
;; This function calls:
;;		_Buttons_Init
;;		_Buttons_Task
;;		_Heating_Init
;;		_Heating_Update
;;		_LCD_Init
;;		_LM35_Init
;;		_LM35_ReadCelsius10
;;		_Menu_Init
;;		_Menu_Task
;;		_RTC_Init
;;		_RTC_Task
;;		_SevenSeg_Init
;;		_SevenSeg_SetValue
;;		_SevenSeg_Task
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	text0,class=CODE,space=0,reloc=2,group=0
	file	"newmain.c"
	line	34
global __ptext0
__ptext0:
psect	text0
	file	"newmain.c"
	line	34
	
_main:
;incstack = 0
	callstack 25
	line	37
	
l2720:
;newmain.c: 36:     unsigned int temperature10;;newmain.c: 37:     unsigned char scans = 0;
	clrf	((c:main@scans))^00h,c
	line	39
	
l2722:
;newmain.c: 39:     LM35_Init();
	call	_LM35_Init	;wreg free
	line	40
	
l2724:
;newmain.c: 40:     SevenSeg_Init();
	call	_SevenSeg_Init	;wreg free
	line	41
	
l2726:
;newmain.c: 41:     LCD_Init();
	call	_LCD_Init	;wreg free
	line	42
	
l2728:
;newmain.c: 42:     Buttons_Init();
	call	_Buttons_Init	;wreg free
	line	43
	
l2730:
;newmain.c: 43:     Heating_Init();
	call	_Heating_Init	;wreg free
	line	44
	
l2732:
;newmain.c: 44:     RTC_Init();
	call	_RTC_Init	;wreg free
	line	45
	
l2734:
;newmain.c: 45:     Menu_Init();
	call	_Menu_Init	;wreg free
	line	47
	
l2736:
;newmain.c: 47:     temperature10 = 0;
	clrf	((c:main@temperature10+1))^00h,c
	movlw	low(0)
	movwf	((c:main@temperature10))^00h,c
	line	51
	
l2738:
;newmain.c: 50:     {;newmain.c: 51:         Buttons_Task();
	call	_Buttons_Task	;wreg free
	line	52
	
l2740:
;newmain.c: 52:         RTC_Task();
	call	_RTC_Task	;wreg free
	line	53
	
l2742:
;newmain.c: 53:         SevenSeg_Task();
	call	_SevenSeg_Task	;wreg free
	line	55
	
l2744:
;newmain.c: 55:         scans++;
	incf	((c:main@scans))^00h,c
	line	56
	
l2746:
;newmain.c: 56:         if (scans >= 25)
		movlw	019h-1
	cpfsgt	((c:main@scans))^00h,c
	goto	u1581
	goto	u1580

u1581:
	goto	l2754
u1580:
	line	58
	
l2748:
;newmain.c: 57:         {;newmain.c: 58:             scans = 0;
	clrf	((c:main@scans))^00h,c
	line	59
	
l2750:
;newmain.c: 59:             temperature10 = LM35_ReadCelsius10();
	call	_LM35_ReadCelsius10	;wreg free
	movff	0+?_LM35_ReadCelsius10,(c:main@temperature10)
	movff	1+?_LM35_ReadCelsius10,(c:main@temperature10+1)
	line	60
;newmain.c: 60:             SevenSeg_SetValue(temperature10);
	movff	(c:main@temperature10),(c:SevenSeg_SetValue@value)
	movff	(c:main@temperature10+1),(c:SevenSeg_SetValue@value+1)
	call	_SevenSeg_SetValue	;wreg free
	line	61
	
l2752:
;newmain.c: 61:             Heating_Update(temperature10);
	movff	(c:main@temperature10),(c:Heating_Update@currentTemp10)
	movff	(c:main@temperature10+1),(c:Heating_Update@currentTemp10+1)
	call	_Heating_Update	;wreg free
	line	64
	
l2754:
;newmain.c: 64:         Menu_Task(temperature10);
	movff	(c:main@temperature10),(c:Menu_Task@temperature10)
	movff	(c:main@temperature10+1),(c:Menu_Task@temperature10+1)
	call	_Menu_Task	;wreg free
	goto	l2738
	global	start
	goto	start
	callstack 0
	line	66
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_SevenSeg_Task

;; *************** function _SevenSeg_Task *****************
;; Defined at:
;;		line 60 in file "sevenseg.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  digits          4   14[COMRAM] unsigned char [4]
;;  position        1   18[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		___lwdiv
;;		___lwmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,class=CODE,space=0,reloc=2,group=0
	file	"sevenseg.c"
	line	60
global __ptext1
__ptext1:
psect	text1
	file	"sevenseg.c"
	line	60
	
_SevenSeg_Task:
;incstack = 0
	callstack 28
	line	65
	
l2470:
;sevenseg.c: 62:     unsigned char digits[4];;sevenseg.c: 63:     unsigned char position;;sevenseg.c: 65:     digits[0] = (displayValue / 1000) % 10;
	movlw	high(03E8h)
	movwf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(03E8h)
	movwf	((c:___lwdiv@divisor))^00h,c
	movff	(c:_displayValue),(c:___lwdiv@dividend)
	movff	(c:_displayValue+1),(c:___lwdiv@dividend+1)
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:___lwmod@dividend)
	movff	1+?___lwdiv,(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	movwf	((c:SevenSeg_Task@digits))^00h,c
	line	66
;sevenseg.c: 66:     digits[1] = (displayValue / 100) % 10;
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(064h)
	movwf	((c:___lwdiv@divisor))^00h,c
	movff	(c:_displayValue),(c:___lwdiv@dividend)
	movff	(c:_displayValue+1),(c:___lwdiv@dividend+1)
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:___lwmod@dividend)
	movff	1+?___lwdiv,(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	movwf	(0+((c:SevenSeg_Task@digits)+01h))^00h,c
	line	67
;sevenseg.c: 67:     digits[2] = (displayValue / 10) % 10;
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwdiv@divisor))^00h,c
	movff	(c:_displayValue),(c:___lwdiv@dividend)
	movff	(c:_displayValue+1),(c:___lwdiv@dividend+1)
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:___lwmod@dividend)
	movff	1+?___lwdiv,(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	movwf	(0+((c:SevenSeg_Task@digits)+02h))^00h,c
	line	68
;sevenseg.c: 68:     digits[3] = displayValue % 10;
	movff	(c:_displayValue),(c:___lwmod@dividend)
	movff	(c:_displayValue+1),(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	movwf	(0+((c:SevenSeg_Task@digits)+03h))^00h,c
	line	70
	
l2472:
;sevenseg.c: 70:     for (position = 0; position < 4; position++)
	clrf	((c:SevenSeg_Task@position))^00h,c
	line	72
	
l2478:
;sevenseg.c: 71:     {;sevenseg.c: 72:         LATA &= 0xF0;
	movlw	(0F0h)&0ffh
	andwf	((c:3977))^0f00h,c	;volatile
	line	73
	
l2480:
;sevenseg.c: 73:         LATD = seg_code[digits[position]];
	movf	((c:SevenSeg_Task@position))^00h,c,w
	addlw	low(SevenSeg_Task@digits)
	movwf	fsr2l
	clrf	fsr2h
	movf	indf2,w
	movwf	(??_SevenSeg_Task+0)^00h,c
	movf	((??_SevenSeg_Task+0))^00h,c,w
	addlw	low(_seg_code)
	movwf	(??_SevenSeg_Task+1)^00h,c
	movff	(??_SevenSeg_Task+1),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movff	tablat,(c:3980)	;volatile
	line	75
	
l2482:
;sevenseg.c: 75:         if (position == 2)
		movlw	2
	xorwf	((c:SevenSeg_Task@position))^00h,c,w
	btfss	status,2
	goto	u1381
	goto	u1380

u1381:
	goto	l2486
u1380:
	line	77
	
l2484:
;sevenseg.c: 76:         {;sevenseg.c: 77:             LATD |= 0x80;
	bsf	(0+(7/8)+(c:3980))^0f00h,c,(7)&7	;volatile
	line	80
	
l2486:
;sevenseg.c: 80:         if (position == 0 && digits[0] == 0)
	movf	((c:SevenSeg_Task@position))^00h,c,w
	btfss	status,2
	goto	u1391
	goto	u1390
u1391:
	goto	l2492
u1390:
	
l2488:
	movf	((c:SevenSeg_Task@digits))^00h,c,w
	btfss	status,2
	goto	u1401
	goto	u1400
u1401:
	goto	l2492
u1400:
	line	82
	
l2490:
;sevenseg.c: 81:         {;sevenseg.c: 82:             LATD = 0x00;
	clrf	((c:3980))^0f00h,c	;volatile
	line	85
	
l2492:
;sevenseg.c: 85:         LATA = digit_select[position];
	movf	((c:SevenSeg_Task@position))^00h,c,w
	addlw	low(_digit_select)
	movwf	(??_SevenSeg_Task+0)^00h,c
	movff	(??_SevenSeg_Task+0),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movff	tablat,(c:3977)	;volatile
	line	86
	
l2494:
;sevenseg.c: 86:         _delay((unsigned long)((2)*(8000000UL/4000.0)));
	asmopt push
asmopt off
movlw	6
movwf	(??_SevenSeg_Task+0)^00h,c
	movlw	48
u1597:
decfsz	wreg,f
	bra	u1597
	decfsz	(??_SevenSeg_Task+0)^00h,c,f
	bra	u1597
	nop2
asmopt pop

	line	70
	
l2496:
;sevenseg.c: 87:     };sevenseg.c: 70:     for (position = 0; position < 4; position++)
	incf	((c:SevenSeg_Task@position))^00h,c
	
l2498:
		movlw	04h-1
	cpfsgt	((c:SevenSeg_Task@position))^00h,c
	goto	u1411
	goto	u1410

u1411:
	goto	l2478
u1410:
	line	89
	
l2500:
;sevenseg.c: 87:     };sevenseg.c: 89:     LATA &= 0xF0;
	movlw	(0F0h)&0ffh
	andwf	((c:3977))^0f00h,c	;volatile
	line	90
	
l101:
	return	;funcret
	callstack 0
GLOBAL	__end_of_SevenSeg_Task
	__end_of_SevenSeg_Task:
	signat	_SevenSeg_Task,89
	global	_SevenSeg_SetValue

;; *************** function _SevenSeg_SetValue *****************
;; Defined at:
;;		line 50 in file "sevenseg.c"
;; Parameters:    Size  Location     Type
;;  value           2    0[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,class=CODE,space=0,reloc=2,group=0
	line	50
global __ptext2
__ptext2:
psect	text2
	file	"sevenseg.c"
	line	50
	
_SevenSeg_SetValue:
;incstack = 0
	callstack 29
	line	52
	
l2508:
;sevenseg.c: 50: void SevenSeg_SetValue(unsigned int value);sevenseg.c: 51: {;sevenseg.c: 52:     if (value > 9999)
		movlw	16
	subwf	 ((c:SevenSeg_SetValue@value))^00h,c,w
	movlw	39
	subwfb	((c:SevenSeg_SetValue@value+1))^00h,c,w
	btfss	status,0
	goto	u1431
	goto	u1430

u1431:
	goto	l2512
u1430:
	line	54
	
l2510:
;sevenseg.c: 53:     {;sevenseg.c: 54:         value = 9999;
	movlw	high(0270Fh)
	movwf	((c:SevenSeg_SetValue@value+1))^00h,c
	movlw	low(0270Fh)
	movwf	((c:SevenSeg_SetValue@value))^00h,c
	line	57
	
l2512:
;sevenseg.c: 57:     displayValue = value;
	movff	(c:SevenSeg_SetValue@value),(c:_displayValue)
	movff	(c:SevenSeg_SetValue@value+1),(c:_displayValue+1)
	line	58
	
l94:
	return	;funcret
	callstack 0
GLOBAL	__end_of_SevenSeg_SetValue
	__end_of_SevenSeg_SetValue:
	signat	_SevenSeg_SetValue,4217
	global	_SevenSeg_Init

;; *************** function _SevenSeg_Init *****************
;; Defined at:
;;		line 38 in file "sevenseg.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text3,class=CODE,space=0,reloc=2,group=0
	line	38
global __ptext3
__ptext3:
psect	text3
	file	"sevenseg.c"
	line	38
	
_SevenSeg_Init:
;incstack = 0
	callstack 29
	line	40
	
l1644:
;sevenseg.c: 40:     ANSELA = 0x00;
	movlb	15	; () banked
	clrf	((3896))&0ffh	;volatile
	line	41
;sevenseg.c: 41:     ANSELD = 0x00;
	clrf	((3899))&0ffh	;volatile
	line	43
	
l1646:; BSR set to: 15

;sevenseg.c: 43:     TRISA &= 0xF0;
	movlw	(0F0h)&0ffh
	andwf	((c:3986))^0f00h,c	;volatile
	line	44
	
l1648:; BSR set to: 15

;sevenseg.c: 44:     TRISD = 0x00;
	clrf	((c:3989))^0f00h,c	;volatile
	line	46
;sevenseg.c: 46:     LATA &= 0xF0;
	movlw	(0F0h)&0ffh
	andwf	((c:3977))^0f00h,c	;volatile
	line	47
	
l1650:; BSR set to: 15

;sevenseg.c: 47:     LATD = 0x00;
	clrf	((c:3980))^0f00h,c	;volatile
	line	48
	
l90:; BSR set to: 15

	return	;funcret
	callstack 0
GLOBAL	__end_of_SevenSeg_Init
	__end_of_SevenSeg_Init:
	signat	_SevenSeg_Init,89
	global	_RTC_Task

;; *************** function _RTC_Task *****************
;; Defined at:
;;		line 166 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  raw_sec         1   24[COMRAM] unsigned char 
;;  raw_yr          1   23[COMRAM] unsigned char 
;;  raw_mon         1   22[COMRAM] unsigned char 
;;  raw_day         1   21[COMRAM] unsigned char 
;;  raw_wk          1   20[COMRAM] unsigned char 
;;  raw_hr          1   19[COMRAM] unsigned char 
;;  raw_min         1   18[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         7       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_I2C_Read
;;		_I2C_RepeatedStart
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;;		_bcd2dec
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text4,class=CODE,space=0,reloc=2,group=0
	file	"rtc.c"
	line	166
global __ptext4
__ptext4:
psect	text4
	file	"rtc.c"
	line	166
	
_RTC_Task:; BSR set to: 15

;incstack = 0
	callstack 28
	line	172
	
l1730:
;rtc.c: 168:     static unsigned char divider = 0;;rtc.c: 169:     unsigned char raw_sec, raw_min, raw_hr;;rtc.c: 170:     unsigned char raw_wk, raw_day, raw_mon, raw_yr;;rtc.c: 172:     if (!rtcReady) return;
	movf	((c:_rtcReady))^00h,c,w
	btfss	status,2
	goto	u631
	goto	u630
u631:
	goto	l1734
u630:
	goto	l340
	line	175
	
l1734:
;rtc.c: 175:     divider++;
	incf	((c:RTC_Task@divider))^00h,c
	line	176
	
l1736:
;rtc.c: 176:     if (divider < 25)
		movlw	019h-0
	cpfslt	((c:RTC_Task@divider))^00h,c
	goto	u641
	goto	u640

u641:
	goto	l341
u640:
	goto	l340
	line	179
;rtc.c: 179:     }
	
l341:
	line	180
;rtc.c: 180:     divider = 0;
	clrf	((c:RTC_Task@divider))^00h,c
	line	183
	
l1740:
;rtc.c: 183:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	184
;rtc.c: 184:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	185
;rtc.c: 185:     I2C_Write((unsigned char)(0x00 << 4));
	movlw	(0)&0ffh
	
	call	_I2C_Write
	line	186
;rtc.c: 186:     I2C_RepeatedStart();
	call	_I2C_RepeatedStart	;wreg free
	line	187
;rtc.c: 187:     I2C_Write(0x65);
	movlw	(065h)&0ffh
	
	call	_I2C_Write
	line	189
;rtc.c: 189:     raw_sec = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_sec))^00h,c
	line	190
;rtc.c: 190:     raw_min = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_min))^00h,c
	line	191
;rtc.c: 191:     raw_hr = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_hr))^00h,c
	line	192
;rtc.c: 192:     raw_wk = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_wk))^00h,c
	line	193
;rtc.c: 193:     raw_day = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_day))^00h,c
	line	194
;rtc.c: 194:     raw_mon = I2C_Read(1);
	movlw	(01h)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_mon))^00h,c
	line	195
;rtc.c: 195:     raw_yr = I2C_Read(0);
	movlw	(0)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_Task@raw_yr))^00h,c
	line	197
;rtc.c: 197:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	199
	
l1742:
;rtc.c: 199:     if (raw_sec == 0xEE)
		movlw	238
	xorwf	((c:RTC_Task@raw_sec))^00h,c,w
	btfss	status,2
	goto	u651
	goto	u650

u651:
	goto	l1746
u650:
	goto	l340
	line	205
	
l1746:
;rtc.c: 205:     rtc.second = bcd2dec(raw_sec & 0x7F);
	movf	((c:RTC_Task@raw_sec))^00h,c,w
	andlw	low(07Fh)
	
	call	_bcd2dec
	movwf	((c:_rtc))^00h,c
	line	206
;rtc.c: 206:     rtc.minute = bcd2dec(raw_min & 0x7F);
	movf	((c:RTC_Task@raw_min))^00h,c,w
	andlw	low(07Fh)
	
	call	_bcd2dec
	movwf	(0+((c:_rtc)+01h))^00h,c
	line	207
;rtc.c: 207:     rtc.hour = bcd2dec(raw_hr & 0x3F);
	movf	((c:RTC_Task@raw_hr))^00h,c,w
	andlw	low(03Fh)
	
	call	_bcd2dec
	movwf	(0+((c:_rtc)+02h))^00h,c
	line	208
	
l1748:
;rtc.c: 208:     rtc.weekday = raw_wk & 0x07;
	movf	((c:RTC_Task@raw_wk))^00h,c,w
	andlw	low(07h)
	movwf	(0+((c:_rtc)+03h))^00h,c
	line	209
	
l1750:
;rtc.c: 209:     rtc.day = bcd2dec(raw_day & 0x3F);
	movf	((c:RTC_Task@raw_day))^00h,c,w
	andlw	low(03Fh)
	
	call	_bcd2dec
	movwf	(0+((c:_rtc)+04h))^00h,c
	line	210
	
l1752:
;rtc.c: 210:     rtc.month = bcd2dec(raw_mon & 0x1F);
	movf	((c:RTC_Task@raw_mon))^00h,c,w
	andlw	low(01Fh)
	
	call	_bcd2dec
	movwf	(0+((c:_rtc)+05h))^00h,c
	line	211
	
l1754:
;rtc.c: 211:     rtc.year = bcd2dec(raw_yr);
	movf	((c:RTC_Task@raw_yr))^00h,c,w
	
	call	_bcd2dec
	movwf	(0+((c:_rtc)+06h))^00h,c
	line	212
	
l340:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_Task
	__end_of_RTC_Task:
	signat	_RTC_Task,89
	global	_RTC_Init

;; *************** function _RTC_Init *****************
;; Defined at:
;;		line 69 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  raw_hr          1   26[COMRAM] unsigned char 
;;  ctrl2           1   25[COMRAM] unsigned char 
;;  ctrl1           1   24[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 4
;; This function calls:
;;		_I2C_GetLastAck
;;		_I2C_Init
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;;		_RTC_ReadRegister
;;		_RTC_SetDate
;;		_RTC_SetTime
;;		_RTC_WriteRegister
;;		_bcd2dec
;;		_dec2bcd
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text5,class=CODE,space=0,reloc=2,group=0
	line	69
global __ptext5
__ptext5:
psect	text5
	file	"rtc.c"
	line	69
	
_RTC_Init:
;incstack = 0
	callstack 26
	line	73
	
l2432:
;rtc.c: 71:     unsigned char ctrl1, ctrl2, raw_hr;;rtc.c: 73:     I2C_Init();
	call	_I2C_Init	;wreg free
	line	75
	
l2434:
;rtc.c: 75:     if (PORTCbits.RC3 == 0 || PORTCbits.RC4 == 0)
	btfss	((c:3970))^0f00h,c,3	;volatile
	goto	u1321
	goto	u1320
u1321:
	goto	l309
u1320:
	
l2436:
	btfsc	((c:3970))^0f00h,c,4	;volatile
	goto	u1331
	goto	u1330
u1331:
	goto	l2438
u1330:
	
l309:
	line	77
;rtc.c: 76:     {;rtc.c: 77:         rtcReady = 0;
	clrf	((c:_rtcReady))^00h,c
	line	78
;rtc.c: 78:         return;
	goto	l310
	line	81
	
l2438:
;rtc.c: 81:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	82
;rtc.c: 82:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	83
	
l2440:
;rtc.c: 83:     if (I2C_GetLastAck() != 0)
	call	_I2C_GetLastAck	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1341
	goto	u1340
u1341:
	goto	l2448
u1340:
	line	85
	
l2442:
;rtc.c: 84:     {;rtc.c: 85:         I2C_Stop();
	call	_I2C_Stop	;wreg free
	goto	l309
	line	89
	
l2448:
;rtc.c: 89:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	91
	
l2450:
;rtc.c: 91:     rtcReady = 1;
	movlw	low(01h)
	movwf	((c:_rtcReady))^00h,c
	line	93
	
l2452:
;rtc.c: 93:     ctrl1 = RTC_ReadRegister(0x0E);
	movlw	(0Eh)&0ffh
	
	call	_RTC_ReadRegister
	movwf	((c:RTC_Init@ctrl1))^00h,c
	line	94
	
l2454:
;rtc.c: 94:     ctrl2 = RTC_ReadRegister(0x0F);
	movlw	(0Fh)&0ffh
	
	call	_RTC_ReadRegister
	movwf	((c:RTC_Init@ctrl2))^00h,c
	line	97
	
l2456:
;rtc.c: 97:     if ((ctrl2 & 0x10) || !(ctrl1 & 0x20))
	
	btfsc	((c:RTC_Init@ctrl2))^00h,c,(4)&7
	goto	u1351
	goto	u1350
u1351:
	goto	l2460
u1350:
	
l2458:
	
	btfsc	((c:RTC_Init@ctrl1))^00h,c,(5)&7
	goto	u1361
	goto	u1360
u1361:
	goto	l2462
u1360:
	line	99
	
l2460:
;rtc.c: 98:     {;rtc.c: 99:         RTC_WriteRegister(0x0E, 0x20);
	movlw	low(020h)
	movwf	((c:RTC_WriteRegister@value))^00h,c
	movlw	(0Eh)&0ffh
	
	call	_RTC_WriteRegister
	line	100
;rtc.c: 100:         RTC_WriteRegister(0x0F, 0x00);
	movlw	low(0)
	movwf	((c:RTC_WriteRegister@value))^00h,c
	movlw	(0Fh)&0ffh
	
	call	_RTC_WriteRegister
	line	101
;rtc.c: 101:         RTC_SetTime(17, 15, 0);
	movlw	low(0Fh)
	movwf	((c:RTC_SetTime@minute))^00h,c
	movlw	low(0)
	movwf	((c:RTC_SetTime@second))^00h,c
	movlw	(011h)&0ffh
	
	call	_RTC_SetTime
	line	102
;rtc.c: 102:         RTC_SetDate(26, 11, 26);
	movlw	low(0Bh)
	movwf	((c:RTC_SetDate@month))^00h,c
	movlw	low(01Ah)
	movwf	((c:RTC_SetDate@year))^00h,c
	movlw	(01Ah)&0ffh
	
	call	_RTC_SetDate
	line	103
;rtc.c: 103:     }
	goto	l310
	line	107
	
l2462:
;rtc.c: 105:     {;rtc.c: 107:         raw_hr = RTC_ReadRegister(0x02);
	movlw	(02h)&0ffh
	
	call	_RTC_ReadRegister
	movwf	((c:RTC_Init@raw_hr))^00h,c
	line	108
	
l2464:
;rtc.c: 108:         if (bcd2dec(raw_hr & 0x3F) > 23)
	movf	((c:RTC_Init@raw_hr))^00h,c,w
	andlw	low(03Fh)
	
	call	_bcd2dec
	movwf	(??_RTC_Init+0)^00h,c
		movlw	018h-1
	cpfsgt	((??_RTC_Init+0))^00h,c
	goto	u1371
	goto	u1370

u1371:
	goto	l310
u1370:
	line	110
	
l2466:
;rtc.c: 109:         {;rtc.c: 110:             RTC_WriteRegister(0x02, dec2bcd(17));
	movlw	(011h)&0ffh
	
	call	_dec2bcd
	movwf	((c:RTC_WriteRegister@value))^00h,c
	movlw	(02h)&0ffh
	
	call	_RTC_WriteRegister
	line	113
	
l310:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_Init
	__end_of_RTC_Init:
	signat	_RTC_Init,89
	global	_bcd2dec

;; *************** function _bcd2dec *****************
;; Defined at:
;;		line 38 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  val             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  val             1    1[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, prodl, prodh
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_RTC_Init
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text6,class=CODE,space=0,reloc=2,group=0
	line	38
global __ptext6
__ptext6:
psect	text6
	file	"rtc.c"
	line	38
	
_bcd2dec:
;incstack = 0
	callstack 28
;bcd2dec@val stored from wreg
	line	40
	movwf	((c:bcd2dec@val))^00h,c
	
l1546:
;rtc.c: 38: static unsigned char bcd2dec(unsigned char val);rtc.c: 39: {;rtc.c: 40:     return (unsigned char)(((val >> 4) * 10) + (val & 0x0F));
	movff	(c:bcd2dec@val),??_bcd2dec+0
	movlw	0Fh
	andwf	(??_bcd2dec+0)^00h,c
	swapf	((c:bcd2dec@val))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	mullw	0Ah
	movf	(prodl)^0f00h,c,w
	addwf	(??_bcd2dec+0)^00h,c,w
	line	41
	
l298:
	return	;funcret
	callstack 0
GLOBAL	__end_of_bcd2dec
	__end_of_bcd2dec:
	signat	_bcd2dec,4217
	global	_RTC_SetTime

;; *************** function _RTC_SetTime *****************
;; Defined at:
;;		line 115 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  hour            1    wreg     unsigned char 
;;  minute          1   20[COMRAM] unsigned char 
;;  second          1   21[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  hour            1   22[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;;		_RTC_WriteRegister
;;		_dec2bcd
;; This function is called by:
;;		_RTC_Init
;; This function uses a non-reentrant model
;;
psect	text7,class=CODE,space=0,reloc=2,group=0
	line	115
global __ptext7
__ptext7:
psect	text7
	file	"rtc.c"
	line	115
	
_RTC_SetTime:
;incstack = 0
	callstack 26
;RTC_SetTime@hour stored from wreg
	line	117
	movwf	((c:RTC_SetTime@hour))^00h,c
	
l2342:
;rtc.c: 115: void RTC_SetTime(unsigned char hour, unsigned char minute, unsigned char second);rtc.c: 116: {;rtc.c: 117:     if (!rtcReady) return;
	movf	((c:_rtcReady))^00h,c,w
	btfss	status,2
	goto	u1201
	goto	u1200
u1201:
	goto	l2346
u1200:
	goto	l320
	line	120
	
l2346:
;rtc.c: 120:     if (hour > 23) hour = 0;
		movlw	018h-1
	cpfsgt	((c:RTC_SetTime@hour))^00h,c
	goto	u1211
	goto	u1210

u1211:
	goto	l2350
u1210:
	
l2348:
	clrf	((c:RTC_SetTime@hour))^00h,c
	line	121
	
l2350:
;rtc.c: 121:     if (minute > 59) minute = 0;
		movlw	03Ch-1
	cpfsgt	((c:RTC_SetTime@minute))^00h,c
	goto	u1221
	goto	u1220

u1221:
	goto	l2354
u1220:
	
l2352:
	clrf	((c:RTC_SetTime@minute))^00h,c
	line	122
	
l2354:
;rtc.c: 122:     if (second > 59) second = 0;
		movlw	03Ch-1
	cpfsgt	((c:RTC_SetTime@second))^00h,c
	goto	u1231
	goto	u1230

u1231:
	goto	l2358
u1230:
	
l2356:
	clrf	((c:RTC_SetTime@second))^00h,c
	line	125
	
l2358:
;rtc.c: 125:     RTC_WriteRegister(0x0E, 0x20);
	movlw	low(020h)
	movwf	((c:RTC_WriteRegister@value))^00h,c
	movlw	(0Eh)&0ffh
	
	call	_RTC_WriteRegister
	line	128
;rtc.c: 128:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	129
;rtc.c: 129:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	130
;rtc.c: 130:     I2C_Write((unsigned char)(0x00 << 4));
	movlw	(0)&0ffh
	
	call	_I2C_Write
	line	131
;rtc.c: 131:     I2C_Write(dec2bcd(second));
	movf	((c:RTC_SetTime@second))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	132
;rtc.c: 132:     I2C_Write(dec2bcd(minute));
	movf	((c:RTC_SetTime@minute))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	133
;rtc.c: 133:     I2C_Write(dec2bcd(hour));
	movf	((c:RTC_SetTime@hour))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	134
;rtc.c: 134:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	137
	
l2360:
;rtc.c: 137:     rtc.second = second;
	movff	(c:RTC_SetTime@second),(c:_rtc)
	line	138
	
l2362:
;rtc.c: 138:     rtc.minute = minute;
	movff	(c:RTC_SetTime@minute),0+((c:_rtc)+01h)
	line	139
	
l2364:
;rtc.c: 139:     rtc.hour = hour;
	movff	(c:RTC_SetTime@hour),0+((c:_rtc)+02h)
	line	140
	
l320:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_SetTime
	__end_of_RTC_SetTime:
	signat	_RTC_SetTime,12409
	global	_RTC_WriteRegister

;; *************** function _RTC_WriteRegister *****************
;; Defined at:
;;		line 44 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  reg             1    wreg     unsigned char 
;;  value           1   18[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  reg             1   19[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         1       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;; This function is called by:
;;		_RTC_Init
;;		_RTC_SetTime
;; This function uses a non-reentrant model
;;
psect	text8,class=CODE,space=0,reloc=2,group=0
	line	44
global __ptext8
__ptext8:
psect	text8
	file	"rtc.c"
	line	44
	
_RTC_WriteRegister:
;incstack = 0
	callstack 27
;RTC_WriteRegister@reg stored from wreg
	line	46
	movwf	((c:RTC_WriteRegister@reg))^00h,c
	
l2198:
;rtc.c: 44: static void RTC_WriteRegister(unsigned char reg, unsigned char value);rtc.c: 45: {;rtc.c: 46:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	47
;rtc.c: 47:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	48
;rtc.c: 48:     I2C_Write((unsigned char)(reg << 4));
	swapf	((c:RTC_WriteRegister@reg))^00h,c,w
	andlw	(0ffh shl 4) & 0ffh
	
	call	_I2C_Write
	line	49
;rtc.c: 49:     I2C_Write(value);
	movf	((c:RTC_WriteRegister@value))^00h,c,w
	
	call	_I2C_Write
	line	50
;rtc.c: 50:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	51
	
l301:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_WriteRegister
	__end_of_RTC_WriteRegister:
	signat	_RTC_WriteRegister,8313
	global	_RTC_SetDate

;; *************** function _RTC_SetDate *****************
;; Defined at:
;;		line 142 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  day             1    wreg     unsigned char 
;;  month           1   18[COMRAM] unsigned char 
;;  year            1   19[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  day             1   20[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;;		_dec2bcd
;; This function is called by:
;;		_RTC_Init
;; This function uses a non-reentrant model
;;
psect	text9,class=CODE,space=0,reloc=2,group=0
	line	142
global __ptext9
__ptext9:
psect	text9
	file	"rtc.c"
	line	142
	
_RTC_SetDate:
;incstack = 0
	callstack 26
;RTC_SetDate@day stored from wreg
	line	144
	movwf	((c:RTC_SetDate@day))^00h,c
	
l2366:
;rtc.c: 142: void RTC_SetDate(unsigned char day, unsigned char month, unsigned char year);rtc.c: 143: {;rtc.c: 144:     if (!rtcReady) return;
	movf	((c:_rtcReady))^00h,c,w
	btfss	status,2
	goto	u1241
	goto	u1240
u1241:
	goto	l2370
u1240:
	goto	l327
	line	147
	
l2370:
;rtc.c: 147:     if (day < 1 || day > 31) day = 1;
	movf	((c:RTC_SetDate@day))^00h,c,w
	btfsc	status,2
	goto	u1251
	goto	u1250
u1251:
	goto	l2374
u1250:
	
l2372:
		movlw	020h-1
	cpfsgt	((c:RTC_SetDate@day))^00h,c
	goto	u1261
	goto	u1260

u1261:
	goto	l328
u1260:
	
l2374:
	movlw	low(01h)
	movwf	((c:RTC_SetDate@day))^00h,c
	
l328:
	line	148
;rtc.c: 148:     if (month < 1 || month > 12) month = 1;
	movf	((c:RTC_SetDate@month))^00h,c,w
	btfsc	status,2
	goto	u1271
	goto	u1270
u1271:
	goto	l2378
u1270:
	
l2376:
		movlw	0Dh-1
	cpfsgt	((c:RTC_SetDate@month))^00h,c
	goto	u1281
	goto	u1280

u1281:
	goto	l2380
u1280:
	
l2378:
	movlw	low(01h)
	movwf	((c:RTC_SetDate@month))^00h,c
	line	149
	
l2380:
;rtc.c: 149:     if (year > 99) year = 26;
		movlw	064h-1
	cpfsgt	((c:RTC_SetDate@year))^00h,c
	goto	u1291
	goto	u1290

u1291:
	goto	l2384
u1290:
	
l2382:
	movlw	low(01Ah)
	movwf	((c:RTC_SetDate@year))^00h,c
	line	152
	
l2384:
;rtc.c: 152:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	153
	
l2386:
;rtc.c: 153:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	154
	
l2388:
;rtc.c: 154:     I2C_Write((unsigned char)(0x04 << 4));
	movlw	(040h)&0ffh
	
	call	_I2C_Write
	line	155
	
l2390:
;rtc.c: 155:     I2C_Write(dec2bcd(day));
	movf	((c:RTC_SetDate@day))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	156
	
l2392:
;rtc.c: 156:     I2C_Write(dec2bcd(month));
	movf	((c:RTC_SetDate@month))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	157
	
l2394:
;rtc.c: 157:     I2C_Write(dec2bcd(year));
	movf	((c:RTC_SetDate@year))^00h,c,w
	
	call	_dec2bcd
	
	call	_I2C_Write
	line	158
	
l2396:
;rtc.c: 158:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	161
	
l2398:
;rtc.c: 161:     rtc.day = day;
	movff	(c:RTC_SetDate@day),0+((c:_rtc)+04h)
	line	162
	
l2400:
;rtc.c: 162:     rtc.month = month;
	movff	(c:RTC_SetDate@month),0+((c:_rtc)+05h)
	line	163
	
l2402:
;rtc.c: 163:     rtc.year = year;
	movff	(c:RTC_SetDate@year),0+((c:_rtc)+06h)
	line	164
	
l327:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_SetDate
	__end_of_RTC_SetDate:
	signat	_RTC_SetDate,12409
	global	_dec2bcd

;; *************** function _dec2bcd *****************
;; Defined at:
;;		line 32 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  val             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  val             1   16[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		___awdiv
;;		___awmod
;; This function is called by:
;;		_RTC_Init
;;		_RTC_SetTime
;;		_RTC_SetDate
;; This function uses a non-reentrant model
;;
psect	text10,class=CODE,space=0,reloc=2,group=0
	line	32
global __ptext10
__ptext10:
psect	text10
	file	"rtc.c"
	line	32
	
_dec2bcd:
;incstack = 0
	callstack 27
;dec2bcd@val stored from wreg
	line	34
	movwf	((c:dec2bcd@val))^00h,c
	
l2194:
;rtc.c: 32: static unsigned char dec2bcd(unsigned char val);rtc.c: 33: {;rtc.c: 34:     return (unsigned char)(((val / 10) << 4) | (val % 10));
	movff	(c:dec2bcd@val),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movff	0+?___awmod,??_dec2bcd+0
	movff	1+?___awmod,??_dec2bcd+0+1
	movff	(c:dec2bcd@val),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	swapf	(0+?___awdiv)^00h,c,w
	andlw	(0ffh shl 4) & 0ffh
	iorwf	(??_dec2bcd+0)^00h,c,w
	line	35
	
l295:
	return	;funcret
	callstack 0
GLOBAL	__end_of_dec2bcd
	__end_of_dec2bcd:
	signat	_dec2bcd,4217
	global	_RTC_ReadRegister

;; *************** function _RTC_ReadRegister *****************
;; Defined at:
;;		line 54 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;  reg             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  reg             1   18[COMRAM] unsigned char 
;;  value           1   19[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_I2C_Read
;;		_I2C_RepeatedStart
;;		_I2C_Start
;;		_I2C_Stop
;;		_I2C_Write
;; This function is called by:
;;		_RTC_Init
;; This function uses a non-reentrant model
;;
psect	text11,class=CODE,space=0,reloc=2,group=0
	line	54
global __ptext11
__ptext11:
psect	text11
	file	"rtc.c"
	line	54
	
_RTC_ReadRegister:
;incstack = 0
	callstack 26
;RTC_ReadRegister@reg stored from wreg
	line	58
	movwf	((c:RTC_ReadRegister@reg))^00h,c
	
l1550:
;rtc.c: 54: static unsigned char RTC_ReadRegister(unsigned char reg);rtc.c: 55: {;rtc.c: 56:     unsigned char value;;rtc.c: 58:     I2C_Start();
	call	_I2C_Start	;wreg free
	line	59
;rtc.c: 59:     I2C_Write(0x64);
	movlw	(064h)&0ffh
	
	call	_I2C_Write
	line	60
;rtc.c: 60:     I2C_Write((unsigned char)(reg << 4));
	swapf	((c:RTC_ReadRegister@reg))^00h,c,w
	andlw	(0ffh shl 4) & 0ffh
	
	call	_I2C_Write
	line	61
;rtc.c: 61:     I2C_RepeatedStart();
	call	_I2C_RepeatedStart	;wreg free
	line	62
;rtc.c: 62:     I2C_Write(0x65);
	movlw	(065h)&0ffh
	
	call	_I2C_Write
	line	63
;rtc.c: 63:     value = I2C_Read(0);
	movlw	(0)&0ffh
	
	call	_I2C_Read
	movwf	((c:RTC_ReadRegister@value))^00h,c
	line	64
;rtc.c: 64:     I2C_Stop();
	call	_I2C_Stop	;wreg free
	line	66
	
l1552:
;rtc.c: 66:     return value;
	movf	((c:RTC_ReadRegister@value))^00h,c,w
	line	67
	
l304:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_ReadRegister
	__end_of_RTC_ReadRegister:
	signat	_RTC_ReadRegister,4217
	global	_I2C_Write

;; *************** function _I2C_Write *****************
;; Defined at:
;;		line 64 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;  data            1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  data            1   17[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Wait
;; This function is called by:
;;		_RTC_WriteRegister
;;		_RTC_ReadRegister
;;		_RTC_Init
;;		_RTC_SetTime
;;		_RTC_SetDate
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text12,class=CODE,space=0,reloc=2,group=0
	file	"i2c.c"
	line	64
global __ptext12
__ptext12:
psect	text12
	file	"i2c.c"
	line	64
	
_I2C_Write:
;incstack = 0
	callstack 26
;I2C_Write@data stored from wreg
	line	66
	movwf	((c:I2C_Write@data))^00h,c
	
l1266:
;i2c.c: 64: void I2C_Write(unsigned char data);i2c.c: 65: {;i2c.c: 66:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	67
	
l1268:
;i2c.c: 67:     SSP1BUF = data;
	movff	(c:I2C_Write@data),(c:4041)	;volatile
	line	70
;i2c.c: 69:     {;i2c.c: 70:     }
	
l399:
	line	68
;i2c.c: 68:     while (SSP1STATbits.BF)
	btfsc	((c:4039))^0f00h,c,0	;volatile
	goto	u51
	goto	u50
u51:
	goto	l399
u50:
	line	71
	
l1270:
;i2c.c: 71:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	72
	
l1272:
;i2c.c: 72:     lastAck = SSP1CON2bits.ACKSTAT;
	movlw	0
	btfsc	((c:4037))^0f00h,c,6	;volatile
	movlw	1
	movwf	((c:_lastAck))^00h,c
	line	73
	
l402:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Write
	__end_of_I2C_Write:
	signat	_I2C_Write,4217
	global	_I2C_Stop

;; *************** function _I2C_Stop *****************
;; Defined at:
;;		line 55 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Wait
;; This function is called by:
;;		_RTC_WriteRegister
;;		_RTC_ReadRegister
;;		_RTC_Init
;;		_RTC_SetTime
;;		_RTC_SetDate
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text13,class=CODE,space=0,reloc=2,group=0
	line	55
global __ptext13
__ptext13:
psect	text13
	file	"i2c.c"
	line	55
	
_I2C_Stop:
;incstack = 0
	callstack 26
	line	57
	
l1274:
;i2c.c: 57:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	58
	
l1276:
;i2c.c: 58:     SSP1CON2bits.PEN = 1;
	bsf	((c:4037))^0f00h,c,2	;volatile
	line	61
;i2c.c: 60:     {;i2c.c: 61:     }
	
l393:
	line	59
;i2c.c: 59:     while (SSP1CON2bits.PEN)
	btfsc	((c:4037))^0f00h,c,2	;volatile
	goto	u61
	goto	u60
u61:
	goto	l393
u60:
	line	62
	
l396:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Stop
	__end_of_I2C_Stop:
	signat	_I2C_Stop,89
	global	_I2C_Start

;; *************** function _I2C_Start *****************
;; Defined at:
;;		line 37 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Wait
;; This function is called by:
;;		_RTC_WriteRegister
;;		_RTC_ReadRegister
;;		_RTC_Init
;;		_RTC_SetTime
;;		_RTC_SetDate
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text14,class=CODE,space=0,reloc=2,group=0
	line	37
global __ptext14
__ptext14:
psect	text14
	file	"i2c.c"
	line	37
	
_I2C_Start:
;incstack = 0
	callstack 26
	line	39
	
l1262:
;i2c.c: 39:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	40
	
l1264:
;i2c.c: 40:     SSP1CON2bits.SEN = 1;
	bsf	((c:4037))^0f00h,c,0	;volatile
	line	43
;i2c.c: 42:     {;i2c.c: 43:     }
	
l381:
	line	41
;i2c.c: 41:     while (SSP1CON2bits.SEN)
	btfsc	((c:4037))^0f00h,c,0	;volatile
	goto	u41
	goto	u40
u41:
	goto	l381
u40:
	line	44
	
l384:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Start
	__end_of_I2C_Start:
	signat	_I2C_Start,89
	global	_I2C_RepeatedStart

;; *************** function _I2C_RepeatedStart *****************
;; Defined at:
;;		line 46 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Wait
;; This function is called by:
;;		_RTC_ReadRegister
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text15,class=CODE,space=0,reloc=2,group=0
	line	46
global __ptext15
__ptext15:
psect	text15
	file	"i2c.c"
	line	46
	
_I2C_RepeatedStart:
;incstack = 0
	callstack 27
	line	48
	
l1378:
;i2c.c: 48:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	49
	
l1380:
;i2c.c: 49:     SSP1CON2bits.RSEN = 1;
	bsf	((c:4037))^0f00h,c,1	;volatile
	line	52
;i2c.c: 51:     {;i2c.c: 52:     }
	
l387:
	line	50
;i2c.c: 50:     while (SSP1CON2bits.RSEN)
	btfsc	((c:4037))^0f00h,c,1	;volatile
	goto	u201
	goto	u200
u201:
	goto	l387
u200:
	line	53
	
l390:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_RepeatedStart
	__end_of_I2C_RepeatedStart:
	signat	_I2C_RepeatedStart,89
	global	_I2C_Read

;; *************** function _I2C_Read *****************
;; Defined at:
;;		line 75 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;  ack             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  ack             1    5[COMRAM] unsigned char 
;;  timeout         4    1[COMRAM] unsigned long 
;;  data            1    6[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         6       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_I2C_Wait
;; This function is called by:
;;		_RTC_ReadRegister
;;		_RTC_Task
;; This function uses a non-reentrant model
;;
psect	text16,class=CODE,space=0,reloc=2,group=0
	line	75
global __ptext16
__ptext16:
psect	text16
	file	"i2c.c"
	line	75
	
_I2C_Read:
;incstack = 0
	callstack 27
;I2C_Read@ack stored from wreg
	line	80
	movwf	((c:I2C_Read@ack))^00h,c
	
l1382:
;i2c.c: 75: unsigned char I2C_Read(unsigned char ack);i2c.c: 76: {;i2c.c: 77:     unsigned long timeout;;i2c.c: 78:     unsigned char data;;i2c.c: 80:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	81
	
l1384:
;i2c.c: 81:     SSP1CON2bits.RCEN = 1;
	bsf	((c:4037))^0f00h,c,3	;volatile
	line	83
	
l1386:
;i2c.c: 83:     timeout = 0;
	movlw	low(0)
	movwf	((c:I2C_Read@timeout))^00h,c
	movlw	high(0)
	movwf	((c:I2C_Read@timeout+1))^00h,c
	movlw	low highword(0)
	movwf	((c:I2C_Read@timeout+2))^00h,c
	movlw	high highword(0)
	movwf	((c:I2C_Read@timeout+3))^00h,c
	line	84
;i2c.c: 84:     while (!SSP1STATbits.BF)
	goto	l405
	line	86
	
l1388:
;i2c.c: 85:     {;i2c.c: 86:         timeout++;
	movlw	low(01h)
	addwf	((c:I2C_Read@timeout))^00h,c
	movlw	0
	addwfc	((c:I2C_Read@timeout+1))^00h,c
	addwfc	((c:I2C_Read@timeout+2))^00h,c
	addwfc	((c:I2C_Read@timeout+3))^00h,c
	line	87
;i2c.c: 87:         if (timeout > 50000UL)
		movf	((c:I2C_Read@timeout+3))^00h,c,w
	iorwf	((c:I2C_Read@timeout+2))^00h,c,w
	bnz	u210
	movlw	81
	subwf	 ((c:I2C_Read@timeout))^00h,c,w
	movlw	195
	subwfb	((c:I2C_Read@timeout+1))^00h,c,w
	btfss	status,0
	goto	u211
	goto	u210

u211:
	goto	l405
u210:
	line	89
	
l1390:
;i2c.c: 88:         {;i2c.c: 89:             return 0xEE;
	movlw	(0EEh)&0ffh
	goto	l408
	line	91
;i2c.c: 91:     }
	
l405:
	line	84
;i2c.c: 84:     while (!SSP1STATbits.BF)
	btfss	((c:4039))^0f00h,c,0	;volatile
	goto	u221
	goto	u220
u221:
	goto	l1388
u220:
	
l409:
	line	93
;i2c.c: 93:     data = SSP1BUF;
	movff	(c:4041),(c:I2C_Read@data)	;volatile
	line	95
	
l1394:
;i2c.c: 95:     I2C_Wait();
	call	_I2C_Wait	;wreg free
	line	96
	
l1396:
;i2c.c: 96:     if (ack)
	movf	((c:I2C_Read@ack))^00h,c,w
	btfsc	status,2
	goto	u231
	goto	u230
u231:
	goto	l410
u230:
	line	98
	
l1398:
;i2c.c: 97:     {;i2c.c: 98:         SSP1CON2bits.ACKDT = 0;
	bcf	((c:4037))^0f00h,c,5	;volatile
	line	99
;i2c.c: 99:     }
	goto	l411
	line	100
;i2c.c: 100:     else
	
l410:
	line	102
;i2c.c: 101:     {;i2c.c: 102:         SSP1CON2bits.ACKDT = 1;
	bsf	((c:4037))^0f00h,c,5	;volatile
	line	103
;i2c.c: 103:     }
	
l411:
	line	105
;i2c.c: 105:     SSP1CON2bits.ACKEN = 1;
	bsf	((c:4037))^0f00h,c,4	;volatile
	line	108
;i2c.c: 107:     {;i2c.c: 108:     }
	
l412:
	line	106
;i2c.c: 106:     while (SSP1CON2bits.ACKEN)
	btfsc	((c:4037))^0f00h,c,4	;volatile
	goto	u241
	goto	u240
u241:
	goto	l412
u240:
	line	110
	
l1400:
;i2c.c: 110:     return data;
	movf	((c:I2C_Read@data))^00h,c,w
	line	111
	
l408:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Read
	__end_of_I2C_Read:
	signat	_I2C_Read,4217
	global	_I2C_Wait

;; *************** function _I2C_Wait *****************
;; Defined at:
;;		line 14 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_I2C_Start
;;		_I2C_RepeatedStart
;;		_I2C_Stop
;;		_I2C_Write
;;		_I2C_Read
;; This function uses a non-reentrant model
;;
psect	text17,class=CODE,space=0,reloc=2,group=0
	line	14
global __ptext17
__ptext17:
psect	text17
	file	"i2c.c"
	line	14
	
_I2C_Wait:
;incstack = 0
	callstack 25
	line	16
	
l1254:
;i2c.c: 16:     while ((SSP1CON2 & 0x1F) || SSP1STATbits.R_nW)
	
l1256:
;i2c.c: 16:     while ((SSP1CON2 & 0x1F) || SSP1STATbits.R_nW)
	movff	(c:4037),??_I2C_Wait+0	;volatile
	movlw	01Fh
	andwf	(??_I2C_Wait+0)^00h,c
	btfss	status,2
	goto	u21
	goto	u20
u21:
	goto	l1256
u20:
	
l1258:
	btfsc	((c:4039))^0f00h,c,2	;volatile
	goto	u31
	goto	u30
u31:
	goto	l1256
u30:
	line	19
	
l375:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Wait
	__end_of_I2C_Wait:
	signat	_I2C_Wait,89
	global	_I2C_Init

;; *************** function _I2C_Init *****************
;; Defined at:
;;		line 21 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_RTC_Init
;; This function uses a non-reentrant model
;;
psect	text18,class=CODE,space=0,reloc=2,group=0
	line	21
global __ptext18
__ptext18:
psect	text18
	file	"i2c.c"
	line	21
	
_I2C_Init:
;incstack = 0
	callstack 28
	line	23
	
l1556:
;i2c.c: 23:     ANSELCbits.ANSC3 = 0;
	movlb	15	; () banked
	bcf	((3898))&0ffh,3	;volatile
	line	24
;i2c.c: 24:     ANSELCbits.ANSC4 = 0;
	bcf	((3898))&0ffh,4	;volatile
	line	26
;i2c.c: 26:     TRISCbits.TRISC3 = 1;
	bsf	((c:3988))^0f00h,c,3	;volatile
	line	27
;i2c.c: 27:     TRISCbits.TRISC4 = 1;
	bsf	((c:3988))^0f00h,c,4	;volatile
	line	29
	
l1558:; BSR set to: 15

;i2c.c: 29:     SSP1CON1 = 0x28;
	movlw	low(028h)
	movwf	((c:4038))^0f00h,c	;volatile
	line	30
	
l1560:; BSR set to: 15

;i2c.c: 30:     SSP1CON2 = 0x00;
	clrf	((c:4037))^0f00h,c	;volatile
	line	31
;i2c.c: 31:     SSP1STAT = 0x80;
	movlw	low(080h)
	movwf	((c:4039))^0f00h,c	;volatile
	line	34
;i2c.c: 34:     SSP1ADD = 19;
	movlw	low(013h)
	movwf	((c:4040))^0f00h,c	;volatile
	line	35
	
l378:; BSR set to: 15

	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_Init
	__end_of_I2C_Init:
	signat	_I2C_Init,89
	global	_I2C_GetLastAck

;; *************** function _I2C_GetLastAck *****************
;; Defined at:
;;		line 113 in file "i2c.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_RTC_Init
;; This function uses a non-reentrant model
;;
psect	text19,class=CODE,space=0,reloc=2,group=0
	line	113
global __ptext19
__ptext19:
psect	text19
	file	"i2c.c"
	line	113
	
_I2C_GetLastAck:; BSR set to: 15

;incstack = 0
	callstack 28
	line	115
	
l1562:
;i2c.c: 115:     return lastAck;
	movf	((c:_lastAck))^00h,c,w
	line	116
	
l417:
	return	;funcret
	callstack 0
GLOBAL	__end_of_I2C_GetLastAck
	__end_of_I2C_GetLastAck:
	signat	_I2C_GetLastAck,89
	global	_Menu_Task

;; *************** function _Menu_Task *****************
;; Defined at:
;;		line 23 in file "menu.c"
;; Parameters:    Size  Location     Type
;;  temperature1    2   18[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  raw             1   21[COMRAM] unsigned char 
;;  t               1   23[COMRAM] PTR struct .
;;		 -> rtc(7), 
;;  t               1   22[COMRAM] PTR struct .
;;		 -> rtc(7), 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_Button_AdjustPressed
;;		_Button_ModePressed
;;		_Heating_IsOn
;;		_LCD_Char
;;		_LCD_Clear
;;		_LCD_Goto
;;		_LCD_Print
;;		_LCD_PrintTemperature
;;		_RTC_GetRawSeconds
;;		_RTC_GetTime
;;		___awdiv
;;		___awmod
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text20,class=CODE,space=0,reloc=2,group=0
	file	"menu.c"
	line	23
global __ptext20
__ptext20:
psect	text20
	file	"menu.c"
	line	23
	
_Menu_Task:
;incstack = 0
	callstack 27
	line	25
	
l2530:
;menu.c: 23: void Menu_Task(unsigned int temperature10);menu.c: 24: {;menu.c: 25:     if (Button_ModePressed())
	call	_Button_ModePressed	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1471
	goto	u1470
u1471:
	goto	l2718
u1470:
	line	27
	
l2532:
;menu.c: 26:     {;menu.c: 27:         currentScreen++;
	incf	((c:_currentScreen))^00h,c
	line	28
	
l2534:
;menu.c: 28:         if (currentScreen > 8)
		movlw	09h-1
	cpfsgt	((c:_currentScreen))^00h,c
	goto	u1481
	goto	u1480

u1481:
	goto	l2538
u1480:
	line	30
	
l2536:
;menu.c: 29:         {;menu.c: 30:             currentScreen = 0;
	clrf	((c:_currentScreen))^00h,c
	line	32
	
l2538:
;menu.c: 32:         LCD_Clear();
	call	_LCD_Clear	;wreg free
	goto	l2718
	line	38
	
l2540:
;menu.c: 38:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	39
	
l2542:
;menu.c: 39:             LCD_Print("Heating Ctrl");
		movlw	low(STR_3)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	40
	
l2544:
;menu.c: 40:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	41
;menu.c: 41:             LCD_PrintTemperature(temperature10);
	movff	(c:Menu_Task@temperature10),(c:LCD_PrintTemperature@temp10)
	movff	(c:Menu_Task@temperature10+1),(c:LCD_PrintTemperature@temp10+1)
	call	_LCD_PrintTemperature	;wreg free
	line	42
;menu.c: 42:             break;
	goto	l229
	line	45
	
l2546:
;menu.c: 45:             if (Button_AdjustPressed())
	call	_Button_AdjustPressed	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1491
	goto	u1490
u1491:
	goto	l2554
u1490:
	line	47
	
l2548:
;menu.c: 46:             {;menu.c: 47:                 settings.dayTemp++;
	incf	((c:_settings))^00h,c
	line	48
	
l2550:
;menu.c: 48:                 if (settings.dayTemp > 30)
		movlw	01Fh-1
	cpfsgt	((c:_settings))^00h,c
	goto	u1501
	goto	u1500

u1501:
	goto	l2554
u1500:
	line	50
	
l2552:
;menu.c: 49:                 {;menu.c: 50:                     settings.dayTemp = 15;
	movlw	low(0Fh)
	movwf	((c:_settings))^00h,c
	line	53
	
l2554:
;menu.c: 53:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	54
	
l2556:
;menu.c: 54:             LCD_Print("Day Temp");
		movlw	low(STR_4)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	55
	
l2558:
;menu.c: 55:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	56
	
l2560:
;menu.c: 56:             LCD_Char((char)((settings.dayTemp / 10) + '0'));
	movff	(c:_settings),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	57
	
l2562:
;menu.c: 57:             LCD_Char((char)((settings.dayTemp % 10) + '0'));
	movff	(c:_settings),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	58
	
l2564:
;menu.c: 58:             LCD_Char('C');
	movlw	(043h)&0ffh
	
	call	_LCD_Char
	line	59
	
l2566:
;menu.c: 59:             LCD_Print(" ");
		movlw	low(STR_5)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	60
;menu.c: 60:             break;
	goto	l229
	line	63
	
l2568:
;menu.c: 63:             if (Button_AdjustPressed())
	call	_Button_AdjustPressed	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1511
	goto	u1510
u1511:
	goto	l2576
u1510:
	line	65
	
l2570:
;menu.c: 64:             {;menu.c: 65:                 settings.nightTemp++;
	incf	(0+((c:_settings)+01h))^00h,c
	line	66
	
l2572:
;menu.c: 66:                 if (settings.nightTemp > 25)
		movlw	01Ah-1
	cpfsgt	(0+((c:_settings)+01h))^00h,c
	goto	u1521
	goto	u1520

u1521:
	goto	l2576
u1520:
	line	68
	
l2574:
;menu.c: 67:                 {;menu.c: 68:                     settings.nightTemp = 10;
	movlw	low(0Ah)
	movwf	(0+((c:_settings)+01h))^00h,c
	line	71
	
l2576:
;menu.c: 71:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	72
	
l2578:
;menu.c: 72:             LCD_Print("Night Temp");
		movlw	low(STR_6)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	73
	
l2580:
;menu.c: 73:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	74
	
l2582:
;menu.c: 74:             LCD_Char((char)((settings.nightTemp / 10) + '0'));
	movff	0+((c:_settings)+01h),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	75
	
l2584:
;menu.c: 75:             LCD_Char((char)((settings.nightTemp % 10) + '0'));
	movff	0+((c:_settings)+01h),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	76
	
l2586:
;menu.c: 76:             LCD_Char('C');
	movlw	(043h)&0ffh
	
	call	_LCD_Char
	line	77
	
l2588:
;menu.c: 77:             LCD_Print(" ");
		movlw	low(STR_7)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	78
;menu.c: 78:             break;
	goto	l229
	line	81
	
l2590:
;menu.c: 81:             if (Button_AdjustPressed())
	call	_Button_AdjustPressed	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1531
	goto	u1530
u1531:
	goto	l2598
u1530:
	line	83
	
l2592:
;menu.c: 82:             {;menu.c: 83:                 settings.dayHour++;
	incf	(0+((c:_settings)+02h))^00h,c
	line	84
	
l2594:
;menu.c: 84:                 if (settings.dayHour > 23)
		movlw	018h-1
	cpfsgt	(0+((c:_settings)+02h))^00h,c
	goto	u1541
	goto	u1540

u1541:
	goto	l2598
u1540:
	line	86
	
l2596:
;menu.c: 85:                 {;menu.c: 86:                     settings.dayHour = 0;
	clrf	(0+((c:_settings)+02h))^00h,c
	line	89
	
l2598:
;menu.c: 89:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	90
	
l2600:
;menu.c: 90:             LCD_Print("Day Start");
		movlw	low(STR_8)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	91
	
l2602:
;menu.c: 91:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	92
	
l2604:
;menu.c: 92:             LCD_Char((char)((settings.dayHour / 10) + '0'));
	movff	0+((c:_settings)+02h),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	93
	
l2606:
;menu.c: 93:             LCD_Char((char)((settings.dayHour % 10) + '0'));
	movff	0+((c:_settings)+02h),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	94
	
l2608:
;menu.c: 94:             LCD_Char(':');
	movlw	(03Ah)&0ffh
	
	call	_LCD_Char
	line	95
	
l2610:
;menu.c: 95:             LCD_Char('0');
	movlw	(030h)&0ffh
	
	call	_LCD_Char
	line	96
	
l2612:
;menu.c: 96:             LCD_Char('0');
	movlw	(030h)&0ffh
	
	call	_LCD_Char
	line	97
	
l2614:
;menu.c: 97:             LCD_Print(" ");
		movlw	low(STR_9)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	98
;menu.c: 98:             break;
	goto	l229
	line	101
	
l2616:
;menu.c: 101:             if (Button_AdjustPressed())
	call	_Button_AdjustPressed	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1551
	goto	u1550
u1551:
	goto	l2624
u1550:
	line	103
	
l2618:
;menu.c: 102:             {;menu.c: 103:                 settings.nightHour++;
	incf	(0+((c:_settings)+04h))^00h,c
	line	104
	
l2620:
;menu.c: 104:                 if (settings.nightHour > 23)
		movlw	018h-1
	cpfsgt	(0+((c:_settings)+04h))^00h,c
	goto	u1561
	goto	u1560

u1561:
	goto	l2624
u1560:
	line	106
	
l2622:
;menu.c: 105:                 {;menu.c: 106:                     settings.nightHour = 0;
	clrf	(0+((c:_settings)+04h))^00h,c
	line	109
	
l2624:
;menu.c: 109:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	110
	
l2626:
;menu.c: 110:             LCD_Print("Night Start");
		movlw	low(STR_10)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	111
	
l2628:
;menu.c: 111:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	112
	
l2630:
;menu.c: 112:             LCD_Char((char)((settings.nightHour / 10) + '0'));
	movff	0+((c:_settings)+04h),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	113
	
l2632:
;menu.c: 113:             LCD_Char((char)((settings.nightHour % 10) + '0'));
	movff	0+((c:_settings)+04h),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	114
	
l2634:
;menu.c: 114:             LCD_Char(':');
	movlw	(03Ah)&0ffh
	
	call	_LCD_Char
	line	115
	
l2636:
;menu.c: 115:             LCD_Char('0');
	movlw	(030h)&0ffh
	
	call	_LCD_Char
	line	116
	
l2638:
;menu.c: 116:             LCD_Char('0');
	movlw	(030h)&0ffh
	
	call	_LCD_Char
	line	117
	
l2640:
;menu.c: 117:             LCD_Print(" ");
		movlw	low(STR_11)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	118
;menu.c: 118:             break;
	goto	l229
	line	121
	
l2642:
;menu.c: 121:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	122
	
l2644:
;menu.c: 122:             LCD_Print("Heating");
		movlw	low(STR_12)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	123
	
l2646:
;menu.c: 123:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	124
	
l2648:
;menu.c: 124:             if (Heating_IsOn())
	call	_Heating_IsOn	;wreg free
	iorlw	0
	btfsc	status,2
	goto	u1571
	goto	u1570
u1571:
	goto	l2652
u1570:
	line	126
	
l2650:
;menu.c: 125:             {;menu.c: 126:                 LCD_Print("ON ");
		movlw	low(STR_13)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	127
;menu.c: 127:             }
	goto	l225
	line	130
	
l2652:
;menu.c: 129:             {;menu.c: 130:                 LCD_Print("OFF");
		movlw	low(STR_14)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	131
;menu.c: 131:             }
	
l225:
	line	132
;menu.c: 132:             LCD_Print(" ");
		movlw	low(STR_15)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	133
;menu.c: 133:             break;
	goto	l229
	line	137
	
l2654:
;menu.c: 136:         {;menu.c: 137:             RTC_TIME *t = RTC_GetTime();
	call	_RTC_GetTime	;wreg free
	movwf	((c:Menu_Task@t))^00h,c
	line	138
	
l2656:
;menu.c: 138:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	139
	
l2658:
;menu.c: 139:             LCD_Print("Current Time");
		movlw	low(STR_16)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	140
	
l2660:
;menu.c: 140:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	141
	
l2662:
;menu.c: 141:             LCD_Char((char)((t->hour / 10) + '0'));
	movf	((c:Menu_Task@t))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(02h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awdiv@dividend))^00h,c
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	142
	
l2664:
;menu.c: 142:             LCD_Char((char)((t->hour % 10) + '0'));
	movf	((c:Menu_Task@t))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(02h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	143
	
l2666:
;menu.c: 143:             LCD_Char(':');
	movlw	(03Ah)&0ffh
	
	call	_LCD_Char
	line	144
	
l2668:
;menu.c: 144:             LCD_Char((char)((t->minute / 10) + '0'));
	movf	((c:Menu_Task@t))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(01h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awdiv@dividend))^00h,c
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	145
	
l2670:
;menu.c: 145:             LCD_Char((char)((t->minute % 10) + '0'));
	movf	((c:Menu_Task@t))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(01h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	146
	
l2672:
;menu.c: 146:             LCD_Print(" ");
		movlw	low(STR_17)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	147
;menu.c: 147:             break;
	goto	l229
	line	152
	
l2674:
;menu.c: 151:         {;menu.c: 152:             RTC_TIME *t = RTC_GetTime();
	call	_RTC_GetTime	;wreg free
	movwf	((c:Menu_Task@t_585))^00h,c
	line	153
	
l2676:
;menu.c: 153:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	154
	
l2678:
;menu.c: 154:             LCD_Print("Current Date");
		movlw	low(STR_18)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	155
	
l2680:
;menu.c: 155:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	156
	
l2682:
;menu.c: 156:             LCD_Char((char)((t->day / 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(04h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awdiv@dividend))^00h,c
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	157
	
l2684:
;menu.c: 157:             LCD_Char((char)((t->day % 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(04h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	158
	
l2686:
;menu.c: 158:             LCD_Char('/');
	movlw	(02Fh)&0ffh
	
	call	_LCD_Char
	line	159
	
l2688:
;menu.c: 159:             LCD_Char((char)((t->month / 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(05h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awdiv@dividend))^00h,c
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	160
	
l2690:
;menu.c: 160:             LCD_Char((char)((t->month % 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(05h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	161
	
l2692:
;menu.c: 161:             LCD_Char('/');
	movlw	(02Fh)&0ffh
	
	call	_LCD_Char
	line	162
	
l2694:
;menu.c: 162:             LCD_Char((char)((t->year / 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(06h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awdiv@dividend))^00h,c
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	163
	
l2696:
;menu.c: 163:             LCD_Char((char)((t->year % 10) + '0'));
	movf	((c:Menu_Task@t_585))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(06h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Menu_Task+0)^00h,c
	movf	((??_Menu_Task+0))^00h,c,w
	movwf	((c:___awmod@dividend))^00h,c
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	164
	
l2698:
;menu.c: 164:             LCD_Print(" ");
		movlw	low(STR_19)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	165
;menu.c: 165:             break;
	goto	l229
	line	170
	
l2700:
;menu.c: 169:         {;menu.c: 170:             unsigned char raw = RTC_GetRawSeconds();
	call	_RTC_GetRawSeconds	;wreg free
	movwf	((c:Menu_Task@raw))^00h,c
	line	171
	
l2702:
;menu.c: 171:             LCD_Goto(0, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(0)&0ffh
	
	call	_LCD_Goto
	line	172
	
l2704:
;menu.c: 172:             LCD_Print("RTC RAW SEC");
		movlw	low(STR_20)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	173
	
l2706:
;menu.c: 173:             LCD_Goto(1, 0);
	movlw	low(0)
	movwf	((c:LCD_Goto@col))^00h,c
	movlw	(01h)&0ffh
	
	call	_LCD_Goto
	line	174
	
l2708:
;menu.c: 174:             LCD_Char((char)((raw / 100) + '0'));
	movff	(c:Menu_Task@raw),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(064h)
	movwf	((c:___awdiv@divisor))^00h,c
	call	___awdiv	;wreg free
	movf	(0+?___awdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	175
	
l2710:
;menu.c: 175:             LCD_Char((char)(((raw / 10) % 10) + '0'));
	clrf	((c:___awdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awdiv@divisor))^00h,c
	movff	(c:Menu_Task@raw),(c:___awdiv@dividend)
	clrf	((c:___awdiv@dividend+1))^00h,c
	call	___awdiv	;wreg free
	movff	0+?___awdiv,(c:___awmod@dividend)
	movff	1+?___awdiv,(c:___awmod@dividend+1)
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	176
	
l2712:
;menu.c: 176:             LCD_Char((char)((raw % 10) + '0'));
	movff	(c:Menu_Task@raw),(c:___awmod@dividend)
	clrf	((c:___awmod@dividend+1))^00h,c
	clrf	((c:___awmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___awmod@divisor))^00h,c
	call	___awmod	;wreg free
	movf	(0+?___awmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	177
	
l2714:
;menu.c: 177:             LCD_Print(" ");
		movlw	low(STR_21)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	178
;menu.c: 178:             break;
	goto	l229
	line	35
	
l2718:
;menu.c: 35:     switch (currentScreen)
	movf	((c:_currentScreen))^00h,c,w
	; Switch size 1, requested type "simple"
; Number of cases is 9, Range of values is 0 to 8
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           28    15 (average)
;	Chosen strategy is simple_byte

	xorlw	0^0	; case 0
	skipnz
	goto	l2540
	xorlw	1^0	; case 1
	skipnz
	goto	l2546
	xorlw	2^1	; case 2
	skipnz
	goto	l2568
	xorlw	3^2	; case 3
	skipnz
	goto	l2590
	xorlw	4^3	; case 4
	skipnz
	goto	l2616
	xorlw	5^4	; case 5
	skipnz
	goto	l2642
	xorlw	6^5	; case 6
	skipnz
	goto	l2654
	xorlw	7^6	; case 7
	skipnz
	goto	l2674
	xorlw	8^7	; case 8
	skipnz
	goto	l2700
	goto	l229

	line	181
	
l229:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Menu_Task
	__end_of_Menu_Task:
	signat	_Menu_Task,4217
	global	___awmod

;; *************** function ___awmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    8[COMRAM] int 
;;  divisor         2   10[COMRAM] int 
;; Auto vars:     Size  Location     Type
;;  sign            1   13[COMRAM] unsigned char 
;;  counter         1   12[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    8[COMRAM] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         6       0       0       0       0       0       0
;;Total ram usage:        6 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;;		_dec2bcd
;; This function uses a non-reentrant model
;;
psect	text21,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awmod.c"
	line	7
global __ptext21
__ptext21:
psect	text21
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awmod.c"
	line	7
	
___awmod:
;incstack = 0
	callstack 26
	line	12
	
l2144:
	clrf	((c:___awmod@sign))^00h,c
	line	13
	
l2146:
	btfsc	((c:___awmod@dividend+1))^00h,c,7
	goto	u970
	goto	u971

u971:
	goto	l2152
u970:
	line	14
	
l2148:
	negf	((c:___awmod@dividend))^00h,c
	comf	((c:___awmod@dividend+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@dividend+1))^00h,c
	line	15
	
l2150:
	movlw	low(01h)
	movwf	((c:___awmod@sign))^00h,c
	line	17
	
l2152:
	btfsc	((c:___awmod@divisor+1))^00h,c,7
	goto	u980
	goto	u981

u981:
	goto	l2156
u980:
	line	18
	
l2154:
	negf	((c:___awmod@divisor))^00h,c
	comf	((c:___awmod@divisor+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@divisor+1))^00h,c
	line	19
	
l2156:
	movf	((c:___awmod@divisor))^00h,c,w
iorwf	((c:___awmod@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u991
	goto	u990

u991:
	goto	l2172
u990:
	line	20
	
l2158:
	movlw	low(01h)
	movwf	((c:___awmod@counter))^00h,c
	line	21
	goto	l2162
	line	22
	
l2160:
	bcf	status,0
	rlcf	((c:___awmod@divisor))^00h,c
	rlcf	((c:___awmod@divisor+1))^00h,c
	line	23
	incf	((c:___awmod@counter))^00h,c
	line	21
	
l2162:
	
	btfss	((c:___awmod@divisor+1))^00h,c,(15)&7
	goto	u1001
	goto	u1000
u1001:
	goto	l2160
u1000:
	line	26
	
l2164:
		movf	((c:___awmod@divisor))^00h,c,w
	subwf	((c:___awmod@dividend))^00h,c,w
	movf	((c:___awmod@divisor+1))^00h,c,w
	subwfb	((c:___awmod@dividend+1))^00h,c,w
	btfss	status,0
	goto	u1011
	goto	u1010

u1011:
	goto	l2168
u1010:
	line	27
	
l2166:
	movf	((c:___awmod@divisor))^00h,c,w
	subwf	((c:___awmod@dividend))^00h,c
	movf	((c:___awmod@divisor+1))^00h,c,w
	subwfb	((c:___awmod@dividend+1))^00h,c
	line	28
	
l2168:
	bcf	status,0
	rrcf	((c:___awmod@divisor+1))^00h,c
	rrcf	((c:___awmod@divisor))^00h,c
	line	29
	
l2170:
	decfsz	((c:___awmod@counter))^00h,c
	
	goto	l2164
	line	31
	
l2172:
	movf	((c:___awmod@sign))^00h,c,w
	btfsc	status,2
	goto	u1021
	goto	u1020
u1021:
	goto	l2176
u1020:
	line	32
	
l2174:
	negf	((c:___awmod@dividend))^00h,c
	comf	((c:___awmod@dividend+1))^00h,c
	btfsc	status,0
	incf	((c:___awmod@dividend+1))^00h,c
	line	33
	
l2176:
	movff	(c:___awmod@dividend),(c:?___awmod)
	movff	(c:___awmod@dividend+1),(c:?___awmod+1)
	line	34
	
l803:
	return	;funcret
	callstack 0
GLOBAL	__end_of___awmod
	__end_of___awmod:
	signat	___awmod,8314
	global	___awdiv

;; *************** function ___awdiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    0[COMRAM] int 
;;  divisor         2    2[COMRAM] int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    6[COMRAM] int 
;;  sign            1    5[COMRAM] unsigned char 
;;  counter         1    4[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         8       0       0       0       0       0       0
;;Total ram usage:        8 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;;		_dec2bcd
;; This function uses a non-reentrant model
;;
psect	text22,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awdiv.c"
	line	7
global __ptext22
__ptext22:
psect	text22
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\awdiv.c"
	line	7
	
___awdiv:
;incstack = 0
	callstack 26
	line	13
	
l2100:
	clrf	((c:___awdiv@sign))^00h,c
	line	14
	
l2102:
	btfsc	((c:___awdiv@divisor+1))^00h,c,7
	goto	u910
	goto	u911

u911:
	goto	l2108
u910:
	line	15
	
l2104:
	negf	((c:___awdiv@divisor))^00h,c
	comf	((c:___awdiv@divisor+1))^00h,c
	btfsc	status,0
	incf	((c:___awdiv@divisor+1))^00h,c
	line	16
	
l2106:
	movlw	low(01h)
	movwf	((c:___awdiv@sign))^00h,c
	line	18
	
l2108:
	btfsc	((c:___awdiv@dividend+1))^00h,c,7
	goto	u920
	goto	u921

u921:
	goto	l2114
u920:
	line	19
	
l2110:
	negf	((c:___awdiv@dividend))^00h,c
	comf	((c:___awdiv@dividend+1))^00h,c
	btfsc	status,0
	incf	((c:___awdiv@dividend+1))^00h,c
	line	20
	
l2112:
	movlw	(01h)&0ffh
	xorwf	((c:___awdiv@sign))^00h,c
	line	22
	
l2114:
	clrf	((c:___awdiv@quotient+1))^00h,c
	movlw	low(0)
	movwf	((c:___awdiv@quotient))^00h,c
	line	23
	
l2116:
	movf	((c:___awdiv@divisor))^00h,c,w
iorwf	((c:___awdiv@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u931
	goto	u930

u931:
	goto	l2136
u930:
	line	24
	
l2118:
	movlw	low(01h)
	movwf	((c:___awdiv@counter))^00h,c
	line	25
	goto	l2122
	line	26
	
l2120:
	bcf	status,0
	rlcf	((c:___awdiv@divisor))^00h,c
	rlcf	((c:___awdiv@divisor+1))^00h,c
	line	27
	incf	((c:___awdiv@counter))^00h,c
	line	25
	
l2122:
	
	btfss	((c:___awdiv@divisor+1))^00h,c,(15)&7
	goto	u941
	goto	u940
u941:
	goto	l2120
u940:
	line	30
	
l2124:
	bcf	status,0
	rlcf	((c:___awdiv@quotient))^00h,c
	rlcf	((c:___awdiv@quotient+1))^00h,c
	line	31
	
l2126:
		movf	((c:___awdiv@divisor))^00h,c,w
	subwf	((c:___awdiv@dividend))^00h,c,w
	movf	((c:___awdiv@divisor+1))^00h,c,w
	subwfb	((c:___awdiv@dividend+1))^00h,c,w
	btfss	status,0
	goto	u951
	goto	u950

u951:
	goto	l2132
u950:
	line	32
	
l2128:
	movf	((c:___awdiv@divisor))^00h,c,w
	subwf	((c:___awdiv@dividend))^00h,c
	movf	((c:___awdiv@divisor+1))^00h,c,w
	subwfb	((c:___awdiv@dividend+1))^00h,c
	line	33
	
l2130:
	bsf	(0+(0/8)+(c:___awdiv@quotient))^00h,c,(0)&7
	line	35
	
l2132:
	bcf	status,0
	rrcf	((c:___awdiv@divisor+1))^00h,c
	rrcf	((c:___awdiv@divisor))^00h,c
	line	36
	
l2134:
	decfsz	((c:___awdiv@counter))^00h,c
	
	goto	l2124
	line	38
	
l2136:
	movf	((c:___awdiv@sign))^00h,c,w
	btfsc	status,2
	goto	u961
	goto	u960
u961:
	goto	l2140
u960:
	line	39
	
l2138:
	negf	((c:___awdiv@quotient))^00h,c
	comf	((c:___awdiv@quotient+1))^00h,c
	btfsc	status,0
	incf	((c:___awdiv@quotient+1))^00h,c
	line	40
	
l2140:
	movff	(c:___awdiv@quotient),(c:?___awdiv)
	movff	(c:___awdiv@quotient+1),(c:?___awdiv+1)
	line	41
	
l790:
	return	;funcret
	callstack 0
GLOBAL	__end_of___awdiv
	__end_of___awdiv:
	signat	___awdiv,8314
	global	_RTC_GetRawSeconds

;; *************** function _RTC_GetRawSeconds *****************
;; Defined at:
;;		line 219 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text23,class=CODE,space=0,reloc=2,group=0
	file	"rtc.c"
	line	219
global __ptext23
__ptext23:
psect	text23
	file	"rtc.c"
	line	219
	
_RTC_GetRawSeconds:
;incstack = 0
	callstack 28
	line	221
	
l2298:
;rtc.c: 221:     if (!rtcReady) return 255;
	movf	((c:_rtcReady))^00h,c,w
	btfss	status,2
	goto	u1141
	goto	u1140
u1141:
	goto	l2304
u1140:
	
l2300:
	movlw	(0FFh)&0ffh
	goto	l349
	line	222
	
l2304:
;rtc.c: 222:     return rtc.second;
	movf	((c:_rtc))^00h,c,w
	line	223
	
l349:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_GetRawSeconds
	__end_of_RTC_GetRawSeconds:
	signat	_RTC_GetRawSeconds,89
	global	_LCD_PrintTemperature

;; *************** function _LCD_PrintTemperature *****************
;; Defined at:
;;		line 112 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  temp10          2   16[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_LCD_Char
;;		_LCD_Print
;;		___lwdiv
;;		___lwmod
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text24,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	112
global __ptext24
__ptext24:
psect	text24
	file	"lcd.c"
	line	112
	
_LCD_PrintTemperature:
;incstack = 0
	callstack 27
	line	114
	
l2256:
;lcd.c: 112: void LCD_PrintTemperature(unsigned int temp10);lcd.c: 113: {;lcd.c: 114:     LCD_Print("Temp: ");
		movlw	low(STR_1)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	115
	
l2258:
;lcd.c: 115:     LCD_Char((char)((temp10 / 100) + '0'));
	movff	(c:LCD_PrintTemperature@temp10),(c:___lwdiv@dividend)
	movff	(c:LCD_PrintTemperature@temp10+1),(c:___lwdiv@dividend+1)
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(064h)
	movwf	((c:___lwdiv@divisor))^00h,c
	call	___lwdiv	;wreg free
	movf	(0+?___lwdiv)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	116
	
l2260:
;lcd.c: 116:     LCD_Char((char)(((temp10 / 10) % 10) + '0'));
	clrf	((c:___lwdiv@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwdiv@divisor))^00h,c
	movff	(c:LCD_PrintTemperature@temp10),(c:___lwdiv@dividend)
	movff	(c:LCD_PrintTemperature@temp10+1),(c:___lwdiv@dividend+1)
	call	___lwdiv	;wreg free
	movff	0+?___lwdiv,(c:___lwmod@dividend)
	movff	1+?___lwdiv,(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	117
	
l2262:
;lcd.c: 117:     LCD_Char('.');
	movlw	(02Eh)&0ffh
	
	call	_LCD_Char
	line	118
	
l2264:
;lcd.c: 118:     LCD_Char((char)((temp10 % 10) + '0'));
	movff	(c:LCD_PrintTemperature@temp10),(c:___lwmod@dividend)
	movff	(c:LCD_PrintTemperature@temp10+1),(c:___lwmod@dividend+1)
	clrf	((c:___lwmod@divisor+1))^00h,c
	movlw	low(0Ah)
	movwf	((c:___lwmod@divisor))^00h,c
	call	___lwmod	;wreg free
	movf	(0+?___lwmod)^00h,c,w
	addlw	low(030h)
	
	call	_LCD_Char
	line	119
	
l2266:
;lcd.c: 119:     LCD_Char((char)223);
	movlw	(0DFh)&0ffh
	
	call	_LCD_Char
	line	120
	
l2268:
;lcd.c: 120:     LCD_Char('C');
	movlw	(043h)&0ffh
	
	call	_LCD_Char
	line	121
;lcd.c: 121:     LCD_Print(" ");
		movlw	low(STR_2)
	movwf	((c:LCD_Print@text))^00h,c

	call	_LCD_Print	;wreg free
	line	122
	
l146:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_PrintTemperature
	__end_of_LCD_PrintTemperature:
	signat	_LCD_PrintTemperature,4217
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    7[COMRAM] unsigned int 
;;  divisor         2    9[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1   11[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    7[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         5       0       0       0       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_SevenSeg_Task
;;		_LCD_PrintTemperature
;; This function uses a non-reentrant model
;;
psect	text25,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwmod.c"
	line	7
global __ptext25
__ptext25:
psect	text25
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwmod.c"
	line	7
	
___lwmod:
;incstack = 0
	callstack 27
	line	12
	
l2222:
	movf	((c:___lwmod@divisor))^00h,c,w
iorwf	((c:___lwmod@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u1071
	goto	u1070

u1071:
	goto	l1060
u1070:
	line	13
	
l2224:
	movlw	low(01h)
	movwf	((c:___lwmod@counter))^00h,c
	line	14
	goto	l2228
	line	15
	
l2226:
	bcf	status,0
	rlcf	((c:___lwmod@divisor))^00h,c
	rlcf	((c:___lwmod@divisor+1))^00h,c
	line	16
	incf	((c:___lwmod@counter))^00h,c
	line	14
	
l2228:
	
	btfss	((c:___lwmod@divisor+1))^00h,c,(15)&7
	goto	u1081
	goto	u1080
u1081:
	goto	l2226
u1080:
	line	19
	
l2230:
		movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c,w
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c,w
	btfss	status,0
	goto	u1091
	goto	u1090

u1091:
	goto	l2234
u1090:
	line	20
	
l2232:
	movf	((c:___lwmod@divisor))^00h,c,w
	subwf	((c:___lwmod@dividend))^00h,c
	movf	((c:___lwmod@divisor+1))^00h,c,w
	subwfb	((c:___lwmod@dividend+1))^00h,c
	line	21
	
l2234:
	bcf	status,0
	rrcf	((c:___lwmod@divisor+1))^00h,c
	rrcf	((c:___lwmod@divisor))^00h,c
	line	22
	
l2236:
	decfsz	((c:___lwmod@counter))^00h,c
	
	goto	l2230
	line	23
	
l1060:
	line	24
	movff	(c:___lwmod@dividend),(c:?___lwmod)
	movff	(c:___lwmod@dividend+1),(c:?___lwmod+1)
	line	25
	
l1067:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
	global	___lwdiv

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 7 in file "C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  dividend        2    0[COMRAM] unsigned int 
;;  divisor         2    2[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    4[COMRAM] unsigned int 
;;  counter         1    6[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         4       0       0       0       0       0       0
;;      Locals:         3       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_SevenSeg_Task
;;		_LCD_PrintTemperature
;; This function uses a non-reentrant model
;;
psect	text26,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwdiv.c"
	line	7
global __ptext26
__ptext26:
psect	text26
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\lwdiv.c"
	line	7
	
___lwdiv:
;incstack = 0
	callstack 27
	line	13
	
l2200:
	clrf	((c:___lwdiv@quotient+1))^00h,c
	movlw	low(0)
	movwf	((c:___lwdiv@quotient))^00h,c
	line	14
	
l2202:
	movf	((c:___lwdiv@divisor))^00h,c,w
iorwf	((c:___lwdiv@divisor+1))^00h,c,w
	btfsc	status,2
	goto	u1041
	goto	u1040

u1041:
	goto	l1050
u1040:
	line	15
	
l2204:
	movlw	low(01h)
	movwf	((c:___lwdiv@counter))^00h,c
	line	16
	goto	l2208
	line	17
	
l2206:
	bcf	status,0
	rlcf	((c:___lwdiv@divisor))^00h,c
	rlcf	((c:___lwdiv@divisor+1))^00h,c
	line	18
	incf	((c:___lwdiv@counter))^00h,c
	line	16
	
l2208:
	
	btfss	((c:___lwdiv@divisor+1))^00h,c,(15)&7
	goto	u1051
	goto	u1050
u1051:
	goto	l2206
u1050:
	line	21
	
l2210:
	bcf	status,0
	rlcf	((c:___lwdiv@quotient))^00h,c
	rlcf	((c:___lwdiv@quotient+1))^00h,c
	line	22
	
l2212:
		movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c,w
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c,w
	btfss	status,0
	goto	u1061
	goto	u1060

u1061:
	goto	l2218
u1060:
	line	23
	
l2214:
	movf	((c:___lwdiv@divisor))^00h,c,w
	subwf	((c:___lwdiv@dividend))^00h,c
	movf	((c:___lwdiv@divisor+1))^00h,c,w
	subwfb	((c:___lwdiv@dividend+1))^00h,c
	line	24
	
l2216:
	bsf	(0+(0/8)+(c:___lwdiv@quotient))^00h,c,(0)&7
	line	26
	
l2218:
	bcf	status,0
	rrcf	((c:___lwdiv@divisor+1))^00h,c
	rrcf	((c:___lwdiv@divisor))^00h,c
	line	27
	
l2220:
	decfsz	((c:___lwdiv@counter))^00h,c
	
	goto	l2210
	line	28
	
l1050:
	line	29
	movff	(c:___lwdiv@quotient),(c:?___lwdiv)
	movff	(c:___lwdiv@quotient+1),(c:?___lwdiv+1)
	line	30
	
l1057:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_LCD_Print

;; *************** function _LCD_Print *****************
;; Defined at:
;;		line 103 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  text            1   15[COMRAM] PTR const unsigned char 
;;		 -> STR_21(2), STR_20(12), STR_19(2), STR_18(13), 
;;		 -> STR_17(2), STR_16(13), STR_15(2), STR_14(4), 
;;		 -> STR_13(4), STR_12(8), STR_11(2), STR_10(12), 
;;		 -> STR_9(2), STR_8(10), STR_7(2), STR_6(11), 
;;		 -> STR_5(2), STR_4(9), STR_3(13), STR_2(2), 
;;		 -> STR_1(7), 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, tblptrl, tblptrh, tblptru, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         1       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Char
;; This function is called by:
;;		_LCD_PrintTemperature
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text27,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	103
global __ptext27
__ptext27:
psect	text27
	file	"lcd.c"
	line	103
	
_LCD_Print:
;incstack = 0
	callstack 27
	line	105
	
l2182:
;lcd.c: 103: void LCD_Print(const char *text);lcd.c: 104: {;lcd.c: 105:     while (*text)
	goto	l2188
	line	107
	
l2184:
;lcd.c: 106:     {;lcd.c: 107:         LCD_Char(*text);
	movff	(c:LCD_Print@text),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	
	call	_LCD_Char
	line	108
	
l2186:
;lcd.c: 108:         text++;
	incf	((c:LCD_Print@text))^00h,c
	line	105
	
l2188:
;lcd.c: 105:     while (*text)
	movff	(c:LCD_Print@text),tblptrl
	if	1	;There is more than 1 active tblptr byte
	global __smallconst
movlw	high(__smallconst)
	movwf	tblptrh
	endif
	if	0	;tblptru may be non-zero
	clrf	tblptru
	endif
	if	0	;tblptru may be non-zero
	movlw	low highword(__smallconst)
	movwf	tblptru
	endif
	tblrd	*
	
	movf	tablat,w
	iorlw	0
	btfss	status,2
	goto	u1031
	goto	u1030
u1031:
	goto	l2184
u1030:
	line	110
	
l143:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Print
	__end_of_LCD_Print:
	signat	_LCD_Print,4217
	global	_LCD_Char

;; *************** function _LCD_Char *****************
;; Defined at:
;;		line 49 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  c               1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  c               1   14[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Send
;; This function is called by:
;;		_LCD_Print
;;		_LCD_PrintTemperature
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text28,class=CODE,space=0,reloc=2,group=0
	line	49
global __ptext28
__ptext28:
psect	text28
	file	"lcd.c"
	line	49
	
_LCD_Char:
;incstack = 0
	callstack 26
;LCD_Char@c stored from wreg
	line	51
	movwf	((c:LCD_Char@c))^00h,c
	
l2098:
;lcd.c: 49: void LCD_Char(char c);lcd.c: 50: {;lcd.c: 51:     LCD_Send((unsigned char)c, 1);
	movlw	low(01h)
	movwf	((c:LCD_Send@rs))^00h,c
	movf	((c:LCD_Char@c))^00h,c,w
	
	call	_LCD_Send
	line	52
	
l126:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Char
	__end_of_LCD_Char:
	signat	_LCD_Char,4217
	global	_LCD_Goto

;; *************** function _LCD_Goto *****************
;; Defined at:
;;		line 87 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  row             1    wreg     unsigned char 
;;  col             1    5[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  row             1    6[COMRAM] unsigned char 
;;  base            1    7[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         1       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         3       0       0       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_LCD_Cmd
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text29,class=CODE,space=0,reloc=2,group=0
	line	87
global __ptext29
__ptext29:
psect	text29
	file	"lcd.c"
	line	87
	
_LCD_Goto:
;incstack = 0
	callstack 27
;LCD_Goto@row stored from wreg
	line	91
	movwf	((c:LCD_Goto@row))^00h,c
	
l2248:
;lcd.c: 87: void LCD_Goto(unsigned char row, unsigned char col);lcd.c: 88: {;lcd.c: 89:     unsigned char base;;lcd.c: 91:     if (row == 0)
	movf	((c:LCD_Goto@row))^00h,c,w
	btfss	status,2
	goto	u1111
	goto	u1110
u1111:
	goto	l2252
u1110:
	line	93
	
l2250:
;lcd.c: 92:     {;lcd.c: 93:         base = 0x00;
	clrf	((c:LCD_Goto@base))^00h,c
	line	94
;lcd.c: 94:     }
	goto	l2254
	line	97
	
l2252:
;lcd.c: 96:     {;lcd.c: 97:         base = 0x40;
	movlw	low(040h)
	movwf	((c:LCD_Goto@base))^00h,c
	line	100
	
l2254:
;lcd.c: 100:     LCD_Cmd(0x80 | (base + col));
	movf	((c:LCD_Goto@base))^00h,c,w
	addwf	((c:LCD_Goto@col))^00h,c,w
	iorlw	low(080h)
	
	call	_LCD_Cmd
	line	101
	
l137:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Goto
	__end_of_LCD_Goto:
	signat	_LCD_Goto,8313
	global	_Heating_IsOn

;; *************** function _Heating_IsOn *****************
;; Defined at:
;;		line 69 in file "heating.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text30,class=CODE,space=0,reloc=2,group=0
	file	"heating.c"
	line	69
global __ptext30
__ptext30:
psect	text30
	file	"heating.c"
	line	69
	
_Heating_IsOn:
;incstack = 0
	callstack 28
	line	71
	
l2294:
;heating.c: 71:     return heatingOn;
	movf	((c:_heatingOn))^00h,c,w
	line	72
	
l268:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Heating_IsOn
	__end_of_Heating_IsOn:
	signat	_Heating_IsOn,89
	global	_Button_ModePressed

;; *************** function _Button_ModePressed *****************
;; Defined at:
;;		line 47 in file "buttons.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text31,class=CODE,space=0,reloc=2,group=0
	file	"buttons.c"
	line	47
global __ptext31
__ptext31:
psect	text31
	file	"buttons.c"
	line	47
	
_Button_ModePressed:
;incstack = 0
	callstack 28
	line	49
	
l2270:
;buttons.c: 49:     if (modeEvent)
	movf	((c:_modeEvent))^00h,c,w
	btfsc	status,2
	goto	u1121
	goto	u1120
u1121:
	goto	l2278
u1120:
	line	51
	
l2272:
;buttons.c: 50:     {;buttons.c: 51:         modeEvent = 0;
	clrf	((c:_modeEvent))^00h,c
	line	52
	
l2274:
;buttons.c: 52:         return 1;
	movlw	(01h)&0ffh
	goto	l172
	line	55
	
l2278:
;buttons.c: 55:     return 0;
	movlw	(0)&0ffh
	line	56
	
l172:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Button_ModePressed
	__end_of_Button_ModePressed:
	signat	_Button_ModePressed,89
	global	_Button_AdjustPressed

;; *************** function _Button_AdjustPressed *****************
;; Defined at:
;;		line 58 in file "buttons.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text32,class=CODE,space=0,reloc=2,group=0
	line	58
global __ptext32
__ptext32:
psect	text32
	file	"buttons.c"
	line	58
	
_Button_AdjustPressed:
;incstack = 0
	callstack 28
	line	60
	
l2282:
;buttons.c: 60:     if (adjustEvent)
	movf	((c:_adjustEvent))^00h,c,w
	btfsc	status,2
	goto	u1131
	goto	u1130
u1131:
	goto	l2290
u1130:
	line	62
	
l2284:
;buttons.c: 61:     {;buttons.c: 62:         adjustEvent = 0;
	clrf	((c:_adjustEvent))^00h,c
	line	63
	
l2286:
;buttons.c: 63:         return 1;
	movlw	(01h)&0ffh
	goto	l176
	line	66
	
l2290:
;buttons.c: 66:     return 0;
	movlw	(0)&0ffh
	line	67
	
l176:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Button_AdjustPressed
	__end_of_Button_AdjustPressed:
	signat	_Button_AdjustPressed,89
	global	_Menu_Init

;; *************** function _Menu_Init *****************
;; Defined at:
;;		line 18 in file "menu.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_LCD_Clear
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text33,class=CODE,space=0,reloc=2,group=0
	file	"menu.c"
	line	18
global __ptext33
__ptext33:
psect	text33
	file	"menu.c"
	line	18
	
_Menu_Init:
;incstack = 0
	callstack 27
	line	20
	
l2468:
;menu.c: 20:     LCD_Clear();
	call	_LCD_Clear	;wreg free
	line	21
	
l203:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Menu_Init
	__end_of_Menu_Init:
	signat	_Menu_Init,89
	global	_LCD_Clear

;; *************** function _LCD_Clear *****************
;; Defined at:
;;		line 81 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Cmd
;; This function is called by:
;;		_Menu_Init
;;		_Menu_Task
;; This function uses a non-reentrant model
;;
psect	text34,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	81
global __ptext34
__ptext34:
psect	text34
	file	"lcd.c"
	line	81
	
_LCD_Clear:
;incstack = 0
	callstack 28
	line	83
	
l2244:
;lcd.c: 83:     LCD_Cmd(0x01);
	movlw	(01h)&0ffh
	
	call	_LCD_Cmd
	line	84
	
l2246:
;lcd.c: 84:     _delay((unsigned long)((2)*(8000000UL/4000.0)));
	asmopt push
asmopt off
movlw	6
movwf	(??_LCD_Clear+0)^00h,c
	movlw	48
u1607:
decfsz	wreg,f
	bra	u1607
	decfsz	(??_LCD_Clear+0)^00h,c,f
	bra	u1607
	nop2
asmopt pop

	line	85
	
l132:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Clear
	__end_of_LCD_Clear:
	signat	_LCD_Clear,89
	global	_LM35_ReadCelsius10

;; *************** function _LM35_ReadCelsius10 *****************
;; Defined at:
;;		line 34 in file "lm35.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  raw             2   14[COMRAM] unsigned int 
;; Return value:  Size  Location     Type
;;                  2   12[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_LM35_ReadRaw
;;		___lmul
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text35,class=CODE,space=0,reloc=2,group=0
	file	"lm35.c"
	line	34
global __ptext35
__ptext35:
psect	text35
	file	"lm35.c"
	line	34
	
_LM35_ReadCelsius10:
;incstack = 0
	callstack 28
	line	38
	
l2502:
;lm35.c: 36:     unsigned int raw;;lm35.c: 38:     raw = LM35_ReadRaw();
	call	_LM35_ReadRaw	;wreg free
	movff	0+?_LM35_ReadRaw,(c:LM35_ReadCelsius10@raw)
	movff	1+?_LM35_ReadRaw,(c:LM35_ReadCelsius10@raw+1)
	line	39
	
l2504:
;lm35.c: 39:     return (unsigned int)(((unsigned long)raw * 5000UL) / 1024UL);
	movff	(c:LM35_ReadCelsius10@raw),(c:___lmul@multiplier)
	movff	(c:LM35_ReadCelsius10@raw+1),(c:___lmul@multiplier+1)
	clrf	((c:___lmul@multiplier+2))^00h,c
	clrf	((c:___lmul@multiplier+3))^00h,c
	movlw	low(01388h)
	movwf	((c:___lmul@multiplicand))^00h,c
	movlw	high(01388h)
	movwf	((c:___lmul@multiplicand+1))^00h,c
	movlw	low highword(01388h)
	movwf	((c:___lmul@multiplicand+2))^00h,c
	movlw	high highword(01388h)
	movwf	((c:___lmul@multiplicand+3))^00h,c
	call	___lmul	;wreg free
	movlw	0Ah+1
	goto	u1420
u1425:
	bcf	status,0
	rrcf	(3+?___lmul)^00h,c
	rrcf	(2+?___lmul)^00h,c
	rrcf	(1+?___lmul)^00h,c
	rrcf	(0+?___lmul)^00h,c
u1420:
	decfsz	wreg
	goto	u1425
	movff	0+?___lmul,(c:?_LM35_ReadCelsius10)
	movff	1+?___lmul,(c:?_LM35_ReadCelsius10+1)
	line	40
	
l67:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LM35_ReadCelsius10
	__end_of_LM35_ReadCelsius10:
	signat	_LM35_ReadCelsius10,90
	global	___lmul

;; *************** function ___lmul *****************
;; Defined at:
;;		line 15 in file "C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\Umul32.c"
;; Parameters:    Size  Location     Type
;;  multiplier      4    0[COMRAM] unsigned long 
;;  multiplicand    4    4[COMRAM] unsigned long 
;; Auto vars:     Size  Location     Type
;;  product         4    8[COMRAM] unsigned long 
;; Return value:  Size  Location     Type
;;                  4    0[COMRAM] unsigned long 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         8       0       0       0       0       0       0
;;      Locals:         4       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:        12       0       0       0       0       0       0
;;Total ram usage:       12 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_LM35_ReadCelsius10
;; This function uses a non-reentrant model
;;
psect	text36,class=CODE,space=0,reloc=2,group=1
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\Umul32.c"
	line	15
global __ptext36
__ptext36:
psect	text36
	file	"C:\Program Files\Microchip\xc8\v4.00\pic\sources\c99\common\Umul32.c"
	line	15
	
___lmul:
;incstack = 0
	callstack 28
	line	119
	
l2404:
	movlw	low(0)
	movwf	((c:___lmul@product))^00h,c
	movlw	high(0)
	movwf	((c:___lmul@product+1))^00h,c
	movlw	low highword(0)
	movwf	((c:___lmul@product+2))^00h,c
	movlw	high highword(0)
	movwf	((c:___lmul@product+3))^00h,c
	line	121
	
l2406:
	
	btfss	((c:___lmul@multiplier))^00h,c,(0)&7
	goto	u1301
	goto	u1300
u1301:
	goto	l2410
u1300:
	line	122
	
l2408:
	movf	((c:___lmul@multiplicand))^00h,c,w
	addwf	((c:___lmul@product))^00h,c
	movf	((c:___lmul@multiplicand+1))^00h,c,w
	addwfc	((c:___lmul@product+1))^00h,c
	movf	((c:___lmul@multiplicand+2))^00h,c,w
	addwfc	((c:___lmul@product+2))^00h,c
	movf	((c:___lmul@multiplicand+3))^00h,c,w
	addwfc	((c:___lmul@product+3))^00h,c
	line	123
	
l2410:
	bcf	status,0
	rlcf	((c:___lmul@multiplicand))^00h,c
	rlcf	((c:___lmul@multiplicand+1))^00h,c
	rlcf	((c:___lmul@multiplicand+2))^00h,c
	rlcf	((c:___lmul@multiplicand+3))^00h,c
	line	124
	
l2412:
	bcf	status,0
	rrcf	((c:___lmul@multiplier+3))^00h,c
	rrcf	((c:___lmul@multiplier+2))^00h,c
	rrcf	((c:___lmul@multiplier+1))^00h,c
	rrcf	((c:___lmul@multiplier))^00h,c
	line	125
	movf	((c:___lmul@multiplier))^00h,c,w
iorwf	((c:___lmul@multiplier+1))^00h,c,w
iorwf	((c:___lmul@multiplier+2))^00h,c,w
iorwf	((c:___lmul@multiplier+3))^00h,c,w
	btfss	status,2
	goto	u1311
	goto	u1310

u1311:
	goto	l2406
u1310:
	
l460:
	line	128
	movff	(c:___lmul@product),(c:?___lmul)
	movff	(c:___lmul@product+1),(c:?___lmul+1)
	movff	(c:___lmul@product+2),(c:?___lmul+2)
	movff	(c:___lmul@product+3),(c:?___lmul+3)
	line	129
	
l461:
	return	;funcret
	callstack 0
GLOBAL	__end_of___lmul
	__end_of___lmul:
	signat	___lmul,8316
	global	_LM35_ReadRaw

;; *************** function _LM35_ReadRaw *****************
;; Defined at:
;;		line 24 in file "lm35.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  2    0[COMRAM] unsigned int 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:         4       0       0       0       0       0       0
;;Total ram usage:        4 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_LM35_ReadCelsius10
;; This function uses a non-reentrant model
;;
psect	text37,class=CODE,space=0,reloc=2,group=0
	file	"lm35.c"
	line	24
global __ptext37
__ptext37:
psect	text37
	file	"lm35.c"
	line	24
	
_LM35_ReadRaw:
;incstack = 0
	callstack 28
	line	26
	
l2238:
;lm35.c: 26:     ADCON0bits.GO = 1;
	bsf	((c:4034))^0f00h,c,1	;volatile
	line	29
;lm35.c: 28:     {;lm35.c: 29:     }
	
l61:
	line	27
;lm35.c: 27:     while (ADCON0bits.GO)
	btfsc	((c:4034))^0f00h,c,1	;volatile
	goto	u1101
	goto	u1100
u1101:
	goto	l61
u1100:
	line	31
	
l2240:
;lm35.c: 31:     return (((unsigned int)ADRESH << 8) | ADRESL);
	movf	((c:4036))^0f00h,c,w	;volatile
	movwf	(??_LM35_ReadRaw+0)^00h,c
	movf	((c:4035))^0f00h,c,w	;volatile
	movwf	((c:?_LM35_ReadRaw))^00h,c
	movff	??_LM35_ReadRaw+0,((c:?_LM35_ReadRaw+1))
	line	32
	
l64:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LM35_ReadRaw
	__end_of_LM35_ReadRaw:
	signat	_LM35_ReadRaw,90
	global	_LM35_Init

;; *************** function _LM35_Init *****************
;; Defined at:
;;		line 12 in file "lm35.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text38,class=CODE,space=0,reloc=2,group=0
	line	12
global __ptext38
__ptext38:
psect	text38
	file	"lm35.c"
	line	12
	
_LM35_Init:
;incstack = 0
	callstack 29
	line	14
	
l1638:
;lm35.c: 14:     OSCCONbits.SCS = 0;
	movlw	((0 & ((1<<2)-1))<<0)|not (((1<<2)-1)<<0)
	andwf	((c:4051))^0f00h,c	;volatile
	line	16
;lm35.c: 16:     ANSELE = 0x02;
	movlw	low(02h)
	movlb	15	; () banked
	movwf	((3900))&0ffh	;volatile
	line	17
	
l1640:; BSR set to: 15

;lm35.c: 17:     TRISEbits.TRISE1 = 1;
	bsf	((c:3990))^0f00h,c,1	;volatile
	line	19
	
l1642:; BSR set to: 15

;lm35.c: 19:     ADCON1 = 0x00;
	clrf	((c:4033))^0f00h,c	;volatile
	line	20
;lm35.c: 20:     ADCON2 = 0xAD;
	movlw	low(0ADh)
	movwf	((c:4032))^0f00h,c	;volatile
	line	21
;lm35.c: 21:     ADCON0 = 0x19;
	movlw	low(019h)
	movwf	((c:4034))^0f00h,c	;volatile
	line	22
	
l58:; BSR set to: 15

	return	;funcret
	callstack 0
GLOBAL	__end_of_LM35_Init
	__end_of_LM35_Init:
	signat	_LM35_Init,89
	global	_LCD_Init

;; *************** function _LCD_Init *****************
;; Defined at:
;;		line 54 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 5
;; This function calls:
;;		_LCD_Cmd
;;		_LCD_Nibble
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text39,class=CODE,space=0,reloc=2,group=0
	file	"lcd.c"
	line	54
global __ptext39
__ptext39:
psect	text39
	file	"lcd.c"
	line	54
	
_LCD_Init:; BSR set to: 15

;incstack = 0
	callstack 25
	line	56
	
l2414:
;lcd.c: 56:     ANSELB = 0x00;
	movlb	15	; () banked
	clrf	((3897))&0ffh	;volatile
	line	57
;lcd.c: 57:     TRISB = 0x00;
	clrf	((c:3987))^0f00h,c	;volatile
	line	58
;lcd.c: 58:     LATB = 0x00;
	clrf	((c:3978))^0f00h,c	;volatile
	line	60
	
l2416:; BSR set to: 15

;lcd.c: 60:     _delay((unsigned long)((50)*(8000000UL/4000.0)));
	asmopt push
asmopt off
movlw	130
movwf	(??_LCD_Init+0)^00h,c
	movlw	222
u1617:
decfsz	wreg,f
	bra	u1617
	decfsz	(??_LCD_Init+0)^00h,c,f
	bra	u1617
asmopt pop

	line	62
	
l2418:
;lcd.c: 62:     LCD_Nibble(0x03);
	movlw	(03h)&0ffh
	
	call	_LCD_Nibble
	line	63
	
l2420:
;lcd.c: 63:     _delay((unsigned long)((5)*(8000000UL/4000.0)));
	asmopt push
asmopt off
movlw	13
movwf	(??_LCD_Init+0)^00h,c
	movlw	252
u1627:
decfsz	wreg,f
	bra	u1627
	decfsz	(??_LCD_Init+0)^00h,c,f
	bra	u1627
asmopt pop

	line	65
;lcd.c: 65:     LCD_Nibble(0x03);
	movlw	(03h)&0ffh
	
	call	_LCD_Nibble
	line	66
	
l2422:
;lcd.c: 66:     _delay((unsigned long)((150)*(8000000UL/4000000.0)));
	asmopt push
asmopt off
	movlw	100
u1637:
decfsz	wreg,f
	bra	u1637
asmopt pop

	line	68
	
l2424:
;lcd.c: 68:     LCD_Nibble(0x03);
	movlw	(03h)&0ffh
	
	call	_LCD_Nibble
	line	69
;lcd.c: 69:     _delay((unsigned long)((150)*(8000000UL/4000000.0)));
	asmopt push
asmopt off
	movlw	100
u1647:
decfsz	wreg,f
	bra	u1647
asmopt pop

	line	71
	
l2426:
;lcd.c: 71:     LCD_Nibble(0x02);
	movlw	(02h)&0ffh
	
	call	_LCD_Nibble
	line	72
	
l2428:
;lcd.c: 72:     _delay((unsigned long)((150)*(8000000UL/4000000.0)));
	asmopt push
asmopt off
	movlw	100
u1657:
decfsz	wreg,f
	bra	u1657
asmopt pop

	line	74
;lcd.c: 74:     LCD_Cmd(0x28);
	movlw	(028h)&0ffh
	
	call	_LCD_Cmd
	line	75
;lcd.c: 75:     LCD_Cmd(0x0C);
	movlw	(0Ch)&0ffh
	
	call	_LCD_Cmd
	line	76
;lcd.c: 76:     LCD_Cmd(0x06);
	movlw	(06h)&0ffh
	
	call	_LCD_Cmd
	line	77
;lcd.c: 77:     LCD_Cmd(0x01);
	movlw	(01h)&0ffh
	
	call	_LCD_Cmd
	line	78
	
l2430:
;lcd.c: 78:     _delay((unsigned long)((2)*(8000000UL/4000.0)));
	asmopt push
asmopt off
movlw	6
movwf	(??_LCD_Init+0)^00h,c
	movlw	48
u1667:
decfsz	wreg,f
	bra	u1667
	decfsz	(??_LCD_Init+0)^00h,c,f
	bra	u1667
	nop2
asmopt pop

	line	79
	
l129:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Init
	__end_of_LCD_Init:
	signat	_LCD_Init,89
	global	_LCD_Cmd

;; *************** function _LCD_Cmd *****************
;; Defined at:
;;		line 44 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  cmd             1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  cmd             1    4[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         1       0       0       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Send
;; This function is called by:
;;		_LCD_Init
;;		_LCD_Clear
;;		_LCD_Goto
;; This function uses a non-reentrant model
;;
psect	text40,class=CODE,space=0,reloc=2,group=0
	line	44
global __ptext40
__ptext40:
psect	text40
	file	"lcd.c"
	line	44
	
_LCD_Cmd:
;incstack = 0
	callstack 27
;LCD_Cmd@cmd stored from wreg
	line	46
	movwf	((c:LCD_Cmd@cmd))^00h,c
	
l2180:
;lcd.c: 44: static void LCD_Cmd(unsigned char cmd);lcd.c: 45: {;lcd.c: 46:     LCD_Send(cmd, 0);
	movlw	low(0)
	movwf	((c:LCD_Send@rs))^00h,c
	movf	((c:LCD_Cmd@cmd))^00h,c,w
	
	call	_LCD_Send
	line	47
	
l123:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Cmd
	__end_of_LCD_Cmd:
	signat	_LCD_Cmd,4217
	global	_LCD_Send

;; *************** function _LCD_Send *****************
;; Defined at:
;;		line 31 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  value           1    wreg     unsigned char 
;;  rs              1    2[COMRAM] unsigned char 
;; Auto vars:     Size  Location     Type
;;  value           1    3[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         1       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Nibble
;; This function is called by:
;;		_LCD_Cmd
;;		_LCD_Char
;; This function uses a non-reentrant model
;;
psect	text41,class=CODE,space=0,reloc=2,group=0
	line	31
global __ptext41
__ptext41:
psect	text41
	file	"lcd.c"
	line	31
	
_LCD_Send:
;incstack = 0
	callstack 25
;LCD_Send@value stored from wreg
	line	33
	movwf	((c:LCD_Send@value))^00h,c
	
l2086:
;lcd.c: 31: static void LCD_Send(unsigned char value, unsigned char rs);lcd.c: 32: {;lcd.c: 33:     if (rs)
	movf	((c:LCD_Send@rs))^00h,c,w
	btfsc	status,2
	goto	u901
	goto	u900
u901:
	goto	l2090
u900:
	line	34
	
l2088:
;lcd.c: 34:         LATB |= 0x10;
	bsf	(0+(4/8)+(c:3978))^0f00h,c,(4)&7	;volatile
	goto	l2092
	line	36
	
l2090:
;lcd.c: 36:         LATB &= ~0x10;
	bcf	(0+(4/8)+(c:3978))^0f00h,c,(4)&7	;volatile
	line	38
	
l2092:
;lcd.c: 38:     LCD_Nibble(value >> 4);
	swapf	((c:LCD_Send@value))^00h,c,w
	andlw	(0ffh shr 4) & 0ffh
	
	call	_LCD_Nibble
	line	39
	
l2094:
;lcd.c: 39:     LCD_Nibble(value);
	movf	((c:LCD_Send@value))^00h,c,w
	
	call	_LCD_Nibble
	line	41
	
l2096:
;lcd.c: 41:     _delay((unsigned long)((50)*(8000000UL/4000000.0)));
	asmopt push
asmopt off
	movlw	33
u1677:
decfsz	wreg,f
	bra	u1677
	nop
asmopt pop

	line	42
	
l120:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Send
	__end_of_LCD_Send:
	signat	_LCD_Send,8313
	global	_LCD_Nibble

;; *************** function _LCD_Nibble *****************
;; Defined at:
;;		line 25 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;  n               1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  n               1    1[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         1       0       0       0       0       0       0
;;      Temps:          1       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		_LCD_Strobe
;; This function is called by:
;;		_LCD_Send
;;		_LCD_Init
;; This function uses a non-reentrant model
;;
psect	text42,class=CODE,space=0,reloc=2,group=0
	line	25
global __ptext42
__ptext42:
psect	text42
	file	"lcd.c"
	line	25
	
_LCD_Nibble:
;incstack = 0
	callstack 24
;LCD_Nibble@n stored from wreg
	line	27
	movwf	((c:LCD_Nibble@n))^00h,c
	
l2082:
;lcd.c: 25: static void LCD_Nibble(unsigned char n);lcd.c: 26: {;lcd.c: 27:     LATB = (LATB & ~0x0F) | (n & 0x0F);
	movff	(c:LCD_Nibble@n),??_LCD_Nibble+0
	movlw	0Fh
	andwf	(??_LCD_Nibble+0)^00h,c
	movf	((c:3978))^0f00h,c,w	;volatile
	andlw	low(0F0h)
	iorwf	(??_LCD_Nibble+0)^00h,c,w
	movwf	((c:3978))^0f00h,c	;volatile
	line	28
	
l2084:
;lcd.c: 28:     LCD_Strobe();
	call	_LCD_Strobe	;wreg free
	line	29
	
l115:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Nibble
	__end_of_LCD_Nibble:
	signat	_LCD_Nibble,4217
	global	_LCD_Strobe

;; *************** function _LCD_Strobe *****************
;; Defined at:
;;		line 17 in file "lcd.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_LCD_Nibble
;; This function uses a non-reentrant model
;;
psect	text43,class=CODE,space=0,reloc=2,group=0
	line	17
global __ptext43
__ptext43:
psect	text43
	file	"lcd.c"
	line	17
	
_LCD_Strobe:
;incstack = 0
	callstack 23
	line	19
	
l2076:
;lcd.c: 19:     LATB |= 0x20;
	bsf	(0+(5/8)+(c:3978))^0f00h,c,(5)&7	;volatile
	line	20
	
l2078:
;lcd.c: 20:     _delay((unsigned long)((2)*(8000000UL/4000000.0)));
		asmopt push
	asmopt off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	asmopt pop

	line	21
;lcd.c: 21:     LATB &= ~0x20;
	bcf	(0+(5/8)+(c:3978))^0f00h,c,(5)&7	;volatile
	line	22
	
l2080:
;lcd.c: 22:     _delay((unsigned long)((2)*(8000000UL/4000000.0)));
		asmopt push
	asmopt off
	nop2	;2 cycle nop
	nop2	;2 cycle nop
	asmopt pop

	line	23
	
l112:
	return	;funcret
	callstack 0
GLOBAL	__end_of_LCD_Strobe
	__end_of_LCD_Strobe:
	signat	_LCD_Strobe,89
	global	_Heating_Update

;; *************** function _Heating_Update *****************
;; Defined at:
;;		line 42 in file "heating.c"
;; Parameters:    Size  Location     Type
;;  currentTemp1    2   13[COMRAM] unsigned int 
;; Auto vars:     Size  Location     Type
;;  targetTemp10    2   15[COMRAM] unsigned int 
;;  targetC         1   19[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         5       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         7       0       0       0       0       0       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 3
;; This function calls:
;;		_Heating_IsDaytime
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text44,class=CODE,space=0,reloc=2,group=0
	file	"heating.c"
	line	42
global __ptext44
__ptext44:
psect	text44
	file	"heating.c"
	line	42
	
_Heating_Update:
;incstack = 0
	callstack 27
	line	47
	
l2514:
;heating.c: 42: void Heating_Update(unsigned int currentTemp10);heating.c: 43: {;heating.c: 44:     unsigned char targetC;;heating.c: 45:     unsigned int targetTemp10;;heating.c: 47:     if (!settings.heatingEnabled)
	movf	(0+((c:_settings)+06h))^00h,c,w
	btfss	status,2
	goto	u1441
	goto	u1440
u1441:
	goto	l2518
u1440:
	line	49
	
l2516:
;heating.c: 48:     {;heating.c: 49:         heatingOn = 0;
	clrf	((c:_heatingOn))^00h,c
	line	50
;heating.c: 50:         LATCbits.LATC0 = 0;
	bcf	((c:3979))^0f00h,c,0	;volatile
	line	51
;heating.c: 51:         return;
	goto	l259
	line	54
	
l2518:
;heating.c: 54:     targetC = Heating_IsDaytime() ? settings.dayTemp : settings.nightTemp;
	call	_Heating_IsDaytime	;wreg free
	iorlw	0
	btfss	status,2
	goto	u1451
	goto	u1450
u1451:
	goto	l261
u1450:
	
l2520:
	movff	0+((c:_settings)+01h),(c:_Heating_Update$743)
	clrf	((c:_Heating_Update$743+1))^00h,c
	goto	l263
	
l261:
	movff	(c:_settings),(c:_Heating_Update$743)
	clrf	((c:_Heating_Update$743+1))^00h,c
	
l263:
	movff	(c:_Heating_Update$743),(c:Heating_Update@targetC)
	line	55
	
l2522:
;heating.c: 55:     targetTemp10 = (unsigned int)targetC * 10U;
	movf	((c:Heating_Update@targetC))^00h,c,w
	mullw	0Ah
	movff	prodl,(c:Heating_Update@targetTemp10)
	movff	prodh,(c:Heating_Update@targetTemp10+1)
	line	57
	
l2524:
;heating.c: 57:     if (currentTemp10 < targetTemp10)
		movf	((c:Heating_Update@targetTemp10))^00h,c,w
	subwf	((c:Heating_Update@currentTemp10))^00h,c,w
	movf	((c:Heating_Update@targetTemp10+1))^00h,c,w
	subwfb	((c:Heating_Update@currentTemp10+1))^00h,c,w
	btfsc	status,0
	goto	u1461
	goto	u1460

u1461:
	goto	l264
u1460:
	line	59
	
l2526:
;heating.c: 58:     {;heating.c: 59:         heatingOn = 1;
	movlw	low(01h)
	movwf	((c:_heatingOn))^00h,c
	line	60
	
l2528:
;heating.c: 60:         LATCbits.LATC0 = 1;
	bsf	((c:3979))^0f00h,c,0	;volatile
	line	61
;heating.c: 61:     }
	goto	l259
	line	62
;heating.c: 62:     else
	
l264:
	line	64
;heating.c: 63:     {;heating.c: 64:         heatingOn = 0;
	clrf	((c:_heatingOn))^00h,c
	line	65
;heating.c: 65:         LATCbits.LATC0 = 0;
	bcf	((c:3979))^0f00h,c,0	;volatile
	line	67
	
l259:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Heating_Update
	__end_of_Heating_Update:
	signat	_Heating_Update,4217
	global	_Heating_IsDaytime

;; *************** function _Heating_IsDaytime *****************
;; Defined at:
;;		line 16 in file "heating.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  curMin          2   11[COMRAM] unsigned int 
;;  nightStart      2    9[COMRAM] unsigned int 
;;  dayStart        2    7[COMRAM] unsigned int 
;;  now             1    6[COMRAM] PTR struct .
;;		 -> rtc(7), 
;; Return value:  Size  Location     Type
;;                  1    wreg      unsigned char 
;; Registers used:
;;		wreg, fsr2l, fsr2h, status,2, status,0, prodl, prodh, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         9       0       0       0       0       0       0
;;      Temps:          2       0       0       0       0       0       0
;;      Totals:        11       0       0       0       0       0       0
;;Total ram usage:       11 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 2
;; This function calls:
;;		_RTC_GetTime
;; This function is called by:
;;		_Heating_Update
;; This function uses a non-reentrant model
;;
psect	text45,class=CODE,space=0,reloc=2,group=0
	line	16
global __ptext45
__ptext45:
psect	text45
	file	"heating.c"
	line	16
	
_Heating_IsDaytime:
;incstack = 0
	callstack 27
	line	18
	
l2308:
;heating.c: 18:     RTC_TIME *now = RTC_GetTime();
	call	_RTC_GetTime	;wreg free
	movwf	((c:Heating_IsDaytime@now))^00h,c
	line	19
	
l2310:
;heating.c: 19:     unsigned int curMin = (unsigned int)now->hour * 60U + now->minute;
	movf	((c:Heating_IsDaytime@now))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(01h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Heating_IsDaytime+0)^00h,c
	movf	((c:Heating_IsDaytime@now))^00h,c,w
	movwf	fsr2l
	clrf	fsr2h
	movlw	low(02h)
	addwf	fsr2l

	movf	indf2,w
	movwf	(??_Heating_IsDaytime+1)^00h,c
	movf	((??_Heating_IsDaytime+1))^00h,c,w
	mullw	03Ch
	movf	((??_Heating_IsDaytime+0))^00h,c,w
	addwf	(prodl)^0f00h,c,w
	movwf	((c:Heating_IsDaytime@curMin))^00h,c
	movlw	0
	addwfc	(prodh)^0f00h,c,w
	movwf	1+((c:Heating_IsDaytime@curMin))^00h,c
	line	20
	
l2312:
;heating.c: 20:     unsigned int dayStart = (unsigned int)settings.dayHour * 60U + settings.dayMinute;
	movf	(0+((c:_settings)+02h))^00h,c,w
	mullw	03Ch
	movf	(0+((c:_settings)+03h))^00h,c,w
	addwf	(prodl)^0f00h,c,w
	movwf	((c:Heating_IsDaytime@dayStart))^00h,c
	movlw	0
	addwfc	(prodh)^0f00h,c,w
	movwf	1+((c:Heating_IsDaytime@dayStart))^00h,c
	line	21
	
l2314:
;heating.c: 21:     unsigned int nightStart = (unsigned int)settings.nightHour * 60U + settings.nightMinute;
	movf	(0+((c:_settings)+04h))^00h,c,w
	mullw	03Ch
	movf	(0+((c:_settings)+05h))^00h,c,w
	addwf	(prodl)^0f00h,c,w
	movwf	((c:Heating_IsDaytime@nightStart))^00h,c
	movlw	0
	addwfc	(prodh)^0f00h,c,w
	movwf	1+((c:Heating_IsDaytime@nightStart))^00h,c
	line	23
	
l2316:
;heating.c: 23:     if (dayStart <= nightStart)
		movf	((c:Heating_IsDaytime@dayStart))^00h,c,w
	subwf	((c:Heating_IsDaytime@nightStart))^00h,c,w
	movf	((c:Heating_IsDaytime@dayStart+1))^00h,c,w
	subwfb	((c:Heating_IsDaytime@nightStart+1))^00h,c,w
	btfss	status,0
	goto	u1151
	goto	u1150

u1151:
	goto	l2330
u1150:
	line	25
	
l2318:
;heating.c: 24:     {;heating.c: 25:         return (curMin >= dayStart && curMin < nightStart) ? 1U : 0U;
	clrf	((c:_Heating_IsDaytime$719))^00h,c
	
l2320:
		movf	((c:Heating_IsDaytime@dayStart))^00h,c,w
	subwf	((c:Heating_IsDaytime@curMin))^00h,c,w
	movf	((c:Heating_IsDaytime@dayStart+1))^00h,c,w
	subwfb	((c:Heating_IsDaytime@curMin+1))^00h,c,w
	btfss	status,0
	goto	u1161
	goto	u1160

u1161:
	goto	l248
u1160:
	
l2322:
		movf	((c:Heating_IsDaytime@nightStart))^00h,c,w
	subwf	((c:Heating_IsDaytime@curMin))^00h,c,w
	movf	((c:Heating_IsDaytime@nightStart+1))^00h,c,w
	subwfb	((c:Heating_IsDaytime@curMin+1))^00h,c,w
	btfsc	status,0
	goto	u1171
	goto	u1170

u1171:
	goto	l248
u1170:
	
l2324:
	movlw	low(01h)
	movwf	((c:_Heating_IsDaytime$719))^00h,c
	
l248:
	movf	((c:_Heating_IsDaytime$719))^00h,c,w
	goto	l249
	line	30
	
l2330:
;heating.c: 28:     {;heating.c: 30:         return (curMin >= dayStart || curMin < nightStart) ? 1U : 0U;
	movlw	low(01h)
	movwf	((c:_Heating_IsDaytime$720))^00h,c
	
l2332:
		movf	((c:Heating_IsDaytime@dayStart))^00h,c,w
	subwf	((c:Heating_IsDaytime@curMin))^00h,c,w
	movf	((c:Heating_IsDaytime@dayStart+1))^00h,c,w
	subwfb	((c:Heating_IsDaytime@curMin+1))^00h,c,w
	btfsc	status,0
	goto	u1181
	goto	u1180

u1181:
	goto	l2338
u1180:
	
l2334:
		movf	((c:Heating_IsDaytime@nightStart))^00h,c,w
	subwf	((c:Heating_IsDaytime@curMin))^00h,c,w
	movf	((c:Heating_IsDaytime@nightStart+1))^00h,c,w
	subwfb	((c:Heating_IsDaytime@curMin+1))^00h,c,w
	btfss	status,0
	goto	u1191
	goto	u1190

u1191:
	goto	l2338
u1190:
	
l2336:
	clrf	((c:_Heating_IsDaytime$720))^00h,c
	
l2338:
	movf	((c:_Heating_IsDaytime$720))^00h,c,w
	line	32
	
l249:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Heating_IsDaytime
	__end_of_Heating_IsDaytime:
	signat	_Heating_IsDaytime,89
	global	_RTC_GetTime

;; *************** function _RTC_GetTime *****************
;; Defined at:
;;		line 214 in file "rtc.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    0[COMRAM] PTR struct .
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         2       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Menu_Task
;;		_Heating_IsDaytime
;; This function uses a non-reentrant model
;;
psect	text46,class=CODE,space=0,reloc=2,group=0
	file	"rtc.c"
	line	214
global __ptext46
__ptext46:
psect	text46
	file	"rtc.c"
	line	214
	
_RTC_GetTime:
;incstack = 0
	callstack 27
	line	216
	
l2190:
;rtc.c: 216:     return &rtc;
	movlw	(_rtc)&0ffh
	line	217
	
l345:
	return	;funcret
	callstack 0
GLOBAL	__end_of_RTC_GetTime
	__end_of_RTC_GetTime:
	signat	_RTC_GetTime,90
	global	_Heating_Init

;; *************** function _Heating_Init *****************
;; Defined at:
;;		line 34 in file "heating.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text47,class=CODE,space=0,reloc=2,group=0
	file	"heating.c"
	line	34
global __ptext47
__ptext47:
psect	text47
	file	"heating.c"
	line	34
	
_Heating_Init:
;incstack = 0
	callstack 29
	line	36
	
l1672:
;heating.c: 36:     ANSELC = 0x00;
	movlb	15	; () banked
	clrf	((3898))&0ffh	;volatile
	line	37
;heating.c: 37:     TRISCbits.TRISC0 = 0;
	bcf	((c:3988))^0f00h,c,0	;volatile
	line	38
;heating.c: 38:     LATCbits.LATC0 = 0;
	bcf	((c:3979))^0f00h,c,0	;volatile
	line	39
;heating.c: 39:     heatingOn = 0;
	clrf	((c:_heatingOn))^00h,c
	line	40
	
l255:; BSR set to: 15

	return	;funcret
	callstack 0
GLOBAL	__end_of_Heating_Init
	__end_of_Heating_Init:
	signat	_Heating_Init,89
	global	_Buttons_Task

;; *************** function _Buttons_Task *****************
;; Defined at:
;;		line 25 in file "buttons.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  adjustNow       1    1[COMRAM] unsigned char 
;;  modeNow         1    0[COMRAM] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         2       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         2       0       0       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text48,class=CODE,space=0,reloc=2,group=0
	file	"buttons.c"
	line	25
global __ptext48
__ptext48:
psect	text48
	file	"buttons.c"
	line	25
	
_Buttons_Task:; BSR set to: 15

;incstack = 0
	callstack 29
	line	30
	
l1712:
;buttons.c: 27:     unsigned char modeNow;;buttons.c: 28:     unsigned char adjustNow;;buttons.c: 30:     modeNow = PORTAbits.RA4;
	movlw	0
	btfsc	((c:3968))^0f00h,c,4	;volatile
	movlw	1
	movwf	((c:Buttons_Task@modeNow))^00h,c
	line	31
;buttons.c: 31:     adjustNow = PORTAbits.RA5;
	movlw	0
	btfsc	((c:3968))^0f00h,c,5	;volatile
	movlw	1
	movwf	((c:Buttons_Task@adjustNow))^00h,c
	line	33
	
l1714:
;buttons.c: 33:     if (prevMode == 1 && modeNow == 0)
		decf	((c:_prevMode))^00h,c,w
	btfss	status,2
	goto	u591
	goto	u590

u591:
	goto	l1720
u590:
	
l1716:
	movf	((c:Buttons_Task@modeNow))^00h,c,w
	btfss	status,2
	goto	u601
	goto	u600
u601:
	goto	l1720
u600:
	line	35
	
l1718:
;buttons.c: 34:     {;buttons.c: 35:         modeEvent = 1;
	movlw	low(01h)
	movwf	((c:_modeEvent))^00h,c
	line	38
	
l1720:
;buttons.c: 38:     if (prevAdjust == 1 && adjustNow == 0)
		decf	((c:_prevAdjust))^00h,c,w
	btfss	status,2
	goto	u611
	goto	u610

u611:
	goto	l1726
u610:
	
l1722:
	movf	((c:Buttons_Task@adjustNow))^00h,c,w
	btfss	status,2
	goto	u621
	goto	u620
u621:
	goto	l1726
u620:
	line	40
	
l1724:
;buttons.c: 39:     {;buttons.c: 40:         adjustEvent = 1;
	movlw	low(01h)
	movwf	((c:_adjustEvent))^00h,c
	line	43
	
l1726:
;buttons.c: 43:     prevMode = modeNow;
	movff	(c:Buttons_Task@modeNow),(c:_prevMode)
	line	44
	
l1728:
;buttons.c: 44:     prevAdjust = adjustNow;
	movff	(c:Buttons_Task@adjustNow),(c:_prevAdjust)
	line	45
	
l168:
	return	;funcret
	callstack 0
GLOBAL	__end_of_Buttons_Task
	__end_of_Buttons_Task:
	signat	_Buttons_Task,89
	global	_Buttons_Init

;; *************** function _Buttons_Init *****************
;; Defined at:
;;		line 18 in file "buttons.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		None
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; Hardware stack levels required when called: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text49,class=CODE,space=0,reloc=2,group=0
	line	18
global __ptext49
__ptext49:
psect	text49
	file	"buttons.c"
	line	18
	
_Buttons_Init:
;incstack = 0
	callstack 29
	line	20
	
l1670:
;buttons.c: 20:     ANSELA = 0x00;
	movlb	15	; () banked
	clrf	((3896))&0ffh	;volatile
	line	21
;buttons.c: 21:     TRISAbits.TRISA4 = 1;
	bsf	((c:3986))^0f00h,c,4	;volatile
	line	22
;buttons.c: 22:     TRISAbits.TRISA5 = 1;
	bsf	((c:3986))^0f00h,c,5	;volatile
	line	23
	
l163:; BSR set to: 15

	return	;funcret
	callstack 0
GLOBAL	__end_of_Buttons_Init
	__end_of_Buttons_Init:
	signat	_Buttons_Init,89
	global	_ISR

;; *************** function _ISR *****************
;; Defined at:
;;		line 48 in file "timer.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMRAM   BANK0   BANK1   BANK2   BANK3   BANK4   BANK5
;;      Params:         0       0       0       0       0       0       0
;;      Locals:         0       0       0       0       0       0       0
;;      Temps:          0       0       0       0       0       0       0
;;      Totals:         0       0       0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used: 1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		Interrupt level 2
;; This function uses a non-reentrant model
;;
psect	intcode,class=CODE,space=0,reloc=2
	file	"dist/default/production\test.X.production.s"
	line	#
global __pintcode
__pintcode:
psect	intcode
	file	"timer.c"
	line	48
	
_ISR:; BSR set to: 15

;incstack = 0
	callstack 23
	bsf int$flags,1,c ;set compiler interrupt flag (level 2)
	line	50
	
i2l2068:
;timer.c: 50:     if (INTCONbits.TMR0IE && INTCONbits.TMR0IF)
	btfss	((c:4082))^0f00h,c,5	;volatile
	goto	i2u88_41
	goto	i2u88_40
i2u88_41:
	goto	i2l446
i2u88_40:
	
i2l2070:
	btfss	((c:4082))^0f00h,c,2	;volatile
	goto	i2u89_41
	goto	i2u89_40
i2u89_41:
	goto	i2l446
i2u89_40:
	line	52
	
i2l2072:
;timer.c: 51:     {;timer.c: 52:         TMR0H = 0xF8;
	movlw	low(0F8h)
	movwf	((c:4055))^0f00h,c	;volatile
	line	53
;timer.c: 53:         TMR0L = 0x30;
	movlw	low(030h)
	movwf	((c:4054))^0f00h,c	;volatile
	line	54
	
i2l2074:
;timer.c: 54:         INTCONbits.TMR0IF = 0;
	bcf	((c:4082))^0f00h,c,2	;volatile
	line	55
;timer.c: 55:         tick1msFlag = 1;
	movlw	low(01h)
	movwf	((c:_tick1msFlag))^00h,c	;volatile
	line	57
	
i2l446:
	bcf int$flags,1,c ;clear compiler interrupt flag (level 2)
	retfie f
	callstack 0
GLOBAL	__end_of_ISR
	__end_of_ISR:
	signat	_ISR,89
psect	smallconst
	db 0	; dummy byte at the end
	global	__smallconst
__smallconst	set	__psmallconst
	global	__mediumconst
__mediumconst	set	__psmallconst
	GLOBAL	__activetblptr
__activetblptr	EQU	2
	psect	intsave_regs,class=BIGRAM,space=1,noexec
	PSECT	rparam,class=COMRAM,space=1,noexec
	GLOBAL	__Lrparam
	FNCONF	rparam,??,?
	GLOBAL	___rparam_used
	___rparam_used EQU 1
	GLOBAL	___param_bank
	___param_bank EQU 0
GLOBAL	__Lparam, __Hparam
GLOBAL	__Lrparam, __Hrparam
__Lparam	EQU	__Lrparam
__Hparam	EQU	__Hrparam
	global	btemp
	btemp set 01h

	DABS	1,1,1	;btemp
	global	int$flags
	int$flags	set btemp
	global btemp0
	btemp0 set btemp+0
	global btemp1
	btemp1 set btemp+1
	end
