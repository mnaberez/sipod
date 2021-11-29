    .area CODE1 (ABS)
    .org 0x03ff

    strbuf = 0x01
    cinv = 0x90             ;CINV interrupt vector for BASIC 2-4
    satus = 0x96
    mem_00a5_iec_bsour1 = 0xa5
    mem_00b1_iec_count = 0xb1
    mem_00b3 = 0xb3
    mem_00b7 = 0xb7
    mem_00ff = 0xff
    mem_0fa9 = 0xfa9
    mem_0100 = 0x100
    mem_0102 = 0x102
    mem_020c = 0x20c
    b1cinv = 0x219          ;CINV interrupt vector for BASIC 1
    mem_03fc = 0x3fc
    screen = 0x8000
    b4ready = 0xb3ff        ;BASIC 4 Print READY. and await next BASIC command
    b2ready = 0xc389        ;BASIC 2 Print READY. and await next BASIC command
    b1ready = 0xc38b        ;BASIC 1 Print READY. and await next BASIC command
    pia1_porta = 0xe810
    pia1_cra = 0xe811
    pia1_portb = 0xe812     ;PIA 1 Port B
    pia1_e813_crb = 0xe813
    pia2_porta = 0xe820     ;PIA 2 Port A IEEE-488 Data Bus Input
    pia2_cra = 0xe821
    pia2_portb = 0xe822     ;PIA 2 Port B IEEE-488 Data Bus Output
    pia2_crb = 0xe823
    via_portb = 0xe840      ;VIA Port B
    via_porta_ca2 = 0xe841  ;VIA Port A with CA2 handshake (User Port)
    via_ddra = 0xe843       ;VIA DDR A (User Port)
    via_timer_lo = 0xe844
    via_timer_hi = 0xe845
    via_acr = 0xe84b        ;VIA ACR
    mem_e84c = 0xe84c
    mem_e84e = 0xe84e
    via_porta = 0xe84f      ;VIA Port A (User Port)
    via_ifr = 0xe84d        ;VIA IFR
    mem_ffa5 = 0xffa5
    sub_ffd2 = 0xffd2       ;KERNAL Send a char to the current output device
    mem_fffe = 0xfffe

    .word 0x0401 ;PRG file start address

;65535 SYS 1056 : (C) MG BIGNELL
    .word lab_041d
    .word 0xffff                      ;Line number 65535
    .byte 0x9e                        ;SYS
    .ascii " 1056 : (C) MG BIGNELL"   ;1056 = lab_0420
    .byte 0                           ;End of BASIC line
lab_041d:
    .byte 0                           ;End of BASIC line
    .byte 0                           ;End of BASIC program
    nop

lab_0420:
    nop                     ;0420  ea
    nop                     ;0421  ea
    nop                     ;0422  ea
    nop                     ;0423  ea
    nop                     ;0424  ea

    lda mem_e84c            ;0425  ad 4c e8
    sta mem_0daa            ;0428  8d aa 0d

    lda #0x93               ;042b  a9 93
    jsr sub_ffd2            ;042d  20 d2 ff

    lda #0x8e               ;0430  a9 8e
    jsr sub_ffd2            ;0432  20 d2 ff

    lda #0x0e               ;0435  a9 0e
    sta mem_e84c            ;0437  8d 4c e8

    ldx #<mem_0a7e_splash   ;043a  a2 7e
    ldy #>mem_0a7e_splash   ;043c  a0 0a
    stx strbuf            ;043e  86 01
    sty strbuf+1            ;0440  84 02

    lda #0x3c               ;0442  a9 3c
    sta pia1_e813_crb       ;0444  8d 13 e8

    ldy #0x00               ;0447  a0 00
lab_0449_splash_loop:
    lda [strbuf],y        ;0449  b1 01
    beq lab_0457_splash_done;044b  f0 0a
    jsr sub_ffd2            ;044d  20 d2 ff
    iny                     ;0450  c8
    bne lab_0449_splash_loop;0451  d0 f6
    inc strbuf+1            ;0453  e6 02
    bne lab_0449_splash_loop;0455  d0 f2

lab_0457_splash_done:
    ldx #<mem_0dac_clydesdale;0457  a2 ac
    ldy #>mem_0dac_clydesdale;0459  a0 0d
    stx strbuf            ;045b  86 01
    sty strbuf+1            ;045d  84 02

    lda #0x00               ;045f  a9 00        0 = PORTA all inputs
    sta via_ddra            ;0461  8d 43 e8     VIA DDR A (User Port)
    sta via_porta           ;0464  8d 4f e8     VIA Port A (User Port)
    sta satus               ;0467  85 96
    sta mem_0dab            ;0469  8d ab 0d

    ldx #0x09               ;046c  a2 09
lab_046e_loop:
    sta mem_0d74_table_count,x  ;046e  9d 74 0d
    sta mem_0d7e_table_satus,x  ;0471  9d 7e 0d
    sta mem_0d88_table_fa,x     ;0474  9d 88 0d
    sta mem_0d92_table_sa,x     ;0477  9d 92 0d
    sta mem_0d9c_table_bsour1,x ;047a  9d 9c 0d
    dex                     ;047d  ca
    bpl lab_046e_loop       ;047e  10 ee

    lda mem_e84c            ;0480  ad 4c e8
    and #0xfe               ;0483  29 fe
    sta mem_e84c            ;0485  8d 4c e8

    ldx #<lab_04d6_irq_handler  ;0488  a2 d6
    ldy #>lab_04d6_irq_handler  ;048a  a0 04

    lda mem_fffe            ;048c  ad fe ff
    cmp #0x6b               ;048f  c9 6b
    beq lab_04a3_basic_1    ;0491  f0 10      Branch if BASIC 1

    lda cinv                ;0493  a5 90
    sta mem_0da6_save_cinv  ;0495  8d a6 0d

    lda cinv+1              ;0498  a5 91
    sta mem_0da6_save_cinv+1;049a  8d a7 0d

    stx cinv                ;049d  86 90
    sty cinv+1              ;049f  84 91

    bne lab_04b5            ;04a1  d0 12      Branch always

lab_04a3_basic_1:
    lda b1cinv              ;04a3  ad 19 02
    sta mem_0da6_save_cinv  ;04a6  8d a6 0d

    lda b1cinv+1            ;04a9  ad 1a 02
    sta mem_0da6_save_cinv+1;04ac  8d a7 0d

    stx b1cinv              ;04af  8e 19 02
    sty b1cinv+1            ;04b2  8c 1a 02

lab_04b5:
    sei                     ;04b5  78
    lda #0x82               ;04b6  a9 82
    sta mem_e84e            ;04b8  8d 4e e8
    jsr sub_08f1            ;04bb  20 f1 08

lab_04be_main_loop:
    sei                     ;04be  78
    lda #0x00               ;04bf  a9 00
    sta mem_0d72_fa         ;04c1  8d 72 0d
    sta mem_0d73_sa         ;04c4  8d 73 0d
    sta mem_00b7            ;04c7  85 b7
    sta mem_00ff            ;04c9  85 ff
    cli                     ;04cb  58

lab_04cc_loop:
    lda pia1_portb          ;04cc  ad 12 e8
    cmp #0xef               ;04cf  c9 ef
    bne lab_04cc_loop       ;04d1  d0 f9
    ;lab_0811 is right before sipod message print
    jmp lab_0811            ;04d3  4c 11 08

;Start of Interrupt Code ==========================================================================

;IRQ handler in CINV
lab_04d6_irq_handler:
    lda via_porta           ;04d6  ad 4f e8   VIA Port A (User Port)
    ror a                   ;04d9  6a         Rotate ATN into carry
    bcs lab_0527_atn_hi     ;04da  b0 4b

    ;ATN is ?asserted?

    bit mem_00ff            ;04dc  24 ff
    bpl lab_04e6            ;04de  10 06

    jsr sub_07f6_datalo     ;04e0  20 f6 07
    jsr sub_0ce4            ;04e3  20 e4 0c  Command channel command in [strbuf] parsing/rewriting?

lab_04e6:
    lda mem_00b7            ;04e6  a5 b7
    beq lab_0502            ;04e8  f0 18

    lda satus               ;04ea  a5 96
    and #0b10111111         ;04ec  29 bf
    bne lab_0502            ;04ee  d0 12      Branch if EOF flag is set

    tsx                     ;04f0  ba
    lda mem_0102,x          ;04f1  bd 02 01
    tax                     ;04f4  aa

    lda mem_00a5_iec_bsour1 ;04f5  a5 a5
    sta mem_0d9c_table_bsour1,x;04f7  9d 9c 0d

    lda satus               ;04fa  a5 96
    sta mem_0d7e_table_satus,x  ;04fc  9d 7e 0d

    inc mem_0d74_table_count,x  ;04ff  fe 74 0d

lab_0502:
    tsx                     ;0502  ba
    inx                     ;0503  e8
    inx                     ;0504  e8
    inx                     ;0505  e8
    inx                     ;0506  e8
    ldy #0xf8               ;0507  a0 f8
    lda #>lab_0530          ;0509  a9 05
    sta mem_0100,y          ;050b  99 00 01
    dey                     ;050e  88
    lda #<lab_0530          ;050f  a9 30
    sta mem_0100,y          ;0511  99 00 01
    dey                     ;0514  88

lab_0515:
    lda mem_0100,x          ;0515  bd 00 01
    sta mem_0100,y          ;0518  99 00 01
    dex                     ;051b  ca
    dey                     ;051c  88
    cpy #0xf2               ;051d  c0 f2
    bne lab_0515            ;051f  d0 f4
    ldx #0xf2               ;0521  a2 f2
    txs                     ;0523  9a
    jsr sub_08ee            ;0524  20 ee 08

lab_0527_atn_hi:
    pla                     ;0527  68
    tay                     ;0528  a8
    pla                     ;0529  68
    tax                     ;052a  aa
    lda via_porta_ca2       ;052b  ad 41 e8
    pla                     ;052e  68
    rti                     ;052f  40

;End of Interrupt Code ============================================================================

lab_0530:
    jsr sub_06a4_acptr      ;0530  20 a4 06   A = Read a byte from IEC
    sei                     ;0533  78
    sta mem_0d72_fa         ;0534  8d 72 0d
    jsr sub_0867_ieee_out   ;0537  20 67 08   Send byte to IEEE-488 maybe
    lda mem_0d72_fa         ;053a  ad 72 0d
    cmp #0x3f               ;053d  c9 3f      0x3f = UNLISTEN
    beq lab_0545_unlisten   ;053f  f0 04
    cmp #0x5f               ;0541  c9 5f      0x5f = UNTALK
    bne lab_054b_untalk     ;0543  d0 06

