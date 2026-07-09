.DSEG
.ORG SRAM_START
    contagem:	.BYTE 1
    intervalo:	.BYTE 1
.CSEG
    
.ORG 0x0000          ; Vetor reset
RJMP setup
	
.ORG 0x0002          ; INT0 (botão)
RJMP isr_int0

.ORG 0x0020          ; Vetor da interrupção de overflow do Timer/Counter0
RJMP isr_tc0b

setup:
    sbi DDRB, PB5     ; PB5 como saída
    cbi PORTB, PB5    ; desliga o LED
    
    cbi DDRD, PD2
    Sbi PORTD, PD2

    ldi R16, 0b00000101   ; TC0 com prescaler de 1024
    out TCCR0B, R16       ; configura o Timer0
    
    LDI R16, 1
    sts TIMSK0, R16       ; habilita interrupção de overflow do Timer0

    LDI R16, 2		    ; falling edge int0 = 10
    sts eicra, r16
    
    SBI EIMSK, INT0
    
    LDI R16, 1
    STS contagem, r16
    
    LDI R16, 62
    STS intervalo, r16
    
    sei                    ; habilita interrupções globais

main:
    rjmp main              ; loop infinito

isr_tc0b:
    push r16
    push r17
    in r17, sreg
    push r17
    
    lds r16, contagem
    inc r16
    sts contagem, r16
    
    lds r17, intervalo
    cp r16, r17
    brne fim

    sbi PINB, PB5          ; toggle no LED do PB5
                            ; (62 * 16,384 ms ? 1,016 s)

    ldi r16, 0             ; zera contador
    sts contagem, r16

fim:
    pop r17
    out sreg, r17
    pop r17
    pop r16
    
    reti                   ; retorna da interrupção
    
isr_int0:
    push r16
    push r17
    in r17, sreg
    push r17
    
    lds r16, intervalo
    
    subi r16, 13
    
    brsh continua
    
    ldi r16, 62
    rjmp salva_intervalo
    
continua:
    cpi r16, 13
    brge salva_intervalo
    ldi r16, 13
    
salva_intervalo:
    sts intervalo, r16
    
    ldi r17, 1
    sts contagem, r17
    
    pop r17
    out sreg, r17
    pop r17
    pop r16
    
    reti