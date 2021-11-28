    .area CODE1 (ABS)
    .org 0x03ff

    mem_0001 = 0x01
    mem_0002 = 0x02
    mem_0090 = 0x90
    mem_0091 = 0x91
    mem_0096 = 0x96
    mem_00a5 = 0xa5
    mem_00b1 = 0xb1
    mem_00b3 = 0xb3
    mem_00b7 = 0xb7
    mem_00ff = 0xff
    mem_0fa9 = 0xfa9
    mem_0100 = 0x100
    mem_0102 = 0x102
    mem_020c = 0x20c
    mem_0219 = 0x219
    mem_021a = 0x21a
    mem_03fc = 0x3fc
    mem_8000 = 0x8000
    lab_b3ff = 0xb3ff
    lab_c389 = 0xc389
    lab_c38b = 0xc38b
    mem_e810 = 0xe810
    mem_e811 = 0xe811
    mem_e812 = 0xe812
    mem_e813 = 0xe813
    mem_e820 = 0xe820
    mem_e821 = 0xe821
    mem_e822 = 0xe822
    mem_e823 = 0xe823
    mem_e840 = 0xe840
    mem_e841 = 0xe841
    mem_e843 = 0xe843
    mem_e844 = 0xe844
    mem_e845 = 0xe845
    mem_e84b = 0xe84b
    mem_e84e = 0xe84e
    mem_e84f = 0xe84f
    mem_e84c = 0xe84c
    mem_e84d = 0xe84d
    mem_ffa5 = 0xffa5
    sub_ffd2 = 0xffd2
    mem_fffe = 0xfffe

    .byte 0x01              ;03ff  01          UNKNOWN 0x01
    .byte 0x04              ;0400  04          UNKNOWN 0x04
    .byte 0x1d              ;0401  1d          UNKNOWN 0x1d
    .byte 0x04              ;0402  04          UNKNOWN 0x04
    .byte 0xff              ;0403  ff          UNKNOWN 0xff
    .byte 0xff              ;0404  ff          UNKNOWN 0xff
    .byte 0x9e              ;0405  9e          UNKNOWN 0x9e
    .byte 0x20              ;0406  20          UNKNOWN 0x20 ' '
    .byte 0x31              ;0407  31          UNKNOWN 0x31 '1'
    .byte 0x30              ;0408  30          UNKNOWN 0x30 '0'
    .byte 0x35              ;0409  35          UNKNOWN 0x35 '5'
    .byte 0x36              ;040a  36          UNKNOWN 0x36 '6'
    .byte 0x20              ;040b  20          UNKNOWN 0x20 ' '
    .byte 0x3a              ;040c  3a          UNKNOWN 0x3a ':'
    .byte 0x20              ;040d  20          UNKNOWN 0x20 ' '
    .byte 0x28              ;040e  28          UNKNOWN 0x28 '('
    .byte 0x43              ;040f  43          UNKNOWN 0x43 'C'
    .byte 0x29              ;0410  29          UNKNOWN 0x29 ')'
    .byte 0x20              ;0411  20          UNKNOWN 0x20 ' '
    .byte 0x4d              ;0412  4d          UNKNOWN 0x4d 'M'
    .byte 0x47              ;0413  47          UNKNOWN 0x47 'G'
    .byte 0x20              ;0414  20          UNKNOWN 0x20 ' '
    .byte 0x42              ;0415  42          UNKNOWN 0x42 'B'
    .byte 0x49              ;0416  49          UNKNOWN 0x49 'I'
    .byte 0x47              ;0417  47          UNKNOWN 0x47 'G'
    .byte 0x4e              ;0418  4e          UNKNOWN 0x4e 'N'
    .byte 0x45              ;0419  45          UNKNOWN 0x45 'E'
    .byte 0x4c              ;041a  4c          UNKNOWN 0x4c 'L'
    .byte 0x4c              ;041b  4c          UNKNOWN 0x4c 'L'
    .byte 0x00              ;041c  00          UNKNOWN 0x00
    .byte 0x00              ;041d  00          UNKNOWN 0x00
    .byte 0x00              ;041e  00          UNKNOWN 0x00
    .byte 0xea              ;041f  ea          UNKNOWN 0xea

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
    ldx #0x7e               ;043a  a2 7e
    ldy #0x0a               ;043c  a0 0a
    stx mem_0001            ;043e  86 01
    sty mem_0002            ;0440  84 02
    lda #0x3c               ;0442  a9 3c
    sta mem_e813            ;0444  8d 13 e8
    ldy #0x00               ;0447  a0 00

lab_0449:
    lda [mem_0001],y        ;0449  b1 01
    beq lab_0457            ;044b  f0 0a
    jsr sub_ffd2            ;044d  20 d2 ff
    iny                     ;0450  c8
    bne lab_0449            ;0451  d0 f6
    inc mem_0002            ;0453  e6 02
    bne lab_0449            ;0455  d0 f2

lab_0457:
    ldx #0xac               ;0457  a2 ac
    ldy #0x0d               ;0459  a0 0d
    stx mem_0001            ;045b  86 01
    sty mem_0002            ;045d  84 02
    lda #0x00               ;045f  a9 00
    sta mem_e843            ;0461  8d 43 e8
    sta mem_e84f            ;0464  8d 4f e8
    sta mem_0096            ;0467  85 96
    sta mem_0dab            ;0469  8d ab 0d
    ldx #0x09               ;046c  a2 09

lab_046e:
    sta mem_0d74,x          ;046e  9d 74 0d
    sta mem_0d7e,x          ;0471  9d 7e 0d
    sta mem_0d88,x          ;0474  9d 88 0d
    sta mem_0d92,x          ;0477  9d 92 0d
    sta mem_0d9c,x          ;047a  9d 9c 0d
    dex                     ;047d  ca
    bpl lab_046e            ;047e  10 ee
    lda mem_e84c            ;0480  ad 4c e8
    and #0xfe               ;0483  29 fe
    sta mem_e84c            ;0485  8d 4c e8
    ldx #0xd6               ;0488  a2 d6
    ldy #0x04               ;048a  a0 04
    lda mem_fffe            ;048c  ad fe ff
    cmp #0x6b               ;048f  c9 6b
    beq lab_04a3            ;0491  f0 10
    lda mem_0090            ;0493  a5 90
    sta mem_0da6            ;0495  8d a6 0d
    lda mem_0091            ;0498  a5 91
    sta mem_0da7            ;049a  8d a7 0d
    stx mem_0090            ;049d  86 90
    sty mem_0091            ;049f  84 91
    bne lab_04b5            ;04a1  d0 12

lab_04a3:
    lda mem_0219            ;04a3  ad 19 02
    sta mem_0da6            ;04a6  8d a6 0d
    lda mem_021a            ;04a9  ad 1a 02
    sta mem_0da7            ;04ac  8d a7 0d
    stx mem_0219            ;04af  8e 19 02
    sty mem_021a            ;04b2  8c 1a 02

lab_04b5:
    sei                     ;04b5  78
    lda #0x82               ;04b6  a9 82
    sta mem_e84e            ;04b8  8d 4e e8
    jsr sub_08f1            ;04bb  20 f1 08

lab_04be:
    sei                     ;04be  78
    lda #0x00               ;04bf  a9 00
    sta mem_0d72            ;04c1  8d 72 0d
    sta mem_0d73            ;04c4  8d 73 0d
    sta mem_00b7            ;04c7  85 b7
    sta mem_00ff            ;04c9  85 ff
    cli                     ;04cb  58

lab_04cc:
    lda mem_e812            ;04cc  ad 12 e8
    cmp #0xef               ;04cf  c9 ef
    bne lab_04cc            ;04d1  d0 f9
    jmp lab_0811            ;04d3  4c 11 08

lab_04d6:
    lda mem_e84f            ;04d6  ad 4f e8
    ror a                   ;04d9  6a
    bcs lab_0527            ;04da  b0 4b
    bit mem_00ff            ;04dc  24 ff
    bpl lab_04e6            ;04de  10 06
    jsr sub_07f6            ;04e0  20 f6 07
    jsr sub_0ce4            ;04e3  20 e4 0c

lab_04e6:
    lda mem_00b7            ;04e6  a5 b7
    beq lab_0502            ;04e8  f0 18
    lda mem_0096            ;04ea  a5 96
    and #0xbf               ;04ec  29 bf
    bne lab_0502            ;04ee  d0 12
    tsx                     ;04f0  ba
    lda mem_0102,x          ;04f1  bd 02 01
    tax                     ;04f4  aa
    lda mem_00a5            ;04f5  a5 a5
    sta mem_0d9c,x          ;04f7  9d 9c 0d
    lda mem_0096            ;04fa  a5 96
    sta mem_0d7e,x          ;04fc  9d 7e 0d
    inc mem_0d74,x          ;04ff  fe 74 0d

lab_0502:
    tsx                     ;0502  ba
    inx                     ;0503  e8
    inx                     ;0504  e8
    inx                     ;0505  e8
    inx                     ;0506  e8
    ldy #0xf8               ;0507  a0 f8
    lda #0x05               ;0509  a9 05
    sta mem_0100,y          ;050b  99 00 01
    dey                     ;050e  88
    lda #0x30               ;050f  a9 30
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

lab_0527:
    pla                     ;0527  68
    tay                     ;0528  a8
    pla                     ;0529  68
    tax                     ;052a  aa
    lda mem_e841            ;052b  ad 41 e8
    pla                     ;052e  68
    rti                     ;052f  40

