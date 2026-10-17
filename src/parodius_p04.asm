; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 04 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6169  (361 bytes)
; ======================================================================


L_6000:
	jp L_6009		;6000
L_6003:
	jp L_602F		;6003
L_6006:
	jp L_661A		;6006
L_6009:
	ld a,001h		;6009
	call L_602F		;600b
	ld a,0ffh		;600e
	ld hl,0e1e2h		;6010
	ld (hl),a			;6013
	inc hl			;6014
	ld (hl),a			;6015
	inc hl			;6016
	ld de,0e1e5h		;6017
	ld (hl),001h		;601a
	ld bc,0000fh		;601c
	ldir		;601f
	call L_6FB2		;6021
	ld a,0bfh		;6024
	ld (0e1dah),a		;6026
	ld e,a			;6029
	ld a,007h		;602a
	jp 00093h		;602c   ; BIOS WRTPSG - Writes data to PSG-register
L_602F:
	ld c,a			;602f
	cp 080h		;6030
	jp z,L_619D		;6032
	cp 081h		;6035
	jp z,L_61AF		;6037
	cp 082h		;603a
	jp z,L_61A4		;603c
	cp 085h		;603f
	jp z,L_618D		;6041
	cp 087h		;6044
	jp z,L_61C6		;6046
	cp 088h		;6049
	call z,L_6206		;604b
	cp 03ch		;604e
	jr z,L_606D		;6050
	cp 036h		;6052
	jr z,L_606D		;6054
	cp 033h		;6056
	jr z,L_606D		;6058
	cp 030h		;605a
	jr z,L_606D		;605c
	cp 02fh		;605e
	jr z,L_606D		;6060
	cp 031h		;6062
	jr z,L_606D		;6064
	cp 032h		;6066
	jr z,L_606D		;6068
	jp L_6072		;606a
L_606D:
	ld a,001h		;606d
	ld (0e1f6h),a		;606f
L_6072:
	cp 03ah		;6072
	jr z,L_608D		;6074
	cp 037h		;6076
	jr z,L_608D		;6078
	cp 03dh		;607a
	jr z,L_608D		;607c
	cp 039h		;607e
	jr z,L_608D		;6080
	cp 03bh		;6082
	jr z,L_608D		;6084
	cp 038h		;6086
	jr z,L_608D		;6088
	jp L_6091		;608a
L_608D:
	xor a			;608d
	ld (0e1f6h),a		;608e
L_6091:
	ld hl,0e1c3h		;6091
	ld (hl),c			;6094
	ld a,c			;6095
	cp 042h		;6096
	jr nz,L_60A0		;6098
	ld a,(0e05ah)		;609a
	cp 042h		;609d
	ret z			;609f
L_60A0:
	ld hl,06268h		;60a0
	ld a,c			;60a3
	add a,c			;60a4
	ld e,a			;60a5
	ld d,000h		;60a6
	add hl,de			;60a8
	ld e,(hl)			;60a9
	inc hl			;60aa
	ld d,(hl)			;60ab
	ex de,hl			;60ac
	ld de,0e1c4h		;60ad
	ld bc,00012h		;60b0
	ldir		;60b3
	ld ix,0e1c6h		;60b5
	ld hl,0e1c4h		;60b9
	bit 7,(hl)		;60bc
	jr z,L_60CC		;60be
	inc hl			;60c0
	ld a,(hl)			;60c1
	ld hl,0e001h		;60c2
	call L_6149		;60c5
	inc ix		;60c8
	inc ix		;60ca
L_60CC:
	ld hl,0e1c4h		;60cc
	bit 6,(hl)		;60cf
	jr z,L_60DF		;60d1
	inc hl			;60d3
	ld a,(hl)			;60d4
	ld hl,0e02eh		;60d5
	call L_6149		;60d8
	inc ix		;60db
	inc ix		;60dd
L_60DF:
	ld hl,0e1c4h		;60df
	bit 5,(hl)		;60e2
	jr z,L_60F2		;60e4
	inc hl			;60e6
	ld a,(hl)			;60e7
	ld hl,0e05bh		;60e8
	call L_6149		;60eb
	inc ix		;60ee
	inc ix		;60f0
L_60F2:
	ld hl,0e1c4h		;60f2
	bit 4,(hl)		;60f5
	jr z,L_6105		;60f7
	inc hl			;60f9
	ld a,(hl)			;60fa
	ld hl,0e088h		;60fb
	call L_6149		;60fe
	inc ix		;6101
	inc ix		;6103
L_6105:
	ld hl,0e1c4h		;6105
	bit 3,(hl)		;6108
	jr z,L_6118		;610a
	inc hl			;610c
	ld a,(hl)			;610d
	ld hl,0e0b5h		;610e
	call L_6149		;6111
	inc ix		;6114
	inc ix		;6116
L_6118:
	ld hl,0e1c4h		;6118
	bit 2,(hl)		;611b
	jr z,L_612B		;611d
	inc hl			;611f
	ld a,(hl)			;6120
	ld hl,0e0e2h		;6121
	call L_6149		;6124
	inc ix		;6127
	inc ix		;6129
L_612B:
	ld hl,0e1c4h		;612b
	bit 1,(hl)		;612e
	jr z,L_613E		;6130
	inc hl			;6132
	ld a,(hl)			;6133
	ld hl,0e10fh		;6134
	call L_6149		;6137
	inc ix		;613a
	inc ix		;613c
L_613E:
	ld hl,0e1c4h		;613e
	bit 0,(hl)		;6141
	ret z			;6143
	inc hl			;6144
	ld a,(hl)			;6145
	ld hl,0e13ch		;6146
L_6149:
	ld b,(hl)			;6149
	cp b			;614a
	ret c			;614b
	ex de,hl			;614c
	ld (de),a			;614d
	dec de			;614e
	ld hl,0e1c3h		;614f
	ld a,(hl)			;6152
	ld (de),a			;6153
	inc de			;6154
	inc de			;6155
	ld a,(ix+000h)		;6156
	ld (de),a			;6159
	inc de			;615a
	ld a,(ix+001h)		;615b
	ld (de),a			;615e
	inc de			;615f
	ld hl,06169h		;6160
	ld bc,00024h		;6163
	ldir		;6166
	ret			;6168

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6169..0x618d  (36 bytes)
DATA_6169:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6169  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6179  ................
	defb 000h,000h,000h,000h	; 6189

; ======================================================================
; CODIGO 0x618d..0x626a  (221 bytes)
; ======================================================================


L_618D:
	ld hl,0e1c2h		;618d
	set 4,(hl)		;6190
	res 0,(hl)		;6192
	ld hl,0e1d8h		;6194
	ld (hl),000h		;6197
	inc hl			;6199
	ld (hl),009h		;619a
	ret			;619c
L_619D:
	ld hl,0e1c2h		;619d
	res 0,(hl)		;61a0
	jr L_61BE		;61a2
L_61A4:
	ld hl,0e1d6h		;61a4
	ld (hl),025h		;61a7
	inc hl			;61a9
	ld (hl),00ah		;61aa
	jp L_61B7		;61ac
L_61AF:
	ld hl,0e1d6h		;61af
	ld (hl),025h		;61b2
	inc hl			;61b4
	ld (hl),00ah		;61b5
L_61B7:
	ld hl,0e1c2h		;61b7
	set 0,(hl)		;61ba
	res 4,(hl)		;61bc
L_61BE:
	ld hl,0e1d8h		;61be
	xor a			;61c1
	ld (hl),a			;61c2
	inc hl			;61c3
	ld (hl),a			;61c4
	ret			;61c5
L_61C6:
	ld hl,0e1c2h		;61c6
	res 1,(hl)		;61c9
	bit 3,(hl)		;61cb
	jr z,L_61D3		;61cd
	res 3,(hl)		;61cf
	set 0,(hl)		;61d1
L_61D3:
	ld hl,0e168h		;61d3
	ld de,0e05ah		;61d6
	call L_6264		;61d9
	ld a,(0e1f4h)		;61dc
	ld (0e00ch),a		;61df
	ld a,(0e1f5h)		;61e2
	ld (0e039h),a		;61e5
	ld a,0ffh		;61e8
	ld hl,0e1e2h		;61ea
	ld (hl),a			;61ed
	inc hl			;61ee
	ld (hl),a			;61ef
	call L_6FB2		;61f0
	ld hl,0e00dh		;61f3
	ld a,(hl)			;61f6
	rrca			;61f7
	rrca			;61f8
	rrca			;61f9
	rrca			;61fa
	ld (hl),a			;61fb
	ld hl,0e03ah		;61fc
	ld a,(hl)			;61ff
	rrca			;6200
	rrca			;6201
	rrca			;6202
	rrca			;6203
	ld (hl),a			;6204
	ret			;6205
L_6206:
	ld hl,0e1c2h		;6206
	set 1,(hl)		;6209
	bit 0,(hl)		;620b
	jr z,L_6213		;620d
	res 0,(hl)		;620f
	set 3,(hl)		;6211
L_6213:
	ld hl,0e05ah		;6213
	ld de,0e168h		;6216
	call L_6264		;6219
	ld a,03fh		;621c
	ld (09000h),a		;621e
	ld hl,0e00ch		;6221
	ld a,(hl)			;6224
	ld (0e1f4h),a		;6225
	xor a			;6228
	ld (hl),a			;6229
	ld hl,0e039h		;622a
	ld a,(hl)			;622d
	ld (0e1f5h),a		;622e
	xor a			;6231
	ld (hl),a			;6232
	ld hl,0e066h		;6233
	ld (hl),a			;6236
	xor a			;6237
	ld (0988fh),a		;6238
	ld (0988ah),a		;623b
	ld (0988bh),a		;623e
	ld (0988ch),a		;6241
	ld (0988dh),a		;6244
	ld (0988eh),a		;6247
	ld a,005h		;624a
	ld (09000h),a		;624c
	ld hl,0e00dh		;624f
	ld a,(hl)			;6252
	rlca			;6253
	rlca			;6254
	rlca			;6255
	rlca			;6256
	ld (hl),a			;6257
	ld hl,0e03ah		;6258
	ld a,(hl)			;625b
	rlca			;625c
	rlca			;625d
	rlca			;625e
	rlca			;625f
	ld (hl),a			;6260
	ld c,021h		;6261
	ret			;6263
L_6264:
	ld bc,0005ah		;6264
	ldir		;6267
	ret			;6269

