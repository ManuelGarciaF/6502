    .include "common.inc"

reset:
    lda #$ff
    sta DDRA

    cld
    clc

    lda #0

@loop:
    sta PORTA
    inc a
    bra @loop

nmi_handler:
    jmp nmi_handler

irq_handler:
    jmp irq_handler

.segment "VECTORS"
    .word nmi_handler, reset, irq_handler