lab_0530:
    jsr sub_06a4            ;0530  20 a4 06
    sei                     ;0533  78
    sta mem_0d72            ;0534  8d 72 0d
    jsr sub_0867            ;0537  20 67 08
    lda mem_0d72            ;053a  ad 72 0d
    cmp #0x3f               ;053d  c9 3f
    beq lab_0545            ;053f  f0 04
    cmp #0x5f               ;0541  c9 5f
    bne lab_054b            ;0543  d0 06

lab_0545:
    jsr sub_08f4            ;0545  20 f4 08
    jmp lab_04be            ;0548  4c be 04

lab_054b:
    ldy #0x14               ;054b  a0 14

lab_054d:
    lda mem_e84f            ;054d  ad 4f e8
    cmp mem_e84f            ;0550  cd 4f e8
    bne lab_054d            ;0553  d0 f8
    ror a                   ;0555  6a
    bcs lab_055d            ;0556  b0 05
    dey                     ;0558  88
    bne lab_054d            ;0559  d0 f2
    beq lab_0565            ;055b  f0 08

lab_055d:
    lda #0x00               ;055d  a9 00
    sta mem_0d73            ;055f  8d 73 0d
    cli                     ;0562  58
    beq lab_0570            ;0563  f0 0b

lab_0565:
    cli                     ;0565  58
    jsr sub_06a4            ;0566  20 a4 06
    sei                     ;0569  78
    sta mem_0d73            ;056a  8d 73 0d
    jsr sub_0867            ;056d  20 67 08

lab_0570:
    lda mem_0d72            ;0570  ad 72 0d
    and #0xe0               ;0573  29 e0
    cmp #0x40               ;0575  c9 40
    beq lab_05e4            ;0577  f0 6b
    lda mem_e840            ;0579  ad 40 e8
    ora #0x04               ;057c  09 04
    sta mem_e840            ;057e  8d 40 e8
    lda mem_0d73            ;0581  ad 73 0d
    and #0xf0               ;0584  29 f0
    cmp #0xe0               ;0586  c9 e0
    bne lab_05c4            ;0588  d0 3a
    ldx #0x0a               ;058a  a2 0a

lab_058c:
    dex                     ;058c  ca
    bpl lab_0597            ;058d  10 08
    ldy #0x05               ;058f  a0 05
    jsr sub_098b            ;0591  20 8b 09
    jmp lab_04be            ;0594  4c be 04

lab_0597:
    lda mem_0d72            ;0597  ad 72 0d
    and #0x1f               ;059a  29 1f

lab_059c:
    cmp mem_0d88,x          ;059c  dd 88 0d
    beq lab_05a6            ;059f  f0 05
    dex                     ;05a1  ca
    bpl lab_059c            ;05a2  10 f8
    bmi lab_05c1            ;05a4  30 1b

lab_05a6:
    lda mem_0d73            ;05a6  ad 73 0d
    and #0x1f               ;05a9  29 1f
    cmp mem_0d92,x          ;05ab  dd 92 0d
    bne lab_058c            ;05ae  d0 dc
    lda #0x00               ;05b0  a9 00
    sta mem_0d74,x          ;05b2  9d 74 0d
    sta mem_0d7e,x          ;05b5  9d 7e 0d
    sta mem_0d88,x          ;05b8  9d 88 0d
    sta mem_0d92,x          ;05bb  9d 92 0d
    sta mem_0d9c,x          ;05be  9d 9c 0d

lab_05c1:
    jmp lab_04be            ;05c1  4c be 04

lab_05c4:
    lda mem_0d72            ;05c4  ad 72 0d
    and #0xf8               ;05c7  29 f8
    cmp #0x28               ;05c9  c9 28
    bne lab_05da            ;05cb  d0 0d
    lda mem_0d73            ;05cd  ad 73 0d
    and #0x6f               ;05d0  29 6f
    cmp #0x6f               ;05d2  c9 6f
    bne lab_05da            ;05d4  d0 04
    lda #0x80               ;05d6  a9 80
    sta mem_00ff            ;05d8  85 ff

lab_05da:
    cli                     ;05da  58
    jsr sub_06a4            ;05db  20 a4 06
    jsr sub_0867            ;05de  20 67 08
    jmp lab_05da            ;05e1  4c da 05

lab_05e4:
    cli                     ;05e4  58
    lda #0x34               ;05e5  a9 34
    sta mem_e821            ;05e7  8d 21 e8
    lda mem_e840            ;05ea  ad 40 e8
    and #0xfd               ;05ed  29 fd
    sta mem_e840            ;05ef  8d 40 e8
    lda mem_e840            ;05f2  ad 40 e8
    ora #0x04               ;05f5  09 04
    sta mem_e840            ;05f7  8d 40 e8

lab_05fa:
    lda mem_e84f            ;05fa  ad 4f e8
    ror a                   ;05fd  6a
    bcc lab_05fa            ;05fe  90 fa
    jsr sub_07ed            ;0600  20 ed 07
    jsr sub_0861            ;0603  20 61 08
    jsr sub_07e4            ;0606  20 e4 07
    ldx #0x0a               ;0609  a2 0a

lab_060b:
    dex                     ;060b  ca
    bmi lab_062f            ;060c  30 21
    lda mem_0d72            ;060e  ad 72 0d
    and #0x1f               ;0611  29 1f
    cmp mem_0d88,x          ;0613  dd 88 0d
    bne lab_060b            ;0616  d0 f3
    lda mem_0d73            ;0618  ad 73 0d
    and #0x1f               ;061b  29 1f
    cmp mem_0d92,x          ;061d  dd 92 0d
    bne lab_060b            ;0620  d0 e9
    lda mem_0d74,x          ;0622  bd 74 0d
    beq lab_0651            ;0625  f0 2a
    lda mem_0d7e,x          ;0627  bd 7e 0d
    sta mem_0096            ;062a  85 96
    jmp lab_0655            ;062c  4c 55 06

lab_062f:
    ldx #0x0a               ;062f  a2 0a

lab_0631:
    dex                     ;0631  ca
    bpl lab_063c            ;0632  10 08
    ldy #0x03               ;0634  a0 03
    jsr sub_098b            ;0636  20 8b 09
    jmp lab_04be            ;0639  4c be 04

lab_063c:
    lda mem_0d88,x          ;063c  bd 88 0d
    bne lab_0631            ;063f  d0 f0
    lda mem_0d72            ;0641  ad 72 0d
    and #0x1f               ;0644  29 1f
    sta mem_0d88,x          ;0646  9d 88 0d
    lda mem_0d73            ;0649  ad 73 0d
    and #0x1f               ;064c  29 1f
    sta mem_0d92,x          ;064e  9d 92 0d

lab_0651:
    lda #0x00               ;0651  a9 00
    sta mem_0096            ;0653  85 96

lab_0655:
    sei                     ;0655  78
    jsr sub_0908            ;0656  20 08 09
    sta mem_00a5            ;0659  85 a5
    lda #0x01               ;065b  a9 01
    sta mem_00b7            ;065d  85 b7
    lda mem_0d74,x          ;065f  bd 74 0d
    beq lab_067c            ;0662  f0 18
    lda mem_0d9c,x          ;0664  bd 9c 0d
    pha                     ;0667  48
    lda mem_0d7e,x          ;0668  bd 7e 0d
    pha                     ;066b  48
    lda mem_00a5            ;066c  a5 a5
    sta mem_0d9c,x          ;066e  9d 9c 0d
    lda mem_0096            ;0671  a5 96
    sta mem_0d7e,x          ;0673  9d 7e 0d
    pla                     ;0676  68
    sta mem_0096            ;0677  85 96
    pla                     ;0679  68
    sta mem_00a5            ;067a  85 a5

lab_067c:
    cli                     ;067c  58
    jsr sub_07db            ;067d  20 db 07

lab_0680:
    bit mem_e84f            ;0680  2c 4f e8
    bpl lab_0680            ;0683  10 fb
    jsr sub_072e            ;0685  20 2e 07
    lda mem_0d74,x          ;0688  bd 74 0d
    beq lab_0655            ;068b  f0 c8
    sei                     ;068d  78
    lda #0x01               ;068e  a9 01
    sta mem_00b7            ;0690  85 b7
    lda #0x00               ;0692  a9 00
    sta mem_0d74,x          ;0694  9d 74 0d
    lda mem_0d7e,x          ;0697  bd 7e 0d
    sta mem_0096            ;069a  85 96
    lda mem_0d9c,x          ;069c  bd 9c 0d
    sta mem_00a5            ;069f  85 a5
    jmp lab_067c            ;06a1  4c 7c 06

sub_06a4:
    lda #0x00               ;06a4  a9 00
    sta mem_00b1            ;06a6  85 b1
    jsr sub_07db            ;06a8  20 db 07

lab_06ab:
    jsr sub_07ff            ;06ab  20 ff 07
    bpl lab_06ab            ;06ae  10 fb

lab_06b0:
    lda #0x03               ;06b0  a9 03
    sta mem_e845            ;06b2  8d 45 e8
    sta mem_e844            ;06b5  8d 44 e8
    lda #0x00               ;06b8  a9 00
    sta mem_e84b            ;06ba  8d 4b e8
    jsr sub_07ed            ;06bd  20 ed 07
    lda mem_e84d            ;06c0  ad 4d e8

