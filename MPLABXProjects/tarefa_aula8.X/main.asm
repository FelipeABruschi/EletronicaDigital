.DSEG
.ORG SRAM_START
    A1: .BYTE 8
    A2: .BYTE 8
    A3: .BYTE 8
    A4: .BYTE 3
 .CSEG
 START:
    LDI R16, 0X01
    LDI YL, LOW(A2)
    LDI YH, HIGH(A2)
    LDI ZL, LOW(A3)
    LDI ZH, HIGH(A3)
 LOOP1:
    ST Y+, R16
    ST Z+, R16
    INC R16
    CPI R16, 0X09
    BREQ SOMAS
    RJMP LOOP1
 SOMAS:
    LDI XL, LOW(A1)
    LDI XH, HIGH(A1)
    LDI YL, LOW(A2)
    LDI YH, HIGH(A2)
    LDI R20, 0X08
 LOOP2:
    LD R16, Y+
    LD R17, -Z
    ADD R16, R17
    ST X+, R16
    DEC R20
    BRNE LOOP2
 FIM:
    LDI XL, LOW(A2)
    LDI XH, HIGH(A2)
    LDI YL, LOW(A3)
    LDI YH, HIGH(A3)
    LDI ZL, LOW(A4)
    LDI ZH, HIGH(A4)
    
    LDD R16, X+1
    LDD R17, Y+4
    ADD R16, R17
    ST Z+, R16
    
    LDD R16, X+2
    LDD R17, Y+3
    ADD R16, R17
    ST Z+, R16
    
    LDD R16, X+6
    LDD R17, Y+7
    ADD R16, R17
    ST Z, R16
    
    RJMP START