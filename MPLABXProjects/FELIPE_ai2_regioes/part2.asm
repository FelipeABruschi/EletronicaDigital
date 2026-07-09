.DSEG
.ORG SRAM_START
    A: .BYTE 4
    B: .BYTE 4
.CSEG
START:
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI R16, 2
    RCALL INC32BITS
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI R16, 7
    RCALL DEC32BITS
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI YL, LOW(B)
    LDI YH, HIGH(B)
    RCALL MOV32BITS
    
    RJMP START
    
INC32BITS:
    PUSH R16
    PUSH R17
    IN R18, SREG
    PUSH R18

    CLC
    LDI R17, 4
LOOP_INC:    
    ST X+, R16
    INC R16
    DEC R17
    BRNE LOOP_INC
    
    POP R18
    OUT SREG, R18
    POP R17
    POP R16
    
    RET
    
    
DEC32BITS:
    PUSH R16
    PUSH R17
    IN R18, SREG
    PUSH R18
    
    CLC
    LDI R17, 4
LOOP_DEC:
    ST X+, R16
    DEC R16
    DEC R17
    BRNE LOOP_DEC
    
    POP R18
    OUT SREG, R18
    POP R17
    POP R16
    
    RET
    
MOV32BITS:
    PUSH R0
    PUSH R1
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    CLC
    LDI R16, 4
LOOP_MOV:
    LD R0, X+
    MOV R1, R0
    ST Y+, R1
    DEC R16
    BRNE LOOP_MOV
    
    POP R16
    OUT SREG, R16
    POP R16
    POP R1
    POP R0
    
    RET
	    