lab_06c3:
    lda mem_e84d            ;06c3  ad 4d e8
    and #0x40               ;06c6  29 40
    bne lab_06d1            ;06c8  d0 07
    jsr sub_07ff            ;06ca  20 ff 07
    bmi lab_06c3            ;06cd  30 f4
    bpl lab_06ed            ;06cf  10 1c

lab_06d1:
    lda mem_00b1            ;06d1  a5 b1
    beq lab_06dd            ;06d3  f0 08
    ldy #0x02               ;06d5  a0 02
    jsr sub_098b            ;06d7  20 8b 09
    jmp lab_04be            ;06da  4c be 04

lab_06dd:
    jsr sub_07f6            ;06dd  20 f6 07
    jsr sub_07db            ;06e0  20 db 07
    lda #0x40               ;06e3  a9 40
    ora mem_0096            ;06e5  05 96
    sta mem_0096            ;06e7  85 96
    inc mem_00b1            ;06e9  e6 b1
    bne lab_06b0            ;06eb  d0 c3

lab_06ed:
    lda #0x08               ;06ed  a9 08
    sta mem_00b1            ;06ef  85 b1

lab_06f1:
    lda mem_e84f            ;06f1  ad 4f e8
    cmp mem_e84f            ;06f4  cd 4f e8
    bne lab_06f1            ;06f7  d0 f8
    asl a                   ;06f9  0a
    bpl lab_06f1            ;06fa  10 f5
    ror mem_00a5            ;06fc  66 a5

lab_06fe:
    lda mem_e84f            ;06fe  ad 4f e8
    cmp mem_e84f            ;0701  cd 4f e8
    bne lab_06fe            ;0704  d0 f8
    asl a                   ;0706  0a
    bmi lab_06fe            ;0707  30 f5
    dec mem_00b1            ;0709  c6 b1
    bne lab_06f1            ;070b  d0 e4
    lda mem_00ff            ;070d  a5 ff
    bpl lab_071a            ;070f  10 09
    and #0x7f               ;0711  29 7f
    tay                     ;0713  a8
    lda mem_00a5            ;0714  a5 a5
    sta [mem_0001],y        ;0716  91 01
    inc mem_00ff            ;0718  e6 ff

lab_071a:
    lda #0x00               ;071a  a9 00
    sta mem_00b3            ;071c  85 b3
    lda mem_e84f            ;071e  ad 4f e8
    ror a                   ;0721  6a
    bcs lab_0728            ;0722  b0 04
    lda #0x80               ;0724  a9 80
    sta mem_00b3            ;0726  85 b3

lab_0728:
    jsr sub_07f6            ;0728  20 f6 07
    lda mem_00a5            ;072b  a5 a5
    rts                     ;072d  60

sub_072e:
    bit mem_0096            ;072e  24 96
    bvc lab_073c            ;0730  50 0a

lab_0732:
    jsr sub_07ff            ;0732  20 ff 07
    bcs lab_0732            ;0735  b0 fb

lab_0737:
    jsr sub_07ff            ;0737  20 ff 07
    bcc lab_0737            ;073a  90 fb

lab_073c:
    lda mem_0096            ;073c  a5 96
    and #0xbf               ;073e  29 bf
    beq lab_0748            ;0740  f0 06
    jsr sub_08e3            ;0742  20 e3 08
    jmp lab_04be            ;0745  4c be 04

lab_0748:
    jsr sub_07e4            ;0748  20 e4 07
    ldy #0x03               ;074b  a0 03

lab_074d:
    dey                     ;074d  88
    bne lab_074d            ;074e  d0 fd
    lda #0x08               ;0750  a9 08
    sta mem_00b1            ;0752  85 b1

lab_0754:
    lda mem_e84f            ;0754  ad 4f e8
    cmp mem_e84f            ;0757  cd 4f e8
    bne lab_0754            ;075a  d0 f8
    asl a                   ;075c  0a
    bcs lab_0767            ;075d  b0 08
    ldy #0x04               ;075f  a0 04
    jsr sub_098b            ;0761  20 8b 09
    jmp lab_04be            ;0764  4c be 04

lab_0767:
    ror mem_00a5            ;0767  66 a5
    bcs lab_0770            ;0769  b0 05
    jsr sub_07f6            ;076b  20 f6 07
    bne lab_0773            ;076e  d0 03

lab_0770:
    jsr sub_07ed            ;0770  20 ed 07

lab_0773:
    jsr sub_07db            ;0773  20 db 07
    ldy #0x0a               ;0776  a0 0a

lab_0778:
    dey                     ;0778  88
    bne lab_0778            ;0779  d0 fd
    lda #0x70               ;077b  a9 70
    sta mem_e843            ;077d  8d 43 e8
    dec mem_00b1            ;0780  c6 b1
    bne lab_0754            ;0782  d0 d0
    lda #0x00               ;0784  a9 00
    sta mem_00b7            ;0786  85 b7
    lda #0x04               ;0788  a9 04
    sta mem_e845            ;078a  8d 45 e8
    sta mem_e844            ;078d  8d 44 e8
    lda #0x00               ;0790  a9 00
    sta mem_e84b            ;0792  8d 4b e8
    lda mem_e84d            ;0795  ad 4d e8

lab_0798:
    lda mem_e84d            ;0798  ad 4d e8
    and #0x40               ;079b  29 40
    bne lab_07a5            ;079d  d0 06
    jsr sub_07ff            ;079f  20 ff 07
    bcs lab_0798            ;07a2  b0 f4
    rts                     ;07a4  60

lab_07a5:
    txa                     ;07a5  8a
    pha                     ;07a6  48
    ldx #0x08               ;07a7  a2 08

lab_07a9:
    jsr sub_07db            ;07a9  20 db 07
    jsr sub_0861            ;07ac  20 61 08
    jsr sub_07e4            ;07af  20 e4 07
    lda #0x04               ;07b2  a9 04
    sta mem_e845            ;07b4  8d 45 e8
    sta mem_e844            ;07b7  8d 44 e8
    lda #0x00               ;07ba  a9 00
    sta mem_e84b            ;07bc  8d 4b e8
    lda mem_e84d            ;07bf  ad 4d e8

lab_07c2:
    lda mem_e84d            ;07c2  ad 4d e8
    and #0x40               ;07c5  29 40
    bne lab_07d0            ;07c7  d0 07
    jsr sub_07ff            ;07c9  20 ff 07
    bcs lab_07c2            ;07cc  b0 f4
    bcc lab_07d3            ;07ce  90 03

lab_07d0:
    dex                     ;07d0  ca
    bne lab_07a9            ;07d1  d0 d6

lab_07d3:
    ldy #0x01               ;07d3  a0 01
    jsr sub_098b            ;07d5  20 8b 09
    pla                     ;07d8  68
    tax                     ;07d9  aa
    rts                     ;07da  60

sub_07db:
    lda mem_e843            ;07db  ad 43 e8
    and #0x8f               ;07de  29 8f
    sta mem_e843            ;07e0  8d 43 e8
    rts                     ;07e3  60

sub_07e4:
    lda mem_e843            ;07e4  ad 43 e8
    ora #0x70               ;07e7  09 70
    sta mem_e843            ;07e9  8d 43 e8
    rts                     ;07ec  60

sub_07ed:
    lda mem_e843            ;07ed  ad 43 e8
    and #0x73               ;07f0  29 73
    sta mem_e843            ;07f2  8d 43 e8
    rts                     ;07f5  60

sub_07f6:
    lda mem_e843            ;07f6  ad 43 e8
    ora #0x8c               ;07f9  09 8c
    sta mem_e843            ;07fb  8d 43 e8
    rts                     ;07fe  60

sub_07ff:
    lda mem_e84f            ;07ff  ad 4f e8
    cmp mem_e84f            ;0802  cd 4f e8
    bne sub_07ff            ;0805  d0 f8
    asl a                   ;0807  0a
    rts                     ;0808  60

lab_0809:
    txa                     ;0809  8a
    ldx #0xb8               ;080a  a2 b8

lab_080c:
    dex                     ;080c  ca
    bne lab_080c            ;080d  d0 fd
    tax                     ;080f  aa
    rts                     ;0810  60

lab_0811:
    ldy #0x00               ;0811  a0 00

lab_0813:
    lda mem_0cab,y          ;0813  b9 ab 0c
    beq lab_081e            ;0816  f0 06
    jsr sub_ffd2            ;0818  20 d2 ff
    iny                     ;081b  c8
    bne lab_0813            ;081c  d0 f5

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
    sta mem_e813            ;0833  8d 13 e8
    ldx mem_0da6            ;0836  ae a6 0d
    ldy mem_0da7            ;0839  ac a7 0d
    lda mem_fffe            ;083c  ad fe ff
    cmp #0x6b               ;083f  c9 6b
    beq lab_0852            ;0841  f0 0f
    stx mem_0090            ;0843  86 90
    sty mem_0091            ;0845  84 91
    cli                     ;0847  58
    cmp #0x1b               ;0848  c9 1b
    beq lab_084f            ;084a  f0 03
    jmp lab_b3ff            ;084c  4c ff b3

lab_084f:
    jmp lab_c389            ;084f  4c 89 c3

lab_0852:
    stx mem_0219            ;0852  8e 19 02
    sty mem_021a            ;0855  8c 1a 02
    lda mem_0096            ;0858  a5 96
    sta mem_020c            ;085a  8d 0c 02
    cli                     ;085d  58
    jmp lab_c38b            ;085e  4c 8b c3

sub_0861:
    ldy #0x04               ;0861  a0 04

lab_0863:
    dey                     ;0863  88
    bne lab_0863            ;0864  d0 fd
    rts                     ;0866  60

