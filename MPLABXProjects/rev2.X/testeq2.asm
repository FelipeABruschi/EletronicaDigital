.EQU ID = PD3
.EQU RST = PD2

.DSEG
.ORG SRAM_START
    count_b:	.BYTE 1
	count_c:    .BYTE 1
.CSEG
    
.ORG 0X0000
    RJMP SETUP
    
.ORG 0X0002
    RJMP INCDEC
    
.ORG 0X0004
    RJMP RESET
    
.ORG 0X0034
    
setup:
    CBI DDRD, RST
    CBI DDRD, ID
    
    SBI PORTD, RST
    SBI PORTD, ID
    
    LDI R16, 0X0F
    OUT DDRB, R16
    OUT DDRC, R16
    
    OUT PORTC, R16
    STS count_c, R16
    CLR R16
    OUT PORTB, R16
    STS count_b, R16
    
    LDI R16, 9
    STS EICRA, R16
    
    SBI EIMSK, 0
    SBI EIMSK, 1
    
    SEI
MAIN:
    RJMP MAIN
    
INCDEC:
    SBIC PIND, ID
    RJMP RELEASED
    
PRESS:
    LDS R16, count_b
    CPI R16, 15
    BREQ UPDATE
    INC R16
    RJMP FIM1
UPDATE:
    CLR R16
FIM1:
    STS count_b, R16
    OUT PORTB, R16
    
    RETI
    
RELEASED:
    LDS R16, count_c
    CPI R16, 0
    BREQ ATT
    DEC R16
    RJMP FIM2
ATT:
    LDI R16, 15
FIM2:
    STS count_c, R16
    OUT PORTC, R16
    
    RETI
    
RESET:
    CLR R16
    LDI R17, 15
    
    STS count_b, R16
    STS count_c, R17
    
    OUT PORTB, R16
    OUT PORTC, R17
    
    RETI