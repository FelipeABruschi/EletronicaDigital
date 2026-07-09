.DSEG
.ORG SRAM_START
    A:	.BYTE 4
	B:  .BYTE 4
.CSEG
	
START:
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    
    RCALL inc_32bits
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    
    RCALL dec_32bits
    
    LDI XL, LOW(A)
    LDI XH, HIGH(A)
    LDI YL, LOW(B)
    LDI YH, HIGH(B)    
    
    RCALL mov_32bits
    
    RJMP START
    
inc_32bits:
    LD R0, X
    INC R0
    ST X+, R0
    BRNE ENDINC
    
    LD R0, X
    INC R0
    ST X+, R0
    BRNE ENDINC
    
    LD R0, X
    INC R0
    ST X+, R0
    BRNE ENDINC
    
    LD R0, X
    INC R0
    ST X, R0
    
ENDINC:  
    RET	
    
dec_32bits:
    LD R0, X
    DEC R0
    ST X+, R0
    BRNE ENDDEC
    
    LD R0, X
    DEC R0
    ST X+, R0
    BRNE ENDDEC
    
    LD R0, X
    DEC R0
    ST X+, R0
    BRNE ENDDEC
    
    LD R0, X
    DEC R0
    ST X, R0
    
ENDDEC:
    RET

mov_32bits:
    LD R0, X+
    LD R1, X+
    LD R2, X+
    LD R3, X
    
    ST Y+, R0
    ST Y+, R1
    ST Y+, R2
    ST Y, R3
    
    RET