sub_0867:
    sei                     ;0867  78
    bit mem_00b3            ;0868  24 b3
    bpl lab_0874            ;086a  10 08
    lda mem_e840            ;086c  ad 40 e8
    and #0xfb               ;086f  29 fb
    sta mem_e840            ;0871  8d 40 e8

lab_0874:
    bit mem_0096            ;0874  24 96
    bvc lab_087d            ;0876  50 05
    lda #0x34               ;0878  a9 34
    sta mem_e811            ;087a  8d 11 e8

lab_087d:
    lda #0x3c               ;087d  a9 3c
    sta mem_e823            ;087f  8d 23 e8
    lda mem_e840            ;0882  ad 40 e8
    and #0x41               ;0885  29 41
    cmp #0x41               ;0887  c9 41
    bne lab_0890            ;0889  d0 05
    lda #0x80               ;088b  a9 80
    sta mem_0096            ;088d  85 96
    rts                     ;088f  60

lab_0890:
    lda mem_00a5            ;0890  a5 a5
    eor #0xff               ;0892  49 ff
    sta mem_e822            ;0894  8d 22 e8

lab_0897:
    bit mem_e840            ;0897  2c 40 e8
    bvc lab_0897            ;089a  50 fb
    lda #0x34               ;089c  a9 34
    sta mem_e823            ;089e  8d 23 e8

lab_08a1:
    lda #0xff               ;08a1  a9 ff
    sta mem_e845            ;08a3  8d 45 e8

lab_08a6:
    lda mem_e840            ;08a6  ad 40 e8
    bit mem_e84d            ;08a9  2c 4d e8
    bvs lab_08c1            ;08ac  70 13
    lsr a                   ;08ae  4a
    bcc lab_08a6            ;08af  90 f5

sub_08b1:
    lda #0x3c               ;08b1  a9 3c
    sta mem_e823            ;08b3  8d 23 e8
    lda #0xff               ;08b6  a9 ff
    sta mem_e822            ;08b8  8d 22 e8
    lda #0x3c               ;08bb  a9 3c
    sta mem_e811            ;08bd  8d 11 e8
    rts                     ;08c0  60

lab_08c1:
    bit mem_03fc            ;08c1  2c fc 03
    bpl sub_08d3            ;08c4  10 0d
    lda mem_e812            ;08c6  ad 12 e8
    cmp #0xef               ;08c9  c9 ef
    bne lab_08a1            ;08cb  d0 d4
    jsr sub_08d3            ;08cd  20 d3 08
    jmp lab_0811            ;08d0  4c 11 08

sub_08d3:
    lda #0x01               ;08d3  a9 01
    sta mem_0096            ;08d5  85 96
    jsr sub_08b1            ;08d7  20 b1 08
    lda mem_e840            ;08da  ad 40 e8
    ora #0x06               ;08dd  09 06
    sta mem_e840            ;08df  8d 40 e8
    rts                     ;08e2  60

sub_08e3:
    lda #0x00               ;08e3  a9 00
    sta mem_0d71            ;08e5  8d 71 0d

lab_08e8:
    dec mem_0d71            ;08e8  ce 71 0d
    bne lab_08e8            ;08eb  d0 fb
    rts                     ;08ed  60

sub_08ee:
    jsr sub_07f6            ;08ee  20 f6 07

sub_08f1:
    jsr sub_07db            ;08f1  20 db 07

sub_08f4:
    lda #0x3c               ;08f4  a9 3c
    sta mem_e821            ;08f6  8d 21 e8
    lda mem_e840            ;08f9  ad 40 e8
    ora #0x06               ;08fc  09 06
    sta mem_e840            ;08fe  8d 40 e8
    lda #0x00               ;0901  a9 00
    sta mem_0096            ;0903  85 96
    sta mem_00b7            ;0905  85 b7
    rts                     ;0907  60

sub_0908:
    lda mem_0096            ;0908  a5 96
    bne lab_0948            ;090a  d0 3c
    lda #0x34               ;090c  a9 34
    sta mem_e821            ;090e  8d 21 e8
    lda mem_e840            ;0911  ad 40 e8
    ora #0x02               ;0914  09 02
    sta mem_e840            ;0916  8d 40 e8

lab_0919:
    lda #0xff               ;0919  a9 ff
    sta mem_e845            ;091b  8d 45 e8

lab_091e:
    bit mem_e84d            ;091e  2c 4d e8
    bvc lab_0951            ;0921  50 2e
    lda mem_03fc            ;0923  ad fc 03
    bpl lab_093b            ;0926  10 13
    lda mem_e812            ;0928  ad 12 e8
    cmp #0xef               ;092b  c9 ef
    bne lab_0919            ;092d  d0 ea
    lda #0x01               ;092f  a9 01
    ora mem_0096            ;0931  05 96
    sta mem_0096            ;0933  85 96
    lda #0x3c               ;0935  a9 3c
    sta mem_e823            ;0937  8d 23 e8
    rts                     ;093a  60

lab_093b:
    lda mem_e840            ;093b  ad 40 e8
    and #0xfd               ;093e  29 fd
    sta mem_e840            ;0940  8d 40 e8
    lda #0x34               ;0943  a9 34
    sta mem_e821            ;0945  8d 21 e8

lab_0948:
    lda #0x02               ;0948  a9 02
    ora mem_0096            ;094a  05 96
    sta mem_0096            ;094c  85 96
    lda #0x0d               ;094e  a9 0d
    rts                     ;0950  60

lab_0951:
    bit mem_e840            ;0951  2c 40 e8
    bmi lab_091e            ;0954  30 c8
    lda mem_e840            ;0956  ad 40 e8
    and #0xfd               ;0959  29 fd
    sta mem_e840            ;095b  8d 40 e8
    bit mem_e810            ;095e  2c 10 e8
    bvs lab_0969            ;0961  70 06
    lda #0x40               ;0963  a9 40
    ora mem_0096            ;0965  05 96
    sta mem_0096            ;0967  85 96

lab_0969:
    lda mem_e820            ;0969  ad 20 e8
    eor #0xff               ;096c  49 ff
    pha                     ;096e  48
    lda #0x3c               ;096f  a9 3c
    sta mem_e821            ;0971  8d 21 e8

lab_0974:
    bit mem_e840            ;0974  2c 40 e8
    bmi lab_0984            ;0977  30 0b
    lda mem_e84f            ;0979  ad 4f e8
    lsr a                   ;097c  4a
    bcs lab_0974            ;097d  b0 f5
    jsr sub_07f6            ;097f  20 f6 07
    bne lab_0974            ;0982  d0 f0

lab_0984:
    lda #0x34               ;0984  a9 34
    sta mem_e821            ;0986  8d 21 e8
    pla                     ;0989  68
    rts                     ;098a  60

sub_098b:
    txa                     ;098b  8a
    pha                     ;098c  48
    ldx #0x00               ;098d  a2 00

lab_098f:
    dey                     ;098f  88
    beq lab_099a            ;0990  f0 08

lab_0992:
    inx                     ;0992  e8
    lda mem_09b4,x          ;0993  bd b4 09
    bne lab_0992            ;0996  d0 fa
    beq lab_098f            ;0998  f0 f5

lab_099a:
    inx                     ;099a  e8
    lda mem_09b4,x          ;099b  bd b4 09
    beq lab_09a9            ;099e  f0 09
    eor mem_0dab            ;09a0  4d ab 0d
    sta mem_8000,y          ;09a3  99 00 80
    iny                     ;09a6  c8
    bne lab_099a            ;09a7  d0 f1

lab_09a9:
    pla                     ;09a9  68
    tax                     ;09aa  aa
    lda mem_0dab            ;09ab  ad ab 0d
    eor #0x80               ;09ae  49 80
    sta mem_0dab            ;09b0  8d ab 0d
    rts                     ;09b3  60

