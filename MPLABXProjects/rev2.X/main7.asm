.EQU ON = PD2
.EQU OFF = PD3
.EQU L0 = PB0
.EQU L1 = PB1
    
.ORG 0X0000
    RJMP SETUP
    
.ORG 0X0002
    RJMP BOTAON
    
.ORG 0X0004
    RJMP BOTAOF
.ORG 0X0034

    
SETUP:
    CBI DDRD, ON
    CBI DDRD, OFF
    
    SBI DDRB, L0
    SBI DDRB, L1
    
    SBI PORTD, ON
    SBI PORTD, OFF
    
    SBI PORTB, L0
    SBI PORTD, L1
    
    LDI R16, 10
    STS EICRA, R16
    
    LDI R16, 3
    STS EIMSK, R16
    
    SEI
MAIN:
    CBI PORTB, L0
    RCALL DELAY
    SBI PORTB, L0
    RCALL DELAY
    
    RJMP MAIN
    
BOTAON:
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    CBI PORTB, L1
    
    POP R16
    OUT SREG, R16
    POP R16
    
    RETI
    
BOTAOF:
    PUSH R16
    IN R16, SREG
    PUSH R16
    
    SBI PORTB, L1
    
    POP R16
    OUT SREG, R16
    POP R16
    
    RETI
    
DELAY:


  ret
    


