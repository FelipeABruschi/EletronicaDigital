.DSEG
.ORG SRAM_START
	V0:  .BYTE 10
	V1:  .BYTE 10
	VR:  .BYTE 10
.CSEG
  
START:
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    RCALL INIT
    
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    LDI ZL, LOW(VR)
    LDI ZH, HIGH(VR)
    
    RCALL SOMA
    
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    RCALL ZERAR
    
    RJMP START
    
INIT:
    PUSH R16
    PUSH R17
    IN R18, SREG
    PUSH R18
    
    LDI R16, 10
    LDI R17, 20
    
LOOP1:
    ST X+, R16
    ST Y+, R17
    
    INC R16
    INC R17
    
    CPI R16, 20
    BRNE LOOP1
    
    POP R18
    OUT SREG, R18
    POP R17
    POP R16
    
    RET
    
SOMA:
    PUSH R0
    PUSH R1
    PUSH R16
    IN R17, SREG
    PUSH R17
    
    LDI R16, 10
    CLC
    
LOOP2:    
    LD R0, X+
    LD R1, Y+
    ADC R0, R1
    ST Z+, R0
    
    DEC R16
    BRNE LOOP2
    
    POP R17
    OUT SREG, R17
    POP R16
    POP R1
    POP R0
    
    RET

ZERAR:
    PUSH R16
    PUSH R17
    IN R18, SREG
    PUSH R18
    
    CLR R16
    LDI R17, 10
    
LOOP3:
    ST X+, R16
    ST Y+, R16
    
    DEC R17
    BRNE LOOP3
    
    POP R18
    OUT SREG, R18
    POP R17
    POP R16
    
    RET
    