; ----------------------------------------------------------------------
; DATOS sin identificar  0x626a..0x661a  (944 bytes)
DATA_626A:
	defb 016h,063h,028h,063h,02eh,063h,034h,063h,03ah,063h,040h,063h,046h,063h,04ch,063h	; 626a  .c(c.c4c:c@cFcLc
	defb 052h,063h,058h,063h,06ah,063h,070h,063h,082h,063h,088h,063h,08eh,063h,094h,063h	; 627a  RcXcjcpc.c.c.c.c
	defb 09ah,063h,0a0h,063h,0a6h,063h,0ach,063h,0b2h,063h,0b8h,063h,0beh,063h,0c4h,063h	; 628a  .c.c.c.c.c.c.c.c
	defb 0cah,063h,0d0h,063h,0d6h,063h,0dch,063h,0e2h,063h,0e8h,063h,0eeh,063h,0f4h,063h	; 629a  .c.c.c.c.c.c.c.c
	defb 0fah,063h,000h,064h,006h,064h,00ch,064h,012h,064h,018h,064h,01eh,064h,024h,064h	; 62aa  .c.d.d.d.d.d.d$d
	defb 02ah,064h,030h,064h,036h,064h,03ch,064h,042h,064h,054h,064h,05ah,064h,06ch,064h	; 62ba  *d0d6d<dBdTdZdld
	defb 07eh,064h,090h,064h,0a2h,064h,0b2h,064h,0c0h,064h,0ceh,064h,0dch,064h,0eah,064h	; 62ca  ~d.d.d.d.d.d.d.d
	defb 0f8h,064h,006h,065h,014h,065h,022h,065h,030h,065h,03eh,065h,044h,065h,04ah,065h	; 62da  .d.e.e"e0e>eDeJe
	defb 050h,065h,056h,065h,05ch,065h,062h,065h,066h,065h,06ch,065h,072h,065h,078h,065h	; 62ea  PeVe\ebefelerexe
	defb 08ah,065h,090h,065h,096h,065h,09ch,065h,0a2h,065h,0a8h,065h,0aeh,065h,0b4h,065h	; 62fa  .e.e.e.e.e.e.e.e
	defb 0bah,065h,0cch,065h,0d2h,065h,0e4h,065h,0f6h,065h,008h,066h,0ffh,0f0h,055h,07ah	; 630a  .e.e.e.e.e.f..Uz
	defb 055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,030h,002h	; 631a  UzUzUzUzUzUzUz0.
	defb 056h,07ah,063h,07ah,030h,003h,08ch,07ah,090h,07ah,030h,003h,0c1h,07ah,0d8h,07ah	; 632a  Vzcz0..z.z0..z.z
	defb 030h,00ah,0efh,07ah,00fh,07bh,030h,00ch,02fh,07bh,07ch,07bh,030h,004h,0c9h,07bh	; 633a  0..z.{0./{|{0..{
	defb 0cdh,07bh,030h,00dh,003h,07ch,087h,07ch,030h,00ch,00bh,07dh,024h,07dh,0ffh,047h	; 634a  .{0..|.|0..}$}.G
	defb 05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 635a  \}q}.}.}.}.}.}.}
	defb 030h,012h,0cah,07eh,0ffh,07eh,0ffh,046h,030h,07fh,038h,07fh,042h,07fh,049h,07fh	; 636a  0..~.~.F0.8.B.I.
	defb 05ah,07fh,06dh,07fh,077h,07fh,082h,07fh,030h,004h,06eh,080h,078h,080h,030h,00dh	; 637a  Z.m.w...0.n.x.0.
	defb 0a7h,080h,0eah,080h,030h,00dh,02dh,081h,058h,081h,030h,00bh,083h,081h,08fh,081h	; 638a  ....0.-.X.0.....
	defb 030h,00dh,0c0h,081h,0f7h,081h,030h,00dh,02ch,082h,036h,082h,030h,00eh,03eh,082h	; 639a  0.....0.,.6.0.>.
	defb 03eh,082h,030h,00ah,03fh,082h,0b3h,082h,030h,005h,02ah,083h,050h,083h,030h,00eh	; 63aa  >.0.?...0.*.P.0.
	defb 074h,083h,0cah,083h,030h,00ah,01eh,084h,043h,084h,030h,008h,072h,084h,076h,084h	; 63ba  t...0...C.0.r.v.
	defb 030h,008h,0b9h,084h,0d9h,084h,030h,00bh,0f9h,084h,011h,085h,030h,002h,076h,085h	; 63ca  0.....0.....0.v.
	defb 082h,085h,030h,00dh,0a4h,085h,0a4h,085h,030h,005h,0f0h,085h,005h,086h,030h,004h	; 63da  ..0.....0.....0.
	defb 01ch,086h,047h,086h,030h,009h,072h,086h,09ah,086h,030h,009h,0d9h,086h,0e3h,086h	; 63ea  ..G.0.r...0.....
	defb 030h,070h,01eh,087h,028h,087h,030h,00dh,042h,087h,04fh,087h,030h,022h,098h,087h	; 63fa  0p..(.0.B.O.0"..
	defb 0b4h,087h,030h,010h,014h,088h,018h,088h,030h,00eh,05fh,088h,063h,088h,030h,00bh	; 640a  ..0.....0._.c.0.
	defb 098h,088h,09ch,088h,030h,008h,0cfh,088h,0e7h,088h,030h,010h,00fh,089h,030h,089h	; 641a  ....0.....0...0.
	defb 030h,012h,053h,089h,057h,089h,030h,005h,0a0h,089h,0a8h,089h,030h,013h,0e3h,089h	; 642a  0.S.W.0.....0...
	defb 0f7h,089h,030h,00ah,048h,08ah,050h,08ah,0ffh,046h,07ah,08ah,084h,08ah,08eh,08ah	; 643a  ..0.H.P..Fz.....
	defb 097h,08ah,0a2h,08ah,0aeh,08ah,0bah,08ah,0c6h,08ah,030h,014h,047h,08bh,053h,08bh	; 644a  ..........0.G.S.
	defb 0ffh,016h,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah	; 645a  ................
	defb 0d1h,0bah,0ffh,016h,0d7h,0b7h,051h,0b8h,055h,07ah,055h,07ah,0c2h,0b8h,02bh,0b9h	; 646a  ......Q.UzUz..+.
	defb 063h,0b9h,0cfh,0b9h,0ffh,046h,080h,0a5h,0ach,0a6h,053h,0a8h,0efh,0a8h,0c9h,0aah	; 647a  c....F....S.....
	defb 0cch,0abh,003h,0adh,0f8h,0adh,0ffh,048h,0dch,0aeh,0c7h,0afh,0fch,0b0h,0c6h,0b1h	; 648a  .......H........
	defb 0ceh,0b2h,0eeh,0b3h,055h,0b5h,00dh,0b7h,0dfh,070h,0e2h,0bdh,00bh,0beh,04ch,0beh	; 649a  ....U....p....L.
	defb 093h,0beh,0ddh,0beh,030h,0bfh,081h,0bfh,0cfh,016h,076h,097h,0fbh,097h,08dh,098h	; 64aa  ....0.....v.....
	defb 00dh,099h,01eh,09ah,0b0h,09ah,0cfh,016h,0f0h,09ah,07bh,09bh,032h,09ch,063h,09ch	; 64ba  ..........{.2.c.
	defb 049h,09dh,01ah,09eh,0cfh,016h,0d2h,0bah,02fh,0bbh,0b4h,0bbh,01eh,0bch,0d3h,0bch	; 64ca  I......./.......
	defb 0a3h,0bdh,0cfh,016h,037h,0a5h,0d5h,0a5h,025h,0a6h,032h,0a7h,05bh,0a8h,0fah,0a9h	; 64da  ....7...%.2.[...
	defb 0cfh,016h,0b7h,0bah,053h,0bbh,0f2h,0bbh,0e6h,0bch,0bfh,0bdh,0a1h,0beh,0cfh,016h	; 64ea  ....S...........
	defb 036h,0b0h,0b3h,0b0h,042h,0b1h,02fh,0b2h,055h,0b3h,0e6h,0b3h,0cfh,016h,000h,0a0h	; 64fa  6...B./.U.......
	defb 0e1h,0a0h,086h,0a1h,086h,0a2h,07bh,0a3h,035h,0a4h,0cfh,016h,064h,0b4h,069h,0b5h	; 650a  ......{.5...d.i.
	defb 017h,0b6h,04fh,0b7h,089h,0b8h,09ch,0b9h,0cfh,016h,000h,0a0h,0b0h,0a0h,0d9h,0a1h	; 651a  ..O.............
	defb 0dbh,0a2h,0edh,0a3h,0d8h,0a4h,0cfh,016h,007h,0abh,029h,0ach,0cdh,0ach,0b2h,0adh	; 652a  ..........).....
	defb 05ch,0aeh,042h,0afh,030h,002h,075h,08bh,0b0h,08bh,030h,002h,0e7h,08bh,01ah,08ch	; 653a  \.B.0.u...0.....
	defb 030h,002h,04bh,08ch,080h,08ch,030h,002h,0b3h,08ch,0dah,08ch,030h,009h,0f9h,08ch	; 654a  0.K...0.....0...
	defb 02ah,08dh,030h,010h,05bh,08dh,078h,08dh,020h,020h,03ch,07ah,030h,025h,085h,08dh	; 655a  *.0.[.x.  <z0%..
	defb 0bah,08dh,030h,025h,0efh,08dh,0f1h,08dh,030h,013h,034h,08eh,067h,08eh,0ffh,030h	; 656a  ..0%....0.4.g..0
	defb 098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh	; 657a  ................
	defb 030h,002h,098h,08eh,098h,08eh,030h,008h,099h,08eh,0cch,08eh,030h,008h,0ffh,08eh	; 658a  0.....0.....0...
	defb 020h,08fh,030h,00bh,041h,08fh,056h,08fh,030h,00bh,0a4h,085h,0a4h,085h,030h,010h	; 659a   .0.A.V.0.....0.
	defb 055h,07ah,055h,07ah,030h,00fh,082h,08fh,08ch,08fh,030h,011h,0c7h,08fh,0fah,08fh	; 65aa  UzUz0.....0.....
	defb 0ffh,016h,02bh,090h,070h,090h,08ch,090h,0aah,090h,0b4h,090h,0beh,090h,0c8h,090h	; 65ba  ..+.p...........
	defb 0d2h,090h,030h,00dh,080h,091h,0d2h,091h,0ffh,047h,05ch,07dh,071h,07dh,080h,07dh	; 65ca  ..0......G\}q}.}
	defb 08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh,0ffh,047h,05ch,07dh,071h,07dh	; 65da  .}.}.}.}.}.G\}q}
	defb 080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh,0ffh,047h,05ch,07dh	; 65ea  .}.}.}.}.}.}.G\}
	defb 071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh,0ffh,047h	; 65fa  q}.}.}.}.}.}.}.G
	defb 05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 660a  \}q}.}.}.}.}.}.}

; ======================================================================
; CODIGO 0x661a..0x675c  (322 bytes)
; ======================================================================


L_661A:
	ld a,(0e1f6h)		;661a
	or a			;661d
	jr z,L_6625		;661e
	ld a,00ah		;6620
	ld (0b000h),a		;6622
L_6625:
	ld a,(0e1dah)		;6625
	call L_6E31		;6628
	ld hl,0e1c2h		;662b
	bit 1,(hl)		;662e
	jp nz,L_66AF		;6630
	ld a,(0e1c2h)		;6633
	bit 0,a		;6636
	call nz,L_6A10		;6638
	ld a,(0e1c2h)		;663b
	bit 4,a		;663e
	call nz,L_6A94		;6640
	ld a,001h		;6643
	ld (0e1dbh),a		;6645
	ld ix,0e000h		;6648
	call L_66A7		;664c
	ld a,002h		;664f
	ld (0e1dbh),a		;6651
	ld ix,0e02dh		;6654
	call L_66A7		;6658
	ld a,004h		;665b
	ld (0e1dbh),a		;665d
	ld ix,0e05ah		;6660
	call L_66A7		;6664
	ld a,008h		;6667
	ld (0e1dbh),a		;6669
	ld ix,0e087h		;666c
	call L_66A7		;6670
	ld a,010h		;6673
	ld (0e1dbh),a		;6675
	ld ix,0e0b4h		;6678
	call L_66A7		;667c
	ld a,020h		;667f
	ld (0e1dbh),a		;6681
	ld ix,0e0e1h		;6684
	call L_66A7		;6688
	ld a,040h		;668b
	ld (0e1dbh),a		;668d
	ld ix,0e10eh		;6690
	call L_66A7		;6694
	ld a,080h		;6697
	ld (0e1dbh),a		;6699
	ld ix,0e13bh		;669c
	call L_66A7		;66a0
	call L_6D6E		;66a3
	ret			;66a6
L_66A7:
	ld a,(ix+000h)		;66a7
	or a			;66aa
	call nz,L_66D0		;66ab
	ret			;66ae
L_66AF:
	ld a,004h		;66af
	ld (0e1dbh),a		;66b1
	ld ix,0e05ah		;66b4
	call L_66A7		;66b8
	ld a,008h		;66bb
	ld (0e1dbh),a		;66bd
	ld ix,0e087h		;66c0
	call L_66A7		;66c4
	ld a,0bbh		;66c7
	ld (0e1dah),a		;66c9
	call L_6D6E		;66cc
	ret			;66cf
L_66D0:
	dec (ix+004h)		;66d0
	jp nz,L_68BE		;66d3
	ld l,(ix+002h)		;66d6
	ld h,(ix+003h)		;66d9
L_66DC:
	ld a,(hl)			;66dc
	cp 0ffh		;66dd
	jp z,L_6AAC		;66df
	cp 0d0h		;66e2
	jr c,L_66ED		;66e4
	call L_6AE5		;66e6
	inc hl			;66e9
	jp L_66DC		;66ea
L_66ED:
	bit 0,(ix+009h)		;66ed
	jp nz,L_6704		;66f1
	bit 1,(ix+009h)		;66f4
	jp nz,L_6769		;66f8
	ld a,(ix+009h)		;66fb
	and 01ch		;66fe
	jp nz,L_67E2		;6700
	ret			;6703
L_6704:
	ld a,(hl)			;6704
	and 00fh		;6705
	ld b,a			;6707
	ld a,(ix+014h)		;6708
	jr z,L_6711		;670b
	ld e,a			;670d
L_670E:
	add a,e			;670e
	djnz L_670E		;670f
L_6711:
	ld (ix+004h),a		;6711
	ld a,(hl)			;6714
	and 0f0h		;6715
	rrca			;6717
	rrca			;6718
	rrca			;6719
	rrca			;671a
	call L_6A08		;671b
	bit 7,(ix+009h)		;671e
	ret nz			;6722
	cp 00ch		;6723
	jr nc,L_6757		;6725
	ld hl,0675ch		;6727
	ld e,a			;672a
	ld d,000h		;672b
	add hl,de			;672d
	ld l,(hl)			;672e
	ld h,000h		;672f
	ld a,(ix+016h)		;6731
	or a			;6734
	jr z,L_673B		;6735
	ld b,a			;6737
L_6738:
	add hl,hl			;6738
	djnz L_6738		;6739
L_673B:
	ld (ix+010h),l		;673b
	ld (ix+011h),h		;673e
	ld e,(ix+015h)		;6741
	ld a,(0e1c2h)		;6744
	and 011h		;6747
	call nz,L_6A70		;6749
	ld (ix+012h),e		;674c
	ld (ix+00dh),002h		;674f
	call L_686D		;6753
	ret			;6756
L_6757:
	ld (ix+00dh),000h		;6757
	ret			;675b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x675c..0x6769  (13 bytes)
DATA_675C:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h	; 675c  jd^YTOJFB?.85

; ======================================================================
; CODIGO 0x6769..0x6afa  (913 bytes)
; ======================================================================


L_6769:
	ld a,(ix+00dh)		;6769
	and 003h		;676c
	jr z,L_67D3		;676e
	cp 001h		;6770
	jr z,L_67AA		;6772
	ld a,(hl)			;6774
	bit 6,(ix+00eh)		;6775
	jr nz,L_6796		;6779
	bit 5,(ix+00eh)		;677b
	jr nz,L_679B		;677f
	and 0f0h		;6781
	ld b,a			;6783
	xor (hl)			;6784
	ld d,a			;6785
	inc hl			;6786
	ld a,(hl)			;6787
	ld (ix+010h),a		;6788
	ld (ix+011h),d		;678b
	ld a,b			;678e
	rrca			;678f
	rrca			;6790
	rrca			;6791
	rrca			;6792
	ld b,a			;6793
	jr L_67AE		;6794
L_6796:
	ld (ix+010h),a		;6796
	jr L_67C2		;6799