lab_0545_unlisten:
    jsr sub_08f4            ;0545  20 f4 08
    jmp lab_04be_main_loop  ;0548  4c be 04

lab_054b_untalk:
    ldy #0x14               ;054b  a0 14

lab_054d:
    lda via_porta           ;054d  ad 4f e8   VIA Port A (User Port)
    cmp via_porta           ;0550  cd 4f e8
    bne lab_054d            ;0553  d0 f8

    ror a                   ;0555  6a
    bcs lab_055d            ;0556  b0 05
    dey                     ;0558  88
    bne lab_054d            ;0559  d0 f2
    beq lab_0565            ;055b  f0 08

lab_055d:
    lda #0x00               ;055d  a9 00
    sta mem_0d73_sa         ;055f  8d 73 0d
    cli                     ;0562  58
    beq lab_0570            ;0563  f0 0b

lab_0565:
    cli                     ;0565  58
    jsr sub_06a4_acptr      ;0566  20 a4 06   A = Read a byte from IEC
    sei                     ;0569  78
    sta mem_0d73_sa         ;056a  8d 73 0d
    jsr sub_0867_ieee_out   ;056d  20 67 08   Send byte to IEEE-488 maybe

lab_0570:
    lda mem_0d72_fa         ;0570  ad 72 0d
    and #0xe0               ;0573  29 e0
    cmp #0x40               ;0575  c9 40      0x40 = TALK
    beq lab_05e4_talk       ;0577  f0 6b

    lda via_portb           ;0579  ad 40 e8
    ora #0x04               ;057c  09 04      0x04 = IEEE-488 ATN
    sta via_portb           ;057e  8d 40 e8

    lda mem_0d73_sa         ;0581  ad 73 0d
    and #0xf0               ;0584  29 f0
    cmp #0xe0               ;0586  c9 e0      CLOSE command (hi nib; low nib = secondary addr)
    bne lab_05c4_not_close  ;0588  d0 3a

    ;command = CLOSE command (hi nib; low nib = secondary addr)

    ldx #0x0a               ;058a  a2 0a

lab_058c_try_next:
    dex                     ;058c  ca
    bpl lab_0597_test_slot  ;058d  10 08

    ;End of table reached

    ldy #0x05               ;058f  a0 05      Y=5 FILE NOT FOUND IN INTERNAL TABLE
    jsr sub_098b_print_msg  ;0591  20 8b 09
    jmp lab_04be_main_loop  ;0594  4c be 04

lab_0597_test_slot:
    lda mem_0d72_fa         ;0597  ad 72 0d
    and #0x1f               ;059a  29 1f

lab_059c_loop:
    cmp mem_0d88_table_fa,x ;059c  dd 88 0d
    beq lab_05a6_fa_found   ;059f  f0 05
    dex                     ;05a1  ca
    bpl lab_059c_loop       ;05a2  10 f8
    bmi lab_05c1_fa_notfnd  ;05a4  30 1b    Branch always

lab_05a6_fa_found:
    lda mem_0d73_sa         ;05a6  ad 73 0d
    and #0x1f               ;05a9  29 1f
    cmp mem_0d92_table_sa,x ;05ab  dd 92 0d
    bne lab_058c_try_next   ;05ae  d0 dc

    lda #0x00                     ;05b0  a9 00
    sta mem_0d74_table_count,x    ;05b2  9d 74 0d
    sta mem_0d7e_table_satus,x    ;05b5  9d 7e 0d
    sta mem_0d88_table_fa,x       ;05b8  9d 88 0d
    sta mem_0d92_table_sa,x       ;05bb  9d 92 0d
    sta mem_0d9c_table_bsour1,x   ;05be  9d 9c 0d

lab_05c1_fa_notfnd:
    jmp lab_04be_main_loop  ;05c1  4c be 04

lab_05c4_not_close:
    lda mem_0d72_fa         ;05c4  ad 72 0d
    and #0xf8               ;05c7  29 f8
    cmp #0x28               ;05c9  c9 28
    bne lab_05da_loop       ;05cb  d0 0d

    ;Command is LISTEN

    lda mem_0d73_sa         ;05cd  ad 73 0d
    and #0x6f               ;05d0  29 6f
    cmp #0x6f               ;05d2  c9 6f        0x6f = SECOND | Command
    bne lab_05da_loop       ;05d4  d0 04

    lda #0x80               ;05d6  a9 80
    sta mem_00ff            ;05d8  85 ff

lab_05da_loop:
    cli                     ;05da  58
    jsr sub_06a4_acptr      ;05db  20 a4 06     A = Read a byte from IEC
    jsr sub_0867_ieee_out   ;05de  20 67 08     TODO Send byte to IEEE-488 maybe
    jmp lab_05da_loop       ;05e1  4c da 05     XXX weird; loops forever
                            ;                   does sub_0867_ieee_out not return sometimes?

;TALK command received on IEC
lab_05e4_talk:
    cli                     ;05e4  58
    lda #0x34               ;05e5  a9 34
    sta pia2_cra            ;05e7  8d 21 e8

    lda via_portb           ;05ea  ad 40 e8
    and #0b11111101         ;05ed  29 fd
    sta via_portb           ;05ef  8d 40 e8

    lda via_portb           ;05f2  ad 40 e8
    ora #0x04               ;05f5  09 04        0x04 = IEEE-488 ATN
    sta via_portb           ;05f7  8d 40 e8

lab_05fa_wait:
    lda via_porta             ;05fa  ad 4f e8   VIA Port A (User Port)
    ror a                     ;05fd  6a
    bcc lab_05fa_wait         ;05fe  90 fa      Wait until ATN goes = high?

    jsr sub_07ed_datahi       ;0600  20 ed 07
    jsr sub_0861_delay        ;0603  20 61 08
    jsr sub_07e4_clklo        ;0606  20 e4 07

    ldx #0x0a                 ;0609  a2 0a
lab_060b:
    dex                       ;060b  ca
    bmi lab_062f              ;060c  30 21      Branch if end of table reached

    ;End of table not yet reached

    lda mem_0d72_fa           ;060e  ad 72 0d
    and #0x1f                 ;0611  29 1f
    cmp mem_0d88_table_fa,x   ;0613  dd 88 0d
    bne lab_060b              ;0616  d0 f3

    ;FA matches table

    lda mem_0d73_sa           ;0618  ad 73 0d
    and #0x1f                 ;061b  29 1f
    cmp mem_0d92_table_sa,x   ;061d  dd 92 0d
    bne lab_060b              ;0620  d0 e9

    ;SA matches table

    lda mem_0d74_table_count,x;0622  bd 74 0d
    beq lab_0651              ;0625  f0 2a      Branch if entry in mem_0d74_table_count is zero

    ;mem_0d74_table_count entry is not zero

    lda mem_0d7e_table_satus,x;0627  bd 7e 0d
    sta satus                 ;062a  85 96

    jmp lab_0655              ;062c  4c 55 06

lab_062f:
    ldx #0x0a               ;062f  a2 0a

lab_0631_try_next:
    dex                     ;0631  ca
    bpl lab_063c_test_slot  ;0632  10 08      Branch if end of table not yet reached

    ;End of table reached

    ldy #0x03               ;0634  a0 03
    jsr sub_098b_print_msg  ;0636  20 8b 09   Y=3 TOO MANY FILE OPEN! MAX=10
    jmp lab_04be_main_loop  ;0639  4c be 04

lab_063c_test_slot:
    lda mem_0d88_table_fa,x ;063c  bd 88 0d
    bne lab_0631_try_next   ;063f  d0 f0      Branch if slot in table is taken

    ;Found a free slot in the table

    lda mem_0d72_fa         ;0641  ad 72 0d
    and #0x1f               ;0644  29 1f
    sta mem_0d88_table_fa,x ;0646  9d 88 0d

    lda mem_0d73_sa         ;0649  ad 73 0d
    and #0x1f               ;064c  29 1f
    sta mem_0d92_table_sa,x ;064e  9d 92 0d
    ;fall through

;fell through or
;entry in mem_0d74_table_count is zero
lab_0651:
    lda #0x00                 ;0651  a9 00
    sta satus                 ;0653  85 96

lab_0655:
    sei                     ;0655  78
    jsr sub_0908_ieee488_in ;0656  20 08 09   Read byte from IEEE-488 maybe
    sta mem_00a5_iec_bsour1 ;0659  85 a5

    lda #0x01               ;065b  a9 01
    sta mem_00b7            ;065d  85 b7

    lda mem_0d74_table_count,x;065f  bd 74 0d
    beq lab_067c_next_byte            ;0662  f0 18

    lda mem_0d9c_table_bsour1,x;0664  bd 9c 0d
    pha                     ;0667  48

    lda mem_0d7e_table_satus,x;0668  bd 7e 0d
    pha                     ;066b  48

    lda mem_00a5_iec_bsour1 ;066c  a5 a5
    sta mem_0d9c_table_bsour1,x;066e  9d 9c 0d

    lda satus               ;0671  a5 96
    sta mem_0d7e_table_satus,x;0673  9d 7e 0d

    pla                     ;0676  68
    sta satus               ;0677  85 96
    pla                     ;0679  68
    sta mem_00a5_iec_bsour1 ;067a  85 a5

lab_067c_next_byte:
    cli                     ;067c  58
    jsr sub_07db_clkhi      ;067d  20 db 07

lab_0680_wait:
    bit via_porta           ;0680  2c 4f e8   VIA Port A (User Port)
    bpl lab_0680_wait       ;0683  10 fb      Wait until IEC DATA = ?

    jsr sub_072e_iec_out    ;0685  20 2e 07   Send a byte to IEC maybe
    lda mem_0d74_table_count,x;0688  bd 74 0d
    beq lab_0655            ;068b  f0 c8

    sei                     ;068d  78
    lda #0x01               ;068e  a9 01
    sta mem_00b7            ;0690  85 b7
    lda #0x00               ;0692  a9 00
    sta mem_0d74_table_count,x;0694  9d 74 0d

    lda mem_0d7e_table_satus,x;0697  bd 7e 0d
    sta satus               ;069a  85 96

    lda mem_0d9c_table_bsour1,x;069c  bd 9c 0d
    sta mem_00a5_iec_bsour1 ;069f  85 a5
    jmp lab_067c_next_byte  ;06a1  4c 7c 06


;Read a byte from IEC
sub_06a4_acptr:
    lda #0x00               ;06a4  a9 00
    sta mem_00b1_iec_count  ;06a6  85 b1
    jsr sub_07db_clkhi      ;06a8  20 db 07

