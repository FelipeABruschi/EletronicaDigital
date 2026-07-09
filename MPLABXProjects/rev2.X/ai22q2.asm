.DSEG
    count_b: .byte 1
    count_c: .byte 1
.CSEG
    
.EQU ID = PD3
.EQU RST = PD2
    
.ORG 0X0000
    RJMP SETUP
    
.ORG 0X0002
    RJMP INCDEC
    
.ORG 0X0004
    RJMP RESET
    
.ORG 0X0034
    
SETUP:
    CBI DDRD, ID
    CBI DDRD, RST
    
    LDI R16, 0X0F
    OUT DDRB, R16
    OUT DDRC, R16
    
    OUT PORTC, R16
    CLR R16
    OUT PORTB, R16
    
    STS count_b, R16
    LDI R16, 15
    STS count_c, R16

    SBI PORTD, ID
    SBI PORTD, RST
    
    LDI R16, 9
    STS EICRA, R16
    
    SBI EIMSK, 0
    SBI EIMSK, 1
    
    SEI
    
LOOP:
    RJMP LOOP
    
INCDEC:
    SBIC PIND, ID
    RJMP RELEASED
    
PRESS: 
    LDS R16, count_b
    CPI R16, 15
    BREQ ZERA
    INC R16

    RJMP UPDATE
ZERA:
    CLR R16
UPDATE:
    STS count_b, R16
    OUT PORTB, R16
    RETI
    
RELEASED:
    LDS R16, count_c
    CPI R16, 0
    BREQ INIT
    DEC R16
    
    RJMP FIM
INIT:
    LDI R16, 15
FIM:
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
