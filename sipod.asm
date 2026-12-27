;SIPOD
;Reverse-engineered source code
;Assembles with AS6500 (part of Alan R. Baldwin's ASXXXX cross-assemblers package)
;
;For details and usage:
;https://mikenaberezny.com/commodore/projects/sipod-ieee-488-interface/
;

;Hardware

    pia1_porta = 0xe810     ;PIA 1 Port A     IEEE-488 EOI in (PA6)
    pia1_cra = 0xe811       ;PIA 1 Control A  IEEE-488 EOI out (CA2)
    pia1_portb = 0xe812     ;PIA 1 Port B     Keyboard row in; read to check the STOP key
    pia1_crb = 0xe813       ;PIA 1 Control B  Screen retrace in, 60 Hz IRQ (CB1)
    pia2_porta = 0xe820     ;PIA 2 Port A     IEEE-488 Data Bus Input
    pia2_cra = 0xe821       ;PIA 2 Control A  IEEE-488 NDAC out (CA2)
    pia2_portb = 0xe822     ;PIA 2 Port B     IEEE-488 Data Bus Output
    pia2_crb = 0xe823       ;PIA 2 Control B  IEEE-488 DAV out (CB2)
    via_portb = 0xe840      ;VIA Port B       IEEE-488 DAV in   (PB7)
                            ;                 IEEE-488 NRFD in  (PB6)
                            ;                 IEEE-488 ATN out  (PB2)
                            ;                 IEEE-488 NRFD out (PB1)
                            ;                 IEEE-488 NDAC in  (PB0)
    via_porta_ca2 = 0xe841  ;VIA Port A       User Port; reading clears the IEC ATN interrupt (CA1)
    via_ddra = 0xe843       ;VIA DDR A        User Port
    via_timer_lo = 0xe844   ;VIA Timer        Low byte
    via_timer_hi = 0xe845   ;VIA Timer        High byte
    via_acr = 0xe84b        ;VIA ACR
    via_pcr = 0xe84c        ;VIA PCR          User Port IEC ATN in     (CA1)
                            ;                 Character set select out (CA2)
    via_ifr = 0xe84d        ;VIA IFR
    via_ier = 0xe84e        ;VIA IER
    via_porta = 0xe84f      ;VIA Port A       User Port IEC DATA   (PA7, PA3, PA2)
                            ;                 User Port IEC CLK    (PA6, PA5, PA4)
                            ;                 User Port IEC ATN in (PA0)

;ROM

    b4ready = 0xb3ff        ;BASIC 4 Print READY. and await next BASIC command
    b2ready = 0xc389        ;  Same on BASIC 2
    b1ready = 0xc38b        ;  Same on BASIC 1
    chrout = 0xffd2         ;KERNAL Send a char to the current output device
    irqvec = 0xfffe         ;6502 IRQ Vector.  Low byte identifies the ROM:
                            ;  0x6b = BASIC 1, 0x1b = BASIC 2, other = BASIC 4

;RAM
;
;Zero page names are from the Commodore source code for BASIC 4 and KERNAL 4.0

    usrpok = 0x00           ;Normally: JMP instruction for the USR function (3 bytes)
                            ;SIPOD:    usrpok+1 and +2 are a pointer to a string

    cinv = 0x90             ;BASIC 2-4 CINV interrupt vector

    satus = 0x96            ;BASIC 2-4 SATUS Status byte for I/O operations

    bsour = 0xa5            ;Normally: Character buffer for IEEE-488 output
                            ;SIPOD:    Byte being shifted in from or out to IEC

    prty = 0xb1             ;Normally: Cassette parity
                            ;SIPOD:    IEC bit counter

    wsw = 0xb3              ;Normally: Cassette write enable
                            ;SIPOD:    Bit 7 set = last IEC byte was received with ATN low

    pcntr = 0xb7            ;Normally: Cassette
                            ;SIPOD:    1 = a byte read from IEEE-488 is waiting to be sent to IEC, 0 = none

    lofbuf = 0xff           ;Normally: Byte before the number to string buffer
                            ;SIPOD:    Bit 7 set = capturing a command string
                            ;          Bits 6-0  = number of bytes captured

    stkbot = 0x100          ;Lowest address of the stack page
    b1satus = 0x020c        ;BASIC 1 SATUS Status byte for I/O operations
    b1cinv = 0x0219         ;BASIC 1 CINV interrupt vector
    timout = 0x03fc         ;BASIC 2-4 Timeout Defeat
    screen = 0x8000         ;Screen RAM

    .area sipod (abs)
    .org 0x03ff

    .word 0x0401 ;PRG file start address

;BASIC Program ====================================================================================

;65535 SYS 1056 : (C) MG BIGNELL
    .word lab_041d_basic_end                    ;Link to next line
    .word 0xffff                      ;Line number 65535
    .byte 0x9e                        ;SYS
    .ascii " 1056 : (C) MG BIGNELL"   ;1056 = lab_0420_start
    .byte 0                           ;End of BASIC line
lab_041d_basic_end:
    .byte 0                           ;End of BASIC line
    .byte 0                           ;End of BASIC program
    nop                   ;Padding; never executed

;Startup ==========================================================================================

;Entry point from SYS 1056
lab_0420_start:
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

                          ;Select the lowercase (text) character set.  The splash
                          ;screen and the error messages need this character set.
    lda #0b00001110       ;PCR7=0 \ CB2 interrupt input mode:
                          ;PCR6=0   Set IFR3 on negative transition of CB2
                          ;PCR5=0 / Reading or writing PORT B clears IFR3
                          ;PCR4=0 IFR4 set on neg transition of CB1, cleared by R/W PORT B
                          ;PCR3=1 \
                          ;PCR2=1  CA2 manual output mode: CA2 held high (lowercase)
                          ;PCR1=1 /
                          ;PCR0=0 CA1 interrupt flag set on neg transition of CA1 (from IEC ATN)
    sta via_pcr

    ldx #<mem_0a7e_splash
    ldy #>mem_0a7e_splash
    stx usrpok+1
    sty usrpok+2

    lda #0b00111100       ;CRB7=0
                          ;CRB6=0
                          ;CRB5=1 \
                          ;CRB4=1   CB2 Manual output set high (= cass #1 motor off)
                          ;CRB3=1 /
                          ;CRB2=1
                          ;CRB1=0 \ CB1 active transition = negative (screen retrace in)
                          ;CRB0=0 / IRQB disabled
    sta pia1_crb          ;Turn off the 60 Hz screen retrace interrupt.  From now
                          ;on, the only IRQ source is VIA CA1 (IEC ATN).  CHROUT
                          ;still works without it.

    ldy #0
lab_0449_splash_loop:
    lda [usrpok+1],y
    beq lab_0457_splash_done
    jsr chrout
    iny
    bne lab_0449_splash_loop
    inc usrpok+2
    bne lab_0449_splash_loop

lab_0457_splash_done:
    ldx #<mem_0dac_cmdbuf
    ldy #>mem_0dac_cmdbuf
    stx usrpok+1
    sty usrpok+2

    lda #0                ;0 = PORTA all inputs
    sta via_ddra          ;VIA DDR A (User Port) = All lines as inputs
    sta via_porta         ;VIA Port A (User Port) =
                          ;  All lines will output low (GND) when set to output.
                          ;  PORTA is never changed after this.  DDRA will changed
                          ;  so each line is either an input (Hi-Z) or a low output.
                          ;  See the code around sub_07db_clkhi.
    sta satus             ;SATUS = OK (no error)
    sta mem_0dab_msg_rvs  ;Error messages start out in normal (not reverse) video

    ;Clear the read-ahead buffers

    ldx #9
lab_046e_loop:
    sta mem_0d74_rabuf_full,x
    sta mem_0d7e_rabuf_satus,x
    sta mem_0d88_rabuf_fa,x
    sta mem_0d92_rabuf_sa,x
    sta mem_0d9c_rabuf_byte,x
    dex
    bpl lab_046e_loop

    lda via_pcr
    and #0b11111110       ;PCR0=0 CA1 interrupt flag set on neg transition of CA1 (from IEC ATN)
                          ;All other bits are unchanged.  This has no effect
                          ;because PCR was already set to 0b00001110 above.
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

    bne lab_04b5_cinv_set ;Branch always (assumes handler is not in page 0)

;BASIC 1
lab_04a3_basic_1:
    lda b1cinv            ;BASIC 1 CINV interrupt vector
    sta mem_0da6_save_cinv
    lda b1cinv+1
    sta mem_0da6_save_cinv+1

    stx b1cinv            ;BASIC 1 CINV interrupt vector
    sty b1cinv+1

lab_04b5_cinv_set:
    sei

    lda #0b10000010       ;Enable VIA interrupts for CA1 only (IEC ATN)
    sta via_ier

    jsr sub_08f1_reset    ;Release IEC CLK, set IEEE-488 bus idle, SATUS = OK

;Main Loop ========================================================================================

;Idle loop: wait for an IEC ATN interrupt or the STOP key
lab_04be_main_loop:
    sei
    lda #0
    sta mem_0d72_fa
    sta mem_0d73_sa
    sta pcntr             ;pcntr = 0: no byte from IEEE-488 is waiting to be sent to IEC
    sta lofbuf            ;Not capturing a command channel string
    cli

lab_04cc_loop:
    lda pia1_portb        ;Keyboard is not being scanned; the KERNAL left the
                          ;row with the STOP key selected
    cmp #0b11101111       ;Check for STOP key
    bne lab_04cc_loop     ;Loop if STOP key is not pressed

    ;STOP key pressed
    jmp lab_0811_exit_to_basic


;Interrupt Code ===================================================================================

;CINV IRQ handler
;
;Entered on a negative edge of IEC ATN, which is connected to both
;CA1 and PA0.  VIA CA1 is the only interrupt enabled while SIPOD runs;
;the 60 Hz interrupt was turned off at startup.
;
;If IEC ATN is low, this handler does not return to the interrupted
;code.  Its RTI goes to lab_0530_atn_cmd instead.
;
lab_04d6_irq_handler:
    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcs lab_0527_done     ;Branch if IEC ATN = high (ATN did not cause this IRQ)

    ;ATN = low

    bit lofbuf
    bpl lab_04e6_no_cmd_str ;Branch if not capturing a command channel string

    ;The VIC/C64 was sending a string to the command channel of a
    ;disk drive and this ATN ends it.  Inspect the captured string.

    jsr sub_07f6_datalo   ;Answer the ATN right away (DATA = low) because
                          ;parsing takes a while
    jsr sub_0ce4_parse_cmd ;Discard any read-ahead bytes that the disk
                          ;command in [usrpok+1] has made stale

lab_04e6_no_cmd_str:
    lda pcntr
    beq lab_0502_new_stack ;Branch if no byte from IEEE-488 is waiting to
                          ;be sent to IEC

    ;ATN interrupted a TALK.  Save the byte that was read from
    ;IEEE-488 but not sent to the VIC/C64.  The IEEE-488 device will
    ;not send it again.  See lab_0655_talk_loop.

    lda satus
    and #0b10111111       ;Mask off EOF flag
    bne lab_0502_new_stack ;Branch if any error other than EOF occurred
                          ;(the byte is not valid; don't save it)

    tsx
    lda stkbot+2,x        ;A = X register of the interrupted code.  It was
                          ;in the TALK loop (see lab_0655_talk_loop) where X
                          ;is the index of the current file's read-ahead buffer.
    tax

    lda bsour
    sta mem_0d9c_rabuf_byte,x

    lda satus
    sta mem_0d7e_rabuf_satus,x ;Save the status that goes with it (OK or EOF)

    inc mem_0d74_rabuf_full,x ;Mark the read-ahead buffer as full

;ATN means the VIC/C64 is starting a new IEC command, so the main code
;(everything outside this handler) must abandon what it was doing.
;It could be idle in the main loop, or in a data transfer that is
;several subroutines deep or stuck in a wait loop.
;
;A normal RTI would put it right back where it was.  The stack is
;changed for two reasons:
;
;  1. So RTI goes to lab_0530_atn_cmd instead, which handles the
;     new IEC command.
;
;  2. To drop the subroutine return addresses the main code left on
;     the stack.  They will never be used, and would pile up with
;     every ATN until the stack overflowed.

lab_0502_new_stack:
    tsx                   ;Wherever the main code was, the top 6 bytes of the
                          ;stack are always the bytes pushed for this interrupt:
                          ;
                          ;  stkbot+1,x = Y   \
                          ;  stkbot+2,x = X    pushed by the KERNAL
                          ;  stkbot+3,x = A   /
                          ;  stkbot+4,x = P   \
                          ;  stkbot+5,x = PCL  pushed by the 6502
                          ;  stkbot+6,x = PCH /
                          ;
                          ;Below them are the main code's subroutine return
                          ;addresses, however many there are.

    inx                   ;Add 4 to X so that stkbot,x is the pushed P.  The
    inx                   ;copy loop below starts there and steps down through
    inx                   ;A, X, and Y.  PCL and PCH are skipped because they
    inx                   ;are being replaced.

    ;Build a replacement for the 6 interrupt bytes (Y, X, A, P, PCL, PCH)
    ;at the top of the stack page, with the address of lab_0530_atn_cmd
    ;as PCL/PCH, so RTI will return to that.

    ldy #0xf8             ;0x01f8 is the first free stack byte in a BASIC
                          ;program that was just RUN: RUN resets the stack
                          ;pointer to 0xfa, then pushes one return address.
                          ;The 6 bytes will occupy 0x01f3-0x01f8.

    lda #>lab_0530_atn_cmd
    sta stkbot,y          ;0x01f8 = new PCH
    dey

    lda #<lab_0530_atn_cmd
    sta stkbot,y          ;0x01f7 = new PCL
    dey

    ;Copy P, A, X, and Y from the original interrupt bytes to just
    ;below the new PCL.  The exit code at lab_0527_done pulls Y, X, A
    ;and then RTI pulls P, so all four must be there.  Only P matters:
    ;it has I=0, so interrupts will be on at lab_0530_atn_cmd, which
    ;does not use the old A, X, or Y.

lab_0515_loop:
    lda stkbot,x          ;0x01f6-0x01f3 = P, A, X, Y
    sta stkbot,y
    dex
    dey
    cpy #0xf2             ;Stop after 0x01f3
    bne lab_0515_loop

    ;Point the stack at the new interrupt bytes

    ldx #0xf2             ;0x01f2 = first free byte below them
    txs                   ;The original interrupt bytes and the main code's
                          ;return addresses are left behind and will be
                          ;overwritten.  This is the unwind: nothing ever
                          ;returns to the main code.

    jsr sub_08ee_atn_reset ;Answer the ATN (IEC DATA = low), release IEC CLK,
                          ;set IEEE-488 bus idle, SATUS = OK, pcntr = 0

lab_0527_done:
    pla
    tay
    pla
    tax
    lda via_porta_ca2     ;Reading Port A with handshake clears the CA1 interrupt flag
    pla
    rti                   ;If ATN was low, RTI "returns" to lab_0530_atn_cmd.
                          ;Otherwise, returns to the interrupted code.

;ATN Command Handling =============================================================================

;IEC ATN has just gone low.  The RTI of the interrupt handler lands
;here with an empty stack.  This code never returns.
lab_0530_atn_cmd:
    jsr sub_06a4_acptr    ;A = Read a byte from IEC (primary address)
    sei
    sta mem_0d72_fa       ;The device number in this byte is never checked.
                          ;Every command is relayed to IEEE-488 and acted on,
                          ;even one meant for another device on the IEC bus.
    jsr sub_0867_ieee_out ;Send byte to IEEE-488 (with IEEE ATN asserted)

    lda mem_0d72_fa
    cmp #0x3f             ;0x3f = UNLISTEN
    beq lab_0545_untlk_unlst
    cmp #0x5f             ;0x5f = UNTALK
    bne lab_054b_other_cmd

;
;UNLISTEN or UNTALK received from IEC
;
lab_0545_untlk_unlst:
    jsr sub_08f4_untlk_unlst ;Set IEEE-488 bus idle (releases IEEE ATN), SATUS = OK
    jmp lab_04be_main_loop

    ;Quirk: IEC DATA is still held low (by acptr) and stays low while idle

;
;Command other than UNLISTEN/UNTALK received from IEC
;
lab_054b_other_cmd:
    ldy #20               ;Watch IEC ATN for 20 passes of this loop (about 0.4 ms).
                          ;If the VIC/C64 releases ATN in that time, there is
                          ;no secondary address.  If ATN is still low, one follows.

lab_054d_wait:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_054d_wait     ;Debounce

    ror a                 ;Rotate IEC ATN into carry
    bcs lab_055d_atn_hi   ;Branch if IEC ATN is high
    dey
    bne lab_054d_wait
    beq lab_0565_get_sa   ;Branch always

;ATN was released: no secondary address
lab_055d_atn_hi:
    lda #0
    sta mem_0d73_sa
    cli
    beq lab_0570_dispatch ;Branch always

;ATN is still low: a secondary address follows
lab_0565_get_sa:
    cli
    jsr sub_06a4_acptr    ;A = Read a byte from IEC (secondary address)
    sei
    sta mem_0d73_sa
    jsr sub_0867_ieee_out ;Send byte to IEEE-488 (with IEEE ATN asserted)

;Primary address is in mem_0d72_fa and has been sent to IEEE-488
;Secondary address (or 0 for none) is in mem_0d73_sa and has been sent to IEEE-488
lab_0570_dispatch:
    lda mem_0d72_fa
    and #0xe0
    cmp #0x40             ;0x40 = TALK
    beq lab_05e4_talk

    ;Not TALK.  Assume it is LISTEN.

    lda via_portb
    ora #4                ;IEEE-488 ATN out = high (release ATN)
    sta via_portb

    lda mem_0d73_sa
    and #0xf0
    cmp #0xe0             ;CLOSE command (hi nib; low nib = secondary addr)
    bne lab_05c4_not_close

;
;CLOSE command received on IEC (hi nib; low nib = secondary addr)
;Free the file's read-ahead buffer.  Searches from the last one down.
;
    ldx #10               ;10 read-ahead buffers

lab_058c_try_next:
    dex
    bpl lab_0597_test_rabuf

    ;All 10 have been checked

    ldy #5                ;Y=5 FILE NOT FOUND IN INTERNAL TABLE
                          ;Quirk: only reached when read-ahead buffer 0 matches the device
                          ;number but not the secondary address
    jsr sub_098b_print_msg
    jmp lab_04be_main_loop

lab_0597_test_rabuf:
    lda mem_0d72_fa
    and #0x1f             ;A = device number

lab_059c_loop:
    cmp mem_0d88_rabuf_fa,x
    beq lab_05a6_fa_found
    dex
    bpl lab_059c_loop
    bmi lab_05c1_fa_notfnd ;Branch always

lab_05a6_fa_found:
    lda mem_0d73_sa
    and #0x1f             ;A = secondary address (0-15)
    cmp mem_0d92_rabuf_sa,x
    bne lab_058c_try_next ;Device matches but SA does not; keep looking

    ;Found the read-ahead buffer for this device and secondary address.  Free it.

    lda #0
    sta mem_0d74_rabuf_full,x
    sta mem_0d7e_rabuf_satus,x
    sta mem_0d88_rabuf_fa,x
    sta mem_0d92_rabuf_sa,x
    sta mem_0d9c_rabuf_byte,x

lab_05c1_fa_notfnd:
    jmp lab_04be_main_loop

;
;Command received from IEC is not CLOSE
;(it's also not UNTALK or UNLISTEN)
;
lab_05c4_not_close:
    lda mem_0d72_fa
    and #0xf8
    cmp #0x28             ;0x28-0x2f = LISTEN for devices 8-15 (disk drives)
    bne lab_05da_loop     ;Branch if not LISTEN for device 8-15

;
;Command received from IEC is LISTEN for device 8-15
;
    lda mem_0d73_sa
    and #0x6f
    cmp #0x6f             ;Matches 0x6f (SECOND 15) and 0xff (OPEN 15)
    bne lab_05da_loop     ;Branch if SA is not command channel

;
;Command received from IEC is LISTEN for device 8-15
;and Secondary Address is the Command Channel (15)
;
    ;A disk command can change what a file will send next, which makes
    ;the read-ahead byte held for that file wrong (see mem_0cd3_cmds).
    ;Capture the command string as it is relayed so it can be inspected
    ;when it ends.

    lda #0x80             ;Bit 7 = capturing, bits 6-0 = 0 bytes captured
    sta lofbuf            ;acptr will also store each byte in mem_0dac_cmdbuf

;Relay data bytes from IEC to IEEE-488
lab_05da_loop:
    cli
    jsr sub_06a4_acptr    ;A = Read a byte from IEC
    jsr sub_0867_ieee_out ;Send byte to IEEE-488.  Returns with interrupts disabled.
    jmp lab_05da_loop     ;No exit: the next ATN interrupt restarts at lab_0530_atn_cmd

;
;TALK command received on IEC
;
;SIPOD becomes the IEC talker no matter which device number the
;TALK was for.  If it was for another IEC device, SIPOD holds IEC CLK
;low until the read from IEEE-488 below times out (65 ms), then gives
;up.  The real talker is stalled for that long.
;
lab_05e4_talk:
    cli
    lda #0x34
    sta pia2_cra          ;IEEE-488 NDAC out = low (no data accepted)

    lda via_portb
    and #0b11111101       ;IEEE-488 NRFD out = low (not ready for data)
    sta via_portb

    lda via_portb
    ora #4                ;IEEE-488 ATN out = high (release ATN)
    sta via_portb

lab_05fa_wait:
    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcc lab_05fa_wait     ;Wait until IEC ATN = high

    ;IEC turnaround: the VIC/C64 has released CLK and is now holding DATA
    ;low as the listener.  Take over as the talker.

    jsr sub_07ed_datahi   ;Release IEC DATA
    jsr sub_0861_delay_33_us
    jsr sub_07e4_clklo    ;Pull IEC CLK low (talker present, not ready to send)

    ;Find the read-ahead buffer for this device number and secondary
    ;address.  X = its index from here on.

    ldx #10               ;10 read-ahead buffers
lab_060b_find_loop:
    dex
    bmi lab_062f_not_found ;Branch if all 10 have been checked

    lda mem_0d72_fa
    and #0x1f
    cmp mem_0d88_rabuf_fa,x
    bne lab_060b_find_loop

    ;Device number matches

    lda mem_0d73_sa
    and #0x1f
    cmp mem_0d92_rabuf_sa,x
    bne lab_060b_find_loop

    ;Secondary address matches

    lda mem_0d74_rabuf_full,x
    beq lab_0651_rabuf_empty ;Branch if the read-ahead buffer is empty

    ;The read-ahead buffer holds a byte that was read from IEEE-488 but not sent
    ;to IEC before the last TALK was interrupted

    lda mem_0d7e_rabuf_satus,x
    sta satus             ;Restore the status that goes with it (OK or EOF)

    jmp lab_0655_talk_loop

;No read-ahead buffer for this device number and secondary address
;Find a free one (device number = 0) and claim it
lab_062f_not_found:
    ldx #10               ;10 read-ahead buffers

lab_0631_try_next:
    dex
    bpl lab_063c_test_rabuf

    ;All 10 have been checked

    ldy #3
    jsr sub_098b_print_msg ;Y=3 TOO MANY FILE OPEN! MAX=10
    jmp lab_04be_main_loop

lab_063c_test_rabuf:
    lda mem_0d88_rabuf_fa,x
    bne lab_0631_try_next ;Branch if this read-ahead buffer is taken

    ;Found a free read-ahead buffer

    lda mem_0d72_fa
    and #0x1f
    sta mem_0d88_rabuf_fa,x

    lda mem_0d73_sa
    and #0x1f
    sta mem_0d92_rabuf_sa,x
    ;fall through

;fell through or
;the read-ahead buffer is empty
lab_0651_rabuf_empty:
    lda #0
    sta satus

;Relay bytes from IEEE-488 to IEC.
;
;X = index of the file's read-ahead buffer.  It was set by the search above
;and must stay in X for the whole loop: the interrupt handler takes it
;from the interrupted X register to know where to save the byte.
;
;After sending a byte, this loop reads the next one from IEEE-488
;right away, before knowing if the VIC/C64 wants it.  If the VIC/C64
;sends UNTALK instead, that byte must be buffered or it is lost.
;
;The IEC protocol forces this read-ahead on IEEE-488.  The IEC talker
;(SIPOD) goes first: it releases CLK to say it is ready to send.  The
;IEC listener (VIC/C64) waits for that before it releases DATA to say
;it wants the byte, so SIPOD cannot find out if the byte is wanted
;before saying it is ready.  Once DATA is released, the IEC talker
;(SIPOD) must start sending the byte within about 200 microseconds, or
;else the VIC/C64 will take the delay to mean EOI (this is the last
;byte).  A read from IEEE-488 can take far longer than that, so SIPOD
;must already have the byte when it releases CLK.
;
;Example: 
;
;  A file on IEEE-488 device 8 contains "ABC".  The VIC/C64 has it
;  open with secondary address 2 and does GET#2,A$ twice.
;
;  For each GET#2, the VIC/C64 does this on IEC:
;    1. Pulls ATN low, sends 0x48 (TALK device 8) and 0x62 (secondary address 2)
;    2. Releases ATN high, receives one byte from the drive
;    3. Pulls ATN low, sends 0x5f (UNTALK), releases ATN high
;
;  VIC/C64 sends   SIPOD does
;  -------------   ----------------------------------------------------
;  TALK            Reads "A" from IEEE-488.  Sends "A" to IEC.
;                  Reads "B" from IEEE-488.  The drive is now at "C".
;
;  UNTALK          "B" was never sent.  The interrupt handler saves "B"
;                  in the read-ahead buffer for this file.
;
;  TALK            Reads "C" from IEEE-488.  Finds "B" in the buffer, so
;                  sends "B" to IEC and keeps "C" in the buffer instead.
;
;  UNTALK          "C" stays in the buffer for the next TALK.
;
lab_0655_talk_loop:
    sei
    jsr sub_0908_ieee_in        ;Read byte from IEEE-488 before the VIC/C64 asks for it
    sta bsour

    lda #1                      ;1 = a byte from IEEE-488 is waiting to be sent to IEC
    sta pcntr

    lda mem_0d74_rabuf_full,x
    beq lab_067c_next_byte      ;Branch if the read-ahead buffer is empty

    ;Send the byte in the read-ahead buffer first.  Put the byte just
    ;read in the read-ahead buffer in its place.

    lda mem_0d9c_rabuf_byte,x
    pha

    lda mem_0d7e_rabuf_satus,x
    pha

    lda bsour
    sta mem_0d9c_rabuf_byte,x

    lda satus
    sta mem_0d7e_rabuf_satus,x

    pla
    sta satus
    pla
    sta bsour

lab_067c_next_byte:
    cli
    jsr sub_07db_clkhi    ;Release IEC CLK (ready to send)

lab_0680_wait:
    bit via_porta         ;VIA Port A (User Port)
    bpl lab_0680_wait     ;Wait until IEC DATA = high (listener ready for data)

    jsr sub_072e_iec_out  ;Send a byte to IEC (with EOI if EOF is set in SATUS)
                          ;Does not return if SATUS has an error other than EOF
    lda mem_0d74_rabuf_full,x
    beq lab_0655_talk_loop ;Branch if the read-ahead buffer is empty: read the next byte

    ;Now send the byte in the read-ahead buffer without reading another

    sei
    lda #1
    sta pcntr             ;pcntr = 1: a byte from IEEE-488 is waiting to be sent to IEC
    lda #0
    sta mem_0d74_rabuf_full,x ;The read-ahead buffer is now empty

    lda mem_0d7e_rabuf_satus,x
    sta satus

    lda mem_0d9c_rabuf_byte,x
    sta bsour
    jmp lab_067c_next_byte


;IEC Bus Routines =================================================================================

;Read a byte from IEC
;Follows ACPTR in the VIC-20/C64 KERNAL (label suffixes are its label names)
sub_06a4_acptr:
    lda #0
    sta prty              ;EOI timeout counter = 0
    jsr sub_07db_clkhi

lab_06ab_acp00a:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bpl lab_06ab_acp00a   ;Wait until CLK = high (talker is ready to send)

lab_06b0_eoiacp:
    lda #3
    sta via_timer_hi      ;Start Timer 1 (about 0.8 ms)
    sta via_timer_lo      ;Quirk: the low byte is written after the timer has
                          ;started, so it only changes the latch.  The timer
                          ;started with the low byte from the previous use.
    lda #0
    sta via_acr           ;Timer 1 one-shot mode
    jsr sub_07ed_datahi   ;Release DATA (ready for data)
    lda via_ifr           ;Does nothing; reading IFR has no side effects

lab_06c3_acp00:
    lda via_ifr
    and #0x40
    bne lab_06d1_acp00b   ;Branch if TIMER 1 elapsed

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bmi lab_06c3_acp00    ;Wait until CLK = low

    bpl lab_06ed_acp01    ;Branch always

;Talker did not pull CLK low before the timer elapsed
lab_06d1_acp00b:
    lda prty
    beq lab_06dd_acp00c   ;Branch if this is the first timeout (talker is signalling EOI)

    ;Second timeout in a row

    ldy #2                ;Y=2 BAD DATA RECEIVED FROM VIC/C64
    jsr sub_098b_print_msg
    jmp lab_04be_main_loop

;First timeout: the talker is signalling EOI (last byte).  Acknowledge
;by pulsing DATA low.  DATA is released again at lab_06b0_eoiacp.
lab_06dd_acp00c:
    jsr sub_07f6_datalo
    jsr sub_07db_clkhi

    lda #0x40
    ora satus             ;Set EOF flag
    sta satus

    inc prty
    bne lab_06b0_eoiacp   ;Branch always

;Do the byte transfer
lab_06ed_acp01:
    lda #8
    sta prty

lab_06f1_acp03:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_06f1_acp03    ;Debounce

    asl a                 ;Rotate Carry<-DATA, Bit 7<-CLK
    bpl lab_06f1_acp03    ;Wait until CLK = high (data bit is valid)

    ror bsour             ;Rotate received bit into byte (LSB is sent first)

lab_06fe_acp03a:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_06fe_acp03a   ;Debounce

    asl a                 ;Rotate Carry<-DATA, Bit 7<-CLK
    bmi lab_06fe_acp03a   ;Wait until CLK = low

    dec prty
    bne lab_06f1_acp03

    lda lofbuf
    bpl lab_071a_no_capture ;Branch if not capturing a command channel string

    ;Store the byte in the command buffer

    and #0x7f
    tay                   ;Y = number of bytes captured so far
    lda bsour
    sta [usrpok+1],y      ;usrpok+1 always points to mem_0dac_cmdbuf
    inc lofbuf            ;Increment number of bytes captured.  After 128
                          ;bytes, this wraps to 0, which turns off capturing.

lab_071a_no_capture:
    lda #0
    sta wsw               ;Byte was received with ATN high (data byte)

    lda via_porta         ;VIA Port A (User Port)
    ror a                 ;Rotate IEC ATN into carry
    bcs lab_0728_ack      ;Branch if IEC ATN = high

    lda #0x80
    sta wsw               ;Byte was received with ATN low (command byte)

lab_0728_ack:
    jsr sub_07f6_datalo   ;Pull DATA low to acknowledge the byte
    lda bsour
    rts

;Send the byte in bsour to IEC
;Follows ISOUR in the VIC-20/C64 KERNAL (label suffixes are its label names)
sub_072e_iec_out:
    bit satus
    bvc lab_073c_no_eoi   ;Branch if EOF flag is not set

    ;EOI handshake: keep CLK released and wait for the listener to
    ;acknowledge the EOI by pulsing DATA low

lab_0732_isr02:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0732_isr02    ;Wait until DATA = low

lab_0737_isr03:
    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcc lab_0737_isr03    ;Wait until DATA = high

lab_073c_no_eoi:
    lda satus
    and #0b10111111       ;Mask off EOF error
    beq lab_0748_no_error ;Branch if no error occurred

    ;An error occurred reading from IEEE-488 (or the previous byte was
    ;the last one).  Send nothing.  The VIC/C64 will time out.

    jsr sub_08e3_delay_2321_us
    jmp lab_04be_main_loop

lab_0748_no_error:
    jsr sub_07e4_clklo

    ;Delay 16 microseconds
    ldy #3
lab_074d_delay_16_us:
    dey
    bne lab_074d_delay_16_us

    ;Set to send data
    lda #8
    sta prty

lab_0754_isr01:
    lda via_porta         ;VIA Port A (User Port)
    cmp via_porta
    bne lab_0754_isr01    ;Debounce

    asl a                 ;Shift Carry<-IEC DATA, Bit 7<-IEC CLK
    bcs lab_0767_send_bit ;Branch if IEC DATA = high

    ;IEC DATA = low (unexpected)

    ldy #4
    jsr sub_098b_print_msg ;Y=4 VIC/C64 HOLDING DATA LINE LOW!
    jmp lab_04be_main_loop

lab_0767_send_bit:
    ror bsour             ;Rotate next bit to send into carry (LSB is sent first)
    bcs lab_0770_isrhi
    jsr sub_07f6_datalo   ;Bit = 0: DATA low
    bne lab_0773_isrclk   ;Branch always

lab_0770_isrhi:
    jsr sub_07ed_datahi   ;Bit = 1: DATA high

lab_0773_isrclk:
    jsr sub_07db_clkhi    ;Release CLK: data bit is valid

    ;Delay 51 microseconds: give the listener time to read the bit
    ldy #10
lab_0778_delay_51_us:
    dey
    bne lab_0778_delay_51_us

    lda #0b01110000       ;CLK (PA6,PA5,PA4) output, all others input
    sta via_ddra          ;Pull CLK low and release DATA at the same time

    dec prty
    bne lab_0754_isr01

    lda #0
    sta pcntr             ;pcntr = 0: no byte from IEEE-488 is waiting to be sent to IEC

    ;Wait up to about 1 ms for the listener to
    ;acknowledge the byte by pulling DATA low

    lda #4
    sta via_timer_hi      ;Start Timer 1 (about 1 ms)
    sta via_timer_lo

    lda #0
    sta via_acr           ;Timer 1 one-shot mode
    lda via_ifr           ;Does nothing; reading IFR has no side effects

lab_0798_wait_dat:
    lda via_ifr
    and #0x40
    bne lab_07a5_frmerr   ;Branch if timer has elapsed

    ;Timer did not elapse

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_0798_wait_dat ;Wait until DATA = low

    rts

;The listener did not acknowledge the byte.  Send up to 8 more clock
;pulses in case it missed one, then report the error either way.
lab_07a5_frmerr:
    txa
    pha
    ldx #8                ;Up to 8 extra clock pulses

lab_07a9_retry:
    jsr sub_07db_clkhi
    jsr sub_0861_delay_33_us
    jsr sub_07e4_clklo

    lda #4
    sta via_timer_hi      ;Start Timer 1 (about 1 ms)
    sta via_timer_lo

    lda #0
    sta via_acr           ;Timer 1 one-shot mode
    lda via_ifr           ;Does nothing; reading IFR has no side effects

lab_07c2_wait_dat:
    lda via_ifr
    and #0x40
    bne lab_07d0_timeout  ;Branch if timer has elapsed

    jsr sub_07ff_debpia   ;Debounce VIA PORTA, shift Carry<-DATA, Bit 7<-CLK
    bcs lab_07c2_wait_dat ;Wait until DATA = low

    bcc lab_07d3_report   ;Branch always

lab_07d0_timeout:
    dex
    bne lab_07a9_retry

lab_07d3_report:
    ldy #1
    jsr sub_098b_print_msg ;Y=1 BAD DATA TRANSFER TO VIC/C64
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

;Delay 937 microseconds (937 cycles including the JSR and RTS).  Preserves X.
;This is W1MS from the VIC-20/C64 KERNAL.  It is never called.
lab_0809_delay_937_us:
    txa
    ldx #184
lab_080c_loop:
    dex
    bne lab_080c_loop
    tax
    rts

;Exit to BASIC ====================================================================================

;
;Exit to BASIC prompt
;Branched to when STOP key is pressed
;
lab_0811_exit_to_basic:
    ldy #0

;Print re-enter sipod message
lab_0813_loop:
    lda mem_0cab_reenter_sipod_msg,y
    beq lab_081e_msg_done
    jsr chrout
    iny
    bne lab_0813_loop

lab_081e_msg_done:
    lda #0b01111111       ;Disable all VIA interrupts
    sta via_ier

    lda mem_0daa_save_pcr
    sta via_pcr           ;Restore VIA PCR before changes were made

    cmp #0b00001110
    bne lab_0830_restore  ;Branch if the PET was not in lowercase mode on entry

    ;The PET was in lowercase mode when SIPOD was started.  A still
    ;contains 0x0e, which happens to also be CHR$(14).

    jsr chrout            ;CHR$(14) Lowercase mode

lab_0830_restore:
    sei
    lda #0b00111101       ;CRB7=0
                          ;CRB6=0
                          ;CRB5=1 \
                          ;CRB4=1   CB2 Manual output set high (= cass #1 motor off)
                          ;CRB3=1 /
                          ;CRB2=1
                          ;CRB1=0 \ CB1 active transition = negative (screen retrace in)
                          ;CRB0=1 / IRQB enabled on active transition of CB1

    sta pia1_crb          ;Turn the 60 Hz screen retrace interrupt back on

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


;Delay (33 us) ====================================================================================

;Delay 33 microseconds (33 cycles including the JSR and RTS).  Destroys Y.
;Used for IEC timing
sub_0861_delay_33_us:
    ldy #4

lab_0863_loop:
    dey
    bne lab_0863_loop
    rts


;IEEE-488 Write ===================================================================================

;Send the byte in bsour to IEEE-488
;Returns with interrupts disabled
sub_0867_ieee_out:
    sei
    bit wsw
    bpl lab_0874_no_atn   ;Branch if byte was received with IEC ATN high

    lda via_portb
    and #~0x04            ;IEEE-488 ATN out = low (assert ATN)
    sta via_portb

lab_0874_no_atn:
    bit satus
    bvc lab_087d_no_eoi   ;Branch if EOF flag is not set

    lda #0x34
    sta pia1_cra          ;IEEE-488 EOI out = low (assert EOI)

lab_087d_no_eoi:
    lda #0x3c
    sta pia2_crb          ;IEEE-488 DAV out = high (data not valid)

    lda via_portb
    and #0x41             ;Mask off all except NRFD in (bit 6) and NDAC in (bit 0)
    cmp #0x41
    bne lab_0890_dev_found ;Branch unless NRFD and NDAC are both high

    ;NRFD and NDAC are both high, which means nothing is listening

    lda #0x80
    sta satus             ;SATUS = Device not present
    rts                   ;Quirk: if EOI was asserted above, it is left asserted

lab_0890_dev_found:
    lda bsour
    eor #0xff             ;IEEE-488 data lines are inverted
    sta pia2_portb        ;IEEE-488 data bus output

lab_0897_wait:
    bit via_portb
    bvc lab_0897_wait     ;Wait until IEEE-488 NRFD in = high (ready for data)
                          ;There is no timeout on this wait

    lda #0x34
    sta pia2_crb          ;IEEE-488 DAV out = low (data valid)

lab_08a1_no_stop:
    lda #0xff
    sta via_timer_hi      ;Start Timer 1 (about 65 ms)

lab_08a6_wait:
    lda via_portb
    bit via_ifr
    bvs lab_08c1_timer_exp ;Branch if timer has elapsed
    lsr a                 ;Rotate IEEE-488 NDAC in into carry
    bcc lab_08a6_wait     ;Wait until NDAC = high (data accepted)
    ;Fall through

;Release IEEE-488 DAV, the data lines, and EOI
sub_08b1_ieee_release:
    lda #0x3c
    sta pia2_crb          ;IEEE-488 DAV out = high (data not valid)

    lda #0xff
    sta pia2_portb        ;IEEE-488 data bus output = all lines high (released)

    lda #0x3c
    sta pia1_cra          ;IEEE-488 EOI out = high (release EOI)
    rts

;Device did not accept the byte within 65 ms
lab_08c1_timer_exp:
    bit timout            ;BASIC 2-4 Timeout Defeat
                          ;If bit 7 set, ST is not set for timeout after .065 seconds delay.
    bpl sub_08d3_wr_timeout ;Branch if timeouts are not defeated

    ;Timeouts are defeated.  Keep waiting until
    ;the device accepts the byte or STOP is pressed.

    lda pia1_portb
    cmp #0b11101111       ;Check for STOP key
    bne lab_08a1_no_stop

    ;STOP key pressed
    jsr sub_08d3_wr_timeout
    jmp lab_0811_exit_to_basic


;Give up sending a byte to IEEE-488
;Sets SATUS = timeout on write, then releases all IEEE-488 lines
sub_08d3_wr_timeout:
    lda #1                ;0x01 = Direction when timeout occurred = writing
    sta satus

    jsr sub_08b1_ieee_release ;Release IEEE-488 DAV, the data lines, and EOI

    lda via_portb
    ora #6                ;IEEE-488 ATN out = high, NRFD out = high (release both)
    sta via_portb
    rts


;Delay (2321 us) ==================================================================================

;Delay 2321 microseconds (2321 cycles including the JSR and RTS)
;Used for IEC timing
sub_08e3_delay_2321_us:
    lda #0
    sta mem_0d71_delay_cnt
lab_08e8_loop:
    dec mem_0d71_delay_cnt
    bne lab_08e8_loop
    rts


;IEEE-488 Bus Idle ================================================================================

;Called from the interrupt handler when IEC ATN goes low
;Pull IEC DATA low (tells the VIC/C64 a device is present), then
;release IEC CLK, set IEEE-488 bus idle, SATUS = OK, pcntr = 0
sub_08ee_atn_reset:
    jsr sub_07f6_datalo
    ;Fall through

;Called once at startup
;Release IEC CLK, then set IEEE-488 bus idle, SATUS = OK, pcntr = 0
sub_08f1_reset:
    jsr sub_07db_clkhi
    ;Fall through

;Called after UNTALK or UNLISTEN command is received from IEC
;Set IEEE-488 bus idle (release NDAC, NRFD, ATN), SATUS = OK, pcntr = 0
sub_08f4_untlk_unlst:
    lda #0x3c
    sta pia2_cra          ;IEEE-488 NDAC out = high (release NDAC)

    lda via_portb
    ora #6                ;IEEE-488 ATN out = high, NRFD out = high (release both)
    sta via_portb

    lda #0                ;SATUS = OK
    sta satus
    sta pcntr             ;pcntr = 0: no byte from IEEE-488 is waiting to be sent to IEC
    rts


;IEEE-488 Read ====================================================================================

;Read byte from IEEE-488 into A
;Called with interrupts disabled
sub_0908_ieee_in:
    lda satus
    bne lab_0948_timeout  ;Branch if not OK (EOF or error): read nothing

    lda #0x34
    sta pia2_cra          ;IEEE-488 NDAC out = low (no data accepted)

    lda via_portb
    ora #2                ;IEEE-488 NRFD out = high (ready for data)
    sta via_portb

lab_0919_loop:
    lda #0xff
    sta via_timer_hi      ;Start Timer 1 (about 65 ms)

lab_091e_wait_dav:
    bit via_ifr
    bvc lab_0951_check_dav ;Branch if timer has not elapsed

    ;Talker did not send a byte within 65 ms

    lda timout            ;BASIC 2-4 Timeout Defeat
    bpl lab_093b_rd_timeout ;Branch if timeouts are not defeated

    ;Timeouts are defeated.  Keep waiting until
    ;the talker sends a byte or STOP is pressed.

    lda pia1_portb
    cmp #0b11101111       ;Check for STOP key
    bne lab_0919_loop     ;Loop if STOP key is not pressed

    ;STOP key pressed.  Return with A = 0x3c, not a data byte.

    lda #1                ;1 = Direction when timeout occurred = writing
    ora satus
    sta satus

    lda #0x3c
    sta pia2_crb          ;IEEE-488 DAV out = high (data not valid)
    rts

lab_093b_rd_timeout:
    lda via_portb
    and #0xfd             ;IEEE-488 NRFD out = low (not ready for data)
    sta via_portb

    lda #0x34
    sta pia2_cra          ;IEEE-488 NDAC out = low (no data accepted)

lab_0948_timeout:
    lda #2                ;2 = Timeout error (direction = reading)
    ora satus
    sta satus

    lda #0x0d             ;Return a carriage return like the KERNAL does
    rts

lab_0951_check_dav:
    bit via_portb
    bmi lab_091e_wait_dav ;Loop until IEEE-488 DAV in = low (data valid)

    lda via_portb
    and #0xfd             ;IEEE-488 NRFD out = low (not ready for data)
    sta via_portb

    bit pia1_porta
    bvs lab_0969_no_eoi   ;Branch if IEEE-488 EOI in = high (not last byte)

    lda #0x40             ;0x40 = End of file
    ora satus
    sta satus

lab_0969_no_eoi:
    lda pia2_porta        ;IEEE-488 data bus input
    eor #0xff             ;IEEE-488 data lines are inverted
    pha

    lda #0x3c
    sta pia2_cra          ;IEEE-488 NDAC out = high (data accepted)

    ;Interrupts are off, so answer an IEC ATN here by pulling IEC DATA
    ;low.  Otherwise the VIC/C64 would see DEVICE NOT PRESENT.

lab_0974_loop:
    bit via_portb
    bmi lab_0984_dav_hi   ;Branch if IEEE-488 DAV in = high (data not valid)

    lda via_porta         ;VIA Port A (User Port)
    lsr a                 ;Rotate IEC ATN into carry
    bcs lab_0974_loop     ;Loop until IEC ATN=low

    jsr sub_07f6_datalo   ;Set data = low
    bne lab_0974_loop     ;Branch always

lab_0984_dav_hi:
    lda #0x34
    sta pia2_cra          ;IEEE-488 NDAC out = low (no data accepted)
    pla
    rts

;Error Messages ===================================================================================

;Show an error message on the top line of the screen
;Y=message number
sub_098b_print_msg:
    txa
    pha
    ldx #0                ;X = offset into mem_09b4_msgs

;Find the start of the message
lab_098f_find_msg:
    dey
    beq lab_099a_loop     ;Branch if X is at the wanted message (Y is now 0)

lab_0992_skip:
    inx
    lda mem_09b4_msgs,x
    bne lab_0992_skip     ;Skip to the end of this message
    beq lab_098f_find_msg ;Branch always

;Copy the message to the screen.  Y = screen column.
lab_099a_loop:
    inx                   ;Quirk: incrementing first means the first character
                          ;of message 1 is never shown
    lda mem_09b4_msgs,x
    beq lab_09a9_done     ;Branch if end of message
    eor mem_0dab_msg_rvs  ;Flip bit 7 (reverse video) if mem_0dab_msg_rvs = 0x80
    sta screen,y          ;The ASCII codes in the messages are also the right
                          ;screen codes when the lowercase character set is on
    iny
    bne lab_099a_loop     ;Branch always

lab_09a9_done:
    pla
    tax
    lda mem_0dab_msg_rvs
    eor #0x80
    sta mem_0dab_msg_rvs  ;Toggle normal/reverse video for the next message
    rts

mem_09b4_msgs:
    .ascii "***  BAD DATA TRANSFER TO VIC/C64  ***"     ;Y=1
    .byte 0

    .ascii "*** BAD DATA RECEIVED FROM VIC/C64 ***"     ;Y=2
    .byte 0

    .ascii "*** TOO MANY FILES OPEN!  MAX = 10 ***"     ;Y=3
    .byte 0

    .ascii "*** VIC/C64 HOLDING DATA LINE LOW! ***"     ;Y=4
    .byte 0

    .ascii "** FILE NOT FOUND IN INTERNAL TABLE **"     ;Y=5
    .byte 0

    ;Unused
    .byte 0, 0, 0, 0, 0, 0, 0

;Splash Screen ====================================================================================

mem_0a7e_splash:
;
;   This machine is running the 'SIPOD'
;
;   VIC20 & CBM64 serial to parallel
;
;   IEEE software interface by:-
;
;     +----------------------------+
;     |                            |
;     |  M I C R O P O R T         |
;     |                            |
;     |                            |
;     | 7 Clydesdale Close,        |
;     | Borehamwood, Herts,        |
;     | WD6 2SD.  England.         |
;     |                            |
;     | Telephone:  01-953-8385    |
;     +----------------------------+
;
;
;   Version Ref: 194
;
    .byte 0x13, 0x13, 0x93, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d
    .byte 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d
    .byte 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x1d, 0x0f
    .byte 0x13, 0x11, 0x11, 0x11, 0xd4, 0x48, 0x49, 0x53
    .byte 0x20, 0x4d, 0x41, 0x43, 0x48, 0x49, 0x4e, 0x45
    .byte 0x20, 0x49, 0x53, 0x20, 0x52, 0x55, 0x4e, 0x4e
    .byte 0x49, 0x4e, 0x47, 0x20, 0x54, 0x48, 0x45, 0x20
    .byte 0x27, 0xd3, 0xc9, 0xd0, 0xcf, 0xc4, 0x27, 0x0d
    .byte 0x0d, 0xd6, 0xc9, 0xc3, 0x32, 0x30, 0x20, 0x26
    .byte 0x20, 0xc3, 0xc2, 0xcd, 0x36, 0x34, 0x20, 0x53
    .byte 0x45, 0x52, 0x49, 0x41, 0x4c, 0x20, 0x54, 0x4f
    .byte 0x20, 0x50, 0x41, 0x52, 0x41, 0x4c, 0x4c, 0x45
    .byte 0x4c, 0x0d, 0x0d, 0xc9, 0xc5, 0xc5, 0xc5, 0x20
    .byte 0x53, 0x4f, 0x46, 0x54, 0x57, 0x41, 0x52, 0x45
    .byte 0x20, 0x49, 0x4e, 0x54, 0x45, 0x52, 0x46, 0x41
    .byte 0x43, 0x45, 0x20, 0x42, 0x59, 0x3a, 0x2d, 0x0d
    .byte 0x0d, 0x20, 0x20, 0xa7, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa5, 0x0d, 0x20, 0x20, 0xa7, 0x20, 0x12, 0xac
    .byte 0xac, 0x92, 0xa1, 0x20, 0x12, 0x20, 0x92, 0x20
    .byte 0x12, 0xac, 0xbb, 0x92, 0x20, 0x12, 0xac, 0xbb
    .byte 0x92, 0x20, 0x12, 0xac, 0xbb, 0x92, 0x20, 0x12
    .byte 0xac, 0xbb, 0x92, 0x20, 0x12, 0xac, 0xbb, 0x92
    .byte 0x20, 0x12, 0xac, 0xbb, 0x92, 0x20, 0x12, 0xbb
    .byte 0xac, 0x92, 0x20, 0xa5, 0x0d, 0x20, 0x20, 0xa7
    .byte 0x20, 0xa1, 0xa1, 0xa1, 0x20, 0x12, 0x20, 0x92
    .byte 0x20, 0xa1, 0x20, 0x20, 0x12, 0xac, 0x92, 0xbf
    .byte 0x20, 0xa1, 0x12, 0xa1, 0x92, 0x20, 0x12, 0xac
    .byte 0xa2, 0x92, 0x20, 0xa1, 0x12, 0xa1, 0x92, 0x20
    .byte 0x12, 0xac, 0x92, 0xbf, 0x92, 0x20, 0x12, 0xa1
    .byte 0x92, 0xa1, 0x20, 0xa5, 0x0d, 0x20, 0x20, 0xa7
    .byte 0x20, 0xa1, 0xa1, 0xa1, 0x20, 0x12, 0x20, 0x92
    .byte 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20, 0xa1, 0x12
    .byte 0xa1, 0x92, 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20
    .byte 0xa1, 0x20, 0x20, 0x12, 0xbc, 0xbe, 0x92, 0x20
    .byte 0xa1, 0x12, 0xa1, 0x92, 0x20, 0x12, 0xa1, 0x92
    .byte 0xa1, 0x20, 0xa5, 0x0d, 0x20, 0x20, 0xa7, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0xa5, 0x0d, 0x20, 0x20, 0xa7
    .byte 0x20, 0x37, 0x20, 0xc3, 0x4c, 0x59, 0x44, 0x45
    .byte 0x53, 0x44, 0x41, 0x4c, 0x45, 0x20, 0xc3, 0x4c
    .byte 0x4f, 0x53, 0x45, 0x2c, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0xa5, 0x0d, 0x20, 0x20
    .byte 0xa7, 0x20, 0xc2, 0x4f, 0x52, 0x45, 0x48, 0x41
    .byte 0x4d, 0x57, 0x4f, 0x4f, 0x44, 0x2c, 0x20, 0xc8
    .byte 0x45, 0x52, 0x54, 0x53, 0x2c, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0xa5, 0x0d, 0x20
    .byte 0x20, 0xa7, 0x20, 0xd7, 0xc4, 0x36, 0x20, 0x32
    .byte 0xd3, 0xc4, 0x2e, 0x20, 0x20, 0xc5, 0x4e, 0x47
    .byte 0x4c, 0x41, 0x4e, 0x44, 0x2e, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0xa5, 0x0d
    .byte 0x20, 0x20, 0xa7, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
    .byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0xa5
    .byte 0x0d, 0x20, 0x20, 0xa7, 0x20, 0xd4, 0x45, 0x4c
    .byte 0x45, 0x50, 0x48, 0x4f, 0x4e, 0x45, 0x3a, 0x20
    .byte 0x20, 0x30, 0x31, 0x2d, 0x39, 0x35, 0x33, 0x2d
    .byte 0x38, 0x33, 0x38, 0x35, 0x20, 0x20, 0x20, 0x20
    .byte 0xa5, 0x0d, 0x20, 0x20, 0x20, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3, 0xa3
    .byte 0xa3, 0x0d, 0x0d, 0x0d, 0xd6, 0x45, 0x52, 0x53
    .byte 0x49, 0x4f, 0x4e, 0x20, 0xd2, 0x45, 0x46, 0x3a
    .byte 0x20, 0x31, 0x39, 0x34, 0x00

;Exit Message =====================================================================================

;Message printed when exiting to BASIC
;Leaves the cursor so that RETURN after READY. lands on " RUN"
mem_0cab_reenter_sipod_msg:
    .byte 0x13, 0x13, 0x93, 0x11, 0x11 ;Home, Home, Clear, 2 x Cursor down
    .ascii "RE-ENTER SIPOD WITH:-"
    .byte 0x0d, 0x0d, 0x0d
    .ascii " RUN"
    .byte 0x91, 0x91, 0x91, 0x0d, 0    ;3 x Cursor up, Return, End of string

    ;Unused
    .byte 0, 0

;IEEE-488 Read-ahead Buffer Management ============================================================

;Disk commands that change what a channel will send next.  A byte that
;was read ahead from that channel before the command is no longer the
;next byte, so it must be discarded.  ("I" and "U:" are checked separately)
mem_0cd3_cmds:
    .ascii "M-R"                      ;"M-R"CHR$(addrlo);CHR$(addrhi);CHR$(count)
    .byte 0                           ;  Channel 15 will send the memory contents
    
    .ascii "B-P"                      ;"B-P:";channel;position
    .byte 0                           ;  Channel will send from the new position

    .ascii "B-R"                      ;"B-R:";channel;drive;track;block
    .byte 0                           ;  Channel will send the block just read
     
    .ascii "U1:"                      ;"U1:";channel;drive;track;block
    .byte 0                           ;  Same as B-R

    .byte 0xff ;End of table

;Parse the command channel string in [usrpok+1] in order to discard any
;read-ahead bytes that the disk command has made stale.
;Also turns off capturing (lofbuf = 0) because the command string has ended.
;Called only from inside interrupt handler
sub_0ce4_parse_cmd:
    ;Is the first character "I"?
    ldy #0
    lda [usrpok+1],y
    cmp #'I
    beq lab_0cfa_i_or_ucolon

    ;First character is not "I".

    ;Is the second character ":"?
    iny
    lda [usrpok+1],y
    cmp #':
    bne lab_0d06_not_colon

    ;First character is not "I" and second character is ":"

    ;Is the first character "U"?
    dey
    lda [usrpok+1],y
    cmp #'U
    bne lab_0d6c_done

    ;First character is "U" and second character is ":"

;String starts with "I" or starts with "U:"
;The drive is initialized or reset, so empty the read-ahead buffers of all files
lab_0cfa_i_or_ucolon:
    ldx #9
    lda #0
lab_0cfe_loop:
    sta mem_0d74_rabuf_full,x
    dex
    bpl lab_0cfe_loop
    bmi lab_0d6c_done     ;Branch always

;String does not start with "I" and second char is not ":"
lab_0d06_not_colon:
    ldx #0                ;X = index to commands table

;Try to match command in [usrpok+1] to current string in mem_0cd3_cmds
lab_0d08_next_cmd:
    ldy #0                ;Y = index to string

lab_0d0a_loop:
    lda mem_0cd3_cmds,x
    beq lab_0d24_match    ;Branch if end of test string reached
    bmi lab_0d6c_done     ;Branch if end of table reached
    cmp [usrpok+1],y
    bne lab_0d19_no_match
    iny
    inx
    bpl lab_0d0a_loop     ;Branch always

;Current test string does not match command in [usrpok+1]
lab_0d19_no_match:
    inx
    lda mem_0cd3_cmds,x
    bne lab_0d19_no_match ;Loop until end of test string reached

    inx
    bpl lab_0d08_next_cmd ;Branch to try next if end of table not reached
    bmi lab_0d6c_done     ;Branch always

;Matched one of: "M-R", "B-P", "B-R", or "U1:"
;X = offset of the matched string's terminator, Y = offset after the command
lab_0d24_match:
    cpx #4
    bcc lab_0d56_mem_read ;Branch if the command is "M-R" (X = 3)

;Matched "B-P", "B-R", or "U1:".  Find the first digit of the channel
;number, which is the first parameter of all three.
lab_0d28_loop:
    lda [usrpok+1],y
    cmp #'0
    bcc lab_0d32_not_digit
    cmp #'9+1
    bcc lab_0d37_digit    ;Branch if the character is a digit

lab_0d32_not_digit:
    iny
    bpl lab_0d28_loop     ;Keep looking up to offset 127
    bmi lab_0d6c_done     ;Branch always

;Found the first digit.  The channel number may be 1 or 2 digits.
;lofbuf is used as a temporary (capturing is finished).
lab_0d37_digit:
    and #0x0f
    sta lofbuf

    iny
    lda [usrpok+1],y
    cmp #'0
    bcc lab_0d59_one_digit ;Branch if the next character is not a digit
    cmp #'9+1
    bcs lab_0d59_one_digit ;Branch if the next character is not a digit

    ;Two digits: A = (first digit * 10) + second digit

    lda lofbuf
    asl a
    asl a                 ;A = first digit * 4
    adc lofbuf            ;A = first digit * 5
    asl a                 ;A = first digit * 10
    sta lofbuf

    lda [usrpok+1],y
    and #0x0f
    adc lofbuf

    .byte 0x2c  ;Skip next two bytes (lands on the 0x2c below, which skips two more)

;Command is "M-R"
lab_0d56_mem_read:
    lda #0x0f             ;A = 15 (command channel; the M-R result is read from it)
    .byte 0x2c  ;Skip next two bytes

;Channel number is one digit
lab_0d59_one_digit:
    lda lofbuf

;Empty the read-ahead buffer for secondary address A (device number is not checked)
    ldx #9
lab_0d5d_loop:
    cmp mem_0d92_rabuf_sa,x
    beq lab_0d67_sa_match
    dex
    bpl lab_0d5d_loop
    bmi lab_0d6c_done     ;Branch always

lab_0d67_sa_match:
    lda #0
    sta mem_0d74_rabuf_full,x

lab_0d6c_done:
    lda #0
    sta lofbuf            ;Stop capturing.  Without this, sub_06a4_acptr would keep
                          ;storing every later byte received from IEC, and every
                          ;ATN would parse the string again.
    rts

;The program file ends here.  The RAM that immediately follows is used for variables:

;Variables ========================================================================================

mem_0d71_delay_cnt:     .blkb 1   ;Loop counter for sub_08e3_delay_2321_us

mem_0d72_fa:            .blkb 1   ;Primary address byte last received from IEC under ATN
                                  ;  (0x20+device = LISTEN, 0x40+device = TALK, 0x3f = UNLISTEN, 0x5f = UNTALK)
mem_0d73_sa:            .blkb 1   ;Secondary address byte last received from IEC under ATN
                                  ;  (0x60+sa = SECOND, 0xe0+sa = CLOSE, 0xf0+sa = OPEN)

;IEEE-488 read-ahead buffers (see lab_0655_talk_loop).  There are 10, one
;per file, claimed on TALK and freed on CLOSE.  All are cleared to 0 on
;startup.  The program's error messages call this the "internal table".
mem_0d74_rabuf_full:    .blkb 10  ;Nonzero = holding a read-ahead byte, 0 = empty
mem_0d7e_rabuf_satus:   .blkb 10  ;SATUS that goes with the read-ahead byte (0x00 = OK, 0x40 = EOF)
mem_0d88_rabuf_fa:      .blkb 10  ;Device number of the file (0 = this read-ahead buffer is free)
mem_0d92_rabuf_sa:      .blkb 10  ;Secondary address of the file (0-15)
mem_0d9c_rabuf_byte:    .blkb 10  ;The read-ahead byte

mem_0da6_save_cinv:     .blkb 2   ;The CINV interrupt vector as it was on entry; restored on exit
                        .blkb 2   ;Unused

mem_0daa_save_pcr:      .blkb 1   ;The VIA PCR as it was on entry; restored on exit

mem_0dab_msg_rvs:       .blkb 1   ;Video mode for the next error message shown by sub_098b_print_msg
                                  ;  0x00 = normal, 0x80 = reverse.  Toggles each time a message is shown.

mem_0dac_cmdbuf = .               ;Buffer for string to send to the command channel of a device.
                                  ;  The string can be up to 128 bytes long.  The buffer is the RAM
                                  ;  from here on.
