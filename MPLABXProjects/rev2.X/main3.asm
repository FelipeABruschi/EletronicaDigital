.DSEG
.ORG SRAM_START
	A:  .BYTE 4
	B:  .BYTE 4
	C:  .BYTE 4
.CSEG

START:
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    
    LDI R16, 4
    LDI R17, 5
    LDI R18, 6
    LDI R19, 7
    
    RCALL init_32bits
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    
    RCALL zera_32bits
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI YL, LOW(B)
    LDI YH, HIGH(B)
    LDI ZL, LOW(C)
    LDI ZH, HIGH(C)
    
    STS A, R17
    STS A+1, R16
    STS A+2, R18
    STS A+3, R18
    
    STS B, R16
    STS B+1, R16
    STS B+2, R16
    STS B+3, R17
    
    RCALL sub_32bits
    
    RJMP START
    
init_32bits:
    PUSH R16
    PUSH R17
    PUSH R18
    PUSH R19
    IN R20, SREG
    PUSH R20
    
    ST X+, R16
    ST X+, R17
    ST X+, R18
    ST X, R19
    
    POP R20
    OUT SREG, R20
    POP R19
    POP R18
    POP R17
    POP R16
    
    RET

zera_32bits:
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    CLR R16
    
    ST X+, R16
    ST X+, R16
    ST X+, R16
    ST X, R16
    
    POP R16
    OUT SREG, R16
    POP R16
    
    RET
    
sub_32bits:
    PUSH R0
    PUSH R1
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    LDI R16, 4
    CLC
LOOP:
    LD R0, X+
    LD R1, Y+
    SBC R0, R1
    ST Z+, R0
    
    DEC R16
    BRNE LOOP
    
    POP R16
    OUT SREG, R16
    POP R16
    POP R1
    POP R0
    
    RET