L_679B:
	and 0f0h		;679b
	rrca			;679d
	rrca			;679e
	rrca			;679f
	rrca			;67a0
	ld b,a			;67a1
	ld a,(hl)			;67a2
	and 00fh		;67a3
	ld (ix+011h),a		;67a5
	jr L_67AE		;67a8
L_67AA:
	ld a,(hl)			;67aa
	and 00fh		;67ab
	ld b,a			;67ad
L_67AE:
	ld a,(0e1dbh)		;67ae
	cp 008h		;67b1
	jr nc,L_67BD		;67b3
	bit 2,(ix+00dh)		;67b5
	jr z,L_67BD		;67b9
	ld b,010h		;67bb
L_67BD:
	inc b			;67bd
	inc b			;67be
	ld (ix+012h),b		;67bf
L_67C2:
	ld e,(ix+012h)		;67c2
	ld a,(0e1c2h)		;67c5
	and 011h		;67c8
	call nz,L_6A70		;67ca
	ld (ix+012h),e		;67cd
	call L_686D		;67d0
L_67D3:
	bit 7,(ix+009h)		;67d3
	ret nz			;67d7
	call L_6A08		;67d8
	ld a,(ix+013h)		;67db
	ld (ix+004h),a		;67de
	ret			;67e1
L_67E2:
	set 7,(ix+009h)		;67e2
	call L_6704		;67e6
	ld b,a			;67e9
	call L_6819		;67ea
	ld a,b			;67ed
	add a,a			;67ee
	ld e,a			;67ef
	ld d,000h		;67f0
	add hl,de			;67f2
	ld e,(hl)			;67f3
	inc hl			;67f4
	ld d,(hl)			;67f5
	ex de,hl			;67f6
	ld a,(hl)			;67f7
L_67F8:
	set 1,(ix+009h)		;67f8
	call L_66DC		;67fc
	res 1,(ix+009h)		;67ff
	res 7,(ix+009h)		;6803
	ld a,(ix+013h)		;6807
	ld (ix+019h),a		;680a
	inc hl			;680d
	ld (ix+017h),l		;680e
	ld (ix+018h),h		;6811
	set 0,(ix+00eh)		;6814
	ret			;6818
L_6819:
	bit 2,(ix+009h)		;6819
	jp nz,L_682E		;681d
	bit 3,(ix+009h)		;6820
	jp nz,L_6843		;6824
	bit 4,(ix+009h)		;6827
	jp nz,L_6858		;682b
L_682E:
	ld a,(ix+02ch)		;682e
	cp 000h		;6831
	jp z,L_683B		;6833
	cp 001h		;6836
	jp z,L_683F		;6838
L_683B:
	ld hl,075d2h		;683b
	ret			;683e
L_683F:
	ld hl,076b9h		;683f
	ret			;6842
L_6843:
	ld a,(ix+02ch)		;6843
	cp 000h		;6846
	jp z,L_6850		;6848
	cp 001h		;684b
	jp z,L_6854		;684d
L_6850:
	ld hl,07798h		;6850
	ret			;6853
L_6854:
	ld hl,078ach		;6854
	ret			;6857
L_6858:
	ld a,(ix+02ch)		;6858
	cp 000h		;685b
	jp z,L_6865		;685d
	cp 001h		;6860
	jp z,L_6869		;6862
L_6865:
	ld hl,079c0h		;6865
	ret			;6868
L_6869:
	ld hl,07a24h		;6869
	ret			;686c
L_686D:
	call L_68F7		;686d
	res 4,(ix+00eh)		;6870
	ld a,(ix+00fh)		;6874
	and 0d7h		;6877
	ld (ix+00fh),a		;6879
	xor a			;687c
	ld (ix+01dh),a		;687d
	ld (ix+01eh),a		;6880
	ld (ix+01fh),a		;6883
	ld (ix+020h),a		;6886
	set 2,(ix+00fh)		;6889
	ld a,(ix+012h)		;688d
	bit 7,(ix+00eh)		;6890
	jr z,L_689D		;6894
	ld e,(ix+029h)		;6896
	sub e			;6899
	call m,L_68BC		;689a
L_689D:
	ld (ix+00ch),a		;689d
	ld a,(0e1dbh)		;68a0
	cp 008h		;68a3
	jr nc,L_68AC		;68a5
	bit 2,(ix+00dh)		;68a7
	ret nz			;68ab
L_68AC:
	bit 1,(ix+00fh)		;68ac
	ret z			;68b0
	ld a,(ix+025h)		;68b1
	ld (ix+00ch),a		;68b4
	res 2,(ix+00fh)		;68b7
	ret			;68bb
L_68BC:
	xor a			;68bc
	ret			;68bd
L_68BE:
	bit 0,(ix+00eh)		;68be
	jp nz,L_68D4		;68c2
	bit 2,(ix+00eh)		;68c5
	call nz,L_6912		;68c9
	bit 0,(ix+00fh)		;68cc
	call nz,L_6960		;68d0
	ret			;68d3
L_68D4:
	dec (ix+019h)		;68d4
	ret nz			;68d7
	ld l,(ix+017h)		;68d8
	ld h,(ix+018h)		;68db
	ld a,(hl)			;68de
	cp 0ffh		;68df
	jr z,L_68EB		;68e1
	set 7,(ix+009h)		;68e3
	call L_67F8		;68e7
	ret			;68ea
L_68EB:
	res 0,(ix+00eh)		;68eb
	xor a			;68ef
	ld (ix+00ch),a		;68f0
	ld (ix+00dh),a		;68f3
	ret			;68f6
L_68F7:
	ld e,(ix+010h)		;68f7
	ld d,(ix+011h)		;68fa
	bit 1,(ix+00eh)		;68fd
	jr z,L_690B		;6901
	ld a,(ix+026h)		;6903
	add a,e			;6906
	ld e,a			;6907
	jr nc,L_690B		;6908
	inc d			;690a
L_690B:
	ld (ix+00ah),e		;690b
	ld (ix+00bh),d		;690e
	ret			;6911
L_6912:
	inc (ix+01eh)		;6912
	ld a,(ix+01eh)		;6915
	ld b,(ix+00eh)		;6918
	bit 4,b		;691b
	jr nz,L_6931		;691d
	bit 3,b		;691f
	jr z,L_6931		;6921
	cp (ix+01ah)		;6923
	ret nz			;6926
	ld (ix+01eh),000h		;6927
	set 4,(ix+00eh)		;692b
	jr L_6935		;692f
L_6931:
	cp (ix+01bh)		;6931
	ret nz			;6934
L_6935:
	ld e,(ix+00ah)		;6935
	ld d,(ix+00bh)		;6938
	ld b,(ix+01ch)		;693b
	ld a,(ix+01dh)		;693e
	cpl			;6941
	ld (ix+01dh),a		;6942
	and a			;6945
	ld a,e			;6946
	jr nz,L_6950		;6947
	add a,b			;6949
	ld e,a			;694a
	jr nc,L_6955		;694b
	inc d			;694d
	jr L_6955		;694e
L_6950:
	sub b			;6950
	ld e,a			;6951
	jr nc,L_6955		;6952
	dec d			;6954
L_6955:
	ld (ix+00ah),e		;6955
	ld (ix+00bh),d		;6958
	ld (ix+01eh),000h		;695b
	ret			;695f
L_6960:
	ld a,(0e1dbh)		;6960
	cp 008h		;6963
	jr nc,L_696C		;6965
	bit 2,(ix+00dh)		;6967
	ret nz			;696b
L_696C:
	call L_6973		;696c
	ld (ix+00ch),e		;696f
	ret			;6972
L_6973:
	ld e,(ix+00ch)		;6973
	inc (ix+01fh)		;6976
	ld b,(ix+01fh)		;6979
	bit 5,(ix+00fh)		;697c
	jr nz,L_69F7		;6980
	bit 3,(ix+00fh)		;6982
	jr nz,L_69B5		;6986
	bit 2,(ix+00fh)		;6988
	jr nz,L_69A1		;698c
	ld a,e			;698e
	inc a			;698f
	ld e,a			;6990
	cp (ix+012h)		;6991
	ret c			;6994
	set 2,(ix+00fh)		;6995
	ld e,(ix+012h)		;6999
	ld (ix+01fh),000h		;699c
	ret			;69a0
L_69A1:
	ld a,e			;69a1
	dec a			;69a2
	jp m,L_69A7		;69a3
	ld e,a			;69a6
L_69A7:
	ld a,b			;69a7
	cp (ix+021h)		;69a8
	ret c			;69ab
	ld (ix+01fh),000h		;69ac
	set 3,(ix+00fh)		;69b0
	ret			;69b4
L_69B5:
	bit 4,(ix+00fh)		;69b5
	jp nz,L_69E1		;69b9
	ld a,(ix+024h)		;69bc
	cp (ix+004h)		;69bf
	call nc,L_6A03		;69c2
	ld a,b			;69c5
	cp (ix+022h)		;69c6
	ret nz			;69c9
	ld a,e			;69ca
	dec a			;69cb
	ret m			;69cc
	ld e,a			;69cd
	inc (ix+020h)		;69ce
	ld a,(ix+020h)		;69d1
	cp (ix+023h)		;69d4
	ld (ix+01fh),000h		;69d7
	ret nz			;69db
	set 5,(ix+00fh)		;69dc
	ret			;69e0
L_69E1:
	ld a,(ix+022h)		;69e1
	ld d,a			;69e4
	ld a,e			;69e5
	sub d			;69e6
	ld e,000h		;69e7
	jp m,L_69ED		;69e9
	ld e,a			;69ec
L_69ED:
	ld a,b			;69ed
	cp (ix+023h)		;69ee
	ret nz			;69f1
	set 5,(ix+00fh)		;69f2
	ret			;69f6
L_69F7:
	ld a,(ix+004h)		;69f7
	cp (ix+024h)		;69fa
	ret nc			;69fd
	ld a,e			;69fe
	dec a			;69ff
	ret m			;6a00
	ld e,a			;6a01
	ret			;6a02
L_6A03:
	set 5,(ix+00fh)		;6a03
	ret			;6a07
L_6A08:
	inc hl			;6a08
	ld (ix+002h),l		;6a09
	ld (ix+003h),h		;6a0c
	ret			;6a0f
L_6A10:
	ld de,0e1d6h		;6a10
	ld a,(de)			;6a13
	ld b,a			;6a14
	inc de			;6a15
	ld a,(de)			;6a16
	ld c,a			;6a17
	ld hl,0e1d8h		;6a18
	inc (hl)			;6a1b
	ld a,(hl)			;6a1c
	cp b			;6a1d
	ret nz			;6a1e
	ld (hl),000h		;6a1f
	inc hl			;6a21
	inc (hl)			;6a22
	ld a,(hl)			;6a23
	cp c			;6a24
	ret nz			;6a25
	ld hl,0e1c2h		;6a26
	res 0,(hl)		;6a29
	xor a			;6a2b
	ld hl,0e1d8h		;6a2c
	ld (hl),a			;6a2f
	inc hl			;6a30
	ld (hl),a			;6a31
	ld a,(0e02dh)		;6a32
	ld e,a			;6a35
	ld a,(0e05ah)		;6a36
	cp e			;6a39
	jr nz,L_6A4A		;6a3a
	ld ix,0e05ah		;6a3c
	call L_6AAC		;6a40
	ld ix,0e087h		;6a43
	call L_6AAC		;6a47
L_6A4A:
	ld de,0002dh		;6a4a
	ld ix,0e000h		;6a4d
	call L_6AAC		;6a51
	add ix,de		;6a54
	call L_6AAC		;6a56
	ld ix,0e0b4h		;6a59
	call L_6AAC		;6a5d
	add ix,de		;6a60
	call L_6AAC		;6a62
	add ix,de		;6a65
	call L_6AAC		;6a67
	add ix,de		;6a6a
	call L_6AAC		;6a6c
	ret			;6a6f
L_6A70:
	ld a,(0e02dh)		;6a70
	ld b,a			;6a73
	ld a,(0e05ah)		;6a74
	cp b			;6a77
	jr z,L_6A80		;6a78
	ld a,(0e1dbh)		;6a7a
	and 0f3h		;6a7d
	ret z			;6a7f
L_6A80:
	bit 2,(ix+00dh)		;6a80
	jr nz,L_6A91		;6a84
	ld a,(0e1d9h)		;6a86
	ld b,a			;6a89
	ld a,e			;6a8a
	sub b			;6a8b
	ld e,000h		;6a8c
	ret m			;6a8e
	ld e,a			;6a8f
	ret			;6a90
L_6A91:
	ld e,000h		;6a91
	ret			;6a93
L_6A94:
	ld hl,0e1d8h		;6a94
	inc (hl)			;6a97
	ld a,(hl)			;6a98
	cp 025h		;6a99
	ret nz			;6a9b
	ld (hl),000h		;6a9c
	inc hl			;6a9e
	dec (hl)			;6a9f
	ret nz			;6aa0
	ld hl,0e1c2h		;6aa1
	res 4,(hl)		;6aa4
	ld hl,0e1d8h		;6aa6
	ld (hl),000h		;6aa9
	ret			;6aab
L_6AAC:
	xor a			;6aac
	ld (ix+000h),a		;6aad
	ld (ix+001h),a		;6ab0
	ld (ix+005h),a		;6ab3
	ld (ix+006h),a		;6ab6
	ld (ix+00ah),a		;6ab9
	ld (ix+00bh),a		;6abc
	ld (ix+00ch),a		;6abf
	ld (ix+00dh),a		;6ac2
	ld (ix+00eh),a		;6ac5
	ld (ix+00fh),a		;6ac8
	ld a,(0e1dbh)		;6acb
	cp 008h		;6ace
	ret nc			;6ad0
	cp 004h		;6ad1
	ld hl,0e1deh		;6ad3
	jr nz,L_6AE2		;6ad6
	res 1,(hl)		;6ad8
	bit 3,(hl)		;6ada
	ret z			;6adc
	res 3,(hl)		;6add
	set 2,(hl)		;6adf
	ret			;6ae1