lab_06ab_acp00a:
    jsr sub_07ff_debpia     ;06ab  20 ff 07   Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bpl lab_06ab_acp00a     ;06ae  10 fb

lab_06b0_eoiacp:
    lda #0x03               ;06b0  a9 03
    sta via_timer_hi        ;06b2  8d 45 e8
    sta via_timer_lo        ;06b5  8d 44 e8
    lda #0x00               ;06b8  a9 00
    sta via_acr             ;06ba  8d 4b e8
    jsr sub_07ed_datahi     ;06bd  20 ed 07
    lda via_ifr             ;06c0  ad 4d e8

lab_06c3_acp00:
    lda via_ifr             ;06c3  ad 4d e8
    and #0x40               ;06c6  29 40
    bne lab_06d1_acp00b     ;06c8  d0 07      Branch if TIMER 1 elapsed

    jsr sub_07ff_debpia     ;06ca  20 ff 07   Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bmi lab_06c3_acp00      ;06cd  30 f4
    bpl lab_06ed_acp01      ;06cf  10 1c      Branch always

lab_06d1_acp00b:
    lda mem_00b1_iec_count  ;06d1  a5 b1
    beq lab_06dd_acp00c     ;06d3  f0 08
    ldy #0x02               ;06d5  a0 02      Y=2 BAD DATA RECEIVED FROM VIC/C64
    jsr sub_098b_print_msg  ;06d7  20 8b 09
    jmp lab_04be_main_loop  ;06da  4c be 04

lab_06dd_acp00c:
    jsr sub_07f6_datalo     ;06dd  20 f6 07
    jsr sub_07db_clkhi      ;06e0  20 db 07

    lda #0x40               ;06e3  a9 40
    ora satus               ;06e5  05 96      Set EOF flag
    sta satus               ;06e7  85 96

    inc mem_00b1_iec_count  ;06e9  e6 b1
    bne lab_06b0_eoiacp     ;06eb  d0 c3

;Do the byte transfer
lab_06ed_acp01:
    lda #0x08               ;06ed  a9 08
    sta mem_00b1_iec_count  ;06ef  85 b1

lab_06f1_acp03:
    lda via_porta           ;06f1  ad 4f e8  VIA Port A (User Port)
    cmp via_porta           ;06f4  cd 4f e8
    bne lab_06f1_acp03      ;06f7  d0 f8
    asl a                   ;06f9  0a
    bpl lab_06f1_acp03      ;06fa  10 f5
    ror mem_00a5_iec_bsour1 ;06fc  66 a5

lab_06fe_acp03a:
    lda via_porta           ;06fe  ad 4f e8 VIA Port A (User Port)
    cmp via_porta           ;0701  cd 4f e8
    bne lab_06fe_acp03a     ;0704  d0 f8
    asl a                   ;0706  0a
    bmi lab_06fe_acp03a     ;0707  30 f5
    dec mem_00b1_iec_count  ;0709  c6 b1
    bne lab_06f1_acp03      ;070b  d0 e4

    lda mem_00ff            ;070d  a5 ff
    bpl lab_071a            ;070f  10 09
    and #0x7f               ;0711  29 7f
    tay                     ;0713  a8
    lda mem_00a5_iec_bsour1 ;0714  a5 a5
    sta [strbuf],y        ;0716  91 01
    inc mem_00ff            ;0718  e6 ff

lab_071a:
    lda #0x00               ;071a  a9 00
    sta mem_00b3            ;071c  85 b3
    lda via_porta           ;071e  ad 4f e8     VIA Port A (User Port)
    ror a                   ;0721  6a
    bcs lab_0728            ;0722  b0 04
    lda #0x80               ;0724  a9 80
    sta mem_00b3            ;0726  85 b3

lab_0728:
    jsr sub_07f6_datalo     ;0728  20 f6 07
    lda mem_00a5_iec_bsour1 ;072b  a5 a5
    rts                     ;072d  60

;Send a byte to IEC maybe
sub_072e_iec_out:
    bit satus               ;072e  24 96
    bvc lab_073c            ;0730  50 0a      Branch if EOF flag is not set

lab_0732_isr02:
    jsr sub_07ff_debpia     ;0732  20 ff 07   Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0732_isr02      ;0735  b0 fb

lab_0737_isr03:
    jsr sub_07ff_debpia     ;0737  20 ff 07   Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcc lab_0737_isr03      ;073a  90 fb

lab_073c:
    lda satus               ;073c  a5 96
    and #0b10111111         ;073e  29 bf      Mask off EOF error
    beq lab_0748_no_error   ;0740  f0 06      Branch if no error occurred

    ;An error occurred

    jsr sub_08e3_delay      ;0742  20 e3 08   Delays unknown period
    jmp lab_04be_main_loop  ;0745  4c be 04

lab_0748_no_error:
    jsr sub_07e4_clklo      ;0748  20 e4 07

    ;Delay loop
    ldy #0x03               ;074b  a0 03
lab_074d_loop:
    dey                     ;074d  88
    bne lab_074d_loop       ;074e  d0 fd

    ;Set to send data
    lda #0x08               ;0750  a9 08
    sta mem_00b1_iec_count  ;0752  85 b1

lab_0754_isr01:
    lda via_porta           ;0754  ad 4f e8   VIA Port A (User Port)
    cmp via_porta           ;0757  cd 4f e8
    bne lab_0754_isr01      ;075a  d0 f8      Debounce

    asl a                   ;075c  0a         Shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0767            ;075d  b0 08      Branch if IEC DATA is high

    ;IEC DATA is low (unexpected)

    ldy #0x04               ;075f  a0 04
    jsr sub_098b_print_msg  ;0761  20 8b 09   Y=4 VIC/C64 HOLDING DATA LINE LOW!
    jmp lab_04be_main_loop  ;0764  4c be 04

lab_0767:
    ror mem_00a5_iec_bsour1 ;0767  66 a5      Rotate DATA bit into BSOUR1
    bcs lab_0770_isrhi      ;0769  b0 05
    jsr sub_07f6_datalo     ;076b  20 f6 07
    bne lab_0773_isrclk     ;076e  d0 03      Branch always

lab_0770_isrhi:
    jsr sub_07ed_datahi     ;0770  20 ed 07

lab_0773_isrclk:
    jsr sub_07db_clkhi      ;0773  20 db 07

    ;Delay loop
    ldy #0x0a               ;0776  a0 0a
lab_0778:
    dey                     ;0778  88
    bne lab_0778            ;0779  d0 fd

    lda #0b01110000         ;077b  a9 70        CLK (PA6,PA5,PA4) output, all others input
    sta via_ddra            ;077d  8d 43 e8     VIA DDR A (User Port)

    dec mem_00b1_iec_count  ;0780  c6 b1
    bne lab_0754_isr01      ;0782  d0 d0

    lda #0x00               ;0784  a9 00
    sta mem_00b7            ;0786  85 b7

    lda #0x04               ;0788  a9 04
    sta via_timer_hi        ;078a  8d 45 e8
    sta via_timer_lo        ;078d  8d 44 e8

    lda #0x00               ;0790  a9 00
    sta via_acr             ;0792  8d 4b e8
    lda via_ifr             ;0795  ad 4d e8

lab_0798_wait_dat:
    lda via_ifr             ;0798  ad 4d e8
    and #0x40               ;079b  29 40
    bne lab_07a5_frmerr     ;079d  d0 06        Branch if timer has elapsed

    ;Timer did not elapse

    jsr sub_07ff_debpia     ;079f  20 ff 07     Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0798_wait_dat   ;07a2  b0 f4        Branch if IEC DATA = 1

    ;IEC DATA = 0
    rts                     ;07a4  60

;Does something with IEC, ultimately prints "BAD DATA TRANSFER TO VIC/C64" message
lab_07a5_frmerr:
    txa                     ;07a5  8a
    pha                     ;07a6  48
    ldx #0x08               ;07a7  a2 08

lab_07a9:
    jsr sub_07db_clkhi      ;07a9  20 db 07
    jsr sub_0861_delay      ;07ac  20 61 08
    jsr sub_07e4_clklo      ;07af  20 e4 07

    lda #0x04               ;07b2  a9 04
    sta via_timer_hi        ;07b4  8d 45 e8
    sta via_timer_lo        ;07b7  8d 44 e8

    lda #0x00               ;07ba  a9 00
    sta via_acr             ;07bc  8d 4b e8
    lda via_ifr             ;07bf  ad 4d e8

lab_07c2_wait_dat:
    lda via_ifr             ;07c2  ad 4d e8
    and #0x40               ;07c5  29 40
    bne lab_07d0            ;07c7  d0 07

    jsr sub_07ff_debpia     ;07c9  20 ff 07     Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_07c2_wait_dat   ;07cc  b0 f4        Branch if IEC DATA = 1
    bcc lab_07d3            ;07ce  90 03        Branch always

lab_07d0:
    dex                     ;07d0  ca
    bne lab_07a9            ;07d1  d0 d6

lab_07d3:
    ldy #0x01               ;07d3  a0 01
    jsr sub_098b_print_msg  ;07d5  20 8b 09     Y=1 BAD DATA TRANSFER TO VIC/C64
    pla                     ;07d8  68
    tax                     ;07d9  aa
    rts                     ;07da  60

;sipod connects directly to user port
;possible connections:
;
;iec port            user port (VIA DDRA / PORTA)
;
;2 gnd black         : a gnd
;3 atn yellow        : b=ca1, c=pa0
;4 blu clk           : h=pa4, j=pa5, k=pa6       matches sub_07db_clkhi
;5 red data          : e=pa2, f=pa3, l=pa7       matches sub_07ed_datahi

;PA7 DATA
;PA6 CLK
;PA5 CLK
;PA4 CLK
;PA3 DATA
;PA2 DATA
;PA1
;PA0 ATN (also to CA1 ATN)

sub_07db_clkhi:
    lda via_ddra            ;07db  ad 43 e8     VIA DDR A (User Port)
    and #0b10001111         ;07de  29 8f        CLK (PA6,PA5,PA4) = input, others unchanged
    sta via_ddra            ;07e0  8d 43 e8
    rts                     ;07e3  60

sub_07e4_clklo:
    lda via_ddra            ;07e4  ad 43 e8     VIA DDR A (User Port)
    ora #0b01110000         ;07e7  09 70        CLK (PA6,PA5,PA4) = output, others unchanged
    sta via_ddra            ;07e9  8d 43 e8
    rts                     ;07ec  60

sub_07ed_datahi:
    lda via_ddra            ;07ed  ad 43 e8     VIA DDR A (User Port)
    and #0b01110011         ;07f0  29 73        DATA (PA7,PA3,PA2) = input, others unchanged
    sta via_ddra            ;07f2  8d 43 e8
    rts                     ;07f5  60

