.include <m328Pdef.inc>
    
.DSEG
.ORG SRAM_START
    A: .BYTE 1
    B: .BYTE 1
    C: .BYTE 1
.CSEG
start:
    ldi r16, 0x05
    sts A, r16
    ldi r17, 0x01
    sts B, r17
    
;   MODO DIRETO
    
    lds r18, A
    lds r19, B
    add r18, r19
    sts C, r18
        
; MODO INDIRETO
    
    ldi XL, LOW(A)
    ldi XH, HIGH(A)
    ld r18, X         

    ldi YL, LOW(B)
    ldi YH, HIGH(B)
    ld r19, Y          

    add r18, r19       

    ldi ZL, LOW(C)
    ldi ZH, HIGH(C)
    st Z, r18          

; MODO INDIRETO COM POS INCREMENTO
    
    ldi XL, LOW(A)
    ldi XH, HIGH(A)

    ld r18, X+          
    ld r19, X+          
    add r18, r19        

    st X+, r18          

; MODO INDIRETO COM DESLOCAMENTO
    
    ldi YL, LOW(A)
    ldi YH, HIGH(A)

    ldd r18, Y+0      
    ldd r19, Y+1       
    add r18, r19
    std Y+2, r18       

    rjmp start