mem_09b4:
    .byte 0x2a              ;09b4  2a          DATA 0x2a '*'
    .byte 0x2a              ;09b5  2a          DATA 0x2a '*'
    .byte 0x2a              ;09b6  2a          DATA 0x2a '*'
    .byte 0x20              ;09b7  20          DATA 0x20 ' '
    .byte 0x20              ;09b8  20          DATA 0x20 ' '
    .byte 0x42              ;09b9  42          DATA 0x42 'B'
    .byte 0x41              ;09ba  41          DATA 0x41 'A'
    .byte 0x44              ;09bb  44          DATA 0x44 'D'
    .byte 0x20              ;09bc  20          DATA 0x20 ' '
    .byte 0x44              ;09bd  44          DATA 0x44 'D'
    .byte 0x41              ;09be  41          DATA 0x41 'A'
    .byte 0x54              ;09bf  54          DATA 0x54 'T'
    .byte 0x41              ;09c0  41          DATA 0x41 'A'
    .byte 0x20              ;09c1  20          DATA 0x20 ' '
    .byte 0x54              ;09c2  54          DATA 0x54 'T'
    .byte 0x52              ;09c3  52          DATA 0x52 'R'
    .byte 0x41              ;09c4  41          DATA 0x41 'A'
    .byte 0x4e              ;09c5  4e          DATA 0x4e 'N'
    .byte 0x53              ;09c6  53          DATA 0x53 'S'
    .byte 0x46              ;09c7  46          DATA 0x46 'F'
    .byte 0x45              ;09c8  45          DATA 0x45 'E'
    .byte 0x52              ;09c9  52          DATA 0x52 'R'
    .byte 0x20              ;09ca  20          DATA 0x20 ' '
    .byte 0x54              ;09cb  54          DATA 0x54 'T'
    .byte 0x4f              ;09cc  4f          DATA 0x4f 'O'
    .byte 0x20              ;09cd  20          DATA 0x20 ' '
    .byte 0x56              ;09ce  56          DATA 0x56 'V'
    .byte 0x49              ;09cf  49          DATA 0x49 'I'
    .byte 0x43              ;09d0  43          DATA 0x43 'C'
    .byte 0x2f              ;09d1  2f          DATA 0x2f '/'
    .byte 0x43              ;09d2  43          DATA 0x43 'C'
    .byte 0x36              ;09d3  36          DATA 0x36 '6'
    .byte 0x34              ;09d4  34          DATA 0x34 '4'
    .byte 0x20              ;09d5  20          DATA 0x20 ' '
    .byte 0x20              ;09d6  20          DATA 0x20 ' '
    .byte 0x2a              ;09d7  2a          DATA 0x2a '*'
    .byte 0x2a              ;09d8  2a          DATA 0x2a '*'
    .byte 0x2a              ;09d9  2a          DATA 0x2a '*'
    .byte 0x00              ;09da  00          DATA 0x00
    .byte 0x2a              ;09db  2a          DATA 0x2a '*'
    .byte 0x2a              ;09dc  2a          DATA 0x2a '*'
    .byte 0x2a              ;09dd  2a          DATA 0x2a '*'
    .byte 0x20              ;09de  20          DATA 0x20 ' '
    .byte 0x42              ;09df  42          DATA 0x42 'B'
    .byte 0x41              ;09e0  41          DATA 0x41 'A'
    .byte 0x44              ;09e1  44          DATA 0x44 'D'
    .byte 0x20              ;09e2  20          DATA 0x20 ' '
    .byte 0x44              ;09e3  44          DATA 0x44 'D'
    .byte 0x41              ;09e4  41          DATA 0x41 'A'
    .byte 0x54              ;09e5  54          DATA 0x54 'T'
    .byte 0x41              ;09e6  41          DATA 0x41 'A'
    .byte 0x20              ;09e7  20          DATA 0x20 ' '
    .byte 0x52              ;09e8  52          DATA 0x52 'R'
    .byte 0x45              ;09e9  45          DATA 0x45 'E'
    .byte 0x43              ;09ea  43          DATA 0x43 'C'
    .byte 0x45              ;09eb  45          DATA 0x45 'E'
    .byte 0x49              ;09ec  49          DATA 0x49 'I'
    .byte 0x56              ;09ed  56          DATA 0x56 'V'
    .byte 0x45              ;09ee  45          DATA 0x45 'E'
    .byte 0x44              ;09ef  44          DATA 0x44 'D'
    .byte 0x20              ;09f0  20          DATA 0x20 ' '
    .byte 0x46              ;09f1  46          DATA 0x46 'F'
    .byte 0x52              ;09f2  52          DATA 0x52 'R'
    .byte 0x4f              ;09f3  4f          DATA 0x4f 'O'
    .byte 0x4d              ;09f4  4d          DATA 0x4d 'M'
    .byte 0x20              ;09f5  20          DATA 0x20 ' '
    .byte 0x56              ;09f6  56          DATA 0x56 'V'
    .byte 0x49              ;09f7  49          DATA 0x49 'I'
    .byte 0x43              ;09f8  43          DATA 0x43 'C'
    .byte 0x2f              ;09f9  2f          DATA 0x2f '/'
    .byte 0x43              ;09fa  43          DATA 0x43 'C'
    .byte 0x36              ;09fb  36          DATA 0x36 '6'
    .byte 0x34              ;09fc  34          DATA 0x34 '4'
    .byte 0x20              ;09fd  20          DATA 0x20 ' '
    .byte 0x2a              ;09fe  2a          DATA 0x2a '*'
    .byte 0x2a              ;09ff  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a00  2a          DATA 0x2a '*'
    .byte 0x00              ;0a01  00          DATA 0x00
    .byte 0x2a              ;0a02  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a03  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a04  2a          DATA 0x2a '*'
    .byte 0x20              ;0a05  20          DATA 0x20 ' '
    .byte 0x54              ;0a06  54          DATA 0x54 'T'
    .byte 0x4f              ;0a07  4f          DATA 0x4f 'O'
    .byte 0x4f              ;0a08  4f          DATA 0x4f 'O'
    .byte 0x20              ;0a09  20          DATA 0x20 ' '
    .byte 0x4d              ;0a0a  4d          DATA 0x4d 'M'
    .byte 0x41              ;0a0b  41          DATA 0x41 'A'
    .byte 0x4e              ;0a0c  4e          DATA 0x4e 'N'
    .byte 0x59              ;0a0d  59          DATA 0x59 'Y'
    .byte 0x20              ;0a0e  20          DATA 0x20 ' '
    .byte 0x46              ;0a0f  46          DATA 0x46 'F'
    .byte 0x49              ;0a10  49          DATA 0x49 'I'
    .byte 0x4c              ;0a11  4c          DATA 0x4c 'L'
    .byte 0x45              ;0a12  45          DATA 0x45 'E'
    .byte 0x53              ;0a13  53          DATA 0x53 'S'
    .byte 0x20              ;0a14  20          DATA 0x20 ' '
    .byte 0x4f              ;0a15  4f          DATA 0x4f 'O'
    .byte 0x50              ;0a16  50          DATA 0x50 'P'
    .byte 0x45              ;0a17  45          DATA 0x45 'E'
    .byte 0x4e              ;0a18  4e          DATA 0x4e 'N'
    .byte 0x21              ;0a19  21          DATA 0x21 '!'
    .byte 0x20              ;0a1a  20          DATA 0x20 ' '
    .byte 0x20              ;0a1b  20          DATA 0x20 ' '
    .byte 0x4d              ;0a1c  4d          DATA 0x4d 'M'
    .byte 0x41              ;0a1d  41          DATA 0x41 'A'
    .byte 0x58              ;0a1e  58          DATA 0x58 'X'
    .byte 0x20              ;0a1f  20          DATA 0x20 ' '
    .byte 0x3d              ;0a20  3d          DATA 0x3d '='
    .byte 0x20              ;0a21  20          DATA 0x20 ' '
    .byte 0x31              ;0a22  31          DATA 0x31 '1'
    .byte 0x30              ;0a23  30          DATA 0x30 '0'
    .byte 0x20              ;0a24  20          DATA 0x20 ' '
    .byte 0x2a              ;0a25  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a26  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a27  2a          DATA 0x2a '*'
    .byte 0x00              ;0a28  00          DATA 0x00
    .byte 0x2a              ;0a29  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a2a  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a2b  2a          DATA 0x2a '*'
    .byte 0x20              ;0a2c  20          DATA 0x20 ' '
    .byte 0x56              ;0a2d  56          DATA 0x56 'V'
    .byte 0x49              ;0a2e  49          DATA 0x49 'I'
    .byte 0x43              ;0a2f  43          DATA 0x43 'C'
    .byte 0x2f              ;0a30  2f          DATA 0x2f '/'
    .byte 0x43              ;0a31  43          DATA 0x43 'C'
    .byte 0x36              ;0a32  36          DATA 0x36 '6'
    .byte 0x34              ;0a33  34          DATA 0x34 '4'
    .byte 0x20              ;0a34  20          DATA 0x20 ' '
    .byte 0x48              ;0a35  48          DATA 0x48 'H'
    .byte 0x4f              ;0a36  4f          DATA 0x4f 'O'
    .byte 0x4c              ;0a37  4c          DATA 0x4c 'L'
    .byte 0x44              ;0a38  44          DATA 0x44 'D'
    .byte 0x49              ;0a39  49          DATA 0x49 'I'
    .byte 0x4e              ;0a3a  4e          DATA 0x4e 'N'
    .byte 0x47              ;0a3b  47          DATA 0x47 'G'
    .byte 0x20              ;0a3c  20          DATA 0x20 ' '
    .byte 0x44              ;0a3d  44          DATA 0x44 'D'
    .byte 0x41              ;0a3e  41          DATA 0x41 'A'
    .byte 0x54              ;0a3f  54          DATA 0x54 'T'
    .byte 0x41              ;0a40  41          DATA 0x41 'A'
    .byte 0x20              ;0a41  20          DATA 0x20 ' '
    .byte 0x4c              ;0a42  4c          DATA 0x4c 'L'
    .byte 0x49              ;0a43  49          DATA 0x49 'I'
    .byte 0x4e              ;0a44  4e          DATA 0x4e 'N'
    .byte 0x45              ;0a45  45          DATA 0x45 'E'
    .byte 0x20              ;0a46  20          DATA 0x20 ' '
    .byte 0x4c              ;0a47  4c          DATA 0x4c 'L'
    .byte 0x4f              ;0a48  4f          DATA 0x4f 'O'
    .byte 0x57              ;0a49  57          DATA 0x57 'W'
    .byte 0x21              ;0a4a  21          DATA 0x21 '!'
    .byte 0x20              ;0a4b  20          DATA 0x20 ' '
    .byte 0x2a              ;0a4c  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a4d  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a4e  2a          DATA 0x2a '*'
    .byte 0x00              ;0a4f  00          DATA 0x00
    .byte 0x2a              ;0a50  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a51  2a          DATA 0x2a '*'
    .byte 0x20              ;0a52  20          DATA 0x20 ' '
    .byte 0x46              ;0a53  46          DATA 0x46 'F'
    .byte 0x49              ;0a54  49          DATA 0x49 'I'
    .byte 0x4c              ;0a55  4c          DATA 0x4c 'L'
    .byte 0x45              ;0a56  45          DATA 0x45 'E'
    .byte 0x20              ;0a57  20          DATA 0x20 ' '
    .byte 0x4e              ;0a58  4e          DATA 0x4e 'N'
    .byte 0x4f              ;0a59  4f          DATA 0x4f 'O'
    .byte 0x54              ;0a5a  54          DATA 0x54 'T'
    .byte 0x20              ;0a5b  20          DATA 0x20 ' '
    .byte 0x46              ;0a5c  46          DATA 0x46 'F'
    .byte 0x4f              ;0a5d  4f          DATA 0x4f 'O'
    .byte 0x55              ;0a5e  55          DATA 0x55 'U'
    .byte 0x4e              ;0a5f  4e          DATA 0x4e 'N'
    .byte 0x44              ;0a60  44          DATA 0x44 'D'
    .byte 0x20              ;0a61  20          DATA 0x20 ' '
    .byte 0x49              ;0a62  49          DATA 0x49 'I'
    .byte 0x4e              ;0a63  4e          DATA 0x4e 'N'
    .byte 0x20              ;0a64  20          DATA 0x20 ' '
    .byte 0x49              ;0a65  49          DATA 0x49 'I'
    .byte 0x4e              ;0a66  4e          DATA 0x4e 'N'
    .byte 0x54              ;0a67  54          DATA 0x54 'T'
    .byte 0x45              ;0a68  45          DATA 0x45 'E'
    .byte 0x52              ;0a69  52          DATA 0x52 'R'
    .byte 0x4e              ;0a6a  4e          DATA 0x4e 'N'
    .byte 0x41              ;0a6b  41          DATA 0x41 'A'
    .byte 0x4c              ;0a6c  4c          DATA 0x4c 'L'
    .byte 0x20              ;0a6d  20          DATA 0x20 ' '
    .byte 0x54              ;0a6e  54          DATA 0x54 'T'
    .byte 0x41              ;0a6f  41          DATA 0x41 'A'
    .byte 0x42              ;0a70  42          DATA 0x42 'B'
    .byte 0x4c              ;0a71  4c          DATA 0x4c 'L'
    .byte 0x45              ;0a72  45          DATA 0x45 'E'
    .byte 0x20              ;0a73  20          DATA 0x20 ' '
    .byte 0x2a              ;0a74  2a          DATA 0x2a '*'
    .byte 0x2a              ;0a75  2a          DATA 0x2a '*'
    .byte 0x00              ;0a76  00          DATA 0x00
    .byte 0x00              ;0a77  00          DATA 0x00
    .byte 0x00              ;0a78  00          DATA 0x00
    .byte 0x00              ;0a79  00          DATA 0x00
    .byte 0x00              ;0a7a  00          DATA 0x00
    .byte 0x00              ;0a7b  00          DATA 0x00
    .byte 0x00              ;0a7c  00          DATA 0x00
    .byte 0x00              ;0a7d  00          DATA 0x00
    .byte 0x13              ;0a7e  13          DATA 0x13
    .byte 0x13              ;0a7f  13          DATA 0x13
    .byte 0x93              ;0a80  93          DATA 0x93
    .byte 0x1d              ;0a81  1d          DATA 0x1d
    .byte 0x1d              ;0a82  1d          DATA 0x1d
    .byte 0x1d              ;0a83  1d          DATA 0x1d
    .byte 0x1d              ;0a84  1d          DATA 0x1d
    .byte 0x1d              ;0a85  1d          DATA 0x1d
    .byte 0x1d              ;0a86  1d          DATA 0x1d
    .byte 0x1d              ;0a87  1d          DATA 0x1d
    .byte 0x1d              ;0a88  1d          DATA 0x1d
    .byte 0x1d              ;0a89  1d          DATA 0x1d
    .byte 0x1d              ;0a8a  1d          DATA 0x1d
    .byte 0x1d              ;0a8b  1d          DATA 0x1d
    .byte 0x1d              ;0a8c  1d          DATA 0x1d
    .byte 0x1d              ;0a8d  1d          DATA 0x1d
    .byte 0x1d              ;0a8e  1d          DATA 0x1d
    .byte 0x1d              ;0a8f  1d          DATA 0x1d
    .byte 0x1d              ;0a90  1d          DATA 0x1d
    .byte 0x1d              ;0a91  1d          DATA 0x1d
    .byte 0x1d              ;0a92  1d          DATA 0x1d
    .byte 0x1d              ;0a93  1d          DATA 0x1d
    .byte 0x1d              ;0a94  1d          DATA 0x1d
    .byte 0x0f              ;0a95  0f          DATA 0x0f
    .byte 0x13              ;0a96  13          DATA 0x13
    .byte 0x11              ;0a97  11          DATA 0x11
    .byte 0x11              ;0a98  11          DATA 0x11
    .byte 0x11              ;0a99  11          DATA 0x11
    .byte 0xd4              ;0a9a  d4          DATA 0xd4
    .byte 0x48              ;0a9b  48          DATA 0x48 'H'
    .byte 0x49              ;0a9c  49          DATA 0x49 'I'
    .byte 0x53              ;0a9d  53          DATA 0x53 'S'
    .byte 0x20              ;0a9e  20          DATA 0x20 ' '
    .byte 0x4d              ;0a9f  4d          DATA 0x4d 'M'
    .byte 0x41              ;0aa0  41          DATA 0x41 'A'
    .byte 0x43              ;0aa1  43          DATA 0x43 'C'
    .byte 0x48              ;0aa2  48          DATA 0x48 'H'
    .byte 0x49              ;0aa3  49          DATA 0x49 'I'
    .byte 0x4e              ;0aa4  4e          DATA 0x4e 'N'
    .byte 0x45              ;0aa5  45          DATA 0x45 'E'
    .byte 0x20              ;0aa6  20          DATA 0x20 ' '
    .byte 0x49              ;0aa7  49          DATA 0x49 'I'
    .byte 0x53              ;0aa8  53          DATA 0x53 'S'
    .byte 0x20              ;0aa9  20          DATA 0x20 ' '
    .byte 0x52              ;0aaa  52          DATA 0x52 'R'
    .byte 0x55              ;0aab  55          DATA 0x55 'U'
    .byte 0x4e              ;0aac  4e          DATA 0x4e 'N'
    .byte 0x4e              ;0aad  4e          DATA 0x4e 'N'
    .byte 0x49              ;0aae  49          DATA 0x49 'I'
    .byte 0x4e              ;0aaf  4e          DATA 0x4e 'N'
    .byte 0x47              ;0ab0  47          DATA 0x47 'G'
    .byte 0x20              ;0ab1  20          DATA 0x20 ' '
    .byte 0x54              ;0ab2  54          DATA 0x54 'T'
    .byte 0x48              ;0ab3  48          DATA 0x48 'H'
    .byte 0x45              ;0ab4  45          DATA 0x45 'E'
    .byte 0x20              ;0ab5  20          DATA 0x20 ' '
    .byte 0x27              ;0ab6  27          DATA 0x27 '''
    .byte 0xd3              ;0ab7  d3          DATA 0xd3
    .byte 0xc9              ;0ab8  c9          DATA 0xc9
    .byte 0xd0              ;0ab9  d0          DATA 0xd0
    .byte 0xcf              ;0aba  cf          DATA 0xcf
    .byte 0xc4              ;0abb  c4          DATA 0xc4
    .byte 0x27              ;0abc  27          DATA 0x27 '''
    .byte 0x0d              ;0abd  0d          DATA 0x0d
    .byte 0x0d              ;0abe  0d          DATA 0x0d
    .byte 0xd6              ;0abf  d6          DATA 0xd6
    .byte 0xc9              ;0ac0  c9          DATA 0xc9
    .byte 0xc3              ;0ac1  c3          DATA 0xc3
    .byte 0x32              ;0ac2  32          DATA 0x32 '2'
    .byte 0x30              ;0ac3  30          DATA 0x30 '0'
    .byte 0x20              ;0ac4  20          DATA 0x20 ' '
    .byte 0x26              ;0ac5  26          DATA 0x26 '&'
    .byte 0x20              ;0ac6  20          DATA 0x20 ' '
    .byte 0xc3              ;0ac7  c3          DATA 0xc3
    .byte 0xc2              ;0ac8  c2          DATA 0xc2
    .byte 0xcd              ;0ac9  cd          DATA 0xcd
    .byte 0x36              ;0aca  36          DATA 0x36 '6'
    .byte 0x34              ;0acb  34          DATA 0x34 '4'
    .byte 0x20              ;0acc  20          DATA 0x20 ' '
    .byte 0x53              ;0acd  53          DATA 0x53 'S'
    .byte 0x45              ;0ace  45          DATA 0x45 'E'
    .byte 0x52              ;0acf  52          DATA 0x52 'R'
    .byte 0x49              ;0ad0  49          DATA 0x49 'I'
    .byte 0x41              ;0ad1  41          DATA 0x41 'A'
    .byte 0x4c              ;0ad2  4c          DATA 0x4c 'L'
    .byte 0x20              ;0ad3  20          DATA 0x20 ' '
    .byte 0x54              ;0ad4  54          DATA 0x54 'T'
    .byte 0x4f              ;0ad5  4f          DATA 0x4f 'O'
    .byte 0x20              ;0ad6  20          DATA 0x20 ' '
    .byte 0x50              ;0ad7  50          DATA 0x50 'P'
    .byte 0x41              ;0ad8  41          DATA 0x41 'A'
    .byte 0x52              ;0ad9  52          DATA 0x52 'R'
    .byte 0x41              ;0ada  41          DATA 0x41 'A'
    .byte 0x4c              ;0adb  4c          DATA 0x4c 'L'
    .byte 0x4c              ;0adc  4c          DATA 0x4c 'L'
    .byte 0x45              ;0add  45          DATA 0x45 'E'
    .byte 0x4c              ;0ade  4c          DATA 0x4c 'L'
    .byte 0x0d              ;0adf  0d          DATA 0x0d
    .byte 0x0d              ;0ae0  0d          DATA 0x0d
    .byte 0xc9              ;0ae1  c9          DATA 0xc9
    .byte 0xc5              ;0ae2  c5          DATA 0xc5
    .byte 0xc5              ;0ae3  c5          DATA 0xc5
    .byte 0xc5              ;0ae4  c5          DATA 0xc5
    .byte 0x20              ;0ae5  20          DATA 0x20 ' '
    .byte 0x53              ;0ae6  53          DATA 0x53 'S'
    .byte 0x4f              ;0ae7  4f          DATA 0x4f 'O'
    .byte 0x46              ;0ae8  46          DATA 0x46 'F'
    .byte 0x54              ;0ae9  54          DATA 0x54 'T'
    .byte 0x57              ;0aea  57          DATA 0x57 'W'
    .byte 0x41              ;0aeb  41          DATA 0x41 'A'
    .byte 0x52              ;0aec  52          DATA 0x52 'R'
    .byte 0x45              ;0aed  45          DATA 0x45 'E'
    .byte 0x20              ;0aee  20          DATA 0x20 ' '
    .byte 0x49              ;0aef  49          DATA 0x49 'I'
    .byte 0x4e              ;0af0  4e          DATA 0x4e 'N'
    .byte 0x54              ;0af1  54          DATA 0x54 'T'
    .byte 0x45              ;0af2  45          DATA 0x45 'E'
    .byte 0x52              ;0af3  52          DATA 0x52 'R'
    .byte 0x46              ;0af4  46          DATA 0x46 'F'
    .byte 0x41              ;0af5  41          DATA 0x41 'A'
    .byte 0x43              ;0af6  43          DATA 0x43 'C'
    .byte 0x45              ;0af7  45          DATA 0x45 'E'
    .byte 0x20              ;0af8  20          DATA 0x20 ' '
    .byte 0x42              ;0af9  42          DATA 0x42 'B'
    .byte 0x59              ;0afa  59          DATA 0x59 'Y'
    .byte 0x3a              ;0afb  3a          DATA 0x3a ':'
    .byte 0x2d              ;0afc  2d          DATA 0x2d '-'
    .byte 0x0d              ;0afd  0d          DATA 0x0d
    .byte 0x0d              ;0afe  0d          DATA 0x0d
    .byte 0x20              ;0aff  20          DATA 0x20 ' '
    .byte 0x20              ;0b00  20          DATA 0x20 ' '
    .byte 0xa7              ;0b01  a7          DATA 0xa7
    .byte 0xa3              ;0b02  a3          DATA 0xa3
    .byte 0xa3              ;0b03  a3          DATA 0xa3
    .byte 0xa3              ;0b04  a3          DATA 0xa3
    .byte 0xa3              ;0b05  a3          DATA 0xa3
    .byte 0xa3              ;0b06  a3          DATA 0xa3
    .byte 0xa3              ;0b07  a3          DATA 0xa3
    .byte 0xa3              ;0b08  a3          DATA 0xa3
    .byte 0xa3              ;0b09  a3          DATA 0xa3
    .byte 0xa3              ;0b0a  a3          DATA 0xa3
    .byte 0xa3              ;0b0b  a3          DATA 0xa3
    .byte 0xa3              ;0b0c  a3          DATA 0xa3
    .byte 0xa3              ;0b0d  a3          DATA 0xa3
    .byte 0xa3              ;0b0e  a3          DATA 0xa3
    .byte 0xa3              ;0b0f  a3          DATA 0xa3
    .byte 0xa3              ;0b10  a3          DATA 0xa3
    .byte 0xa3              ;0b11  a3          DATA 0xa3
    .byte 0xa3              ;0b12  a3          DATA 0xa3
    .byte 0xa3              ;0b13  a3          DATA 0xa3
    .byte 0xa3              ;0b14  a3          DATA 0xa3
    .byte 0xa3              ;0b15  a3          DATA 0xa3
    .byte 0xa3              ;0b16  a3          DATA 0xa3
    .byte 0xa3              ;0b17  a3          DATA 0xa3
    .byte 0xa3              ;0b18  a3          DATA 0xa3
    .byte 0xa3              ;0b19  a3          DATA 0xa3
    .byte 0xa3              ;0b1a  a3          DATA 0xa3
    .byte 0xa3              ;0b1b  a3          DATA 0xa3
    .byte 0xa3              ;0b1c  a3          DATA 0xa3
    .byte 0xa3              ;0b1d  a3          DATA 0xa3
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
    .byte 0x45              ;0c9b  45          DATA 0x45 'E'
    .byte 0x52              ;0c9c  52          DATA 0x52 'R'
    .byte 0x53              ;0c9d  53          DATA 0x53 'S'
    .byte 0x49              ;0c9e  49          DATA 0x49 'I'
    .byte 0x4f              ;0c9f  4f          DATA 0x4f 'O'
    .byte 0x4e              ;0ca0  4e          DATA 0x4e 'N'
    .byte 0x20              ;0ca1  20          DATA 0x20 ' '
    .byte 0xd2              ;0ca2  d2          DATA 0xd2
    .byte 0x45              ;0ca3  45          DATA 0x45 'E'
    .byte 0x46              ;0ca4  46          DATA 0x46 'F'
    .byte 0x3a              ;0ca5  3a          DATA 0x3a ':'
    .byte 0x20              ;0ca6  20          DATA 0x20 ' '
    .byte 0x31              ;0ca7  31          DATA 0x31 '1'
    .byte 0x39              ;0ca8  39          DATA 0x39 '9'
    .byte 0x34              ;0ca9  34          DATA 0x34 '4'
    .byte 0x00              ;0caa  00          DATA 0x00