sub_07f6_datalo:
    lda via_ddra            ;07f6  ad 43 e8     VIA DDR A (User Port)
    ora #0b10001100         ;07f9  09 8c        DATA (PA7,PA3,PA2) = output, others unchanged
    sta via_ddra            ;07fb  8d 43 e8
    rts                     ;07fe  60

;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
sub_07ff_debpia:
    lda via_porta           ;07ff  ad 4f e8     VIA Port A (User Port)
    cmp via_porta           ;0802  cd 4f e8
    bne sub_07ff_debpia     ;0805  d0 f8
    asl a                   ;0807  0a           Shifts DATA into CARRY, CLK into bit 7
    rts                     ;0808  60

;XXX appears to never be used
lab_0809_w1ms:
    txa                     ;0809  8a
    ldx #0xb8               ;080a  a2 b8

lab_080c:
    dex                     ;080c  ca
    bne lab_080c            ;080d  d0 fd
    tax                     ;080f  aa
    rts                     ;0810  60

;
lab_0811:
    ldy #0x00               ;0811  a0 00

;Print re-enter sipod message
lab_0813_loop:
    lda mem_0cab_reenter_sipod_msg,y ;0813  b9 ab 0c
    beq lab_081e            ;0816  f0 06
    jsr sub_ffd2            ;0818  20 d2 ff
    iny                     ;081b  c8
    bne lab_0813_loop       ;081c  d0 f5

lab_081e:
    lda #0x7f               ;081e  a9 7f
    sta mem_e84e            ;0820  8d 4e e8
    lda mem_0daa            ;0823  ad aa 0d
    sta mem_e84c            ;0826  8d 4c e8
    cmp #0x0e               ;0829  c9 0e
    bne lab_0830            ;082b  d0 03
    jsr sub_ffd2            ;082d  20 d2 ff

lab_0830:
    sei                     ;0830  78
    lda #0x3d               ;0831  a9 3d
    sta pia1_e813_crb       ;0833  8d 13 e8
    ldx mem_0da6_save_cinv  ;0836  ae a6 0d
    ldy mem_0da6_save_cinv+1;0839  ac a7 0d

    lda mem_fffe            ;083c  ad fe ff
    cmp #0x6b               ;083f  c9 6b
    beq lab_0852_basic_1    ;0841  f0 0f      Branch if BASIC 1

    stx cinv                ;0843  86 90
    sty cinv+1              ;0845  84 91
    cli                     ;0847  58

    cmp #0x1b               ;0848  c9 1b
    beq lab_084f_basic_2    ;084a  f0 03

    jmp b4ready             ;084c  4c ff b3   BASIC 4 Print READY. and await next BASIC command

lab_084f_basic_2:
    jmp b2ready             ;084f  4c 89 c3   BASIC 2 Print READY. and await next BASIC command

lab_0852_basic_1:
    stx b1cinv              ;0852  8e 19 02
    sty b1cinv+1            ;0855  8c 1a 02
    lda satus               ;0858  a5 96
    sta mem_020c            ;085a  8d 0c 02
    cli                     ;085d  58
    jmp b1ready             ;085e  4c 8b c3   BASIC 1 Print READY. and await next BASIC command


sub_0861_delay:
    ldy #0x04               ;0861  a0 04

lab_0863:
    dey                     ;0863  88
    bne lab_0863            ;0864  d0 fd
    rts                     ;0866  60


;Send byte to IEEE-488 maybe
sub_0867_ieee_out:
    sei                     ;0867  78
    bit mem_00b3            ;0868  24 b3
    bpl lab_0874            ;086a  10 08

    lda via_portb           ;086c  ad 40 e8
    and #~0x04              ;086f  29 fb        IEEE-488 ATN off
    sta via_portb           ;0871  8d 40 e8

lab_0874:
    bit satus               ;0874  24 96
    bvc lab_087d            ;0876  50 05        Branch if EOF flag is not set

    lda #0x34               ;0878  a9 34
    sta pia1_cra            ;087a  8d 11 e8

lab_087d:
    lda #0x3c               ;087d  a9 3c
    sta pia2_crb            ;087f  8d 23 e8

    lda via_portb           ;0882  ad 40 e8
    and #0x41               ;0885  29 41
    cmp #0x41               ;0887  c9 41
    bne lab_0890            ;0889  d0 05

    lda #0x80               ;088b  a9 80
    sta satus               ;088d  85 96        SATUS = Device not present
    rts                     ;088f  60

lab_0890:
    lda mem_00a5_iec_bsour1 ;0890  a5 a5
    eor #0xff               ;0892  49 ff
    sta pia2_portb          ;0894  8d 22 e8     IEEE-488 data bus output

lab_0897:
    bit via_portb           ;0897  2c 40 e8
    bvc lab_0897            ;089a  50 fb

    lda #0x34               ;089c  a9 34
    sta pia2_crb            ;089e  8d 23 e8

lab_08a1:
    lda #0xff               ;08a1  a9 ff
    sta via_timer_hi        ;08a3  8d 45 e8

lab_08a6:
    lda via_portb           ;08a6  ad 40 e8
    bit via_ifr             ;08a9  2c 4d e8
    bvs lab_08c1            ;08ac  70 13
    lsr a                   ;08ae  4a
    bcc lab_08a6            ;08af  90 f5


;pia2_crb=0x3c, pia2_portb=0xff, pia1_cra=0x3c
sub_08b1:
    lda #0x3c               ;08b1  a9 3c
    sta pia2_crb            ;08b3  8d 23 e8
    lda #0xff               ;08b6  a9 ff
    sta pia2_portb          ;08b8  8d 22 e8     IEEE-488 data bus output
    lda #0x3c               ;08bb  a9 3c
    sta pia1_cra            ;08bd  8d 11 e8
    rts                     ;08c0  60


lab_08c1:
    bit mem_03fc            ;08c1  2c fc 03
    bpl sub_08d3            ;08c4  10 0d
    lda pia1_portb          ;08c6  ad 12 e8
    cmp #0xef               ;08c9  c9 ef
    bne lab_08a1            ;08cb  d0 d4
    jsr sub_08d3            ;08cd  20 d3 08
    jmp lab_0811            ;08d0  4c 11 08


sub_08d3:
    lda #0x01               ;08d3  a9 01      0x01 = Direction when timeout occurred = writing
    sta satus               ;08d5  85 96

    jsr sub_08b1            ;08d7  20 b1 08   pia2_crb=0x3c, pia2_portb=0xff, pia1_cra=0x3c

    lda via_portb           ;08da  ad 40 e8
    ora #0x06               ;08dd  09 06
    sta via_portb           ;08df  8d 40 e8
    rts                     ;08e2  60


;Delays unknown period
sub_08e3_delay:
    lda #0x00               ;08e3  a9 00
    sta mem_0d71_delay_cnt  ;08e5  8d 71 0d
lab_08e8_loop:
    dec mem_0d71_delay_cnt  ;08e8  ce 71 0d
    bne lab_08e8_loop       ;08eb  d0 fb
    rts                     ;08ed  60


;sub_08ee is called only from inside interrupt handler
sub_08ee:
    jsr sub_07f6_datalo     ;08ee  20 f6 07
    ;Fall through

;sub_08f1 is called only from inside interrupt handler
sub_08f1:
    jsr sub_07db_clkhi      ;08f1  20 db 07
    ;Fall through

sub_08f4:
    lda #0x3c               ;08f4  a9 3c
    sta pia2_cra            ;08f6  8d 21 e8

    lda via_portb           ;08f9  ad 40 e8
    ora #0x06               ;08fc  09 06
    sta via_portb           ;08fe  8d 40 e8

    lda #0x00               ;0901  a9 00        SATUS = OK
    sta satus               ;0903  85 96
    sta mem_00b7            ;0905  85 b7
    rts                     ;0907  60


;Read byte from IEEE-488 maybe
sub_0908_ieee488_in:
    lda satus               ;0908  a5 96
    bne lab_0948_timeout    ;090a  d0 3c        Branch if not OK

    lda #0x34               ;090c  a9 34
    sta pia2_cra            ;090e  8d 21 e8

    lda via_portb           ;0911  ad 40 e8
    ora #0x02               ;0914  09 02        IEEE-488 NRFD out = ?
    sta via_portb           ;0916  8d 40 e8

lab_0919_loop:
    lda #0xff               ;0919  a9 ff
    sta via_timer_hi        ;091b  8d 45 e8

lab_091e:
    bit via_ifr             ;091e  2c 4d e8
    bvc lab_0951            ;0921  50 2e
    lda mem_03fc            ;0923  ad fc 03
    bpl lab_093b            ;0926  10 13
    lda pia1_portb          ;0928  ad 12 e8
    cmp #0xef               ;092b  c9 ef
    bne lab_0919_loop       ;092d  d0 ea

    lda #0x01               ;092f  a9 01        1 = Direction when timeout occurred = writing
    ora satus               ;0931  05 96
    sta satus               ;0933  85 96

    lda #0x3c               ;0935  a9 3c
    sta pia2_crb            ;0937  8d 23 e8
    rts                     ;093a  60

lab_093b:
    lda via_portb           ;093b  ad 40 e8
    and #0xfd               ;093e  29 fd
    sta via_portb           ;0940  8d 40 e8

    lda #0x34               ;0943  a9 34
    sta pia2_cra            ;0945  8d 21 e8

lab_0948_timeout:
    lda #0x02               ;0948  a9 02        2 = Timeout error
    ora satus               ;094a  05 96
    sta satus               ;094c  85 96

    lda #0x0d               ;094e  a9 0d
    rts                     ;0950  60

lab_0951:
    bit via_portb           ;0951  2c 40 e8
    bmi lab_091e            ;0954  30 c8

    lda via_portb           ;0956  ad 40 e8
    and #0xfd               ;0959  29 fd
    sta via_portb           ;095b  8d 40 e8

    bit pia1_porta          ;095e  2c 10 e8
    bvs lab_0969            ;0961  70 06        Branch if IEEE-488 EOI = ?

    lda #0x40               ;0963  a9 40        0x40 = End of file
    ora satus               ;0965  05 96
    sta satus               ;0967  85 96

lab_0969:
    lda pia2_porta          ;0969  ad 20 e8     IEEE-488 data bus input
    eor #0xff               ;096c  49 ff
    pha                     ;096e  48
    lda #0x3c               ;096f  a9 3c
    sta pia2_cra            ;0971  8d 21 e8

