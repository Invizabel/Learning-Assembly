    PROCESSOR 6502
    include "vcs.h"
    include "macro.h"
    org $f000

BGColor equ $81

Start:
    CLEAN_START ; macro to safely clear memory and TIA

NextFrame:
    lda #2      ; same as binary #% 00000010
    sta VBLANK  ; turn on VBLANK
    sta VSYNC   ; turn on VSYNC
    sta WSYNC   ; first scanline
    sta WSYNC   ; second scanline
    sta WSYNC   ; third scanline
    lda #0
    sta VSYNC   ; turn off VSYNC
    ldx #37     ; count 37 scanlines

LVBlank:
    sta WSYNC   ; waot for next scanline
    dex         ;decrement X
    bne LVBlank ; loop while X != 0
    lda #0
    sta VBLANK  ; turn off VBLANK
    ldx #192    ; count 192 scanlines
    ldy BGColor ; load the background color out of RAM

LVScan:
    sty COLUBK  ; set the backround color
    sta WSYNC   ; wait for next scanline
    iny         ; increment the backround color
    dex         ; decrement X
    bne LVScan  ; loop while X != 0
    lda #2
    sta VBLANK  ; turn on VBLANK again
    ldx #30     ; count 30 scanlines

LVOver:
    sta WSYNC   ; wait for next scanline
    dex         ; decrement X
    bne LVOver  ; loop while X != 0
    dec BGColor
    jmp NextFrame

    .org $fffc
    .word Start
    .word Start
