.include "m328Pdef.inc"

start:
    ldi r16, 0xFF
    out DDRD, r16      
    
    cbi DDRB, 0       
    cbi DDRB, 1       

    sbi PORTB, 0       
    sbi PORTB, 1       

loop:
    
    SBIC PINB, PB0
    RJMP LOW_ON
    
LOW_OFF:
    SBI PORTD, 0
    SBI PORTD, 1
    SBI PORTD, 2
    SBI PORTD, 3
    
    RJMP NEXT
    
LOW_ON:
    CBI PORTD, 0
    CBI PORTD, 1
    CBI PORTD, 2
    CBI PORTD, 3
    
NEXT:
    SBIC PINB, PB1
    RJMP HIGH_ON
    
HIGH_OFF:
    SBI PORTD, 4
    SBI PORTD, 5
    SBI PORTD, 6
    SBI PORTD, 7
    
    RJMP FIM
    
HIGH_ON:
    CBI PORTD, 4
    CBI PORTD, 5
    CBI PORTD, 6
    CBI PORTD, 7
    
FIM:
    RJMP LOOP