lab_0974_loop:
    bit via_portb           ;0974  2c 40 e8
    bmi lab_0984            ;0977  30 0b        Loop until IEEE-488 DAV = ?

    lda via_porta           ;0979  ad 4f e8     VIA Port A (User Port)
    lsr a                   ;097c  4a           Rotate ATN->Carry
    bcs lab_0974_loop       ;097d  b0 f5        Loop until IEC ATN=?asserted?

    jsr sub_07f6_datalo     ;097f  20 f6 07     Set data = low
    bne lab_0974_loop       ;0982  d0 f0        Branch always

lab_0984:
    lda #0x34               ;0984  a9 34
    sta pia2_cra            ;0986  8d 21 e8
    pla                     ;0989  68
    rts                     ;098a  60

;Y=message number
sub_098b_print_msg:
    txa                     ;098b  8a
    pha                     ;098c  48
    ldx #0x00               ;098d  a2 00

lab_098f:
    dey                     ;098f  88
    beq lab_099a_loop       ;0990  f0 08

lab_0992:
    inx                     ;0992  e8
    lda mem_09b4_msgs,x     ;0993  bd b4 09
    bne lab_0992            ;0996  d0 fa
    beq lab_098f            ;0998  f0 f5

lab_099a_loop:
    inx                     ;099a  e8
    lda mem_09b4_msgs,x     ;099b  bd b4 09
    beq lab_09a9            ;099e  f0 09
    eor mem_0dab            ;09a0  4d ab 0d
    sta screen,y            ;09a3  99 00 80
    iny                     ;09a6  c8
    bne lab_099a_loop       ;09a7  d0 f1

lab_09a9:
    pla                     ;09a9  68
    tax                     ;09aa  aa
    lda mem_0dab            ;09ab  ad ab 0d
    eor #0x80               ;09ae  49 80
    sta mem_0dab            ;09b0  8d ab 0d
    rts                     ;09b3  60

mem_09b4_msgs:
;Y=1
    .ascii "***  BAD DATA TRANSFER TO VIC/C64  ***"
    .byte 0

;Y=2
    .ascii "*** BAD DATA RECEIVED FROM VIC/C64 ***"
    .byte 0

;Y=3
    .ascii "*** TOO MANY FILES OPEN!  MAX = 10 ***"
    .byte 0

;Y=4
    .ascii "*** VIC/C64 HOLDING DATA LINE LOW! ***"
    .byte 0

;Y=5
    .ascii "** FILE NOT FOUND IN INTERNAL TABLE **"
    .byte 0

    .byte 0x00              ;0a77  00          DATA 0x00
    .byte 0x00              ;0a78  00          DATA 0x00
    .byte 0x00              ;0a79  00          DATA 0x00
    .byte 0x00              ;0a7a  00          DATA 0x00
    .byte 0x00              ;0a7b  00          DATA 0x00
    .byte 0x00              ;0a7c  00          DATA 0x00
    .byte 0x00              ;0a7d  00          DATA 0x00