mem_0cab:
    .byte 0x13              ;0cab  13          DATA 0x13
    .byte 0x13              ;0cac  13          DATA 0x13
    .byte 0x93              ;0cad  93          DATA 0x93
    .byte 0x11              ;0cae  11          DATA 0x11
    .byte 0x11              ;0caf  11          DATA 0x11
    .byte 0x52              ;0cb0  52          DATA 0x52 'R'
    .byte 0x45              ;0cb1  45          DATA 0x45 'E'
    .byte 0x2d              ;0cb2  2d          DATA 0x2d '-'
    .byte 0x45              ;0cb3  45          DATA 0x45 'E'
    .byte 0x4e              ;0cb4  4e          DATA 0x4e 'N'
    .byte 0x54              ;0cb5  54          DATA 0x54 'T'
    .byte 0x45              ;0cb6  45          DATA 0x45 'E'
    .byte 0x52              ;0cb7  52          DATA 0x52 'R'
    .byte 0x20              ;0cb8  20          DATA 0x20 ' '
    .byte 0x53              ;0cb9  53          DATA 0x53 'S'
    .byte 0x49              ;0cba  49          DATA 0x49 'I'
    .byte 0x50              ;0cbb  50          DATA 0x50 'P'
    .byte 0x4f              ;0cbc  4f          DATA 0x4f 'O'
    .byte 0x44              ;0cbd  44          DATA 0x44 'D'
    .byte 0x20              ;0cbe  20          DATA 0x20 ' '
    .byte 0x57              ;0cbf  57          DATA 0x57 'W'
    .byte 0x49              ;0cc0  49          DATA 0x49 'I'
    .byte 0x54              ;0cc1  54          DATA 0x54 'T'
    .byte 0x48              ;0cc2  48          DATA 0x48 'H'
    .byte 0x3a              ;0cc3  3a          DATA 0x3a ':'
    .byte 0x2d              ;0cc4  2d          DATA 0x2d '-'
    .byte 0x0d              ;0cc5  0d          DATA 0x0d
    .byte 0x0d              ;0cc6  0d          DATA 0x0d
    .byte 0x0d              ;0cc7  0d          DATA 0x0d
    .byte 0x20              ;0cc8  20          DATA 0x20 ' '
    .byte 0x52              ;0cc9  52          DATA 0x52 'R'
    .byte 0x55              ;0cca  55          DATA 0x55 'U'
    .byte 0x4e              ;0ccb  4e          DATA 0x4e 'N'
    .byte 0x91              ;0ccc  91          DATA 0x91
    .byte 0x91              ;0ccd  91          DATA 0x91
    .byte 0x91              ;0cce  91          DATA 0x91
    .byte 0x0d              ;0ccf  0d          DATA 0x0d
    .byte 0x00              ;0cd0  00          DATA 0x00
    .byte 0x00              ;0cd1  00          DATA 0x00
    .byte 0x00              ;0cd2  00          DATA 0x00

