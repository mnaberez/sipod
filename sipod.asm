;SIPOD
;Reverse-engineered source code
;Assembles with AS6500 (part of Alan R. Baldwin's ASXXXX cross-assemblers package)

    strptr = 0x01
    cinv = 0x90             ;BASIC 2-4 CINV interrupt vector
    satus = 0x96            ;BASIC 2-4 SATUS Status byte for I/O operations
    mem_00a5_iec_bsour1 = 0xa5
    mem_00b1_iec_count = 0xb1
    mem_00b3 = 0xb3
    mem_00b7 = 0xb7
    mem_00ff = 0xff
    stkbot = 0x100          ;Lowest address of the stack page
    b1satus = 0x020c        ;BASIC 1 SATUS Status byte for I/O operations
    b1cinv = 0x0219         ;BASIC 1 CINV interrupt vector
    timout = 0x03fc         ;BASIC 2-4 Timeout Defeat
    screen = 0x8000         ;Screen RAM
    b4ready = 0xb3ff        ;BASIC 4 Print READY. and await next BASIC command
    b2ready = 0xc389        ;BASIC 2 Print READY. and await next BASIC command
    b1ready = 0xc38b        ;BASIC 1 Print READY. and await next BASIC command
    pia1_porta = 0xe810
    pia1_cra = 0xe811
    pia1_portb = 0xe812     ;PIA 1 Port B
    pia1_crb = 0xe813
    pia2_porta = 0xe820     ;PIA 2 Port A IEEE-488 Data Bus Input
    pia2_cra = 0xe821
    pia2_portb = 0xe822     ;PIA 2 Port B IEEE-488 Data Bus Output
    pia2_crb = 0xe823
    via_portb = 0xe840      ;VIA Port B
    via_porta_ca2 = 0xe841  ;VIA Port A with CA2 handshake (User Port)
    via_ddra = 0xe843       ;VIA DDR A (User Port)
    via_timer_lo = 0xe844   ;VIA Timer (low byte)
    via_timer_hi = 0xe845   ;VIA Timer (high byte)
    via_acr = 0xe84b        ;VIA ACR
    via_pcr = 0xe84c        ;VIA PCR
    via_ifr = 0xe84d        ;VIA IFR
    via_ier = 0xe84e        ;VIA IER
    via_porta = 0xe84f      ;VIA Port A (User Port)
    chrout = 0xffd2         ;KERNAL Send a char to the current output device
    irqvec = 0xfffe         ;6502 IRQ Vector

    .area sipod (abs)
    .org 0x03ff

    .word 0x0401 ;PRG file start address

;65535 SYS 1056 : (C) MG BIGNELL
    .word lab_041d                    ;Link to next line
    .word 0xffff                      ;Line number 65535
    .byte 0x9e                        ;SYS
    .ascii " 1056 : (C) MG BIGNELL"   ;1056 = lab_0420
    .byte 0                           ;End of BASIC line
lab_041d:
    .byte 0                           ;End of BASIC line
    .byte 0                           ;End of BASIC program
    nop

lab_0420:
    nop
    nop
    nop
    nop
    nop

    lda via_pcr
    sta mem_0daa_save_pcr ;Save VIA PCR before any changes

    lda #0x93             ;CHR$(147) Clear screen
    jsr chrout

    lda #0x8e             ;CHR$(142) Uppercase mode
    jsr chrout

    lda #0b00001110       ;PCR7=0 \ CB2 interrupt input mode:
                          ;PCR6=0   Set IFR3 on negative transition of CB2
                          ;PCR5=0 / Reading or writing PORT B clears IFR3
                          ;PCR4=0 IFR4 set on neg transition of CB1, cleared by R/W PORT B
                          ;PCR3=1 \
                          ;PCR2=1  CA2 manual output mode: CA2 held high
                          ;PCR1=1 /
                          ;PCR0=0 CA1 interrupt flag set on negative transition of CA1
    sta via_pcr

    ldx #<mem_0a7e_splash
    ldy #>mem_0a7e_splash
    stx strptr
    sty strptr+1

    lda #0b00111100
    sta pia1_crb          ;TODO CB2=cass1 motor, CB1=crt retrace detection

    ldy #0
lab_0449_splash_loop:
    lda [strptr],y
    beq lab_0457_splash_done
    jsr chrout
    iny
    bne lab_0449_splash_loop
    inc strptr+1
    bne lab_0449_splash_loop

lab_0457_splash_done:
    ldx #<mem_0dac_cmdbuf
    ldy #>mem_0dac_cmdbuf
    stx strptr
    sty strptr+1

    lda #0                ;0 = PORTA all inputs
    sta via_ddra          ;VIA DDR A (User Port) = All lines as inputs
    sta via_porta         ;VIA Port A (User Port) =
                          ;  All lines will output low (GND) when set to output.
                          ;  PORTA is never changed after this.  DDRA will changed
                          ;  so each line is either an input (Hi-Z) or a low output.
                          ;  See the code around sub_07db_clkhi.
    sta satus             ;SATUS = OK (no error)
    sta mem_0dab_msg_rvs

    ldx #9
lab_046e_loop:
    sta mem_0d74_table_count,x
    sta mem_0d7e_table_satus,x
    sta mem_0d88_table_fa,x
    sta mem_0d92_table_sa,x
    sta mem_0d9c_table_bsour1,x
    dex
    bpl lab_046e_loop

    lda via_pcr
    and #0b11111110       ;PCR7=1 \
                          ;PCR6=1  CB2 manual output mode: CB2 held high
                          ;PCR5=1 /
                          ;PCR4=1 IFR4 will be set on positive transition of CB1
                          ;PCR3=1 \
                          ;PCR2=1  CA2 manual output mode: CA2 held high
                          ;PCR1=1 /
                          ;PCR0=0 CA1 interrupt flag set on negative transition of CA1
    sta via_pcr

    ldx #<lab_04d6_irq_handler
    ldy #>lab_04d6_irq_handler

    lda irqvec
    cmp #0x6b
    beq lab_04a3_basic_1  ;Branch if BASIC 1

    ;BASIC 2-4

    lda cinv              ;BASIC 2-4 CINV interrupt vector
    sta mem_0da6_save_cinv
    lda cinv+1
    sta mem_0da6_save_cinv+1

    stx cinv              ;BASIC 2-4 CINV interrupt vector
    sty cinv+1

    bne lab_04b5          ;Branch always

;BASIC 1
lab_04a3_basic_1:
    lda b1cinv            ;BASIC 1 CINV interrupt vector
    sta mem_0da6_save_cinv
    lda b1cinv+1
    sta mem_0da6_save_cinv+1

    stx b1cinv            ;BASIC 1 CINV interrupt vector
    sty b1cinv+1

lab_04b5:
    sei

    lda #0b10000010       ;Enable VIA interrupts for CA1 only (IEC ATN)
    sta via_ier

    jsr sub_08f1          ;CLKHI, then UNTALK/UNLISTEN stuff

lab_04be_main_loop:
    sei
    lda #0
    sta mem_0d72_fa
    sta mem_0d73_sa
    sta mem_00b7
    sta mem_00ff
    cli

lab_04cc_loop:
    lda pia1_portb
    cmp #0b11101111       ;Check for STOP key
    bne lab_04cc_loop     ;Loop if STOP key is not pressed

    ;STOP key pressed
    jmp lab_0811_exit_to_basic


;Start of Interrupt Code ==========================================================================

;CINV IRQ handler
;
;This handler may be entered if the VIA CA1 interrupt fires,
;indicating that a negative edge (high->low) on ATN was detected.
;IEC ATN is connected to both CA1 and PA0.
;
lab_04d6_irq_handler:
    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcs lab_0527_done     ;Branch if IEC ATN = high (ATN did not cause this IRQ)

    ;ATN = low

    bit mem_00ff
    bpl lab_04e6

    jsr sub_07f6_datalo
    jsr sub_0ce4          ;Parse command channel string in [strptr]

lab_04e6:
    lda mem_00b7
    beq lab_0502

    lda satus
    and #0b10111111
    bne lab_0502          ;Branch if EOF flag is set

    tsx
    lda stkbot+2,x
    tax

    lda mem_00a5_iec_bsour1
    sta mem_0d9c_table_bsour1,x

    lda satus
    sta mem_0d7e_table_satus,x

    inc mem_0d74_table_count,x

lab_0502:
    tsx
    inx
    inx
    inx
    inx
    ldy #0xf8
    lda #>lab_0530
    sta stkbot,y
    dey
    lda #<lab_0530
    sta stkbot,y
    dey

lab_0515_loop:
    lda stkbot,x
    sta stkbot,y
    dex
    dey
    cpy #0xf2
    bne lab_0515_loop
    ldx #0xf2
    txs
    jsr sub_08ee          ;DATALO, then CLKHI, then UNTALK/UNLISTEN stuff

lab_0527_done:
    pla
    tay
    pla
    tax
    lda via_porta_ca2
    pla
    rti

;End of Interrupt Code ============================================================================

;Weird: This routine appears to get inserted into the
;call stack by the interrupt code immediately above.
lab_0530:
    jsr sub_06a4_acptr    ;A = Read a byte from IEC
    sei
    sta mem_0d72_fa
    jsr sub_0867_ieee_out ;Send byte to IEEE-488

    lda mem_0d72_fa
    cmp #0x3f             ;0x3f = UNLISTEN
    beq lab_0545_untlk_unlst
    cmp #0x5f             ;0x5f = UNTALK
    bne lab_054b_other_cmd

;
;UNLISTEN or UNTALK received from IEC
;
lab_0545_untlk_unlst:
    jsr sub_08f4_untlk_unlst
    jmp lab_04be_main_loop

;
;Command other than UNLISTEN/UNTALK received from IEC
;
lab_054b_other_cmd:
    ldy #0x14

lab_054d_wait:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_054d_wait     ;Debounce

    ror a                 ;Rotate IEC ATN into carry
    bcs lab_055d_atn_hi   ;Branch if IEC ATN is high
    dey
    bne lab_054d_wait
    beq lab_0565          ;Branch always

lab_055d_atn_hi:
    lda #0
    sta mem_0d73_sa
    cli
    beq lab_0570          ;Branch always

lab_0565:
    cli
    jsr sub_06a4_acptr    ;A = Read a byte from IEC (secondary address)
    sei
    sta mem_0d73_sa
    jsr sub_0867_ieee_out ;Send byte to IEEE-488

lab_0570:
    lda mem_0d72_fa
    and #0xe0
    cmp #0x40             ;0x40 = TALK
    beq lab_05e4_talk

    lda via_portb
    ora #4                ;0x04 = IEEE-488 ATN
    sta via_portb

    lda mem_0d73_sa
    and #0xf0
    cmp #0xe0             ;CLOSE command (hi nib; low nib = secondary addr)
    bne lab_05c4_not_close

;
;CLOSE command received on IEC (hi nib; low nib = secondary addr)
;
    ldx #0x0a

lab_058c_try_next:
    dex
    bpl lab_0597_test_slot

    ;End of table reached

    ldy #5                ;Y=5 FILE NOT FOUND IN INTERNAL TABLE
    jsr sub_098b_print_msg
    jmp lab_04be_main_loop

lab_0597_test_slot:
    lda mem_0d72_fa
    and #0x1f

lab_059c_loop:
    cmp mem_0d88_table_fa,x
    beq lab_05a6_fa_found
    dex
    bpl lab_059c_loop
    bmi lab_05c1_fa_notfnd;Branch always

lab_05a6_fa_found:
    lda mem_0d73_sa
    and #0x1f
    cmp mem_0d92_table_sa,x
    bne lab_058c_try_next

    lda #0
    sta mem_0d74_table_count,x
    sta mem_0d7e_table_satus,x
    sta mem_0d88_table_fa,x
    sta mem_0d92_table_sa,x
    sta mem_0d9c_table_bsour1,x

lab_05c1_fa_notfnd:
    jmp lab_04be_main_loop

;
;Command received from IEC is not CLOSE
;(it's also not UNTALK or UNLISTEN)
;
lab_05c4_not_close:
    lda mem_0d72_fa
    and #0xf8
    cmp #0x28             ;Command = LISTEN (0x28)
    bne lab_05da_loop

;
;Command received from IEC is LISTEN
;
    lda mem_0d73_sa
    and #0x6f
    cmp #0x6f             ;0x6f = SECOND | Command
    bne lab_05da_loop     ;Branch if SA is not command channel

;
;Command received from IEC is LISTEN
;and Secondary Address is the Command Channel (15)
;
    lda #0x80
    sta mem_00ff

lab_05da_loop:
    cli
    jsr sub_06a4_acptr    ;A = Read a byte from IEC
    jsr sub_0867_ieee_out ;TODO Send byte to IEEE-488
    jmp lab_05da_loop     ;XXX weird; loops forever
                          ;  does sub_06a4_acptr or sub_0867_ieee_out
                          ;  sometimes not return, or does the stack
                          ;  manipulation in the irq handler somehow
                          ;  break out of this?

;
;TALK command received on IEC
;
lab_05e4_talk:
    cli
    lda #0x34
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in

    lda via_portb
    and #0b11111101
    sta via_portb

    lda via_portb
    ora #4                ;0x04 = IEEE-488 ATN
    sta via_portb

lab_05fa_wait:
    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcc lab_05fa_wait     ;Wait until IEC ATN = high

    jsr sub_07ed_datahi
    jsr sub_0861_delay
    jsr sub_07e4_clklo

    ldx #0x0a
lab_060b:
    dex
    bmi lab_062f          ;Branch if end of table reached

    ;End of table not yet reached

    lda mem_0d72_fa
    and #0x1f
    cmp mem_0d88_table_fa,x
    bne lab_060b

    ;FA matches table

    lda mem_0d73_sa
    and #0x1f
    cmp mem_0d92_table_sa,x
    bne lab_060b

    ;SA matches table

    lda mem_0d74_table_count,x
    beq lab_0651          ;Branch if entry in mem_0d74_table_count is zero

    ;mem_0d74_table_count entry is not zero

    lda mem_0d7e_table_satus,x
    sta satus

    jmp lab_0655

lab_062f:
    ldx #0x0a

lab_0631_try_next:
    dex
    bpl lab_063c_test_slot

    ;End of table reached

    ldy #3
    jsr sub_098b_print_msg;Y=3 TOO MANY FILE OPEN! MAX=10
    jmp lab_04be_main_loop

lab_063c_test_slot:
    lda mem_0d88_table_fa,x
    bne lab_0631_try_next ;Branch if slot in table is taken

    ;Found a free slot in the table

    lda mem_0d72_fa
    and #0x1f
    sta mem_0d88_table_fa,x

    lda mem_0d73_sa
    and #0x1f
    sta mem_0d92_table_sa,x
    ;fall through

;fell through or
;entry in mem_0d74_table_count is zero
lab_0651:
    lda #0
    sta satus

lab_0655:
    sei
    jsr sub_0908_ieee_in  ;Read byte from IEEE-488
    sta mem_00a5_iec_bsour1

    lda #1
    sta mem_00b7

    lda mem_0d74_table_count,x
    beq lab_067c_next_byte

    lda mem_0d9c_table_bsour1,x
    pha

    lda mem_0d7e_table_satus,x
    pha

    lda mem_00a5_iec_bsour1
    sta mem_0d9c_table_bsour1,x

    lda satus
    sta mem_0d7e_table_satus,x

    pla
    sta satus
    pla
    sta mem_00a5_iec_bsour1

lab_067c_next_byte:
    cli
    jsr sub_07db_clkhi

lab_0680_wait:
    bit via_porta         ;VIA Port A (User Port)
    bpl lab_0680_wait     ;Wait until IEC DATA = high

    jsr sub_072e_iec_out  ;Send a byte to IEC
    lda mem_0d74_table_count,x
    beq lab_0655

    sei
    lda #1
    sta mem_00b7
    lda #0
    sta mem_0d74_table_count,x

    lda mem_0d7e_table_satus,x
    sta satus

    lda mem_0d9c_table_bsour1,x
    sta mem_00a5_iec_bsour1
    jmp lab_067c_next_byte


;Read a byte from IEC
sub_06a4_acptr:
    lda #0
    sta mem_00b1_iec_count
    jsr sub_07db_clkhi

lab_06ab_acp00a:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bpl lab_06ab_acp00a   ;Wait until CLK = high

lab_06b0_eoiacp:
    lda #3
    sta via_timer_hi
    sta via_timer_lo
    lda #0
    sta via_acr
    jsr sub_07ed_datahi
    lda via_ifr           ;XXX this read seems unnecessary

lab_06c3_acp00:
    lda via_ifr
    and #0x40
    bne lab_06d1_acp00b   ;Branch if TIMER 1 elapsed

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bmi lab_06c3_acp00    ;Wait until CLK = low

    bpl lab_06ed_acp01    ;Branch always

lab_06d1_acp00b:
    lda mem_00b1_iec_count
    beq lab_06dd_acp00c
    ldy #2                ;Y=2 BAD DATA RECEIVED FROM VIC/C64
    jsr sub_098b_print_msg
    jmp lab_04be_main_loop

lab_06dd_acp00c:
    jsr sub_07f6_datalo
    jsr sub_07db_clkhi

    lda #0x40
    ora satus             ;Set EOF flag
    sta satus

    inc mem_00b1_iec_count
    bne lab_06b0_eoiacp

;Do the byte transfer
lab_06ed_acp01:
    lda #8
    sta mem_00b1_iec_count

lab_06f1_acp03:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_06f1_acp03    ;Debounce

    asl a                 ;Rotate Carry<-DATA, Bit 7<-CLK
    bpl lab_06f1_acp03    ;Wait until CLK = high

    ror mem_00a5_iec_bsour1 ;Rotate received bit into byte

lab_06fe_acp03a:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_06fe_acp03a   ;Debounce

    asl a                 ;Rotate Carry<-DATA, Bit 7<-CLK
    bmi lab_06fe_acp03a   ;Wait until CLK = low

    dec mem_00b1_iec_count
    bne lab_06f1_acp03

    lda mem_00ff
    bpl lab_071a

    and #0x7f
    tay
    lda mem_00a5_iec_bsour1
    sta [strptr],y
    inc mem_00ff

lab_071a:
    lda #0
    sta mem_00b3

    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcs lab_0728          ;Branch if IEC ATN = high

    lda #0x80
    sta mem_00b3

lab_0728:
    jsr sub_07f6_datalo
    lda mem_00a5_iec_bsour1
    rts

;Send a byte to IEC
sub_072e_iec_out:
    bit satus
    bvc lab_073c          ;Branch if EOF flag is not set

lab_0732_isr02:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0732_isr02    ;Wait until DATA = low

lab_0737_isr03:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcc lab_0737_isr03    ;Wait until DATA = high

lab_073c:
    lda satus
    and #0b10111111       ;Mask off EOF error
    beq lab_0748_no_error ;Branch if no error occurred

    ;An error occurred

    jsr sub_08e3_delay    ;Delays unknown period
    jmp lab_04be_main_loop

lab_0748_no_error:
    jsr sub_07e4_clklo

    ;Delay loop
    ldy #3
lab_074d_loop:
    dey
    bne lab_074d_loop

    ;Set to send data
    lda #8
    sta mem_00b1_iec_count

lab_0754_isr01:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_0754_isr01    ;Debounce

    asl a                 ;Shift Carry<-IEC DATA, Bit 7<-IEC CLK
    bcs lab_0767          ;Branch if IEC DATA = high

    ;IEC DATA = low (unexpected)

    ldy #4
    jsr sub_098b_print_msg;Y=4 VIC/C64 HOLDING DATA LINE LOW!
    jmp lab_04be_main_loop

lab_0767:
    ror mem_00a5_iec_bsour1;Rotate DATA bit into BSOUR1
    bcs lab_0770_isrhi
    jsr sub_07f6_datalo
    bne lab_0773_isrclk   ;Branch always

lab_0770_isrhi:
    jsr sub_07ed_datahi

lab_0773_isrclk:
    jsr sub_07db_clkhi

    ;Delay loop
    ldy #0x0a
lab_0778:
    dey
    bne lab_0778

    lda #0b01110000       ;CLK (PA6,PA5,PA4) output, all others input
    sta via_ddra          ;VIA DDR A (User Port)

    dec mem_00b1_iec_count
    bne lab_0754_isr01

    lda #0
    sta mem_00b7

    lda #4
    sta via_timer_hi
    sta via_timer_lo

    lda #0
    sta via_acr
    lda via_ifr

lab_0798_wait_dat:
    lda via_ifr
    and #0x40
    bne lab_07a5_frmerr   ;Branch if timer has elapsed

    ;Timer did not elapse

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0798_wait_dat ;Wait until DATA = low

    rts

;Does something with IEC, ultimately prints "BAD DATA TRANSFER TO VIC/C64" message
lab_07a5_frmerr:
    txa
    pha
    ldx #8

lab_07a9:
    jsr sub_07db_clkhi
    jsr sub_0861_delay
    jsr sub_07e4_clklo

    lda #4
    sta via_timer_hi
    sta via_timer_lo

    lda #0
    sta via_acr
    lda via_ifr

lab_07c2_wait_dat:
    lda via_ifr
    and #0x40
    bne lab_07d0

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_07c2_wait_dat ;Wait until DATA = low

    bcc lab_07d3          ;Branch always

lab_07d0:
    dex
    bne lab_07a9

lab_07d3:
    ldy #1
    jsr sub_098b_print_msg;Y=1 BAD DATA TRANSFER TO VIC/C64
    pla
    tax
    rts

;SIPOD connects the IEC Bus directly to the User Port
;
;Each IEC line is directly wired to multiple User Port pins.
;
;IEC Bus    User Port (VIA PORTA)
;2 GND      A=GND
;3 ATN      B=CA1, C=PA0
;4 CLK      H=PA4, J=PA5, K=PA6
;5 DATA     E=PA2, F=PA3, L=PA7
;
;PA7 DATA   (DATA is read/written on this pin)
;PA6 CLK    (CLK is read/written from this pin)
;PA5 CLK
;PA4 CLK
;PA3 DATA
;PA2 DATA
;PA1
;PA0 ATN    (ATN level is read from this pin)
;CA1 ATN    (ATN change is detected by this pin)
;
;In addition to the connections above, there is a direct
;connection between User Port Pin M (CB2) and Pin 11 (GRAPHIC).

;Set IEC CLK line high
;Sets CLK pins to input, allowing IEC bus to be pulled up to 5V
sub_07db_clkhi:
    lda via_ddra          ;VIA DDR A (User Port)
    and #0b10001111       ;CLK (PA6,PA5,PA4) = input, others unchanged
    sta via_ddra
    rts

;Set IEC CLK line low
;Sets CLK pins to output, holding IEC bus to GND
sub_07e4_clklo:
    lda via_ddra          ;VIA DDR A (User Port)
    ora #0b01110000       ;CLK (PA6,PA5,PA4) = output, others unchanged
    sta via_ddra
    rts

;Set IEC DAT line high
;Sets DAT pins to input, allowing IEC bus to be pulled up to 5V
sub_07ed_datahi:
    lda via_ddra          ;VIA DDR A (User Port)
    and #0b01110011       ;DATA (PA7,PA3,PA2) = input, others unchanged
    sta via_ddra
    rts

;Set IEC DAT line low
;Sets DAT pins to output, holding IEC bus to GND
sub_07f6_datalo:
    lda via_ddra          ;VIA DDR A (User Port)
    ora #0b10001100       ;DATA (PA7,PA3,PA2) = output, others unchanged
    sta via_ddra
    rts

;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
sub_07ff_debpia:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne sub_07ff_debpia   ;Debounce

    asl a                 ;Shifts IEC DATA into CARRY, IEC CLK into bit 7
    rts

;XXX appears to never be used
lab_0809_w1ms:
    txa
    ldx #0xb8
lab_080c:
    dex
    bne lab_080c
    tax
    rts

;
;Exit to BASIC prompt
;Branched to when STOP key is pressed
;
lab_0811_exit_to_basic:
    ldy #0

;Print re-enter sipod message
lab_0813_loop:
    lda mem_0cab_reenter_sipod_msg,y
    beq lab_081e
    jsr chrout
    iny
    bne lab_0813_loop

lab_081e:
    lda #0b01111111       ;Enable all VIA interrupt flags but disable IRQs
    sta via_ier

    lda mem_0daa_save_pcr
    sta via_pcr           ;Restore VIA PCR before changes were made

    cmp #0b00001110
    bne lab_0830

    jsr chrout

lab_0830:
    sei
    lda #0b00111101       ;CRB7=0
                          ;CRB6=0
                          ;CRB5=1 \
                          ;CRB4=1   CB2 Manual output set high (= cass #1 motor off)
                          ;CRB3=1 /
                          ;CRB2=1
                          ;CRB1=0 \ CB1 active transition = negative (screen retrace in)
                          ;CRB0=1 / IRQB enabled on active transition of CB1

    sta pia1_crb          ;TODO CB2=cass1 motor, CB1=crt retrace detection

    ldx mem_0da6_save_cinv
    ldy mem_0da6_save_cinv+1

    lda irqvec
    cmp #0x6b
    beq lab_0852_basic_1  ;Branch if BASIC 1

    stx cinv
    sty cinv+1

    cli

    cmp #0x1b
    beq lab_084f_basic_2  ;Branch if BASIC 2

    ;BASIC 4
    jmp b4ready           ;BASIC 4 Print READY. and await next BASIC command

;BASIC 2
lab_084f_basic_2:
    jmp b2ready           ;BASIC 2 Print READY. and await next BASIC command

;BASIC 1
lab_0852_basic_1:
    stx b1cinv
    sty b1cinv+1

    lda satus
    sta b1satus           ;BASIC 1 SATUS Status byte for I/O operations

    cli
    jmp b1ready           ;BASIC 1 Print READY. and await next BASIC command


sub_0861_delay:
    ldy #4

lab_0863:
    dey
    bne lab_0863
    rts


;Send byte to IEEE-488
sub_0867_ieee_out:
    sei
    bit mem_00b3
    bpl lab_0874

    lda via_portb
    and #~0x04            ;IEEE-488 ATN off
    sta via_portb

lab_0874:
    bit satus
    bvc lab_087d          ;Branch if EOF flag is not set

    lda #0x34
    sta pia1_cra          ;TODO CA2=blank screen (non-CRTC), IEEE EOI out, CA1=cass #1 read

lab_087d:
    lda #0x3c
    sta pia2_crb          ;TODO CB2=IEEE DAV out, CB1=IEEE SRQ in

    lda via_portb
    and #0x41
    cmp #0x41
    bne lab_0890_dev_found

    lda #0x80
    sta satus             ;SATUS = Device not present
    rts

lab_0890_dev_found:
    lda mem_00a5_iec_bsour1
    eor #0xff
    sta pia2_portb        ;IEEE-488 data bus output

lab_0897_wait:
    bit via_portb
    bvc lab_0897_wait

    lda #0x34
    sta pia2_crb         ;TODO CB2=IEEE DAV out, CB1=IEEE SRQ in

lab_08a1_no_stop:
    lda #0xff
    sta via_timer_hi

lab_08a6_wait:
    lda via_portb
    bit via_ifr
    bvs lab_08c1
    lsr a
    bcc lab_08a6_wait
    ;Fall through

;pia2_crb=0x3c, pia2_portb=0xff, pia1_cra=0x3c
sub_08b1:
    lda #0x3c
    sta pia2_crb          ;TODO CB2=IEEE DAV out, CB1=IEEE SRQ in

    lda #0xff
    sta pia2_portb        ;IEEE-488 data bus output

    lda #0x3c
    sta pia1_cra          ;TODO CA2=blank screen (non-CRTC), IEEE EOI out, CA1=cass #1 read
    rts

lab_08c1:
    bit timout            ;BASIC 2-4 Timeout Defeat
                          ;If bit 7 set, ST is not set for timeout after .065 seconds delay.
    bpl sub_08d3

    lda pia1_portb
    cmp #0b11101111
    bne lab_08a1_no_stop

    ;STOP key pressed
    jsr sub_08d3
    jmp lab_0811_exit_to_basic


sub_08d3:
    lda #1                ;0x01 = Direction when timeout occurred = writing
    sta satus

    jsr sub_08b1          ;pia2_crb=0x3c, pia2_portb=0xff, pia1_cra=0x3c

    lda via_portb
    ora #6
    sta via_portb
    rts


;Delays unknown period
sub_08e3_delay:
    lda #0
    sta mem_0d71_delay_cnt
lab_08e8_loop:
    dec mem_0d71_delay_cnt
    bne lab_08e8_loop
    rts


;DATALO, then CLKHI, then UNTALK/UNLISTEN stuff
sub_08ee:
    jsr sub_07f6_datalo
    ;Fall through

;CLKHI, then UNTALK/UNLISTEN stuff
sub_08f1:
    jsr sub_07db_clkhi
    ;Fall through

;Called after UNTALK or UNLISTEN command is received from IEC
sub_08f4_untlk_unlst:
    lda #0x3c
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in

    lda via_portb
    ora #6
    sta via_portb

    lda #0                ;SATUS = OK
    sta satus
    sta mem_00b7
    rts


;Read byte from IEEE-488
sub_0908_ieee_in:
    lda satus
    bne lab_0948_timeout  ;Branch if not OK

    lda #0x34
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in

    lda via_portb
    ora #2                ;IEEE-488 NRFD out = ?
    sta via_portb

lab_0919_loop:
    lda #0xff
    sta via_timer_hi

lab_091e:
    bit via_ifr
    bvc lab_0951
    lda timout
    bpl lab_093b
    lda pia1_portb
    cmp #0xef
    bne lab_0919_loop

    lda #1                ;1 = Direction when timeout occurred = writing
    ora satus
    sta satus

    lda #0x3c
    sta pia2_crb          ;TODO CB2=IEEE DAV out, CB1=IEEE SRQ in
    rts

lab_093b:
    lda via_portb
    and #0xfd
    sta via_portb

    lda #0x34
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in

lab_0948_timeout:
    lda #2                ;2 = Timeout error
    ora satus
    sta satus

    lda #0x0d
    rts

lab_0951:
    bit via_portb
    bmi lab_091e

    lda via_portb
    and #0xfd
    sta via_portb

    bit pia1_porta
    bvs lab_0969          ;Branch if IEEE-488 EOI = ?

    lda #0x40             ;0x40 = End of file
    ora satus
    sta satus

lab_0969:
    lda pia2_porta        ;IEEE-488 data bus input
    eor #0xff
    pha

    lda #0x3c
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in

lab_0974_loop:
    bit via_portb
    bmi lab_0984          ;Branch if IEEE-488 DAV = ?

    lda via_porta         ;VIA Port A (User Port)
    lsr a                 ;Rotate IEC ATN into carry
    bcs lab_0974_loop     ;Loop until IEC ATN=low

    jsr sub_07f6_datalo   ;Set data = low
    bne lab_0974_loop     ;Branch always

lab_0984:
    lda #0x34
    sta pia2_cra          ;TODO CA2=IEEE NDAC out, CA1=IEEE ATN in
    pla
    rts

;Y=message number
sub_098b_print_msg:
    txa
    pha
    ldx #0

lab_098f:
    dey
    beq lab_099a_loop

lab_0992:
    inx
    lda mem_09b4_msgs,x
    bne lab_0992
    beq lab_098f

lab_099a_loop:
    inx
    lda mem_09b4_msgs,x
    beq lab_09a9
    eor mem_0dab_msg_rvs
    sta screen,y
    iny
    bne lab_099a_loop

lab_09a9:
    pla
    tax
    lda mem_0dab_msg_rvs
    eor #0x80
    sta mem_0dab_msg_rvs
    rts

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
    .byte 0 ;End of splash screen

mem_0cab_reenter_sipod_msg:
    .byte 0x13, 0x13, 0x93, 0x11, 0x11
    .ascii "RE-ENTER SIPOD WITH:-"
    .byte 0x0d, 0x0d, 0x0d
    .ascii " RUN"
    .byte 0x91, 0x91, 0x91, 0x0d, 0

    ;XXX appears unused
    .byte 0x00              ;0cd1  00          DATA 0x00
    .byte 0x00              ;0cd2  00          DATA 0x00

mem_0cd3_cmds:
    .ascii "M-R"                      ;"M-R:"CHR$(addrlo);CHR$(addrhi);CHR$(datasize);"data"
    .byte 0 ;End of string

    .ascii "B-P"                      ;B-P:";channel;position
    .byte 0 ;End of string

    .ascii "B-R"                      ;"B-R:";channel;drive;track;block
    .byte 0 ;End of string

    .ascii "U1:"                      ;"U1:";channel;drive;track;block
    .byte 0 ;End of string

    .byte 0xff ;End of table

;Called only from inside interrupt handler
;Parse command channel string in [strptr]
sub_0ce4:
    ;Is the first character "I"?
    ldy #0
    lda [strptr],y
    cmp #'I
    beq lab_0cfa_i_or_ucolon

    ;First character is not "I".

    ;Is the second character ":"?
    iny
    lda [strptr],y
    cmp #':
    bne lab_0d06_not_colon

    ;First character is not "I" and second character is ":"

    ;Is the first character "U"?
    dey
    lda [strptr],y
    cmp #'U
    bne lab_0d6c_done

    ;First character is "U" and second character is ":"

;String starts with "I" or starts with "U:"
lab_0cfa_i_or_ucolon:
    ldx #9
    lda #0
lab_0cfe_loop:
    sta mem_0d74_table_count,x
    dex
    bpl lab_0cfe_loop
    bmi lab_0d6c_done     ;Branch always

;String does not start with "I" and second char is not ":"
lab_0d06_not_colon:
    ldx #0                ;X = index to commands table

;Try to match command in [strptr] to current string in mem_0cd3_cmds
lab_0d08_next_cmd:
    ldy #0                ;Y = index to string

lab_0d0a_loop:
    lda mem_0cd3_cmds,x
    beq lab_0d24_match    ;Branch if end of test string reached
    bmi lab_0d6c_done     ;Branch if end of table reached
    cmp [strptr],y
    bne lab_0d19_no_match
    iny
    inx
    bpl lab_0d0a_loop     ;Branch always

;Current test string does not match command in [strptr]
lab_0d19_no_match:
    inx
    lda mem_0cd3_cmds,x
    bne lab_0d19_no_match ;Loop until end of test string reached

    inx
    bpl lab_0d08_next_cmd ;Branch to try next if end of table not reached
    bmi lab_0d6c_done     ;Branch always

lab_0d24_match:
    cpx #4
    bcc lab_0d56

;At this point, we know the command in [strptr] starts with one of:
;"M-R", "B-P", "B-R", or "U1:"
lab_0d28_loop:
    lda [strptr],y
    cmp #'0
    bcc lab_0d32
    cmp #'9+1
    bcc lab_0d37

lab_0d32:
    iny
    bpl lab_0d28_loop
    bmi lab_0d6c_done     ;Branch always

lab_0d37:
    and #0x0f
    sta mem_00ff

    iny
    lda [strptr],y
    cmp #'0
    bcc lab_0d59
    cmp #'9+1
    bcs lab_0d59

    lda mem_00ff
    asl a
    asl a
    adc mem_00ff
    asl a
    sta mem_00ff

    lda [strptr],y
    and #0x0f
    adc mem_00ff

    .byte 0x2c  ;Skip next two bytes

lab_0d56:
    lda #0x0f
    .byte 0x2c  ;Skip next two bytes

lab_0d59:
    lda mem_00ff

    ldx #9
lab_0d5d_loop:
    cmp mem_0d92_table_sa,x
    beq lab_0d67_sa_match
    dex
    bpl lab_0d5d_loop
    bmi lab_0d6c_done

lab_0d67_sa_match:
    lda #0
    sta mem_0d74_table_count,x

lab_0d6c_done:
    lda #0
    sta mem_00ff
    rts

;The program file ends here.  The RAM that immediately follows is used for variables:

;Start of Variables ===============================================================================

mem_0d71_delay_cnt:     .blkb 1   ;Loop counter for sub_08e3_delay_2321_us

mem_0d72_fa:            .blkb 1   ;Primary address byte last received from IEC under ATN
                                  ;  (0x20+device = LISTEN, 0x40+device = TALK, 0x3f = UNLISTEN, 0x5f = UNTALK)
mem_0d73_sa:            .blkb 1   ;Secondary address byte last received from IEC under ATN
                                  ;  (0x60+sa = SECOND, 0xe0+sa = CLOSE, 0xf0+sa = OPEN)

;5 tables, all cleared to 0 on startup
;10 entries, one per file.  An entry is claimed on TALK and freed on CLOSE.
mem_0d74_table_count:   .blkb 10  ;Nonzero = entry is holding a saved read-ahead byte
mem_0d7e_table_satus:   .blkb 10  ;SATUS that goes with the saved read-ahead byte (0x00 = OK, 0x40 = EOF)
mem_0d88_table_fa:      .blkb 10  ;Device number (0 = entry is free)
mem_0d92_table_sa:      .blkb 10  ;Secondary address (0-15)
mem_0d9c_table_bsour1:  .blkb 10  ;The saved read-ahead byte

mem_0da6_save_cinv:     .blkb 2   ;The CINV interrupt vector as it was on entry; restored on exit
                        .blkb 2   ;Unused

mem_0daa_save_pcr:      .blkb 1   ;The VIA PCR as it was on entry; restored on exit

mem_0dab_msg_rvs:       .blkb 1   ;Video mode for the next error message shown by sub_098b_print_msg
                                  ;  0x00 = normal, 0x80 = reverse.  Toggles each time a message is shown.

mem_0dac_cmdbuf = .               ;Buffer for string to send to the command channel of a device.
                                  ;  The string can be up to 128 bytes long.  The buffer is the RAM
                                  ;  from here on.