mem_0a7e_splash:
    .byte 0x13, 0x13, 0x93
    .byte 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d
    .byte 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d
    .byte 0x0f, 0x13, 0x11, 0x11, 0x11
    .byte 0xd4
    .ascii "HIS MACHINE IS RUNNING THE '"
    .byte 0xd3, 0xc9, 0xd0, 0xcf, 0xc4, 0x27, 0x0d, 0x0d
    .byte 0xd6, 0xc9, 0xc3
    .ascii "20 & "
    .byte 0xc3, 0xc2, 0xcd
    .ascii "64 SERIAL TO PARALLEL"
    .byte 0x0d, 0x0d, 0xc9, 0xc5, 0xc5, 0xc5
    .ascii " SOFTWARE INTERFACE BY:-"
    .byte 0x0d, 0x0d
    .ascii "  "
    .byte 0xa7
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3

    .byte 0xa5              ;0b1e  a5          DATA 0xa5
    .byte 0x0d              ;0b1f  0d          DATA 0x0d
    .byte 0x20              ;0b20  20          DATA 0x20 ' '
    .byte 0x20              ;0b21  20          DATA 0x20 ' '
    .byte 0xa7              ;0b22  a7          DATA 0xa7
    .byte 0x20              ;0b23  20          DATA 0x20 ' '
    .byte 0x12              ;0b24  12          DATA 0x12
    .byte 0xac              ;0b25  ac          DATA 0xac
    .byte 0xac              ;0b26  ac          DATA 0xac
    .byte 0x92              ;0b27  92          DATA 0x92
    .byte 0xa1              ;0b28  a1          DATA 0xa1
    .byte 0x20              ;0b29  20          DATA 0x20 ' '
    .byte 0x12              ;0b2a  12          DATA 0x12
    .byte 0x20              ;0b2b  20          DATA 0x20 ' '
    .byte 0x92              ;0b2c  92          DATA 0x92
    .byte 0x20              ;0b2d  20          DATA 0x20 ' '
    .byte 0x12              ;0b2e  12          DATA 0x12
    .byte 0xac              ;0b2f  ac          DATA 0xac
    .byte 0xbb              ;0b30  bb          DATA 0xbb
    .byte 0x92              ;0b31  92          DATA 0x92
    .byte 0x20              ;0b32  20          DATA 0x20 ' '
    .byte 0x12              ;0b33  12          DATA 0x12
    .byte 0xac              ;0b34  ac          DATA 0xac
    .byte 0xbb              ;0b35  bb          DATA 0xbb
    .byte 0x92              ;0b36  92          DATA 0x92
    .byte 0x20              ;0b37  20          DATA 0x20 ' '
    .byte 0x12              ;0b38  12          DATA 0x12
    .byte 0xac              ;0b39  ac          DATA 0xac
    .byte 0xbb              ;0b3a  bb          DATA 0xbb
    .byte 0x92              ;0b3b  92          DATA 0x92
    .byte 0x20              ;0b3c  20          DATA 0x20 ' '
    .byte 0x12              ;0b3d  12          DATA 0x12
    .byte 0xac              ;0b3e  ac          DATA 0xac
    .byte 0xbb              ;0b3f  bb          DATA 0xbb
    .byte 0x92              ;0b40  92          DATA 0x92
    .byte 0x20              ;0b41  20          DATA 0x20 ' '
    .byte 0x12              ;0b42  12          DATA 0x12
    .byte 0xac              ;0b43  ac          DATA 0xac
    .byte 0xbb              ;0b44  bb          DATA 0xbb
    .byte 0x92              ;0b45  92          DATA 0x92
    .byte 0x20              ;0b46  20          DATA 0x20 ' '
    .byte 0x12              ;0b47  12          DATA 0x12
    .byte 0xac              ;0b48  ac          DATA 0xac
    .byte 0xbb              ;0b49  bb          DATA 0xbb
    .byte 0x92              ;0b4a  92          DATA 0x92
    .byte 0x20              ;0b4b  20          DATA 0x20 ' '
    .byte 0x12              ;0b4c  12          DATA 0x12
    .byte 0xbb              ;0b4d  bb          DATA 0xbb
    .byte 0xac              ;0b4e  ac          DATA 0xac
    .byte 0x92              ;0b4f  92          DATA 0x92
    .byte 0x20              ;0b50  20          DATA 0x20 ' '
    .byte 0xa5              ;0b51  a5          DATA 0xa5
    .byte 0x0d              ;0b52  0d          DATA 0x0d
    .byte 0x20              ;0b53  20          DATA 0x20 ' '
    .byte 0x20              ;0b54  20          DATA 0x20 ' '
    .byte 0xa7              ;0b55  a7          DATA 0xa7
    .byte 0x20              ;0b56  20          DATA 0x20 ' '
    .byte 0xa1              ;0b57  a1          DATA 0xa1
    .byte 0xa1              ;0b58  a1          DATA 0xa1
    .byte 0xa1              ;0b59  a1          DATA 0xa1
    .byte 0x20              ;0b5a  20          DATA 0x20 ' '
    .byte 0x12              ;0b5b  12          DATA 0x12
    .byte 0x20              ;0b5c  20          DATA 0x20 ' '
    .byte 0x92              ;0b5d  92          DATA 0x92
    .byte 0x20              ;0b5e  20          DATA 0x20 ' '
    .byte 0xa1              ;0b5f  a1          DATA 0xa1
    .byte 0x20              ;0b60  20          DATA 0x20 ' '
    .byte 0x20              ;0b61  20          DATA 0x20 ' '
    .byte 0x12              ;0b62  12          DATA 0x12
    .byte 0xac              ;0b63  ac          DATA 0xac
    .byte 0x92              ;0b64  92          DATA 0x92
    .byte 0xbf              ;0b65  bf          DATA 0xbf
    .byte 0x20              ;0b66  20          DATA 0x20 ' '
    .byte 0xa1              ;0b67  a1          DATA 0xa1
    .byte 0x12              ;0b68  12          DATA 0x12
    .byte 0xa1              ;0b69  a1          DATA 0xa1
    .byte 0x92              ;0b6a  92          DATA 0x92
    .byte 0x20              ;0b6b  20          DATA 0x20 ' '
    .byte 0x12              ;0b6c  12          DATA 0x12
    .byte 0xac              ;0b6d  ac          DATA 0xac
    .byte 0xa2              ;0b6e  a2          DATA 0xa2
    .byte 0x92              ;0b6f  92          DATA 0x92
    .byte 0x20              ;0b70  20          DATA 0x20 ' '
    .byte 0xa1              ;0b71  a1          DATA 0xa1
    .byte 0x12              ;0b72  12          DATA 0x12
    .byte 0xa1              ;0b73  a1          DATA 0xa1
    .byte 0x92              ;0b74  92          DATA 0x92
    .byte 0x20              ;0b75  20          DATA 0x20 ' '
    .byte 0x12              ;0b76  12          DATA 0x12
    .byte 0xac              ;0b77  ac          DATA 0xac
    .byte 0x92              ;0b78  92          DATA 0x92
    .byte 0xbf              ;0b79  bf          DATA 0xbf
    .byte 0x92              ;0b7a  92          DATA 0x92
    .byte 0x20              ;0b7b  20          DATA 0x20 ' '
    .byte 0x12              ;0b7c  12          DATA 0x12
    .byte 0xa1              ;0b7d  a1          DATA 0xa1
    .byte 0x92              ;0b7e  92          DATA 0x92
    .byte 0xa1              ;0b7f  a1          DATA 0xa1
    .byte 0x20              ;0b80  20          DATA 0x20 ' '
    .byte 0xa5              ;0b81  a5          DATA 0xa5
    .byte 0x0d              ;0b82  0d          DATA 0x0d
    .byte 0x20              ;0b83  20          DATA 0x20 ' '
    .byte 0x20              ;0b84  20          DATA 0x20 ' '
    .byte 0xa7              ;0b85  a7          DATA 0xa7
    .byte 0x20              ;0b86  20          DATA 0x20 ' '
    .byte 0xa1              ;0b87  a1          DATA 0xa1
    .byte 0xa1              ;0b88  a1          DATA 0xa1
    .byte 0xa1              ;0b89  a1          DATA 0xa1
    .byte 0x20              ;0b8a  20          DATA 0x20 ' '
    .byte 0x12              ;0b8b  12          DATA 0x12
    .byte 0x20              ;0b8c  20          DATA 0x20 ' '
    .byte 0x92              ;0b8d  92          DATA 0x92
    .byte 0x20              ;0b8e  20          DATA 0x20 ' '
    .byte 0x12              ;0b8f  12          DATA 0x12
    .byte 0xbc              ;0b90  bc          DATA 0xbc
    .byte 0xbe              ;0b91  be          DATA 0xbe
    .byte 0x92              ;0b92  92          DATA 0x92
    .byte 0x20              ;0b93  20          DATA 0x20 ' '
    .byte 0xa1              ;0b94  a1          DATA 0xa1
    .byte 0x12              ;0b95  12          DATA 0x12
    .byte 0xa1              ;0b96  a1          DATA 0xa1
    .byte 0x92              ;0b97  92          DATA 0x92
    .byte 0x20              ;0b98  20          DATA 0x20 ' '
    .byte 0x12              ;0b99  12          DATA 0x12
    .byte 0xbc              ;0b9a  bc          DATA 0xbc
    .byte 0xbe              ;0b9b  be          DATA 0xbe
    .byte 0x92              ;0b9c  92          DATA 0x92
    .byte 0x20              ;0b9d  20          DATA 0x20 ' '
    .byte 0xa1              ;0b9e  a1          DATA 0xa1
    .byte 0x20              ;0b9f  20          DATA 0x20 ' '
    .byte 0x20              ;0ba0  20          DATA 0x20 ' '
    .byte 0x12              ;0ba1  12          DATA 0x12
    .byte 0xbc              ;0ba2  bc          DATA 0xbc
    .byte 0xbe              ;0ba3  be          DATA 0xbe
    .byte 0x92              ;0ba4  92          DATA 0x92
    .byte 0x20              ;0ba5  20          DATA 0x20 ' '
    .byte 0xa1              ;0ba6  a1          DATA 0xa1
    .byte 0x12              ;0ba7  12          DATA 0x12
    .byte 0xa1              ;0ba8  a1          DATA 0xa1
    .byte 0x92              ;0ba9  92          DATA 0x92
    .byte 0x20              ;0baa  20          DATA 0x20 ' '
    .byte 0x12              ;0bab  12          DATA 0x12
    .byte 0xa1              ;0bac  a1          DATA 0xa1
    .byte 0x92              ;0bad  92          DATA 0x92
    .byte 0xa1              ;0bae  a1          DATA 0xa1
    .byte 0x20              ;0baf  20          DATA 0x20 ' '
    .byte 0xa5              ;0bb0  a5          DATA 0xa5
    .byte 0x0d              ;0bb1  0d          DATA 0x0d
    .byte 0x20              ;0bb2  20          DATA 0x20 ' '
    .byte 0x20              ;0bb3  20          DATA 0x20 ' '
    .byte 0xa7              ;0bb4  a7          DATA 0xa7
    .byte 0x20              ;0bb5  20          DATA 0x20 ' '
    .byte 0x20              ;0bb6  20          DATA 0x20 ' '
    .byte 0x20              ;0bb7  20          DATA 0x20 ' '
    .byte 0x20              ;0bb8  20          DATA 0x20 ' '
    .byte 0x20              ;0bb9  20          DATA 0x20 ' '
    .byte 0x20              ;0bba  20          DATA 0x20 ' '
    .byte 0x20              ;0bbb  20          DATA 0x20 ' '
    .byte 0x20              ;0bbc  20          DATA 0x20 ' '
    .byte 0x20              ;0bbd  20          DATA 0x20 ' '
    .byte 0x20              ;0bbe  20          DATA 0x20 ' '
    .byte 0x20              ;0bbf  20          DATA 0x20 ' '
    .byte 0x20              ;0bc0  20          DATA 0x20 ' '
    .byte 0x20              ;0bc1  20          DATA 0x20 ' '
    .byte 0x20              ;0bc2  20          DATA 0x20 ' '
    .byte 0x20              ;0bc3  20          DATA 0x20 ' '
    .byte 0x20              ;0bc4  20          DATA 0x20 ' '
    .byte 0x20              ;0bc5  20          DATA 0x20 ' '
    .byte 0x20              ;0bc6  20          DATA 0x20 ' '
    .byte 0x20              ;0bc7  20          DATA 0x20 ' '
    .byte 0x20              ;0bc8  20          DATA 0x20 ' '
    .byte 0x20              ;0bc9  20          DATA 0x20 ' '
    .byte 0x20              ;0bca  20          DATA 0x20 ' '
    .byte 0x20              ;0bcb  20          DATA 0x20 ' '
    .byte 0x20              ;0bcc  20          DATA 0x20 ' '
    .byte 0x20              ;0bcd  20          DATA 0x20 ' '
    .byte 0x20              ;0bce  20          DATA 0x20 ' '
    .byte 0x20              ;0bcf  20          DATA 0x20 ' '
    .byte 0x20              ;0bd0  20          DATA 0x20 ' '
    .byte 0xa5              ;0bd1  a5          DATA 0xa5
    .byte 0x0d              ;0bd2  0d          DATA 0x0d
    .byte 0x20              ;0bd3  20          DATA 0x20 ' '
    .byte 0x20              ;0bd4  20          DATA 0x20 ' '
    .byte 0xa7              ;0bd5  a7          DATA 0xa7
    .byte 0x20              ;0bd6  20          DATA 0x20 ' '
    .byte 0x37              ;0bd7  37          DATA 0x37 '7'
    .byte 0x20              ;0bd8  20          DATA 0x20 ' '
    .byte 0xc3              ;0bd9  c3          DATA 0xc3
    .byte 0x4c              ;0bda  4c          DATA 0x4c 'L'
    .byte 0x59              ;0bdb  59          DATA 0x59 'Y'
    .byte 0x44              ;0bdc  44          DATA 0x44 'D'
    .byte 0x45              ;0bdd  45          DATA 0x45 'E'
    .byte 0x53              ;0bde  53          DATA 0x53 'S'
    .byte 0x44              ;0bdf  44          DATA 0x44 'D'
    .byte 0x41              ;0be0  41          DATA 0x41 'A'
    .byte 0x4c              ;0be1  4c          DATA 0x4c 'L'
    .byte 0x45              ;0be2  45          DATA 0x45 'E'
    .byte 0x20              ;0be3  20          DATA 0x20 ' '
    .byte 0xc3              ;0be4  c3          DATA 0xc3
    .byte 0x4c              ;0be5  4c          DATA 0x4c 'L'
    .byte 0x4f              ;0be6  4f          DATA 0x4f 'O'
    .byte 0x53              ;0be7  53          DATA 0x53 'S'
    .byte 0x45              ;0be8  45          DATA 0x45 'E'
    .byte 0x2c              ;0be9  2c          DATA 0x2c ','
    .byte 0x20              ;0bea  20          DATA 0x20 ' '
    .byte 0x20              ;0beb  20          DATA 0x20 ' '
    .byte 0x20              ;0bec  20          DATA 0x20 ' '
    .byte 0x20              ;0bed  20          DATA 0x20 ' '
    .byte 0x20              ;0bee  20          DATA 0x20 ' '
    .byte 0x20              ;0bef  20          DATA 0x20 ' '
    .byte 0x20              ;0bf0  20          DATA 0x20 ' '
    .byte 0x20              ;0bf1  20          DATA 0x20 ' '
    .byte 0xa5              ;0bf2  a5          DATA 0xa5
    .byte 0x0d              ;0bf3  0d          DATA 0x0d
    .byte 0x20              ;0bf4  20          DATA 0x20 ' '
    .byte 0x20              ;0bf5  20          DATA 0x20 ' '
    .byte 0xa7              ;0bf6  a7          DATA 0xa7
    .byte 0x20              ;0bf7  20          DATA 0x20 ' '
    .byte 0xc2              ;0bf8  c2          DATA 0xc2
    .byte 0x4f              ;0bf9  4f          DATA 0x4f 'O'
    .byte 0x52              ;0bfa  52          DATA 0x52 'R'
    .byte 0x45              ;0bfb  45          DATA 0x45 'E'
    .byte 0x48              ;0bfc  48          DATA 0x48 'H'
    .byte 0x41              ;0bfd  41          DATA 0x41 'A'
    .byte 0x4d              ;0bfe  4d          DATA 0x4d 'M'
    .byte 0x57              ;0bff  57          DATA 0x57 'W'
    .byte 0x4f              ;0c00  4f          DATA 0x4f 'O'
    .byte 0x4f              ;0c01  4f          DATA 0x4f 'O'
    .byte 0x44              ;0c02  44          DATA 0x44 'D'
    .byte 0x2c              ;0c03  2c          DATA 0x2c ','
    .byte 0x20              ;0c04  20          DATA 0x20 ' '
    .byte 0xc8              ;0c05  c8          DATA 0xc8
    .byte 0x45              ;0c06  45          DATA 0x45 'E'
    .byte 0x52              ;0c07  52          DATA 0x52 'R'
    .byte 0x54              ;0c08  54          DATA 0x54 'T'
    .byte 0x53              ;0c09  53          DATA 0x53 'S'
    .byte 0x2c              ;0c0a  2c          DATA 0x2c ','
    .byte 0x20              ;0c0b  20          DATA 0x20 ' '
    .byte 0x20              ;0c0c  20          DATA 0x20 ' '
    .byte 0x20              ;0c0d  20          DATA 0x20 ' '
    .byte 0x20              ;0c0e  20          DATA 0x20 ' '
    .byte 0x20              ;0c0f  20          DATA 0x20 ' '
    .byte 0x20              ;0c10  20          DATA 0x20 ' '
    .byte 0x20              ;0c11  20          DATA 0x20 ' '
    .byte 0x20              ;0c12  20          DATA 0x20 ' '
    .byte 0xa5              ;0c13  a5          DATA 0xa5
    .byte 0x0d              ;0c14  0d          DATA 0x0d
    .byte 0x20              ;0c15  20          DATA 0x20 ' '
    .byte 0x20              ;0c16  20          DATA 0x20 ' '
    .byte 0xa7              ;0c17  a7          DATA 0xa7
    .byte 0x20              ;0c18  20          DATA 0x20 ' '
    .byte 0xd7              ;0c19  d7          DATA 0xd7
    .byte 0xc4              ;0c1a  c4          DATA 0xc4
    .byte 0x36              ;0c1b  36          DATA 0x36 '6'
    .byte 0x20              ;0c1c  20          DATA 0x20 ' '
    .byte 0x32              ;0c1d  32          DATA 0x32 '2'
    .byte 0xd3              ;0c1e  d3          DATA 0xd3
    .byte 0xc4              ;0c1f  c4          DATA 0xc4
    .byte 0x2e              ;0c20  2e          DATA 0x2e '.'
    .byte 0x20              ;0c21  20          DATA 0x20 ' '
    .byte 0x20              ;0c22  20          DATA 0x20 ' '
    .byte 0xc5              ;0c23  c5          DATA 0xc5
    .byte 0x4e              ;0c24  4e          DATA 0x4e 'N'
    .byte 0x47              ;0c25  47          DATA 0x47 'G'
    .byte 0x4c              ;0c26  4c          DATA 0x4c 'L'
    .byte 0x41              ;0c27  41          DATA 0x41 'A'
    .byte 0x4e              ;0c28  4e          DATA 0x4e 'N'
    .byte 0x44              ;0c29  44          DATA 0x44 'D'
    .byte 0x2e              ;0c2a  2e          DATA 0x2e '.'
    .byte 0x20              ;0c2b  20          DATA 0x20 ' '
    .byte 0x20              ;0c2c  20          DATA 0x20 ' '
    .byte 0x20              ;0c2d  20          DATA 0x20 ' '
    .byte 0x20              ;0c2e  20          DATA 0x20 ' '
    .byte 0x20              ;0c2f  20          DATA 0x20 ' '
    .byte 0x20              ;0c30  20          DATA 0x20 ' '
    .byte 0x20              ;0c31  20          DATA 0x20 ' '
    .byte 0x20              ;0c32  20          DATA 0x20 ' '
    .byte 0x20              ;0c33  20          DATA 0x20 ' '
    .byte 0xa5              ;0c34  a5          DATA 0xa5
    .byte 0x0d              ;0c35  0d          DATA 0x0d
    .byte 0x20              ;0c36  20          DATA 0x20 ' '
    .byte 0x20              ;0c37  20          DATA 0x20 ' '
    .byte 0xa7              ;0c38  a7          DATA 0xa7
    .byte 0x20              ;0c39  20          DATA 0x20 ' '
    .byte 0x20              ;0c3a  20          DATA 0x20 ' '
    .byte 0x20              ;0c3b  20          DATA 0x20 ' '
    .byte 0x20              ;0c3c  20          DATA 0x20 ' '
    .byte 0x20              ;0c3d  20          DATA 0x20 ' '
    .byte 0x20              ;0c3e  20          DATA 0x20 ' '
    .byte 0x20              ;0c3f  20          DATA 0x20 ' '
    .byte 0x20              ;0c40  20          DATA 0x20 ' '
    .byte 0x20              ;0c41  20          DATA 0x20 ' '
    .byte 0x20              ;0c42  20          DATA 0x20 ' '
    .byte 0x20              ;0c43  20          DATA 0x20 ' '
    .byte 0x20              ;0c44  20          DATA 0x20 ' '
    .byte 0x20              ;0c45  20          DATA 0x20 ' '
    .byte 0x20              ;0c46  20          DATA 0x20 ' '
    .byte 0x20              ;0c47  20          DATA 0x20 ' '
    .byte 0x20              ;0c48  20          DATA 0x20 ' '
    .byte 0x20              ;0c49  20          DATA 0x20 ' '
    .byte 0x20              ;0c4a  20          DATA 0x20 ' '
    .byte 0x20              ;0c4b  20          DATA 0x20 ' '
    .byte 0x20              ;0c4c  20          DATA 0x20 ' '
    .byte 0x20              ;0c4d  20          DATA 0x20 ' '
    .byte 0x20              ;0c4e  20          DATA 0x20 ' '
    .byte 0x20              ;0c4f  20          DATA 0x20 ' '
    .byte 0x20              ;0c50  20          DATA 0x20 ' '
    .byte 0x20              ;0c51  20          DATA 0x20 ' '
    .byte 0x20              ;0c52  20          DATA 0x20 ' '
    .byte 0x20              ;0c53  20          DATA 0x20 ' '
    .byte 0x20              ;0c54  20          DATA 0x20 ' '
    .byte 0xa5              ;0c55  a5          DATA 0xa5
    .byte 0x0d              ;0c56  0d          DATA 0x0d
    .byte 0x20              ;0c57  20          DATA 0x20 ' '
    .byte 0x20              ;0c58  20          DATA 0x20 ' '
    .byte 0xa7              ;0c59  a7          DATA 0xa7
    .byte 0x20              ;0c5a  20          DATA 0x20 ' '
    .byte 0xd4              ;0c5b  d4          DATA 0xd4
    .byte 0x45              ;0c5c  45          DATA 0x45 'E'
    .byte 0x4c              ;0c5d  4c          DATA 0x4c 'L'
    .byte 0x45              ;0c5e  45          DATA 0x45 'E'
    .byte 0x50              ;0c5f  50          DATA 0x50 'P'
    .byte 0x48              ;0c60  48          DATA 0x48 'H'
    .byte 0x4f              ;0c61  4f          DATA 0x4f 'O'
    .byte 0x4e              ;0c62  4e          DATA 0x4e 'N'
    .byte 0x45              ;0c63  45          DATA 0x45 'E'
    .byte 0x3a              ;0c64  3a          DATA 0x3a ':'
    .byte 0x20              ;0c65  20          DATA 0x20 ' '
    .byte 0x20              ;0c66  20          DATA 0x20 ' '
    .byte 0x30              ;0c67  30          DATA 0x30 '0'
    .byte 0x31              ;0c68  31          DATA 0x31 '1'
    .byte 0x2d              ;0c69  2d          DATA 0x2d '-'
    .byte 0x39              ;0c6a  39          DATA 0x39 '9'
    .byte 0x35              ;0c6b  35          DATA 0x35 '5'
    .byte 0x33              ;0c6c  33          DATA 0x33 '3'
    .byte 0x2d              ;0c6d  2d          DATA 0x2d '-'
    .byte 0x38              ;0c6e  38          DATA 0x38 '8'
    .byte 0x33              ;0c6f  33          DATA 0x33 '3'
    .byte 0x38              ;0c70  38          DATA 0x38 '8'
    .byte 0x35              ;0c71  35          DATA 0x35 '5'
    .byte 0x20              ;0c72  20          DATA 0x20 ' '
    .byte 0x20              ;0c73  20          DATA 0x20 ' '
    .byte 0x20              ;0c74  20          DATA 0x20 ' '
    .byte 0x20              ;0c75  20          DATA 0x20 ' '
    .byte 0xa5              ;0c76  a5          DATA 0xa5
    .byte 0x0d              ;0c77  0d          DATA 0x0d
    .byte 0x20              ;0c78  20          DATA 0x20 ' '
    .byte 0x20              ;0c79  20          DATA 0x20 ' '
    .byte 0x20              ;0c7a  20          DATA 0x20 ' '
    .byte 0xa3              ;0c7b  a3          DATA 0xa3
    .byte 0xa3              ;0c7c  a3          DATA 0xa3
    .byte 0xa3              ;0c7d  a3          DATA 0xa3
    .byte 0xa3              ;0c7e  a3          DATA 0xa3
    .byte 0xa3              ;0c7f  a3          DATA 0xa3
    .byte 0xa3              ;0c80  a3          DATA 0xa3
    .byte 0xa3              ;0c81  a3          DATA 0xa3
    .byte 0xa3              ;0c82  a3          DATA 0xa3
    .byte 0xa3              ;0c83  a3          DATA 0xa3
    .byte 0xa3              ;0c84  a3          DATA 0xa3
    .byte 0xa3              ;0c85  a3          DATA 0xa3
    .byte 0xa3              ;0c86  a3          DATA 0xa3
    .byte 0xa3              ;0c87  a3          DATA 0xa3
    .byte 0xa3              ;0c88  a3          DATA 0xa3
    .byte 0xa3              ;0c89  a3          DATA 0xa3
    .byte 0xa3              ;0c8a  a3          DATA 0xa3
    .byte 0xa3              ;0c8b  a3          DATA 0xa3
    .byte 0xa3              ;0c8c  a3          DATA 0xa3
    .byte 0xa3              ;0c8d  a3          DATA 0xa3
    .byte 0xa3              ;0c8e  a3          DATA 0xa3
    .byte 0xa3              ;0c8f  a3          DATA 0xa3
    .byte 0xa3              ;0c90  a3          DATA 0xa3
    .byte 0xa3              ;0c91  a3          DATA 0xa3
    .byte 0xa3              ;0c92  a3          DATA 0xa3
    .byte 0xa3              ;0c93  a3          DATA 0xa3
    .byte 0xa3              ;0c94  a3          DATA 0xa3
    .byte 0xa3              ;0c95  a3          DATA 0xa3
    .byte 0xa3              ;0c96  a3          DATA 0xa3
    .byte 0x0d              ;0c97  0d          DATA 0x0d
    .byte 0x0d              ;0c98  0d          DATA 0x0d
    .byte 0x0d              ;0c99  0d          DATA 0x0d
    .byte 0xd6              ;0c9a  d6          DATA 0xd6
    .ascii "ERSION "
    .byte 0xd2
    .ascii "EF: 194"
    .byte 0

