.INCLUDE <m328Pdef.inc>

.DSEG ; Segmento da Mem´oria RAM (dados)
.ORG SRAM_START ; 0x0100 para o ATmega328p

A: .BYTE 2
B: .BYTE 2 
C: .BYTE 2

.CSEG
start:
    ldi YL, LOW(A)
    ldi YH, HIGH(A)
    
    ld r0, Y
    ldd r1, Y+2
    
    add r0, r1
    std Y+4, r0
    
    rjmp start