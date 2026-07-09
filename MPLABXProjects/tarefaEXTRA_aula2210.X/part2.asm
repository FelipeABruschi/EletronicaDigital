.DSEG
.ORG SRAM_START
    V0: .BYTE 10
    V1: .BYTE 10
    VR:	.BYTE 10
.CSEG
	
START:
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    LDI R16, 10
    LDI R17, 20
    
LOOP1:
    ST X+, R16
    ST Y+, R17
    INC R16
    INC R17
    
    CPI R16, 20
    BRNE LOOP1
   
SOMA:   
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    LDI ZL, LOW(VR)
    LDI ZH, HIGH(VR)
    
    CLC
    LDI R16, 10
LOOP2:
    LD R0, X+
    LD R1, Y+
    ADC R0, R1
    ST Z+, R0
    
    DEC R16
    BRNE LOOP2

ZERAR:
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    LDI R16, 10
    CLR R0
LOOP3:
    ST X+, R0
    ST Y+, R0
    DEC R16
    BRNE LOOP3
    
    RJMP START
    