mem_0cab_reenter_sipod_msg:
    .byte 0x13, 0x13, 0x93, 0x11, 0x11
    .ascii "RE-ENTER SIPOD WITH:-"
    .byte 0x0d, 0x0d, 0x0d
    .ascii " RUN"

    .byte 0x91              ;0ccc  91          DATA 0x91
    .byte 0x91              ;0ccd  91          DATA 0x91
    .byte 0x91              ;0cce  91          DATA 0x91
    .byte 0x0d              ;0ccf  0d          DATA 0x0d
    .byte 0x00              ;0cd0  00          DATA 0x00
    .byte 0x00              ;0cd1  00          DATA 0x00
    .byte 0x00              ;0cd2  00          DATA 0x00

mem_0cd3_cmds:
    .ascii "M-R"
    .byte 0

    .ascii "B-P"
    .byte 0

    .ascii "B-R"
    .byte 0

    .ascii "U1:"
    .byte 0

    .byte 0xff              ;0ce3  ff          DATA 0xff

;Called only from inside interrupt handler
;Command channel command in [strbuf] parsing/rewriting?
sub_0ce4:
    ldy #0                 ;0ce4  a0 00
    lda [strbuf],y         ;0ce6  b1 01
    cmp #'I                ;0ce8  c9 49      "I"
    beq lab_0cfa_equ_0x49_or_0x55   ;0cea  f0 0e

    iny                     ;0cec  c8
    lda [strbuf],y          ;0ced  b1 01
    cmp #':                 ;0cef  c9 3a      ":"
    bne lab_0d06_ne_0x3a    ;0cf1  d0 13

    ;!= 0x3A
    dey                     ;0cf3  88
    lda [strbuf],y          ;0cf4  b1 01
    cmp #'U                 ;0cf6  c9 55     "U"
    bne lab_0d6c_ne_0x55    ;0cf8  d0 72

