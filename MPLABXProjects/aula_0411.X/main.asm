.DSEG
.ORG SRAM_START
    X: .BYTE 1
.CSEG
 
start:
    LDI XL, LOW(X)
    LDI XH, HIGH(X)
    
    sbi GPIOR0, 3
    ldi r16, 0
    st x, r16
    
piscar:    
    sbi GPIOR0, 7
    rcall atraso
    cbi GPIOR0, 7
    rcall atraso
    inc r16
    st x, r16
    cpi r16, 5
    brne piscar
    
    rjmp start

    
atraso:
    ;; a implementar
    ret