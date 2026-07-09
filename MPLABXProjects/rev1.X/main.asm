.DSEG
.ORG SRAM_START
A:  .BYTE 4
B:  .BYTE 4
C:  .BYTE 4
.CSEG
START:
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI YL, LOW(B)
    LDI YH, HIGH(B)
    LDI ZL, LOW(C)
    LDI ZH, HIGH(C)
    
    RCALL SOMA
    
    RJMP START
    
SOMA:
    LDI R16, 4
    CLC
    
    PUSH R0
    PUSH R1
    PUSH R16
    IN R16, SREG
    PUSH R16
    
LOOP:    
    LD R0, X+
    LD R1, Y+
    ADC R0, R1
    ST Z+, R0
    
    DEC R16
    BRNE LOOP
    
    POP R16
    OUT SREG, R16
    POP R16
    POP R1
    POP R0
    
    RET