mem_0cd3:
    .byte 0x4d              ;0cd3  4d          DATA 0x4d 'M'
    .byte 0x2d              ;0cd4  2d          DATA 0x2d '-'
    .byte 0x52              ;0cd5  52          DATA 0x52 'R'
    .byte 0x00              ;0cd6  00          DATA 0x00
    .byte 0x42              ;0cd7  42          DATA 0x42 'B'
    .byte 0x2d              ;0cd8  2d          DATA 0x2d '-'
    .byte 0x50              ;0cd9  50          DATA 0x50 'P'
    .byte 0x00              ;0cda  00          DATA 0x00
    .byte 0x42              ;0cdb  42          DATA 0x42 'B'
    .byte 0x2d              ;0cdc  2d          DATA 0x2d '-'
    .byte 0x52              ;0cdd  52          DATA 0x52 'R'
    .byte 0x00              ;0cde  00          DATA 0x00
    .byte 0x55              ;0cdf  55          DATA 0x55 'U'
    .byte 0x31              ;0ce0  31          DATA 0x31 '1'
    .byte 0x3a              ;0ce1  3a          DATA 0x3a ':'
    .byte 0x00              ;0ce2  00          DATA 0x00
    .byte 0xff              ;0ce3  ff          DATA 0xff

sub_0ce4:
    ldy #0x00               ;0ce4  a0 00
    lda [mem_0001],y        ;0ce6  b1 01
    cmp #0x49               ;0ce8  c9 49
    beq lab_0cfa            ;0cea  f0 0e
    iny                     ;0cec  c8
    lda [mem_0001],y        ;0ced  b1 01
    cmp #0x3a               ;0cef  c9 3a
    bne lab_0d06            ;0cf1  d0 13
    dey                     ;0cf3  88
    lda [mem_0001],y        ;0cf4  b1 01
    cmp #0x55               ;0cf6  c9 55
    bne lab_0d6c            ;0cf8  d0 72

