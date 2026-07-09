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
    
    LDI R16, 250
    LDI R17, 31
    
    STS A, R16
    STS B, R17
    
    RCALL SOMA
    
    RJMP START
    
SOMA:
    PUSH R0
    PUSH R1
    PUSH R16
    PUSH R17
    IN R16, SREG
    PUSH R16
    
    LDI R16, 4
    CLC
LOOP:
    LD R0, X+
    LD R1, Y+
    
    ADC R0, R1
    ST Z+, R0
    
    DEC R16
    BRNE LOOP
    
    POP R16
    OUT SREG, R16
    POP R17
    POP R16
    POP R1
    POP R0
    
    RET
    


