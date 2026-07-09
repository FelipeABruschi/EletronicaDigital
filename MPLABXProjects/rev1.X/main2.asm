.DSEG
.ORG SRAM_START
        A:  .BYTE 4
	B:  .BYTE 4
	C:  .BYTE 4
.CSEG
START:
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    
    LDI R16, 2
    LDI R17, 3
    LDI R18, 4
    LDI R19, 4
    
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
    
    RCALL sub_32bits
    
    rjmp start
    
init_32bits:
    PUSH R16
    PUSH R17
    PUSH R18
    PUSH R19
    IN R19, SREG
    PUSH R19
    
    ST X+, R16
    ST X+, R17
    ST X+, R18
    ST X, R19
    
    POP R19
    OUT SREG, R19
    POP R19
    POP R18
    POP R17
    POP R16
    
    RET
    
zera_32bits:
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    LDI R16, 0
    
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