lab_0cfa_equ_0x49_or_0x55: ;"I" or "U"
    ldx #0x09               ;0cfa  a2 09

    lda #0x00               ;0cfc  a9 00
lab_0cfe_loop:
    sta mem_0d74_table_count,x ;0cfe  9d 74 0d
    dex                     ;0d01  ca
    bpl lab_0cfe_loop       ;0d02  10 fa
    bmi lab_0d6c_ne_0x55    ;0d04  30 66    Branch always

lab_0d06_ne_0x3a:
    ldx #0x00               ;0d06  a2 00

lab_0d08:
    ldy #0x00               ;0d08  a0 00

lab_0d0a_loop:
    lda mem_0cd3_cmds,x     ;0d0a  bd d3 0c
    beq lab_0d24            ;0d0d  f0 15
    bmi lab_0d6c_ne_0x55    ;0d0f  30 5b
    cmp [strbuf],y        ;0d11  d1 01
    bne lab_0d19            ;0d13  d0 04
    iny                     ;0d15  c8
    inx                     ;0d16  e8
    bpl lab_0d0a_loop       ;0d17  10 f1   Branch always

lab_0d19:
    inx                     ;0d19  e8
    lda mem_0cd3_cmds,x          ;0d1a  bd d3 0c
    bne lab_0d19            ;0d1d  d0 fa
    inx                     ;0d1f  e8
    bpl lab_0d08            ;0d20  10 e6
    bmi lab_0d6c_ne_0x55            ;0d22  30 48

lab_0d24:
    cpx #0x04               ;0d24  e0 04
    bcc lab_0d56            ;0d26  90 2e

lab_0d28_loop:
    lda [strbuf],y        ;0d28  b1 01
    cmp #'0                 ;0d2a  c9 30
    bcc lab_0d32            ;0d2c  90 04
    cmp #'9+1               ;0d2e  c9 3a
    bcc lab_0d37            ;0d30  90 05

lab_0d32:
    iny                     ;0d32  c8
    bpl lab_0d28_loop            ;0d33  10 f3
    bmi lab_0d6c_ne_0x55            ;0d35  30 35

lab_0d37:
    and #0x0f               ;0d37  29 0f
    sta mem_00ff            ;0d39  85 ff
    iny                     ;0d3b  c8
    lda [strbuf],y        ;0d3c  b1 01
    cmp #'0               ;0d3e  c9 30
    bcc lab_0d59              ;0d40  90 17
    cmp #'9+1               ;0d42  c9 3a
    bcs lab_0d59              ;0d44  b0 13
    lda mem_00ff            ;0d46  a5 ff
    asl a                   ;0d48  0a
    asl a                   ;0d49  0a
    adc mem_00ff            ;0d4a  65 ff
    asl a                   ;0d4c  0a
    sta mem_00ff            ;0d4d  85 ff
    lda [strbuf],y        ;0d4f  b1 01
    and #0x0f               ;0d51  29 0f
    adc mem_00ff            ;0d53  65 ff
    .byte 0x2c  ;Skip next two bytes

lab_0d56:
    lda #0x0f
    .byte 0x2c  ;Skip next two bytes

lab_0d59:
    lda 0xff

    ldx #0x09               ;0d5b  a2 09
lab_0d5d:
    cmp mem_0d92_table_sa,x ;0d5d  dd 92 0d
    beq lab_0d67            ;0d60  f0 05
    dex                     ;0d62  ca
    bpl lab_0d5d            ;0d63  10 f8
    bmi lab_0d6c_ne_0x55            ;0d65  30 05  Branch always

lab_0d67:
    lda #0x00               ;0d67  a9 00
    sta mem_0d74_table_count,x  ;0d69  9d 74 0d

lab_0d6c_ne_0x55:
    lda #0x00               ;0d6c  a9 00
    sta mem_00ff            ;0d6e  85 ff
    rts                     ;0d70  60


mem_0d71_delay_cnt:
    .byte 0x20              ;0d71  20          DATA 0x20 ' '


mem_0d72_fa:
    .byte 0x12              ;0d72  12          DATA 0x12

mem_0d73_sa:
    .byte 0xac              ;0d73  ac          DATA 0xac



;5 tables, all cleared to 0 on startup

mem_0d74_table_count:
    .byte 0x92, 0xbf, 0x92, 0x20, 0x12, 0xa1, 0x92, 0xa1, 0x20, 0xa5

mem_0d7e_table_satus:
    .byte 0x0d, 0x20, 0x20, 0xa7, 0x20, 0xa1, 0xa1, 0xa1, 0x20, 0x12

mem_0d88_table_fa:
    .byte 0x20, 0x92, 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20, 0xa1, 0x12

mem_0d92_table_sa:
    .byte 0xa1, 0x92, 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20, 0xa1, 0x20

mem_0d9c_table_bsour1:
    .byte 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20, 0xa1, 0x12, 0xa1, 0x92



mem_0da6_save_cinv:
    .word 0x1220

;XXX unused?
    .byte 0xa1              ;0da8  a1          DATA 0xa1
    .byte 0x92              ;0da9  92          DATA 0x92

mem_0daa:
    .byte 0xa1              ;0daa  a1          DATA 0xa1

mem_0dab:
    .byte 0x20              ;0dab  20          DATA 0x20 ' '

mem_0dac_clydesdale:
    .byte 0xa5              ;0dac  a5          DATA 0xa5
    .byte 0x0d              ;0dad  0d          DATA 0x0d
    .byte 0x20              ;0dae  20          DATA 0x20 ' '
    .byte 0x20              ;0daf  20          DATA 0x20 ' '
    .byte 0xa7              ;0db0  a7          DATA 0xa7
    .byte 0x20              ;0db1  20          DATA 0x20 ' '
    .byte 0x20              ;0db2  20          DATA 0x20 ' '
    .byte 0x20              ;0db3  20          DATA 0x20 ' '
    .byte 0x20              ;0db4  20          DATA 0x20 ' '
    .byte 0x20              ;0db5  20          DATA 0x20 ' '
    .byte 0x20              ;0db6  20          DATA 0x20 ' '
    .byte 0x20              ;0db7  20          DATA 0x20 ' '
    .byte 0x20              ;0db8  20          DATA 0x20 ' '
    .byte 0x20              ;0db9  20          DATA 0x20 ' '
    .byte 0x20              ;0dba  20          DATA 0x20 ' '
    .byte 0x20              ;0dbb  20          DATA 0x20 ' '
    .byte 0x20              ;0dbc  20          DATA 0x20 ' '
    .byte 0x20              ;0dbd  20          DATA 0x20 ' '
    .byte 0x20              ;0dbe  20          DATA 0x20 ' '
    .byte 0x20              ;0dbf  20          DATA 0x20 ' '
    .byte 0x20              ;0dc0  20          DATA 0x20 ' '
    .byte 0x20              ;0dc1  20          DATA 0x20 ' '
    .byte 0x20              ;0dc2  20          DATA 0x20 ' '
    .byte 0x20              ;0dc3  20          DATA 0x20 ' '
    .byte 0x20              ;0dc4  20          DATA 0x20 ' '
    .byte 0x20              ;0dc5  20          DATA 0x20 ' '
    .byte 0x20              ;0dc6  20          DATA 0x20 ' '
    .byte 0x20              ;0dc7  20          DATA 0x20 ' '
    .byte 0x20              ;0dc8  20          DATA 0x20 ' '
    .byte 0x20              ;0dc9  20          DATA 0x20 ' '
    .byte 0x20              ;0dca  20          DATA 0x20 ' '
    .byte 0x20              ;0dcb  20          DATA 0x20 ' '
    .byte 0x20              ;0dcc  20          DATA 0x20 ' '
    .byte 0xa5              ;0dcd  a5          DATA 0xa5
    .byte 0x0d              ;0dce  0d          DATA 0x0d
    .byte 0x20              ;0dcf  20          DATA 0x20 ' '
    .byte 0x20              ;0dd0  20          DATA 0x20 ' '
    .byte 0xa7              ;0dd1  a7          DATA 0xa7
    .byte 0x20              ;0dd2  20          DATA 0x20 ' '
    .byte 0x37              ;0dd3  37          DATA 0x37 '7'
    .byte 0x20              ;0dd4  20          DATA 0x20 ' '
    .byte 0xc3              ;0dd5  c3          DATA 0xc3
    .byte 0x4c              ;0dd6  4c          DATA 0x4c 'L'
    .byte 0x59              ;0dd7  59          DATA 0x59 'Y'
    .byte 0x44              ;0dd8  44          DATA 0x44 'D'
    .byte 0x45              ;0dd9  45          DATA 0x45 'E'
    .byte 0x53              ;0dda  53          DATA 0x53 'S'
    .byte 0x44              ;0ddb  44          DATA 0x44 'D'
    .byte 0x41              ;0ddc  41          DATA 0x41 'A'
    .byte 0x4c              ;0ddd  4c          DATA 0x4c 'L'
    .byte 0x45              ;0dde  45          DATA 0x45 'E'
    .byte 0x20              ;0ddf  20          DATA 0x20 ' '
    .byte 0xc3              ;0de0  c3          DATA 0xc3
    .byte 0x4c              ;0de1  4c          DATA 0x4c 'L'
    .byte 0x4f              ;0de2  4f          DATA 0x4f 'O'
    .byte 0x53              ;0de3  53          DATA 0x53 'S'
    .byte 0x45              ;0de4  45          DATA 0x45 'E'
    .byte 0x2c              ;0de5  2c          DATA 0x2c ','
    .byte 0x20              ;0de6  20          DATA 0x20 ' '
    .byte 0x20              ;0de7  20          DATA 0x20 ' '
    .byte 0x20              ;0de8  20          DATA 0x20 ' '
    .byte 0x20              ;0de9  20          DATA 0x20 ' '
    .byte 0x20              ;0dea  20          DATA 0x20 ' '
