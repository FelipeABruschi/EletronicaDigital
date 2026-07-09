.INCLUDE <m328Pdef.inc>

.DSEG ; Segmento da Mem´oria RAM (dados)
.ORG SRAM_START ; 0x0100 para o ATmega328p

A: .BYTE 1
B: .BYTE 1 
C: .BYTE 1

.CSEG
start:
    ldi XH, HIGH(A)
    LDI XL, LOW(A)
    
    LD R0, X
    ADIW XL, 1
    LD R1, X
    ADD R0, R1
    ADIW XL, 1
    ST X, R0
    
    rjmp start