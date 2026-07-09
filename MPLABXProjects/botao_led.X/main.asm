.INCLUDE <m328Pdef.inc>
    
start:
    sbi 0x1E, 3
    ldi r16, 0
    
piscar:    
    sbi 0x1E, 7
    rcall atraso
    cbi 0x1E, 7
    rcall atraso
    inc r16
    cpi r16, 5
    brne piscar
    
    rjmp start

    
atraso:
    ;; a implementar
    ret