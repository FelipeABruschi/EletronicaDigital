.DSEG
.ORG SRAM_START
	V0: .BYTE 8
	V1: .BYTE 8
	V2: .BYTE 4
 .CSEG
 
 START:
    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)

    RCALL INIT

    LDI XL, LOW(V0)
    LDI XH, HIGH(V0)
    LDI YL, LOW(V1)
    LDI YH, HIGH(V1)
    
    ADIW XL, 8
    
    RCALL COPY
    
    LDI YL, LOW(V0)
    LDI YH, HIGH(V0)
    LDI ZL, LOW(V1)
    LDI ZH, HIGH(V1)
    LDI XL, LOW(V2)
    LDI XH, HIGH(V2)
    
    RCALL SOMA
    
    RJMP START
    
INIT:
    LDI R16, 8
LOOP1:
    ST X+, R16
    
    INC R16
    CPI R16, 16
    
    BRNE LOOP1
    
    RET
    
COPY:
    LDI R16, 8
LOOP2:
    LD R0, -X
    MOV R1, R0
    ST Y+, R1
    
    DEC R16
    BRNE LOOP2
    
    RET
    
SOMA:
    LD R0, Y 
    LDD R1, Z+1
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Y+2
    LDD R1, Z+3
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Y+4
    LDD R1, Z+5
    ADD R0, R1
    ST X+, R0
    
    LDD R0, Y+6
    LDD R1, Z+7
    ADD R0, R1
    ST X, R0
    
    RET
   
    
    
    