lab_0cfa:
    ldx #0x09               ;0cfa  a2 09
    lda #0x00               ;0cfc  a9 00

lab_0cfe:
    sta mem_0d74,x          ;0cfe  9d 74 0d
    dex                     ;0d01  ca
    bpl lab_0cfe            ;0d02  10 fa
    bmi lab_0d6c            ;0d04  30 66

lab_0d06:
    ldx #0x00               ;0d06  a2 00

lab_0d08:
    ldy #0x00               ;0d08  a0 00

lab_0d0a:
    lda mem_0cd3,x          ;0d0a  bd d3 0c
    beq lab_0d24            ;0d0d  f0 15
    bmi lab_0d6c            ;0d0f  30 5b
    cmp [mem_0001],y        ;0d11  d1 01
    bne lab_0d19            ;0d13  d0 04
    iny                     ;0d15  c8
    inx                     ;0d16  e8
    bpl lab_0d0a            ;0d17  10 f1

lab_0d19:
    inx                     ;0d19  e8
    lda mem_0cd3,x          ;0d1a  bd d3 0c
    bne lab_0d19            ;0d1d  d0 fa
    inx                     ;0d1f  e8
    bpl lab_0d08            ;0d20  10 e6
    bmi lab_0d6c            ;0d22  30 48

lab_0d24:
    cpx #0x04               ;0d24  e0 04
    bcc 0x0d56              ;0d26  90 2e

lab_0d28:
    lda [mem_0001],y        ;0d28  b1 01
    cmp #0x30               ;0d2a  c9 30
    bcc lab_0d32            ;0d2c  90 04
    cmp #0x3a               ;0d2e  c9 3a
    bcc lab_0d37            ;0d30  90 05

lab_0d32:
    iny                     ;0d32  c8
    bpl lab_0d28            ;0d33  10 f3
    bmi lab_0d6c            ;0d35  30 35

lab_0d37:
    and #0x0f               ;0d37  29 0f
    sta mem_00ff            ;0d39  85 ff
    iny                     ;0d3b  c8
    lda [mem_0001],y        ;0d3c  b1 01
    cmp #0x30               ;0d3e  c9 30
    bcc 0x0d59              ;0d40  90 17
    cmp #0x3a               ;0d42  c9 3a
    bcs 0x0d59              ;0d44  b0 13
    lda mem_00ff            ;0d46  a5 ff
    asl a                   ;0d48  0a
    asl a                   ;0d49  0a
    adc mem_00ff            ;0d4a  65 ff
    asl a                   ;0d4c  0a
    sta mem_00ff            ;0d4d  85 ff
    lda [mem_0001],y        ;0d4f  b1 01
    and #0x0f               ;0d51  29 0f
    adc mem_00ff            ;0d53  65 ff
    bit mem_0fa9            ;0d55  2c a9 0f
    bit mem_ffa5            ;0d58  2c a5 ff
    ldx #0x09               ;0d5b  a2 09

lab_0d5d:
    cmp mem_0d92,x          ;0d5d  dd 92 0d
    beq lab_0d67            ;0d60  f0 05
    dex                     ;0d62  ca
    bpl lab_0d5d            ;0d63  10 f8
    bmi lab_0d6c            ;0d65  30 05

lab_0d67:
    lda #0x00               ;0d67  a9 00
    sta mem_0d74,x          ;0d69  9d 74 0d

lab_0d6c:
    lda #0x00               ;0d6c  a9 00
    sta mem_00ff            ;0d6e  85 ff
    rts                     ;0d70  60

mem_0d71:
    .byte 0x20              ;0d71  20          DATA 0x20 ' '

mem_0d72:
    .byte 0x12              ;0d72  12          DATA 0x12

mem_0d73:
    .byte 0xac              ;0d73  ac          DATA 0xac

mem_0d74:
    .byte 0x92              ;0d74  92          DATA 0x92
    .byte 0xbf              ;0d75  bf          DATA 0xbf
    .byte 0x92              ;0d76  92          DATA 0x92
    .byte 0x20              ;0d77  20          DATA 0x20 ' '
    .byte 0x12              ;0d78  12          DATA 0x12
    .byte 0xa1              ;0d79  a1          DATA 0xa1
    .byte 0x92              ;0d7a  92          DATA 0x92
    .byte 0xa1              ;0d7b  a1          DATA 0xa1
    .byte 0x20              ;0d7c  20          DATA 0x20 ' '
    .byte 0xa5              ;0d7d  a5          DATA 0xa5

mem_0d7e:
    .byte 0x0d              ;0d7e  0d          DATA 0x0d
    .byte 0x20              ;0d7f  20          DATA 0x20 ' '
    .byte 0x20              ;0d80  20          DATA 0x20 ' '
    .byte 0xa7              ;0d81  a7          DATA 0xa7
    .byte 0x20              ;0d82  20          DATA 0x20 ' '
    .byte 0xa1              ;0d83  a1          DATA 0xa1
    .byte 0xa1              ;0d84  a1          DATA 0xa1
    .byte 0xa1              ;0d85  a1          DATA 0xa1
    .byte 0x20              ;0d86  20          DATA 0x20 ' '
    .byte 0x12              ;0d87  12          DATA 0x12

mem_0d88:
    .byte 0x20              ;0d88  20          DATA 0x20 ' '
    .byte 0x92              ;0d89  92          DATA 0x92
    .byte 0x20              ;0d8a  20          DATA 0x20 ' '
    .byte 0x12              ;0d8b  12          DATA 0x12
    .byte 0xbc              ;0d8c  bc          DATA 0xbc
    .byte 0xbe              ;0d8d  be          DATA 0xbe
    .byte 0x92              ;0d8e  92          DATA 0x92
    .byte 0x20              ;0d8f  20          DATA 0x20 ' '
    .byte 0xa1              ;0d90  a1          DATA 0xa1
    .byte 0x12              ;0d91  12          DATA 0x12

mem_0d92:
    .byte 0xa1              ;0d92  a1          DATA 0xa1
    .byte 0x92              ;0d93  92          DATA 0x92
    .byte 0x20              ;0d94  20          DATA 0x20 ' '
    .byte 0x12              ;0d95  12          DATA 0x12
    .byte 0xbc              ;0d96  bc          DATA 0xbc
    .byte 0xbe              ;0d97  be          DATA 0xbe
    .byte 0x92              ;0d98  92          DATA 0x92
    .byte 0x20              ;0d99  20          DATA 0x20 ' '
    .byte 0xa1              ;0d9a  a1          DATA 0xa1
    .byte 0x20              ;0d9b  20          DATA 0x20 ' '

mem_0d9c:
    .byte 0x20              ;0d9c  20          DATA 0x20 ' '
    .byte 0x12              ;0d9d  12          DATA 0x12
    .byte 0xbc              ;0d9e  bc          DATA 0xbc
    .byte 0xbe              ;0d9f  be          DATA 0xbe
    .byte 0x92              ;0da0  92          DATA 0x92
    .byte 0x20              ;0da1  20          DATA 0x20 ' '
    .byte 0xa1              ;0da2  a1          DATA 0xa1
    .byte 0x12              ;0da3  12          DATA 0x12
    .byte 0xa1              ;0da4  a1          DATA 0xa1
    .byte 0x92              ;0da5  92          DATA 0x92

mem_0da6:
    .byte 0x20              ;0da6  20          DATA 0x20 ' '

mem_0da7:
    .byte 0x12              ;0da7  12          DATA 0x12
    .byte 0xa1              ;0da8  a1          DATA 0xa1
    .byte 0x92              ;0da9  92          DATA 0x92

mem_0daa:
    .byte 0xa1              ;0daa  a1          DATA 0xa1

mem_0dab:
    .byte 0x20              ;0dab  20          DATA 0x20 ' '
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