L_6AE2:
	res 3,(hl)		;6ae2
	ret			;6ae4
L_6AE5:
	cp 0e0h		;6ae5
	jp c,L_6D4F		;6ae7
	and 01fh		;6aea
	push hl			;6aec
	ld hl,06afah		;6aed
	add a,a			;6af0
	ld e,a			;6af1
	ld d,000h		;6af2
	add hl,de			;6af4
	ld e,(hl)			;6af5
	inc hl			;6af6
	ld d,(hl)			;6af7
	ex de,hl			;6af8
	jp (hl)			;6af9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6afa..0x6d4f  (597 bytes)
DATA_6AFA:
	defb 038h,06bh,04eh,06bh,038h,06bh,04eh,06bh,06bh,06bh,095h,06bh,0a9h,06bh,0b9h,06bh	; 6afa  8kNk8kNkkk.k.k.k
	defb 0cbh,06bh,0dch,06bh,0e3h,06bh,0eah,06bh,03dh,06ch,047h,06ch,04eh,06ch,059h,06ch	; 6b0a  .k.k.k.k=lGlNlYl
	defb 05fh,06ch,069h,06ch,084h,06ch,093h,06ch,099h,06ch,09fh,06ch,0a5h,06ch,0afh,06ch	; 6b1a  _lil.l.l.l.l.l.l
	defb 0bah,06ch,0d4h,06ch,0dfh,06ch,0e7h,06ch,001h,06dh,016h,06dh,019h,06dh,0e1h,0ddh	; 6b2a  .l.l.l.l.m.m.m..
	defb 0cbh,00eh,0b6h,07eh,0e6h,003h,0ddh,077h,00dh,047h,023h,07eh,0ddh,077h,013h,078h	; 6b3a  ...~...w.G#~.w.x
	defb 0b7h,0c0h,02bh,0c9h,0e1h,03ah,0dbh,0e1h,0feh,004h,03ah,0deh,0e1h,020h,009h,0cbh	; 6b4a  ..+..:....:.. ..
	defb 0c7h,0cbh,08fh,032h,0deh,0e1h,018h,0d7h,0cbh,0d7h,0cbh,09fh,032h,0deh,0e1h,018h	; 6b5a  ...2........2...
	defb 0ceh,0e1h,023h,07eh,0e6h,01fh,047h,03ah,0dbh,0e1h,0feh,004h,078h,020h,00eh,032h	; 6b6a  ..#~..G:....x .2
	defb 0dch,0e1h,03ah,0deh,0e1h,0cbh,0c7h,0cbh,08fh,032h,0deh,0e1h,0c9h,032h,0ddh,0e1h	; 6b7a  ..:......2...2..
	defb 03ah,0deh,0e1h,0cbh,0d7h,0cbh,09fh,032h,0deh,0e1h,0c9h,0e1h,023h,0ddh,0cbh,00dh	; 6b8a  :......2....#...
	defb 09eh,07eh,032h,0dfh,0e1h,011h,0deh,0e1h,01ah,0cbh,0efh,012h,0c3h,0aah,06bh,0e1h	; 6b9a  .~2...........k.
	defb 023h,07eh,032h,0e1h,0e1h,011h,0deh,0e1h,01ah,0cbh,0f7h,012h,0c3h,0bah,06bh,0e1h	; 6baa  #~2...........k.
	defb 023h,07eh,032h,0e0h,0e1h,011h,0deh,0e1h,01ah,0cbh,0ffh,012h,0ddh,0cbh,00dh,0d6h	; 6bba  #~2.............
	defb 0c9h,0e1h,011h,0deh,0e1h,01ah,0e6h,01fh,012h,0ddh,07eh,00dh,0e6h,0f3h,0ddh,077h	; 6bca  ..........~....w
	defb 00dh,0c9h,0e1h,023h,07eh,0ddh,077h,014h,0c9h,0e1h,023h,07eh,0ddh,077h,015h,0c9h	; 6bda  ...#~.w...#~.w..
	defb 0e1h,023h,0ddh,07eh,00fh,0e6h,080h,0ddh,077h,00fh,07eh,0e6h,0f0h,00fh,00fh,00fh	; 6bea  .#.~....w.~.....
	defb 00fh,0feh,008h,0d2h,004h,06ch,0ddh,0cbh,00fh,0d6h,0cbh,09fh,03ch,0ddh,0cbh,00fh	; 6bfa  .....l......<...
	defb 056h,0c2h,012h,06ch,0ddh,0cbh,00fh,0ceh,0ddh,077h,021h,07eh,0e6h,00fh,0feh,008h	; 6c0a  V..l.....w!~....
	defb 0dah,021h,06ch,0ddh,0cbh,00fh,0e6h,0cbh,09fh,03ch,0ddh,077h,022h,023h,07eh,0e6h	; 6c1a  .!l......<.w"#~.
	defb 0f0h,00fh,00fh,00fh,00fh,0ddh,077h,023h,07eh,0e6h,00fh,0ddh,077h,024h,0ddh,0cbh	; 6c2a  ......w#~...w$..
	defb 00fh,0c6h,0c9h,0e1h,0ddh,0cbh,00fh,086h,0ddh,0cbh,00fh,08eh,0c9h,0e1h,023h,07eh	; 6c3a  ..............#~
	defb 0ddh,077h,025h,0c9h,0e1h,023h,07eh,0ddh,077h,026h,0ddh,0cbh,00eh,0ceh,0c9h,0e1h	; 6c4a  .w%..#~.w&......
	defb 0ddh,0cbh,00eh,08eh,0c9h,0e1h,0ddh,07eh,00eh,0e6h,0e2h,0ddh,077h,00eh,0c9h,0e1h	; 6c5a  .......~....w...
	defb 023h,0ddh,07eh,00eh,0f6h,014h,0ddh,077h,00eh,07eh,0e6h,00fh,0ddh,077h,01ch,07eh	; 6c6a  #.~....w.~...w.~
	defb 0e6h,0f0h,00fh,00fh,00fh,00fh,0ddh,077h,01bh,0c9h,0e1h,023h,07eh,0ddh,077h,01ah	; 6c7a  .......w...#~.w.
	defb 0ddh,07eh,00eh,0f6h,00ch,0ddh,077h,00eh,0c9h,0e1h,0ddh,0cbh,00eh,09eh,0c9h,0e1h	; 6c8a  .~....w.........
	defb 0ddh,0cbh,00eh,0f6h,0c9h,0e1h,0ddh,0cbh,00eh,0eeh,0c9h,0e1h,0ddh,07eh,00eh,0e6h	; 6c9a  .............~..
	defb 09fh,0ddh,077h,00eh,0c9h,0e1h,0ddh,0cbh,00eh,0feh,023h,07eh,0ddh,077h,029h,0c9h	; 6caa  ..w.......#~.w).
	defb 0e1h,023h,07eh,011h,0ech,070h,087h,083h,05fh,030h,001h,014h,01ah,0ddh,077h,027h	; 6cba  .#~..p.._0....w'
	defb 013h,01ah,0ddh,077h,028h,0ddh,0cbh,00fh,0feh,0c9h,0e1h,0cdh,0f3h,06ch,0ddh,073h	; 6cca  ...w(........l.s
	defb 007h,0ddh,072h,008h,0c9h,0e1h,0ddh,06eh,007h,0ddh,066h,008h,0c9h,0e1h,023h,0ddh	; 6cda  ..r....n..f...#.
	defb 07eh,005h,03ch,0beh,028h,00ah,0ddh,077h,005h,023h,05eh,023h,056h,0ebh,02bh,0c9h	; 6cea  ~.<.(..w.#^#V.+.
	defb 023h,023h,0ddh,036h,005h,000h,0c9h,0e1h,023h,0ddh,07eh,006h,03ch,0beh,028h,005h	; 6cfa  ##.6....#.~.<.(.
	defb 0ddh,077h,006h,018h,0e4h,023h,023h,0ddh,036h,006h,000h,0c9h,0e1h,018h,0dah,0e1h	; 6d0a  .w...##.6.......
	defb 023h,0ddh,046h,009h,07eh,0ddh,077h,009h,0feh,001h,078h,0cah,03fh,06dh,0feh,001h	; 6d1a  #.F.~.w...x.?m..
	defb 0c0h,0ddh,07eh,00eh,0ddh,077h,02ah,0ddh,07eh,00fh,0ddh,077h,02bh,0afh,0ddh,077h	; 6d2a  ..~..w*.~..w+..w
	defb 00eh,0ddh,077h,00fh,0c9h,0feh,001h,0c8h,0ddh,07eh,02ah,0ddh,077h,00eh,0ddh,07eh	; 6d3a  ..w......~*.w..~
	defb 02bh,0ddh,077h,00fh,0c9h	; 6d4a

; ======================================================================
; CODIGO 0x6d4f..0x6e42  (243 bytes)
; ======================================================================


L_6D4F:
	ld a,(hl)			;6d4f
	and 00fh		;6d50
	cp 006h		;6d52
	jr nc,L_6D5D		;6d54
	ld (ix+016h),a		;6d56
	ld (ix+02ch),a		;6d59
	ret			;6d5c
L_6D5D:
	cp 00eh		;6d5d
	ret c			;6d5f
	jp z,L_6D68		;6d60
	res 7,(ix+00eh)		;6d63
	ret			;6d67
L_6D68:
	inc hl			;6d68
	ld a,(hl)			;6d69
	ld (ix+001h),a		;6d6a
	ret			;6d6d
L_6D6E:
	call L_6D75		;6d6e
	call L_6E4E		;6d71
	ret			;6d74
L_6D75:
	call L_6D82		;6d75
	call L_6DB7		;6d78
	call L_6DE0		;6d7b
	call L_6E0E		;6d7e
	ret			;6d81
L_6D82:
	ld b,000h		;6d82
	ld c,008h		;6d84
	ld hl,0e00ah		;6d86
	call L_6D99		;6d89
	ld hl,0e037h		;6d8c
	call L_6D99		;6d8f
	ld hl,0e064h		;6d92
	call L_6D99		;6d95
	ret			;6d98
L_6D99:
	ld e,(hl)			;6d99
	ld a,b			;6d9a
	call 00093h		;6d9b   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;6d9e
	inc b			;6d9f
	ld e,(hl)			;6da0
	ld a,b			;6da1
	call 00093h		;6da2   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;6da5
	ld e,(hl)			;6da6
	ld a,c			;6da7
	inc b			;6da8
	inc c			;6da9
	inc hl			;6daa
	bit 3,(hl)		;6dab
	ret nz			;6dad
	call 00093h		;6dae   ; BIOS WRTPSG - Writes data to PSG-register
	bit 2,(hl)		;6db1
	ret z			;6db3
	set 3,(hl)		;6db4
	ret			;6db6
L_6DB7:
	ld hl,0e1deh		;6db7
	bit 0,(hl)		;6dba
	jr z,L_6DCC		;6dbc
	res 0,(hl)		;6dbe
	set 1,(hl)		;6dc0
	ld a,(0e1dch)		;6dc2
	ld e,a			;6dc5
	ld a,006h		;6dc6
	call 00093h		;6dc8   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6dcb
L_6DCC:
	bit 1,(hl)		;6dcc
	ret nz			;6dce
	bit 2,(hl)		;6dcf
	ret z			;6dd1
	res 2,(hl)		;6dd2
	set 3,(hl)		;6dd4
	ld a,(0e1ddh)		;6dd6
	ld e,a			;6dd9
	ld a,006h		;6dda
	call 00093h		;6ddc   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6ddf
L_6DE0:
	ld hl,0e1deh		;6de0
	bit 7,(hl)		;6de3
	ret z			;6de5
	res 7,(hl)		;6de6
	ld a,(0e1e0h)		;6de8
	ld e,a			;6deb
	ld a,00bh		;6dec
	call 00093h		;6dee   ; BIOS WRTPSG - Writes data to PSG-register
	bit 6,(hl)		;6df1
	ret z			;6df3
	res 6,(hl)		;6df4
	ld a,(0e1e1h)		;6df6
	ld e,a			;6df9
	ld a,00ch		;6dfa
	call 00093h		;6dfc   ; BIOS WRTPSG - Writes data to PSG-register
	bit 5,(hl)		;6dff
	ret z			;6e01
	res 5,(hl)		;6e02
	ld a,(0e1dfh)		;6e04
	ld e,a			;6e07
	ld a,00dh		;6e08
	call 00093h		;6e0a   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6e0d
L_6E0E:
	ld hl,0e00dh		;6e0e
	ld a,(hl)			;6e11
	ld hl,06e42h		;6e12
	call L_6E3B		;6e15
	ld b,(hl)			;6e18
	ld hl,0e03ah		;6e19
	ld a,(hl)			;6e1c
	ld hl,06e46h		;6e1d
	call L_6E3B		;6e20
	ld c,(hl)			;6e23
	ld hl,0e067h		;6e24
	ld a,(hl)			;6e27
	ld hl,06e4ah		;6e28
	call L_6E3B		;6e2b
	ld a,(hl)			;6e2e
	or b			;6e2f
	or c			;6e30
L_6E31:
	ld e,a			;6e31
	ld (0e1dah),a		;6e32
	ld a,007h		;6e35
	call 00093h		;6e37   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6e3a
L_6E3B:
	and 003h		;6e3b
	ld e,a			;6e3d
	ld d,000h		;6e3e
	add hl,de			;6e40
	ret			;6e41

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6e42..0x6e4e  (12 bytes)
DATA_6E42:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 6e42  ............

; ======================================================================
; CODIGO 0x6e4e..0x70ec  (670 bytes)
; ======================================================================


L_6E4E:
	call L_6E5B		;6e4e
	call L_6F60		;6e51
	call L_6FB2		;6e54
	call L_7079		;6e57
	ret			;6e5a
L_6E5B:
	ld ix,0e1e2h		;6e5b
	ld bc,0e1eeh		;6e5f
	ld de,0e1e4h		;6e62
	ld hl,0e091h		;6e65
	ld a,(de)			;6e68
	res 0,(ix+000h)		;6e69
	cp (hl)			;6e6d
	jr z,L_6E76		;6e6e
	set 0,(ix+000h)		;6e70
	ld a,(hl)			;6e74
	ld (de),a			;6e75
L_6E76:
	inc de			;6e76
	inc hl			;6e77
	ld a,(de)			;6e78
	res 1,(ix+000h)		;6e79
	cp (hl)			;6e7d
	jr z,L_6E86		;6e7e
	set 1,(ix+000h)		;6e80
	ld a,(hl)			;6e84
	ld (de),a			;6e85
L_6E86:
	inc de			;6e86
	inc hl			;6e87
	res 2,(ix+001h)		;6e88
	ld a,(bc)			;6e8c
	cp (hl)			;6e8d
	jr z,L_6E96		;6e8e
	set 2,(ix+001h)		;6e90
	ld a,(hl)			;6e94
	ld (bc),a			;6e95
L_6E96:
	inc bc			;6e96
	ld hl,0e0beh		;6e97
	ld a,(de)			;6e9a
	res 2,(ix+000h)		;6e9b
	cp (hl)			;6e9f
	jr z,L_6EA8		;6ea0
	set 2,(ix+000h)		;6ea2
	ld a,(hl)			;6ea6
	ld (de),a			;6ea7
L_6EA8:
	inc de			;6ea8
	inc hl			;6ea9
	ld a,(de)			;6eaa
	res 3,(ix+000h)		;6eab
	cp (hl)			;6eaf
	jr z,L_6EB8		;6eb0
	set 3,(ix+000h)		;6eb2
	ld a,(hl)			;6eb6
	ld (de),a			;6eb7
L_6EB8:
	inc de			;6eb8
	inc hl			;6eb9
	res 3,(ix+001h)		;6eba
	ld a,(bc)			;6ebe
	cp (hl)			;6ebf
	jr z,L_6EC8		;6ec0
	set 3,(ix+001h)		;6ec2
	ld a,(hl)			;6ec6
	ld (bc),a			;6ec7
L_6EC8:
	inc bc			;6ec8
	ld hl,0e0ebh		;6ec9
	ld a,(de)			;6ecc
	res 4,(ix+000h)		;6ecd
	cp (hl)			;6ed1
	jr z,L_6EDA		;6ed2
	set 4,(ix+000h)		;6ed4
	ld a,(hl)			;6ed8
	ld (de),a			;6ed9
L_6EDA:
	inc de			;6eda
	inc hl			;6edb
	ld a,(de)			;6edc
	res 5,(ix+000h)		;6edd
	cp (hl)			;6ee1
	jr z,L_6EEA		;6ee2
	set 5,(ix+000h)		;6ee4
	ld a,(hl)			;6ee8
	ld (de),a			;6ee9
L_6EEA:
	inc de			;6eea
	inc hl			;6eeb
	res 4,(ix+001h)		;6eec
	ld a,(bc)			;6ef0
	cp (hl)			;6ef1
	jr z,L_6EFA		;6ef2
	set 4,(ix+001h)		;6ef4
	ld a,(hl)			;6ef8
	ld (bc),a			;6ef9
L_6EFA:
	inc bc			;6efa
	ld hl,0e118h		;6efb
	ld a,(de)			;6efe
	res 6,(ix+000h)		;6eff
	cp (hl)			;6f03
	jr z,L_6F0C		;6f04
	set 6,(ix+000h)		;6f06
	ld a,(hl)			;6f0a
	ld (de),a			;6f0b
L_6F0C:
	inc de			;6f0c
	inc hl			;6f0d
	ld a,(de)			;6f0e
	res 7,(ix+000h)		;6f0f
	cp (hl)			;6f13
	jr z,L_6F1C		;6f14
	set 7,(ix+000h)		;6f16
	ld a,(hl)			;6f1a
	ld (de),a			;6f1b
L_6F1C:
	inc de			;6f1c
	inc hl			;6f1d
	res 5,(ix+001h)		;6f1e
	ld a,(bc)			;6f22
	cp (hl)			;6f23
	jr z,L_6F2C		;6f24
	set 5,(ix+001h)		;6f26
	ld a,(hl)			;6f2a
	ld (bc),a			;6f2b
L_6F2C:
	inc bc			;6f2c
	ld hl,0e145h		;6f2d
	ld a,(de)			;6f30
	res 0,(ix+001h)		;6f31
	cp (hl)			;6f35
	jr z,L_6F3E		;6f36
	set 0,(ix+001h)		;6f38
	ld a,(hl)			;6f3c
	ld (de),a			;6f3d
L_6F3E:
	inc de			;6f3e
	inc hl			;6f3f
	ld a,(de)			;6f40
	res 1,(ix+001h)		;6f41
	cp (hl)			;6f45
	jr z,L_6F4E		;6f46
	set 1,(ix+001h)		;6f48
	ld a,(hl)			;6f4c
	ld (de),a			;6f4d
L_6F4E:
	inc de			;6f4e
	inc hl			;6f4f
	res 6,(ix+001h)		;6f50
	ld a,(bc)			;6f54
	cp (hl)			;6f55
	jr z,L_6F5E		;6f56
	set 6,(ix+001h)		;6f58
	ld a,(hl)			;6f5c
	ld (bc),a			;6f5d
L_6F5E:
	inc bc			;6f5e
	ret			;6f5f
L_6F60:
	ld e,000h		;6f60
	ld hl,0e094h		;6f62
	ld c,001h		;6f65
	ld a,(hl)			;6f67
	or a			;6f68
	jr z,L_6F6C		;6f69
	ld a,c			;6f6b
L_6F6C:
	or e			;6f6c
	ld e,a			;6f6d
	ld hl,0e0c1h		;6f6e
	sla c		;6f71
	ld a,(hl)			;6f73
	or a			;6f74
	jr z,L_6F78		;6f75
	ld a,c			;6f77
L_6F78:
	or e			;6f78
	ld e,a			;6f79
	ld hl,0e0eeh		;6f7a
	sla c		;6f7d
	ld a,(hl)			;6f7f
	or a			;6f80
	jr z,L_6F84		;6f81
	ld a,c			;6f83
L_6F84:
	or e			;6f84
	ld e,a			;6f85
	ld hl,0e11bh		;6f86
	sla c		;6f89
	ld a,(hl)			;6f8b
	or a			;6f8c
	jr z,L_6F90		;6f8d
	ld a,c			;6f8f
L_6F90:
	or e			;6f90
	ld e,a			;6f91
	ld hl,0e148h		;6f92
	sla c		;6f95
	ld a,(hl)			;6f97
	or a			;6f98
	jr z,L_6F9C		;6f99
	ld a,c			;6f9b
L_6F9C:
	or e			;6f9c
	ld e,a			;6f9d
	ld hl,0e1f3h		;6f9e
	ld a,(hl)			;6fa1
	cp e			;6fa2
	jr z,L_6FAC		;6fa3
	ld (hl),e			;6fa5
	ld hl,0e1e3h		;6fa6
	set 7,(hl)		;6fa9
	ret			;6fab
L_6FAC:
	ld hl,0e1e3h		;6fac
	res 7,(hl)		;6faf
	ret			;6fb1
L_6FB2:
	ld ix,0e1e2h		;6fb2
	ld hl,0e1e4h		;6fb6
	ld de,09880h		;6fb9
	bit 0,(ix+000h)		;6fbc
	jr z,L_6FC5		;6fc0
	call L_706A		;6fc2
L_6FC5:
	inc hl			;6fc5
	inc de			;6fc6
	bit 1,(ix+000h)		;6fc7
	jr z,L_6FD0		;6fcb
	call L_706A		;6fcd
L_6FD0:
	inc hl			;6fd0
	inc de			;6fd1
	bit 2,(ix+000h)		;6fd2
	jr z,L_6FDB		;6fd6
	call L_706A		;6fd8
L_6FDB:
	inc hl			;6fdb
	inc de			;6fdc
	bit 3,(ix+000h)		;6fdd
	jr z,L_6FE6		;6fe1
	call L_706A		;6fe3
L_6FE6:
	inc hl			;6fe6
	inc de			;6fe7
	bit 4,(ix+000h)		;6fe8
	jr z,L_6FF1		;6fec
	call L_706A		;6fee
L_6FF1:
	inc hl			;6ff1
	inc de			;6ff2
	bit 5,(ix+000h)		;6ff3
	jr z,L_6FFC		;6ff7
	call L_706A		;6ff9
L_6FFC:
	inc hl			;6ffc
	inc de			;6ffd
	bit 6,(ix+000h)		;6ffe
	jr z,L_7007		;7002
	call L_706A		;7004
L_7007:
	inc hl			;7007
	inc de			;7008
	bit 7,(ix+000h)		;7009
	jr z,L_7012		;700d
	call L_706A		;700f
L_7012:
	inc hl			;7012
	inc de			;7013
	bit 0,(ix+001h)		;7014
	jr z,L_701D		;7018
	call L_706A		;701a
L_701D:
	inc hl			;701d
	inc de			;701e
	bit 1,(ix+001h)		;701f
	jr z,L_7028		;7023
	call L_706A		;7025
L_7028:
	inc hl			;7028
	inc de			;7029
	bit 2,(ix+001h)		;702a
	jr z,L_7033		;702e
	call L_706A		;7030
L_7033:
	inc hl			;7033
	inc de			;7034
	bit 3,(ix+001h)		;7035
	jr z,L_703E		;7039
	call L_706A		;703b
L_703E:
	inc hl			;703e
	inc de			;703f
	bit 4,(ix+001h)		;7040
	jr z,L_7049		;7044
	call L_706A		;7046
L_7049:
	inc hl			;7049
	inc de			;704a
	bit 5,(ix+001h)		;704b
	jr z,L_7054		;704f
	call L_706A		;7051
L_7054:
	inc hl			;7054
	inc de			;7055
	bit 6,(ix+001h)		;7056
	jr z,L_705F		;705a
	call L_706A		;705c
L_705F:
	inc hl			;705f
	inc de			;7060
	bit 7,(ix+001h)		;7061
	ret z			;7065
	call L_706A		;7066
	ret			;7069
L_706A:
	ld a,(hl)			;706a
	ld c,a			;706b
	ld a,03fh		;706c
	ld (09000h),a		;706e
	ld a,c			;7071
	ld (de),a			;7072
	ld a,005h		;7073
	ld (09000h),a		;7075
	ret			;7078
L_7079:
	ld hl,0e096h		;7079
	bit 7,(hl)		;707c
	jr z,L_708F		;707e
	res 7,(hl)		;7080
	ld hl,0e0aeh		;7082
	ld e,(hl)			;7085
	inc hl			;7086
	ld d,(hl)			;7087
	ex de,hl			;7088
	ld de,09800h		;7089
	call L_70CD		;708c
L_708F:
	ld hl,0e0c3h		;708f
	bit 7,(hl)		;7092
	jr z,L_70A5		;7094
	res 7,(hl)		;7096
	ld hl,0e0dbh		;7098
	ld e,(hl)			;709b
	inc hl			;709c
	ld d,(hl)			;709d
	ex de,hl			;709e
	ld de,09820h		;709f
	call L_70CD		;70a2
L_70A5:
	ld hl,0e0f0h		;70a5
	bit 7,(hl)		;70a8
	jr z,L_70BB		;70aa
	res 7,(hl)		;70ac
	ld hl,0e108h		;70ae
	ld e,(hl)			;70b1
	inc hl			;70b2
	ld d,(hl)			;70b3
	ex de,hl			;70b4
	ld de,09840h		;70b5
	call L_70CD		;70b8
L_70BB:
	ld hl,0e11dh		;70bb
	bit 7,(hl)		;70be
	ret z			;70c0
	res 7,(hl)		;70c1
	ld hl,0e135h		;70c3
	ld e,(hl)			;70c6
	inc hl			;70c7
	ld d,(hl)			;70c8
	ex de,hl			;70c9
	ld de,09860h		;70ca
L_70CD:
	ld a,03fh		;70cd
	ld (09000h),a		;70cf
	xor a			;70d2
	ld (0988fh),a		;70d3
	ld b,020h		;70d6
L_70D8:
	ld a,(hl)			;70d8
	ld (de),a			;70d9
	inc hl			;70da
	inc de			;70db
	djnz L_70D8		;70dc
	ld hl,0988fh		;70de
	ld de,0e1f3h		;70e1
	ld a,(de)			;70e4
	ld (hl),a			;70e5
	ld a,005h		;70e6
	ld (09000h),a		;70e8
	ret			;70eb

; ----------------------------------------------------------------------
; DATOS sin identificar  0x70ec..0x8000  (3860 bytes)
DATA_70EC:
	defb 04eh,071h,06eh,071h,08eh,071h,0aeh,071h,0ceh,071h,0eeh,071h,00eh,072h,02eh,072h	; 70ec  Nqnq.q.q.q.q.r.r
	defb 04eh,072h,06eh,072h,08eh,072h,0aeh,072h,0ceh,072h,0eeh,072h,00eh,073h,02eh,073h	; 70fc  Nrnr.r.r.r.r.s.s
	defb 02eh,073h,04eh,073h,04eh,073h,04eh,073h,06eh,073h,08eh,073h,0aeh,073h,0ceh,073h	; 710c  .sNsNsNsns.s.s.s
	defb 0ceh,073h,0e6h,073h,0f6h,073h,00eh,074h,02eh,074h,02eh,074h,04eh,074h,06eh,074h	; 711c  .s.s.s.t.t.tNtnt
	defb 08eh,074h,0b2h,074h,0aeh,074h,0d2h,074h,0f2h,074h,0f2h,074h,012h,075h,032h,075h	; 712c  .t.t.t.t.t.t.u2u
	defb 052h,075h,072h,075h,072h,075h,092h,075h,0b2h,075h,0b2h,075h,0b2h,075h,0b2h,075h	; 713c  Rururu.u.u.u.u.u
	defb 0b2h,075h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 714c  .u..............
	defb 07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 715c  ................
	defb 080h,000h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h	; 716c  ................
	defb 080h,080h,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h	; 717c  ................
	defb 080h,080h,000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h	; 718c  ................
	defb 090h,088h,080h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h	; 719c  ...xph`XPH@80( .
	defb 010h,008h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h	; 71ac  ...........p`P@0
	defb 020h,010h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h	; 71bc   ..........p`P@0
	defb 020h,010h,000h,04eh,062h,06dh,075h,07ah,07dh,07eh,07fh,07eh,07dh,07ah,075h,06dh	; 71cc   ..Nbmuz}~.~}zum
	defb 062h,04eh,000h,0b1h,09dh,092h,08ah,085h,082h,081h,080h,081h,082h,085h,08ah,092h	; 71dc  bN..............
	defb 09dh,0b1h,000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h	; 71ec  ....1GZju}.}ujZG
	defb 031h,019h,000h,0e7h,0cfh,0b9h,0a6h,096h,08bh,083h,080h,083h,08bh,096h,0a6h,0b9h	; 71fc  1...............
	defb 0cfh,0e7h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h	; 720c  ................
	defb 0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h,070h,07fh,070h,060h,050h,040h,030h	; 721c  .... 0@P`p.p`P@0
	defb 020h,010h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h	; 722c   .......... @`.`
	defb 040h,020h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h	; 723c  @ ......... @`.`
	defb 040h,020h,000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h	; 724c  @ ..1GZju}.}ujZG
	defb 031h,019h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h	; 725c  1...............
	defb 0e0h,0f0h,000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h	; 726c  ....1GZju}.}ujZG
	defb 031h,019h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h	; 727c  1.......... @`.`
	defb 040h,020h,000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h	; 728c  @ ..1GZju}.}ujZG
	defb 031h,019h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h	; 729c  1........... 0@P
	defb 060h,070h,000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h	; 72ac  `p..1GZju}.}ujZG
	defb 031h,019h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,080h,0a0h,0c0h,0e0h,000h,020h	; 72bc  1...... @`.....
	defb 040h,060h,001h,02ah,040h,050h,05ch,068h,070h,078h,07fh,078h,070h,068h,05ch,050h	; 72cc  @`.*@P\hpx.xph\P
	defb 040h,02ah,0ffh,0d6h,0c0h,0b0h,0a4h,098h,090h,088h,081h,088h,090h,098h,0a4h,0b0h	; 72dc  @*..............
	defb 0c0h,0d6h,000h,040h,07fh,040h,001h,0c0h,081h,0c0h,001h,040h,07fh,040h,001h,0c0h	; 72ec  ...@.@.....@.@..
	defb 001h,040h,001h,0e0h,001h,020h,001h,0f0h,001h,010h,001h,0ffh,0ffh,0ffh,0ffh,040h	; 72fc  .@... .........@
	defb 040h,040h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h	; 730c  @@xph`XPH@80( ..
	defb 008h,000h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h	; 731c  ..xph`XPH@80( ..
	defb 008h,000h,000h,040h,07fh,040h,001h,010h,020h,02dh,037h,044h,04eh,059h,063h,06ch	; 732c  ...@.@.. -7DNYcl
	defb 073h,078h,07ch,07fh,07ch,078h,073h,06ch,059h,04eh,044h,037h,02dh,020h,010h,003h	; 733c  sx|.|xslYND7- ..
	defb 002h,001h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,080h,080h,080h,080h,080h	; 734c  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,07fh,070h,060h,050h,040h,030h	; 735c  ...........p`P@0
	defb 020h,010h,000h,030h,050h,060h,070h,060h,050h,030h,000h,0d0h,0b0h,0a0h,090h,0a0h	; 736c   ..0P`p`P0......
	defb 0b0h,0d0h,000h,040h,060h,070h,060h,040h,000h,0c0h,0a0h,090h,0a0h,0c0h,000h,070h	; 737c  ...@`p`@.......p
	defb 000h,090h,030h,050h,050h,030h,000h,000h,010h,040h,060h,070h,060h,030h,0f0h,0e0h	; 738c  ..0PP0...@`p`0..
	defb 0e0h,000h,020h,020h,010h,0c0h,0a0h,090h,0a0h,0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h	; 739c  ..  ............
	defb 000h,000h,0a0h,090h,090h,0a0h,0a0h,0b0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h	; 73ac  ................
	defb 0f0h,0f0h,000h,000h,010h,010h,020h,020h,030h,030h,040h,040h,050h,050h,060h,060h	; 73bc  ......  00@@PP``
	defb 060h,050h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 73cc  `P..............
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 73dc  ................
	defb 07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73ec  ................
	defb 000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h	; 73fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h	; 740c  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h	; 741c  ................
	defb 000h,000h,000h,070h,050h,020h,050h,070h,030h,000h,050h,07fh,060h,010h,030h,040h	; 742c  ...pP Pp0.P.`.0@
	defb 000h,0b0h,010h,060h,000h,0e0h,0f0h,000h,0b0h,090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h	; 743c  ...`............
	defb 0c0h,0a0h,080h,088h,090h,098h,0a0h,0b0h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h	; 744c  ................
	defb 0f0h,0f8h,000h,008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,060h,068h	; 745c  ...... (08@HPX`h
	defb 070h,078h,000h,020h,030h,040h,050h,060h,068h,070h,078h,070h,068h,060h,050h,040h	; 746c  px. 0@P`hpxph`P@
	defb 030h,020h,000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h,090h,088h,090h,098h,0a0h,0b0h,0c0h	; 747c  0 ..............
	defb 0d0h,0e0h,000h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h,080h,000h,000h	; 748c  .......xx.......
	defb 000h,000h,078h,078h,078h,000h,080h,080h,000h,000h,000h,000h,078h,078h,000h,000h	; 749c  ..xxx.......xx..
	defb 080h,080h,078h,078h,078h,078h,078h,078h,078h,078h,080h,080h,080h,080h,080h,080h	; 74ac  ..xxxxxxxx......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 74bc  ................
	defb 080h,080h,080h,080h,080h,080h,080h,0b0h,0c0h,010h,01ah,02ah,02ch,01ah,000h,0e0h	; 74cc  ...........*,...
	defb 0d0h,0e0h,022h,053h,070h,075h,070h,031h,0eah,080h,088h,08ah,08ch,08eh,000h,07fh	; 74dc  .."Spup1........
	defb 075h,073h,062h,000h,0c0h,090h,000h,000h,000h,000h,000h,070h,070h,000h,000h,080h	; 74ec  usb........pp...
	defb 080h,080h,000h,000h,000h,000h,070h,070h,070h,000h,080h,080h,000h,000h,000h,000h	; 74fc  ......ppp.......
	defb 070h,070h,000h,000h,080h,080h,000h,000h,000h,080h,000h,070h,070h,070h,000h,000h	; 750c  pp.........ppp..
	defb 000h,080h,000h,000h,000h,080h,080h,080h,080h,000h,080h,000h,000h,000h,000h,080h	; 751c  ................
	defb 080h,080h,000h,080h,080h,080h,000h,030h,0f0h,030h,040h,050h,060h,060h,070h,079h	; 752c  .......0.0@P``py
	defb 070h,078h,040h,000h,000h,00eh,070h,083h,060h,050h,000h,000h,000h,026h,074h,082h	; 753c  px@...p.`P...&t.
	defb 084h,065h,064h,0e4h,093h,084h,070h,070h,070h,070h,070h,070h,070h,070h,080h,080h	; 754c  .ed...pppppppp..
	defb 080h,080h,080h,080h,080h,080h,070h,070h,070h,080h,080h,080h,070h,070h,070h,070h	; 755c  ......ppp...pppp
	defb 080h,080h,080h,080h,080h,080h,070h,070h,060h,080h,090h,090h,080h,080h,040h,040h	; 756c  ......pp`.....@@
	defb 030h,080h,090h,090h,080h,080h,020h,020h,010h,080h,090h,090h,080h,080h,000h,000h	; 757c  0.....  ........
	defb 0f0h,080h,090h,090h,080h,080h,000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h	; 758c  ................
	defb 0b0h,0a8h,0a0h,098h,090h,088h,080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h,0c0h,0c8h	; 759c  ................
	defb 0d0h,0d8h,0e0h,0e8h,0f0h,0f8h,000h,00ah,015h,020h,02ah,035h,040h,04ah,055h,060h	; 75ac  ......... *5@JU`
	defb 06ah,075h,07fh,060h,040h,020h,000h,0e0h,0c0h,0a0h,080h,08ah,095h,0a0h,0aah,0b5h	; 75bc  ju.`@ ..........
	defb 0c0h,0cah,0d5h,0e0h,0eah,0f5h,0e6h,075h,0edh,075h,0fah,075h,00fh,076h,028h,076h	; 75cc  .......u.u.u.v(v
	defb 040h,076h,059h,076h,072h,076h,08dh,076h,0aah,076h,0e1h,001h,0e4h,000h,007h,005h	; 75dc  @vYvrv.v.v......
	defb 0ffh,0e3h,001h,0e4h,000h,08ah,000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h	; 75ec  ................
	defb 0e4h,014h,007h,0e2h,001h,072h,000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h	; 75fc  .....r..........
	defb 006h,002h,0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h	; 760c  ........B.......
	defb 008h,007h,006h,005h,004h,003h,002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h	; 761c  ................
	defb 000h,0d0h,0a2h,080h,0e1h,002h,0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h	; 762c  ................
	defb 002h,001h,000h,0ffh,0e2h,001h,0a1h,02ah,091h,04ah,081h,055h,071h,060h,061h,06ah	; 763c  .......*.J.Uq`aj
	defb 051h,075h,041h,080h,031h,08ah,021h,095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h	; 764c  QuA.1.!.........
	defb 05ah,091h,080h,081h,08ah,071h,095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h	; 765c  Z....q.a.Q.A.1.!
	defb 0cah,011h,0d5h,001h,0e0h,0ffh,0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h	; 766c  ................
	defb 071h,0e0h,061h,0eah,051h,0f5h,042h,000h,032h,00ah,022h,015h,012h,020h,002h,030h	; 767c  q.a.Q.B.2.".. .0
	defb 0ffh,0e2h,001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h	; 768c  ..........%.0r:b
	defb 045h,052h,050h,042h,05ah,032h,065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h	; 769c  ERPBZ2e"p.z.....
	defb 0e5h,009h,001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh,0d1h,076h,0f2h	; 76ac  .....P........v.
	defb 076h,0f2h,076h,013h,077h,013h,077h,034h,077h,034h,077h,034h,077h,055h,077h,055h	; 76bc  v.v.w.w4w4w4wUwU
	defb 077h,076h,077h,077h,077h,0e2h,001h,080h,050h,090h,060h,0e2h,002h,090h,069h,080h	; 76cc  wvwww...P.`...i.
	defb 06ah,0e2h,004h,070h,068h,060h,06ah,0e2h,006h,050h,068h,040h,06ah,030h,068h,020h	; 76dc  j..ph`j..Ph@j0h
	defb 06ah,010h,068h,010h,06ah,0ffh,0e2h,001h,080h,045h,090h,055h,0e2h,002h,090h,05eh	; 76ec  j.h.j....E.U...^
	defb 080h,05fh,0e2h,004h,070h,05dh,060h,05fh,0e2h,006h,050h,05dh,040h,05fh,030h,05dh	; 76fc  ._..p]`_..P]@_0]
	defb 020h,05fh,010h,05dh,010h,05fh,0ffh,0e2h,001h,080h,08fh,090h,09fh,0e2h,002h,090h	; 770c   _.]._..........
	defb 0a8h,080h,0a9h,0e2h,004h,070h,0a7h,060h,0a9h,0e2h,006h,050h,0a7h,040h,0a9h,030h	; 771c  .....p.`...P.@.0
	defb 0a7h,020h,0a9h,010h,0a7h,010h,0a9h,0ffh,0e2h,001h,080h,064h,090h,084h,0e2h,002h	; 772c  . .........d....
	defb 090h,08dh,080h,08eh,0e2h,004h,070h,08ch,060h,08eh,0e2h,006h,050h,08ch,040h,08eh	; 773c  ......p.`...P.@.
	defb 030h,08ch,020h,08eh,010h,08ch,010h,08eh,0ffh,0e2h,001h,080h,065h,090h,075h,0e2h	; 774c  0. .........e.u.
	defb 002h,090h,07dh,080h,07fh,0e2h,004h,070h,07dh,060h,07fh,0e2h,006h,050h,07dh,040h	; 775c  ..}....p}`...P}@
	defb 07fh,030h,07dh,020h,07fh,010h,07dh,010h,07fh,0ffh,0ffh,0e2h,001h,080h,057h,090h	; 776c  .0} ..}.......W.
	defb 067h,0e2h,002h,090h,070h,080h,071h,0e2h,004h,070h,06fh,060h,071h,0e2h,006h,050h	; 777c  g...p.q..po`q..P
	defb 06fh,040h,071h,030h,06fh,020h,071h,010h,06fh,010h,071h,0ffh,0b0h,077h,0c5h,077h	; 778c  o@q0o q.o.q..w.w
	defb 0dah,077h,0efh,077h,004h,078h,019h,078h,02eh,078h,043h,078h,058h,078h,06dh,078h	; 779c  .w.w.x.x.xCxXxmx
	defb 082h,078h,097h,078h,0e2h,004h,060h,035h,050h,035h,040h,035h,0e2h,005h,030h,035h	; 77ac  .x.x..`5P5@5..05
	defb 020h,035h,010h,035h,000h,035h,000h,035h,0ffh,0e2h,004h,070h,032h,060h,032h,050h	; 77bc   5.5.5.5...p2`2P
	defb 032h,0e2h,005h,040h,032h,030h,032h,020h,032h,010h,032h,000h,032h,0ffh,0e2h,004h	; 77cc  2..@202 2.2.2...
	defb 070h,02fh,060h,02fh,050h,02fh,0e2h,005h,040h,02fh,030h,02fh,020h,02fh,010h,02fh	; 77dc  p/`/P/..@/0/ /./
	defb 000h,02fh,0ffh,0e2h,004h,070h,02ch,060h,02ch,050h,02ch,0e2h,005h,040h,02ch,030h	; 77ec  ./...p,`,P,..@,0
	defb 02ch,020h,02ch,010h,02ch,000h,02ch,0ffh,0e2h,004h,070h,02ah,060h,02ah,050h,02ah	; 77fc  , ,.,.,...p*`*P*
	defb 0e2h,005h,040h,02ah,030h,02ah,020h,02ah,010h,02ah,000h,02ah,0ffh,0e2h,004h,060h	; 780c  ..@*0* *.*.*...`
	defb 028h,050h,028h,040h,028h,0e2h,005h,030h,028h,020h,028h,010h,028h,000h,028h,000h	; 781c  (P(@(..0( (.(.(.
	defb 028h,0ffh,0e2h,004h,070h,025h,060h,025h,050h,025h,0e2h,005h,040h,025h,030h,025h	; 782c  (...p%`%P%..@%0%
	defb 020h,025h,010h,025h,000h,025h,0ffh,0e2h,004h,070h,023h,060h,023h,050h,023h,0e2h	; 783c   %.%.%...p#`#P#.
	defb 005h,040h,023h,030h,023h,020h,023h,010h,023h,000h,023h,0ffh,0e2h,004h,070h,021h	; 784c  .@#0# #.#.#...p!
	defb 060h,021h,050h,021h,0e2h,005h,040h,021h,030h,021h,020h,021h,010h,021h,000h,021h	; 785c  `!P!..@!0! !.!.!
	defb 0ffh,0e2h,004h,070h,01fh,060h,01fh,050h,01fh,0e2h,005h,040h,01fh,030h,01fh,020h	; 786c  ...p.`.P...@.0.
	defb 01fh,010h,01fh,000h,01fh,0ffh,0e2h,004h,070h,01eh,060h,01eh,050h,01eh,0e2h,005h	; 787c  ........p.`.P...
	defb 040h,01eh,030h,01eh,020h,01eh,010h,01eh,000h,01eh,0ffh,0e2h,004h,070h,01ch,060h	; 788c  @.0. ........p.`
	defb 01ch,050h,01ch,0e2h,005h,040h,01ch,030h,01ch,020h,01ch,010h,01ch,000h,01ch,0ffh	; 789c  .P...@.0. ......
	defb 0c4h,078h,0d9h,078h,0eeh,078h,003h,079h,018h,079h,02dh,079h,042h,079h,057h,079h	; 78ac  .x.x.x.y.y-yByWy
	defb 06ch,079h,081h,079h,096h,079h,0abh,079h,0e2h,004h,060h,06ah,050h,06ah,040h,06ah	; 78bc  ly.y.y.y..`jPj@j
	defb 0e2h,005h,030h,06ah,020h,06ah,010h,06ah,000h,06ah,000h,06ah,0ffh,0e2h,004h,070h	; 78cc  ..0j j.j.j.j...p
	defb 064h,060h,064h,050h,064h,0e2h,005h,040h,064h,030h,064h,020h,064h,010h,064h,000h	; 78dc  d`dPd..@d0d d.d.
	defb 064h,0ffh,0e2h,004h,070h,05eh,060h,05eh,050h,05eh,0e2h,005h,040h,05eh,030h,05eh	; 78ec  d...p^`^P^..@^0^
	defb 020h,05eh,010h,05eh,000h,05eh,0ffh,0e2h,004h,070h,059h,060h,059h,050h,059h,0e2h	; 78fc   ^.^.^...pY`YPY.
	defb 005h,040h,059h,030h,059h,020h,059h,010h,059h,000h,059h,0ffh,0e2h,004h,070h,054h	; 790c  .@Y0Y Y.Y.Y...pT
	defb 060h,054h,050h,054h,0e2h,005h,040h,054h,030h,054h,020h,054h,010h,054h,000h,054h	; 791c  `TPT..@T0T T.T.T
	defb 0ffh,0e2h,004h,060h,04fh,050h,04fh,040h,04fh,0e2h,005h,030h,04fh,020h,04fh,010h	; 792c  ...`OPO@O..0O O.
	defb 04fh,000h,04fh,000h,04fh,0ffh,0e2h,004h,070h,04ah,060h,04ah,050h,04ah,0e2h,005h	; 793c  O.O.O...pJ`JPJ..
	defb 040h,04ah,030h,04ah,020h,04ah,010h,04ah,000h,04ah,0ffh,0e2h,004h,070h,046h,060h	; 794c  @J0J J.J.J...pF`
	defb 046h,050h,046h,0e2h,005h,040h,046h,030h,046h,020h,046h,010h,046h,000h,046h,0ffh	; 795c  FPF..@F0F F.F.F.
	defb 0e2h,004h,070h,042h,060h,042h,050h,042h,0e2h,005h,040h,042h,030h,042h,020h,042h	; 796c  ..pB`BPB..@B0B B
	defb 010h,042h,000h,042h,0ffh,0e2h,004h,070h,03fh,060h,03fh,050h,03fh,0e2h,005h,040h	; 797c  .B.B...p?`?P?..@
	defb 03fh,030h,03fh,020h,03fh,010h,03fh,000h,03fh,0ffh,0e2h,004h,070h,03bh,060h,03bh	; 798c  ?0? ?.?.?...p.`.
	defb 050h,03bh,0e2h,005h,040h,03bh,030h,03bh,020h,03bh,010h,03bh,000h,03bh,0ffh,0e2h	; 799c  P...@.0. .......
	defb 004h,070h,038h,060h,038h,050h,038h,0e2h,005h,040h,038h,030h,038h,020h,038h,010h	; 79ac  .p8`8P8..@808 8.
	defb 038h,000h,038h,0ffh,0d8h,079h,0ebh,079h,0ebh,079h,0feh,079h,0feh,079h,011h,07ah	; 79bc  8.8..y.y.y.y.y.z
	defb 011h,07ah,011h,07ah,024h,07ah,024h,07ah,024h,07ah,024h,07ah,0e2h,001h,070h,02ah	; 79cc  .z.z$z$z$z$z..p*
	defb 060h,02fh,0e2h,004h,060h,035h,050h,035h,040h,035h,020h,035h,010h,035h,0ffh,0e2h	; 79dc  `/..`5P5@5 5.5..
	defb 001h,070h,026h,060h,02ah,0e2h,004h,060h,02fh,050h,02fh,040h,02fh,020h,02fh,010h	; 79ec  .p&`*..`/P/@/ /.
	defb 02fh,0ffh,0e2h,001h,070h,022h,060h,025h,0e2h,004h,050h,02ah,040h,02ah,030h,02ah	; 79fc  /...p"`%..P*@*0*
	defb 020h,02ah,010h,02ah,0ffh,0e2h,001h,060h,01ch,060h,01fh,0e2h,004h,050h,023h,040h	; 7a0c   *.*...`.`...P#@
	defb 023h,030h,023h,020h,023h,010h,023h,0ffh,03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah	; 7a1c  #0# #.#.<z<z<z<z
	defb 03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah,03ch,07ah	; 7a2c  <z<z<z<z<z<z<z<z
	defb 0feh,002h,0e3h,001h,0e4h,006h,0b0h,0a0h,0a0h,015h,0e1h,001h,0e4h,000h,0a0h,000h	; 7a3c  ................
	defb 0e3h,001h,0e4h,016h,080h,010h,060h,010h,0ffh,0ffh,0feh,002h,0e0h,001h,0f7h,002h	; 7a4c  ......`.........
	defb 0f9h,06eh,07ah,0f9h,079h,07ah,0ffh,0feh,002h,0f8h,003h,0f9h,06eh,07ah,0f9h,079h	; 7a5c  .nz.yz......nz.y
	defb 07ah,0ffh,0e2h,001h,080h,020h,0f4h,028h,030h,040h,050h,0f6h,0fah,070h,060h,050h	; 7a6c  z.... .(0@P..p`P
	defb 070h,040h,060h,040h,040h,030h,020h,030h,030h,020h,040h,010h,050h,000h,060h,0fah	; 7a7c  p@`@@0 00 @.P.`.
	defb 0feh,002h,0e0h,001h,0feh,002h,0f8h,015h,0e2h,001h,080h,030h,090h,040h,080h,050h	; 7a8c  ...........0.@.P
	defb 080h,060h,080h,070h,0fbh,002h,094h,07ah,080h,080h,070h,090h,050h,0a0h,040h,0b0h	; 7a9c  .`.p...z..p.P.@.
	defb 030h,0c0h,030h,030h,030h,040h,030h,050h,030h,060h,030h,070h,020h,080h,020h,090h	; 7aac  0.000@0P0`0p . .
	defb 010h,0a0h,010h,0b0h,0ffh,0feh,002h,0eeh,002h,0e2h,001h,070h,050h,070h,060h,0fbh	; 7abc  ...........pPp`.
	defb 008h,0c7h,07ah,040h,050h,040h,060h,0fbh,004h,0cfh,07ah,0ffh,0feh,002h,0e2h,001h	; 7acc  ..z@P@`...z.....
	defb 0f8h,015h,0c0h,050h,0c0h,060h,0fbh,008h,0deh,07ah,040h,050h,040h,060h,0fbh,004h	; 7adc  ...P.`...z@P@`..
	defb 0e6h,07ah,0ffh,0feh,002h,0e2h,001h,0eeh,003h,083h,000h,082h,0d0h,0f4h,090h,050h	; 7aec  .z.............P
	defb 010h,0f6h,081h,0c0h,081h,090h,0fbh,004h,0feh,07ah,031h,0a0h,031h,070h,0fbh,004h	; 7afc  .........z1.1p..
	defb 006h,07bh,0ffh,0feh,002h,0e2h,001h,0f8h,019h,093h,000h,092h,0d0h,0f4h,090h,050h	; 7b0c  .{.............P
	defb 010h,0f6h,091h,0c0h,091h,090h,0fbh,004h,01eh,07bh,011h,0a0h,011h,070h,0fbh,004h	; 7b1c  .........{...p..
	defb 026h,07bh,0ffh,0feh,002h,0eeh,003h,0e2h,001h,060h,0d0h,071h,000h,081h,040h,091h	; 7b2c  &{.......`.q..@.
	defb 080h,0a2h,000h,0a3h,000h,0a3h,080h,0a3h,000h,0a2h,080h,0a2h,040h,092h,020h,092h	; 7b3c  ............@. .
	defb 000h,081h,0e0h,081h,0c0h,071h,0a0h,071h,080h,061h,060h,061h,040h,051h,020h,051h	; 7b4c  .....q.q.a`a@Q Q
	defb 000h,050h,0f0h,040h,0e0h,040h,0d0h,040h,0c0h,040h,0b0h,031h,080h,031h,060h,031h	; 7b5c  .P.@.@.@.@.1.1`1
	defb 040h,031h,020h,031h,000h,030h,0f0h,030h,0e0h,030h,0d0h,030h,0c0h,030h,0b0h,0ffh	; 7b6c  @1 1.0.0.0.0.0..
	defb 0feh,002h,0e2h,001h,0f8h,01dh,0c0h,0d0h,0c1h,000h,0c1h,040h,0c1h,080h,0c2h,000h	; 7b7c  ...........@....
	defb 0c3h,000h,0c3h,080h,0c3h,000h,0c2h,080h,0c2h,040h,0c2h,020h,0b2h,000h,0b1h,0e0h	; 7b8c  .........@. ....
	defb 0a1h,0c0h,0a1h,0a0h,091h,080h,091h,060h,081h,040h,081h,020h,071h,000h,070h,0f0h	; 7b9c  .......`.@. q.p.
	defb 060h,0e0h,060h,0d0h,050h,0c0h,050h,0b0h,011h,080h,011h,060h,011h,040h,011h,020h	; 7bac  `.`.P.P....`.@.
	defb 011h,000h,010h,0f0h,010h,0e0h,010h,0d0h,010h,0c0h,010h,0b0h,0ffh,0feh,002h,0e0h	; 7bbc  ................
	defb 002h,0feh,002h,0f8h,015h,0e2h,001h,060h,058h,060h,060h,080h,069h,0f4h,070h,078h	; 7bcc  .......`X``.i.px
	defb 080h,070h,078h,080h,088h,090h,080h,0f6h,070h,088h,060h,090h,060h,098h,060h,0a0h	; 7bdc  .px.....p.`.`.`.
	defb 050h,090h,050h,098h,050h,0a0h,040h,0a8h,040h,0b0h,030h,0b8h,030h,0c0h,020h,0c8h	; 7bec  P.P.P.@.@.0.0. .
	defb 020h,0d0h,010h,0d8h,010h,0e0h,0ffh,0feh,002h,0eeh,002h,0e0h,002h,0e2h,001h,0f8h	; 7bfc   ...............
	defb 014h,093h,000h,092h,0c0h,0f4h,080h,040h,000h,0f6h,091h,0e0h,0f4h,0c0h,0a0h,080h	; 7c0c  .......@........
	defb 060h,0f6h,092h,040h,092h,000h,091h,0e0h,0f4h,0c0h,0a0h,080h,060h,040h,0f6h,0a0h	; 7c1c  `..@........`@..
	defb 0e0h,0a1h,0c0h,0f4h,0a0h,080h,060h,040h,020h,0a0h,080h,060h,040h,020h,000h,060h	; 7c2c  ......`@ ..`@ .`
	defb 040h,020h,000h,0f6h,090h,0f0h,091h,020h,091h,000h,090h,0f0h,090h,0e0h,091h,000h	; 7c3c  @ ..... ........
	defb 090h,0f0h,090h,0e0h,090h,0d0h,090h,0f0h,090h,0e0h,090h,0d0h,090h,0c0h,090h,0e0h	; 7c4c  ................
	defb 090h,0d0h,090h,0c0h,090h,0b0h,080h,0d0h,080h,0c0h,070h,0b0h,070h,0a0h,060h,0c0h	; 7c5c  ..........p.p.`.
	defb 060h,0b0h,060h,0a0h,060h,090h,050h,0b0h,050h,0a0h,050h,090h,040h,080h,040h,0a0h	; 7c6c  `.`.`.P.P.P.@.@.
	defb 040h,090h,040h,080h,040h,070h,030h,090h,030h,080h,0ffh,0feh,002h,0e2h,001h,0f8h	; 7c7c  @.@.@p0.0.......
	defb 014h,0c3h,000h,0c2h,0c0h,0c2h,080h,0c2h,040h,0c2h,000h,0c1h,0e0h,0f4h,0c0h,0a0h	; 7c8c  ........@.......
	defb 080h,060h,0f6h,0c2h,040h,0c2h,000h,0c1h,0e0h,0f4h,0c0h,0a0h,080h,060h,040h,0f6h	; 7c9c  .`..@........`@.
	defb 0c1h,0e0h,0f4h,0c0h,0a0h,080h,060h,040h,020h,0a0h,080h,060h,040h,020h,000h,060h	; 7cac  ......`@ ..`@ .`
	defb 040h,020h,000h,0f6h,0c0h,0f0h,0c1h,020h,0c1h,000h,0c0h,0f0h,0c0h,0e0h,0c1h,000h	; 7cbc  @ ..... ........
	defb 0c0h,0f0h,0c0h,0e0h,0c0h,0d0h,0c0h,0f0h,0c0h,0e0h,0c0h,0d0h,0c0h,0c0h,0c0h,0e0h	; 7ccc  ................
	defb 0c0h,0d0h,0c0h,0c0h,0c0h,0b0h,0b0h,0d0h,0b0h,0c0h,0a0h,0b0h,0a0h,0a0h,090h,0c0h	; 7cdc  ................
	defb 090h,0b0h,080h,0a0h,080h,090h,070h,0b0h,070h,0a0h,060h,090h,060h,080h,050h,0a0h	; 7cec  ......p.p.`.`.P.
	defb 050h,090h,040h,080h,040h,070h,030h,090h,030h,080h,020h,070h,020h,060h,0ffh,0feh	; 7cfc  P.@.@p0.0. p `..
	defb 001h,0f8h,00ah,0eeh,002h,0e9h,001h,0c1h,0eah,008h,0f9h,03ah,07dh,0eah,006h,0f9h	; 7d0c  ...........:}...
	defb 04fh,07dh,0eah,003h,0f9h,04fh,07dh,0ffh,0feh,001h,0f8h,00ah,0e9h,001h,0eah,00ch	; 7d1c  O}...O}.........
	defb 0f9h,03ah,07dh,0eah,004h,0f9h,04fh,07dh,0eah,002h,0f9h,04fh,07dh,0ffh,0d3h,060h	; 7d2c  .:}...O}...O}..`
	defb 070h,080h,090h,0a0h,0b0h,0d2h,000h,010h,020h,030h,040h,050h,060h,070h,080h,090h	; 7d3c  p....... 0@P`p..
	defb 0a0h,0b0h,0fah,000h,010h,020h,030h,040h,050h,060h,070h,080h,090h,0a0h,0b0h,0fah	; 7d4c  ..... 0@P`p.....
	defb 0feh,002h,0e2h,003h,0f9h,011h,07eh,0f9h,0e5h,07dh,030h,0b0h,020h,0a0h,010h,090h	; 7d5c  ......~..}0. ...
	defb 0e2h,015h,000h,000h,0ffh,0feh,002h,0e2h,003h,0a2h,070h,0a2h,060h,0f9h,011h,07eh	; 7d6c  ..........p.`..~
	defb 0f9h,0e5h,07dh,0ffh,0feh,002h,0e1h,00ch,0e4h,01fh,00bh,009h,008h,007h,006h,004h	; 7d7c  ..}.............
	defb 002h,000h,0ffh,0feh,002h,0f8h,001h,0e2h,001h,0f9h,0f6h,07dh,0fch,002h,095h,07dh	; 7d8c  ...........}...}
	defb 0e2h,002h,0f8h,00ah,0f9h,036h,07eh,0ffh,0feh,002h,0f8h,001h,0e2h,001h,0f9h,0f6h	; 7d9c  .....6~.........
	defb 07dh,0c7h,000h,0fch,002h,0aah,07dh,0e2h,002h,0f8h,020h,0f9h,036h,07eh,0ffh,0feh	; 7dac  }.....}... .6~..
	defb 002h,0f8h,001h,0f9h,0ffh,07dh,0f8h,009h,0f9h,08fh,07eh,0ffh,0feh,002h,0f8h,00dh	; 7dbc  .....}....~.....
	defb 0e2h,002h,0f9h,0ffh,07dh,0f8h,00bh,0f9h,08fh,07eh,0ffh,0feh,002h,0e2h,002h,0c3h	; 7dcc  ....}....~......
	defb 000h,0f5h,0c4h,0c4h,0c5h,0c6h,0c7h,0f6h,0ffh,091h,030h,091h,020h,091h,010h,081h	; 7ddc  ..........0. ...
	defb 000h,070h,0f0h,060h,0e0h,050h,0d0h,040h,0c0h,0fah,0c2h,000h,0f5h,0c3h,0c4h,0c5h	; 7dec  .p.`.P.@........
	defb 0c6h,0f6h,0fah,0e2h,002h,0c4h,000h,0c4h,080h,0c5h,000h,0f5h,0c6h,0c7h,0c8h,0f6h	; 7dfc  ................
	defb 0fch,002h,0ffh,07dh,0fah,092h,050h,092h,040h,092h,030h,092h,020h,092h,010h,092h	; 7e0c  ...}..P.@.0. ...
	defb 000h,091h,0f0h,091h,0e0h,091h,0d0h,091h,0c0h,091h,0b0h,091h,0a0h,091h,090h,091h	; 7e1c  ................
	defb 080h,091h,070h,091h,060h,091h,050h,091h,040h,0fah,0b8h,000h,0f5h,0b4h,0b2h,0b1h	; 7e2c  ..p.`.P.@.......
	defb 0f6h,0b0h,080h,0b0h,03eh,0a8h,000h,0f5h,0a4h,0a2h,0a1h,0f6h,0a0h,080h,0a0h,03eh	; 7e3c  ....>..........>
	defb 098h,000h,0f5h,094h,092h,091h,0f6h,090h,080h,090h,03eh,088h,000h,0f5h,084h,082h	; 7e4c  ..........>.....
	defb 081h,0f6h,080h,080h,080h,03eh,078h,000h,0f5h,074h,072h,071h,0f6h,070h,080h,070h	; 7e5c  .....>x..trq.p.p
	defb 03eh,058h,000h,0f5h,054h,052h,051h,0f6h,050h,080h,050h,03eh,028h,000h,0f5h,024h	; 7e6c  >X..TRQ.P.P>(..$
	defb 022h,021h,0f6h,020h,080h,020h,03eh,008h,000h,0f5h,004h,002h,001h,0f6h,000h,080h	; 7e7c  "!. . >.........
	defb 000h,03eh,0fah,094h,000h,094h,080h,095h,000h,0f5h,096h,097h,098h,084h,0f6h,084h	; 7e8c  .>..............
	defb 080h,085h,000h,0f5h,086h,087h,088h,074h,0f6h,074h,080h,075h,000h,0f5h,076h,077h	; 7e9c  .......t.t.u..vw
	defb 078h,054h,0f6h,054h,080h,055h,000h,0f5h,056h,057h,058h,024h,0f6h,024h,080h,025h	; 7eac  xT.T.U..VWX$.$.%
	defb 000h,026h,0f5h,027h,028h,004h,0f6h,004h,080h,006h,000h,008h,000h,0fah,0feh,002h	; 7ebc  .&.'(...........
	defb 0eeh,002h,0e2h,001h,0a0h,0c0h,0a0h,0e0h,0a1h,000h,0a1h,020h,0a0h,080h,0f4h,090h	; 7ecc  ........... ....
	defb 0a0h,090h,0a0h,0b0h,0a0h,0f6h,090h,0b0h,080h,0c0h,080h,0b0h,070h,0c0h,070h,0d0h	; 7edc  ............p.p.
	defb 040h,090h,040h,0a0h,040h,0b0h,040h,0a0h,030h,0b0h,030h,0c0h,030h,0b0h,020h,0c0h	; 7eec  @.@.@.@.0.0.0. .
	defb 020h,0d0h,0ffh,0feh,002h,0e2h,001h,0f8h,015h,0b0h,0c0h,0b0h,0e0h,0b1h,000h,0b1h	; 7efc   ...............
	defb 020h,0f8h,008h,0b0h,080h,0f4h,090h,0a0h,090h,0a0h,0b0h,0f6h,0a0h,0a0h,0a0h,0b0h	; 7f0c   ...............
	defb 090h,0c0h,090h,0b0h,080h,0c0h,080h,0d0h,010h,090h,0f4h,0a0h,0b0h,0a0h,0b0h,0c0h	; 7f1c  ................
	defb 0b0h,0c0h,0d0h,0ffh,0feh,002h,0e2h,001h,0f9h,00dh,080h,0ffh,0feh,002h,0e2h,001h	; 7f2c  ................
	defb 000h,000h,0f9h,00dh,080h,0ffh,0feh,002h,0e0h,07eh,0e0h,060h,0ffh,0feh,002h,0f8h	; 7f3c  .........~.`....
	defb 028h,0e2h,001h,0f9h,08bh,07fh,0f9h,0fah,07fh,0fch,006h,052h,07fh,0ffh,0feh,002h	; 7f4c  (..........R....
	defb 0f8h,028h,0e2h,001h,000h,000h,0f9h,08bh,07fh,0f9h,0fah,07fh,0fch,003h,065h,07fh	; 7f5c  .(............e.
	defb 0ffh,0feh,002h,0f8h,028h,0e2h,001h,0f9h,00dh,080h,0ffh,0feh,002h,0f8h,028h,0e2h	; 7f6c  ....(.........(.
	defb 001h,000h,000h,0f9h,00dh,080h,0feh,002h,0e0h,003h,0e0h,07eh,0e0h,060h,0ffh,0a1h	; 7f7c  ...........~.`..
	defb 040h,0a1h,090h,0a1h,0f0h,0a2h,071h,0a3h,00dh,0a3h,0d0h,0a4h,0c4h,0a5h,0f5h,000h	; 7f8c  @.....q.........
	defb 000h,0fbh,003h,08bh,07fh,080h,078h,080h,0bbh,080h,0eah,081h,024h,081h,06eh,081h	; 7f9c  ......x.....$.n.
	defb 0c9h,080h,030h,084h,030h,086h,000h,0fbh,003h,0a1h,07fh,050h,078h,050h,0bbh,050h	; 7fac  ..0.0......PxP.P
	defb 0eah,051h,024h,051h,06eh,051h,0c9h,050h,030h,054h,030h,056h,000h,0fbh,003h,0b7h	; 7fbc  .Q$QnQ.P0T0V....
	defb 07fh,010h,078h,010h,0bbh,010h,0eah,011h,024h,011h,06eh,011h,0c9h,010h,030h,014h	; 7fcc  ..x.....$.n...0.
	defb 030h,016h,000h,0fbh,003h,0cdh,07fh,000h,078h,000h,0bbh,000h,0eah,001h,024h,001h	; 7fdc  0.......x.....$.
	defb 06eh,001h,0c9h,000h,030h,004h,030h,006h,000h,0fbh,003h,0e3h,07fh,0fah,000h,078h	; 7fec  n...0.0........x
	defb 000h,0bbh,000h,0eah	; 7ffc
