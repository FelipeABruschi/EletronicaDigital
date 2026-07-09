.INCLUDE <m328Pdef.inc>

setup:
    sbi DDRD, PD2       ; configura o pino PD2 como saída

    cbi DDRD, PD7       ; configura o pino PD7 como entrada
    sbi PORTD, PD7      ; habilita pull-up para o botão

;----------------------
; LAÇO PRINCIPAL
;----------------------
naoPress:               ; loop enquanto o botão NÃO está pressionado (pull-up)
    sbi PORTD, PD2      ; desliga LED
    sbic PIND, PD7      ; verifica se o botão foi pressionado
    rjmp naoPress       ; se não, continua no laço

press:                  ; loop enquanto o botão está pressionado
    cbi PORTD, PD2      ; liga LED
    sbis PIND, PD7      ; verifica se o botão foi solto
    rjmp press          ; se não soltou, continua esperando

    rjmp naoPress       ; volta para o laço principal
