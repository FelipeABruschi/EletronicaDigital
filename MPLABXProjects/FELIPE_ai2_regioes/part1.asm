.DSEG
.ORG SRAM_START
    V0: .BYTE 8
    V1: .BYTE 8
    V2: .BYTE 4
 .CSEG
 START:
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    LDI R16, 8
INIT_V0:
    ST X+, R16
    INC R16
    CPI R16, 16
    BRNE INIT_V0
INIT_V1:
    DEC R16
    CPI R16, 7
    BREQ SOMA
    ST Y+, R16
    RJMP INIT_V1
SOMA:
    LDI ZL, LOW(V0)
    LDI ZH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    LDI XL, LOW(V2)
    LDI XH, HIGH(V2)
    
    LDD R0, Z+0
    LDD R1, Y+1
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Z+2
    LDD R1, Y+3
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Z+4
    LDD R1, Y+5
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Z+6
    LDD R1, Y+7
    ADD R0, R1
    ST X, R0
    
RJMP START
    