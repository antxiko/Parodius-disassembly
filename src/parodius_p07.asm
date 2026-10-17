; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 07 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x600f  (15 bytes)
; ======================================================================


L_6000:
	jp L_6027		;6000
L_6003:
	jp L_6048		;6003
L_6006:
	jp L_619C		;6006
L_6009:
	jp L_7C37		;6009
L_600C:
	jp L_7C53		;600c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x600f..0x6015  (6 bytes)
DATA_600F:
	defb 0c3h,05eh,081h,0c3h,06bh,081h	; 600f

; ======================================================================
; CODIGO 0x6015..0x6053  (62 bytes)
; ======================================================================


L_6015:
	jp 09bd3h		;6015
L_6018:
	jp 09be8h		;6018
L_601B:
	jp 09d08h		;601b
L_601E:
	jp 09d77h		;601e
L_6021:
	jp L_61B0		;6021
L_6024:
	jp L_61C4		;6024
L_6027:
	call 04f0dh		;6027
	call 04314h		;602a
	xor a			;602d
	ld (0e22ah),a		;602e
	ld a,001h		;6031
	ld (0e222h),a		;6033
	ld hl,00000h		;6036
	ld (0e223h),hl		;6039
	ld hl,00000h		;603c
	ld (0e216h),hl		;603f
	ld a,099h		;6042
	call L_606C		;6044
	ret			;6047
L_6048:
	call L_607C		;6048
	ld bc,(0e223h)		;604b
	ld a,c			;604f
	call 0408fh		;6050

; ----------------------------------------------------------------------
; DATOS tabla_6053: 6 destinos del despachador p00:408F (call en p07:6050, el
;   indice en A): 608A, 60D0, 60D4, 60D8, 60DC, 60FA; lo leen p07:6050 (12
;   bytes)
;   0x6053..0x605f  (12 bytes)
DATA_tabla_6053:
	defw 0608ah,060d0h,060d4h,060d8h,060dch,060fah	; 6053

; ======================================================================
; CODIGO 0x605f..0x608e  (47 bytes)
; ======================================================================


L_605F:
	ld hl,0e223h		;605f
	inc (hl)			;6062
	inc hl			;6063
	ld (hl),000h		;6064
	ret			;6066
L_6067:
	ld hl,0e224h		;6067
	inc (hl)			;606a
	ret			;606b
L_606C:
	ld hl,0e21fh		;606c
	ld (hl),03ch		;606f
	inc hl			;6071
	ld (hl),a			;6072
	ret			;6073
L_6074:
	ld hl,0e380h		;6074
	ld (hl),03ch		;6077
	inc hl			;6079
	ld (hl),a			;607a
	ret			;607b
L_607C:
	ld hl,0e380h		;607c
	dec (hl)			;607f
	ret nz			;6080
	ld (hl),03ch		;6081
	inc hl			;6083
	ld a,(hl)			;6084
	and a			;6085
	ret z			;6086
	dec a			;6087
	ld (hl),a			;6088
	ret			;6089
L_608A:
	ld a,b			;608a
	call 0408fh		;608b

; ----------------------------------------------------------------------
; DATOS tabla_608E: 4 destinos del despachador p00:408F (call en p07:608B, el
;   indice en A): 6096, 60BB, 60C1, 60CA; lo leen p07:608B (8 bytes)
;   0x608e..0x6096  (8 bytes)
DATA_tabla_608E:
	defw 06096h,060bbh,060c1h,060cah	; 608e  -> L_6096 L_60BB L_60C1 L_60CA

; ======================================================================
; CODIGO 0x6096..0x60e0  (74 bytes)
; ======================================================================


L_6096:
	call 056f9h		;6096
	ld de,07526h		;6099
	ld hl,02128h		;609c
	call 04f4eh		;609f
	ld hl,00128h		;60a2
	ld bc,00488h		;60a5
	ld a,0f0h		;60a8
	call 04f3dh		;60aa
	call L_61D8		;60ad
	ld de,06fb5h		;60b0
	ld hl,03800h		;60b3
	call 04f7fh		;60b6
	jr $-82		;60b9
L_60BB:
	call L_6201		;60bb
	ret nz			;60be
	jr $-88		;60bf
L_60C1:
	call L_6182		;60c1
	ret c			;60c4
	call L_61F7		;60c5
	jr $-97		;60c8
L_60CA:
	call L_622B		;60ca
	ret nz			;60cd
	jr $-111		;60ce
L_60D0:
	call L_614F		;60d0
	ret			;60d3
L_60D4:
	call L_614F		;60d4
	ret			;60d7
L_60D8:
	call L_614F		;60d8
	ret			;60db
L_60DC:
	ld a,b			;60dc
	call 0408fh		;60dd

; ----------------------------------------------------------------------
; DATOS tabla_60E0: 3 destinos del despachador p00:408F (call en p07:60DD, el
;   indice en A): 615B, 60E6, 60F0; lo leen p07:60DD (6 bytes)
;   0x60e0..0x60e6  (6 bytes)
DATA_tabla_60E0:
	defw 0615bh,060e6h,060f0h	; 60e0  -> L_615B L_60E6 L_60F0

; ======================================================================
; CODIGO 0x60e6..0x60fe  (24 bytes)
; ======================================================================


L_60E6:
	call L_620F		;60e6
	ret nz			;60e9
	call 09a5bh		;60ea
	jp L_6067		;60ed
L_60F0:
	call 09aeeh		;60f0
	call L_6182		;60f3
	ret c			;60f6
	jp L_605F		;60f7
L_60FA:
	ld a,b			;60fa
	call 0408fh		;60fb

; ----------------------------------------------------------------------
; DATOS tabla_60FE: 2 destinos del despachador p00:408F (call en p07:60FB, el
;   indice en A): 6102, 6140; lo leen p07:60FB (4 bytes)
;   0x60fe..0x6102  (4 bytes)
DATA_tabla_60FE:
	defw 06102h,06140h	; 60fe  -> L_6102 L_6140

; ======================================================================
; CODIGO 0x6102..0x6153  (81 bytes)
; ======================================================================


L_6102:
	call 04f0dh		;6102
	call 05478h		;6105
	call 056f9h		;6108
	ld hl,00008h		;610b
	ld bc,00120h		;610e
	ld a,0f0h		;6111
	call 00056h		;6113   ; BIOS FILVRM - Fills VRAM with value
	ld de,07526h		;6116
	ld hl,03128h		;6119
	call 04f7fh		;611c
	ld hl,01128h		;611f
	ld bc,00488h		;6122
	ld a,0f0h		;6125
	call 00056h		;6127   ; BIOS FILVRM - Fills VRAM with value
	call 054c4h		;612a
	ld de,07c15h		;612d
	call 04f5eh		;6130
	ld a,007h		;6133
	call L_7C9F		;6135
	ld a,008h		;6138
	call L_6074		;613a
	jp L_6067		;613d
L_6140:
	call L_62B1		;6140
	call 045f5h		;6143
	call L_6182		;6146
	ret c			;6149
	xor a			;614a
	ld (0e222h),a		;614b
	ret			;614e
L_614F:
	ld a,b			;614f
	call 0408fh		;6150

; ----------------------------------------------------------------------
; DATOS tabla_6153: 4 destinos del despachador p00:408F (call en p07:6150, el
;   indice en A): 615B, 616A, 6171, 617B; lo leen p07:6150 (8 bytes)
;   0x6153..0x615b  (8 bytes)
DATA_tabla_6153:
	defw 0615bh,0616ah,06171h,0617bh	; 6153  -> L_615B L_616A L_6171 L_617B

; ======================================================================
; CODIGO 0x615b..0x6190  (53 bytes)
; ======================================================================


L_615B:
	call 04f0dh		;615b
	call L_6256		;615e
	call L_61E4		;6161
	call L_6298		;6164
	jp L_6067		;6167
L_616A:
	call L_620F		;616a
	ret nz			;616d
	jp L_6067		;616e
L_6171:
	call L_6182		;6171
	ret c			;6174
	call L_61F7		;6175
	jp L_6067		;6178
L_617B:
	call L_6239		;617b
	ret nz			;617e
	jp L_605F		;617f
L_6182:
	ld a,(0e223h)		;6182
	ld de,06190h		;6185
	call 044ech		;6188
	ld hl,(0e216h)		;618b
	rst 20h			;618e
	ret			;618f

; ----------------------------------------------------------------------
; DATOS resto_6190: lo apuntan con el banco puesto p07:6185 (0x6190); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:6185 (12 bytes)
;   0x6190..0x619c  (12 bytes)
DATA_resto_6190:
	defb 0d0h,002h,0dch,005h,0f8h,007h,014h,00ah,008h,016h,070h,017h	; 6190  ..........p.

; ======================================================================
; CODIGO 0x619c..0x62a7  (267 bytes)
; ======================================================================


L_619C:
	ld de,07526h		;619c
	ld hl,02130h		;619f
	call 04f7fh		;61a2
	ld hl,00130h		;61a5
	ld bc,00488h		;61a8
	ld a,0f0h		;61ab
	jp 00056h		;61ad   ; BIOS FILVRM - Fills VRAM with value
L_61B0:
	ld de,07526h		;61b0
	ld hl,02128h		;61b3
	call 04f4eh		;61b6
	ld hl,00008h		;61b9
	ld bc,00700h		;61bc
	ld a,0f0h		;61bf
	jp 04f3dh		;61c1
L_61C4:
	ld de,07526h		;61c4
	ld hl,02928h		;61c7
	call 04f7fh		;61ca
	ld hl,00808h		;61cd
	ld bc,00700h		;61d0
	ld a,0f0h		;61d3
	jp 00056h		;61d5   ; BIOS FILVRM - Fills VRAM with value
L_61D8:
	ld hl,00008h		;61d8
	ld bc,007f8h		;61db
	xor a			;61de
	call 04f3dh		;61df
	jr L_61EE		;61e2
L_61E4:
	ld hl,01008h		;61e4
	ld bc,007f8h		;61e7
	xor a			;61ea
	call 00056h		;61eb   ; BIOS FILVRM - Fills VRAM with value
L_61EE:
	xor a			;61ee
	ld (0e300h),a		;61ef
	inc a			;61f2
	ld (0e301h),a		;61f3
	ret			;61f6
L_61F7:
	ld a,002h		;61f7
	ld (0e301h),a		;61f9
	xor a			;61fc
	ld (0e300h),a		;61fd
	ret			;6200
L_6201:
	ld c,0f0h		;6201
	ld hl,00808h		;6203
	call L_623D		;6206
	ld hl,00008h		;6209
	call L_623D		;620c
L_620F:
	ld c,0f0h		;620f
L_6211:
	ld hl,01008h		;6211
	call L_623D		;6214
	ld a,(0e203h)		;6217
	and 003h		;621a
	ret nz			;621c
	ld hl,0e300h		;621d
	ld a,(hl)			;6220
	inc a			;6221
	ld (hl),a			;6222
	cp 008h		;6223
	ret nz			;6225
	xor a			;6226
	ld (0e301h),a		;6227
	ret			;622a
L_622B:
	ld c,000h		;622b
	ld hl,00808h		;622d
	call L_623D		;6230
	ld hl,00008h		;6233
	call L_623D		;6236
L_6239:
	ld c,000h		;6239
	jr L_6211		;623b
L_623D:
	ld a,(0e300h)		;623d
	call 04085h		;6240
	ld a,(0e203h)		;6243
	and 003h		;6246
	ret nz			;6248
	ld a,c			;6249
	ld b,0d3h		;624a
	ld de,00008h		;624c
L_624F:
	call 0004dh		;624f   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;6252
	djnz L_624F		;6253
	ret			;6255
L_6256:
	ld a,(0e222h)		;6256
	cp 002h		;6259
	ld hl,06311h		;625b
	jr nz,L_6263		;625e
	ld hl,0632fh		;6260
L_6263:
	ld a,(0e223h)		;6263
	add a,a			;6266
	ld b,a			;6267
	add a,a			;6268
	add a,b			;6269
	call 04085h		;626a
	ld e,(hl)			;626d
	inc hl			;626e
	ld d,(hl)			;626f
	inc hl			;6270
	push de			;6271
	pop ix		;6272
	push hl			;6274
	call 048feh		;6275
	pop hl			;6278
	xor a			;6279
	ld (0f000h),a		;627a
	ld e,(hl)			;627d
	inc hl			;627e
	ld d,(hl)			;627f
	inc hl			;6280
	push de			;6281
	pop ix		;6282
	push hl			;6284
	call 048b7h		;6285
	pop hl			;6288
	ld a,001h		;6289
	ld (0f000h),a		;628b
	ld e,(hl)			;628e
	inc hl			;628f
	ld d,(hl)			;6290
	push de			;6291
	pop ix		;6292
	call 048b7h		;6294
	ret			;6297
L_6298:
	ld a,(0e223h)		;6298
	ld de,062a7h		;629b
	call 044ech		;629e
	ld hl,03800h		;62a1
	jp 04f7fh		;62a4

; ----------------------------------------------------------------------
; DATOS resto_62A7: lo apuntan con el banco puesto p07:629B (0x62A7); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:629B (10 bytes)
;   0x62a7..0x62b1  (10 bytes)
DATA_resto_62A7:
	defb 0b5h,06fh,032h,070h,0dah,070h,0dch,071h,029h,073h	; 62a7  .o2p.p.q)s

; ======================================================================
; CODIGO 0x62b1..0x62bf  (14 bytes)
; ======================================================================


L_62B1:
	ld c,007h		;62b1
L_62B3:
	ld hl,0e308h		;62b3
	dec (hl)			;62b6
	ret nz			;62b7
	ld (hl),c			;62b8
	ld a,(0e300h)		;62b9
	call 0408fh		;62bc

; ----------------------------------------------------------------------
; DATOS tabla_62BF: 3 destinos del despachador p00:408F (call en p07:62BC, el
;   indice en A): 62C5, 62C6, 62E4; lo leen p07:62BC (6 bytes)
;   0x62bf..0x62c5  (6 bytes)
DATA_tabla_62BF:
	defw 062c5h,062c6h,062e4h	; 62bf  -> L_62C5 L_62C6 L_62E4

; ======================================================================
; CODIGO 0x62c5..0x6317  (82 bytes)
; ======================================================================


L_62C5:
	ret			;62c5
L_62C6:
	ld a,(0e301h)		;62c6
	ld hl,07a9dh		;62c9
	add a,a			;62cc
	add a,a			;62cd
	call 04085h		;62ce
	ld de,0e302h		;62d1
	ld bc,00004h		;62d4
	ldir		;62d7
	ld hl,(0e304h)		;62d9
	ld (0e306h),hl		;62dc
	ld hl,0e300h		;62df
	inc (hl)			;62e2
	ret			;62e3
L_62E4:
	ld hl,(0e302h)		;62e4
	ld a,(hl)			;62e7
	inc hl			;62e8
	ld (0e302h),hl		;62e9
	cp 0ffh		;62ec
	jr z,L_62FF		;62ee
	cp 0feh		;62f0
	jr z,L_6304		;62f2
	ld hl,(0e304h)		;62f4
	call 0004dh		;62f7   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;62fa
	ld (0e304h),hl		;62fb
	ret			;62fe
L_62FF:
	xor a			;62ff
	ld (0e300h),a		;6300
	ret			;6303
L_6304:
	ld hl,(0e306h)		;6304
	ld de,00040h		;6307
	add hl,de			;630a
	ld (0e306h),hl		;630b
	ld (0e304h),hl		;630e
	ld a,020h		;6311
	ld (0e308h),a		;6313
	ret			;6316

; ----------------------------------------------------------------------
; DATOS resto_6317: lo apuntan con el banco puesto p07:6260 (0x632F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:6260 (609 bytes)
;   0x6317..0x6578  (609 bytes)
DATA_resto_6317:
	defb 053h,063h,080h,063h,093h,063h,06ch,063h,089h,063h,098h,063h,079h,063h,092h,063h	; 6317  Sc.c.clc.c.cyc.c
	defb 09dh,063h,053h,063h,080h,063h,093h,063h,09eh,063h,0beh,063h,0cch,063h,0bdh,063h	; 6327  .cSc.c.c.c.c.c.c
	defb 0cbh,063h,0d1h,063h,09eh,063h,0beh,063h,0cch,063h,09eh,063h,0beh,063h,0cch,063h	; 6337  .c.c.c.c.c.c.c.c
	defb 09eh,063h,0beh,063h,0cch,063h,0bdh,063h,0cbh,063h,0d1h,063h,006h,0d2h,063h,001h	; 6347  .c.c.c.c.c.c..c.
	defb 00dh,065h,006h,0f3h,063h,00bh,01ch,065h,006h,008h,064h,011h,026h,065h,006h,06ch	; 6357  .e..c..e..d.&e.l
	defb 065h,035h,074h,066h,000h,006h,030h,067h,001h,0cfh,069h,006h,0bdh,069h,06bh,0aeh	; 6367  e5tf..0g..i..ik.
	defb 06ah,000h,006h,0b1h,06ah,06fh,046h,06dh,000h,00bh,00eh,036h,003h,052h,05dh,036h	; 6377  j...joFm...6.R]6
	defb 00bh,000h,061h,066h,036h,005h,06bh,06dh,036h,002h,000h,000h,001h,006h,036h,005h	; 6387  ..af6.km6.....6.
	defb 000h,06bh,06dh,036h,002h,000h,000h,006h,0d2h,063h,001h,00dh,065h,006h,0f3h,063h	; 6397  .km6.....c..e..c
	defb 00bh,01ch,065h,006h,008h,064h,011h,026h,065h,006h,06ch,065h,035h,074h,066h,006h	; 63a7  ..e..d.&e.le5tf.
	defb 09bh,06eh,068h,077h,06fh,000h,000h,00bh,00eh,036h,003h,052h,05dh,036h,00bh,07dh	; 63b7  .nhwo....6.R]6.}
	defb 087h,036h,001h,000h,000h,001h,006h,036h,005h,000h,000h,002h,000h,086h,080h,081h	; 63c7  .6.....6........
	defb 041h,041h,021h,021h,003h,0c0h,005h,080h,002h,013h,085h,08bh,04bh,02fh,01fh,01fh	; 63d7  AA!!........K/..
	defb 005h,0ffh,084h,020h,040h,080h,0d0h,003h,080h,005h,040h,000h,002h,0ffh,085h,0e0h	; 63e7  ... @.....@.....
	defb 09fh,0e0h,0f0h,00fh,006h,0ffh,083h,0fch,0f8h,0f8h,004h,0ffh,081h,0fbh,003h,0f1h	; 63f7  ................
	defb 000h,008h,0ffh,0a3h,0d5h,0aah,0d5h,0aah,0d5h,0eah,0d5h,0eah,0ffh,080h,040h,080h	; 6407  ..............@.
	defb 040h,0a0h,040h,0a0h,0a8h,054h,0a8h,0d4h,0aah,0d4h,0aah,0d4h,0e8h,0f4h,0e8h,0f4h	; 6417  @.@..T..........
	defb 0fah,0f4h,0fah,0f4h,0ffh,0f8h,008h,005h,018h,002h,0ffh,094h,07fh,0bfh,0c7h,0c3h	; 6427  ................
	defb 0e1h,0e1h,0ffh,0ffh,0feh,0fdh,0fbh,0fbh,0f7h,0f7h,0ffh,01fh,0efh,0f7h,0f7h,0f3h	; 6437  ................
	defb 003h,0f1h,081h,0f9h,004h,0f1h,084h,0fbh,0c0h,0cfh,0cfh,004h,08fh,082h,0dfh,003h	; 6447  ................
	defb 005h,0ffh,0a3h,05fh,0fdh,0feh,0d5h,0eah,0d5h,0eah,0d5h,0aah,055h,0aah,040h,0a0h	; 6457  ..._........U.@.
	defb 040h,0a0h,040h,0a0h,040h,080h,0eah,0d5h,0eah,0d5h,0eah,0d5h,0aah,0d5h,0fah,0f5h	; 6467  @.@.@...........
	defb 0fah,0fdh,0fah,0fdh,0fah,0fdh,008h,020h,003h,00ch,002h,006h,002h,003h,099h,001h	; 6477  ....... ........
	defb 0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0efh,0efh,05fh,05fh,03fh,03fh,07fh,07fh	; 6487  ..........__??..
	defb 0e1h,0e1h,0e3h,0c3h,0c3h,087h,087h,007h,005h,0ffh,083h,00fh,030h,0c0h,005h,0ffh	; 6497  ............0...
	defb 085h,00fh,0f3h,0fch,01ch,001h,006h,0ffh,094h,055h,0aah,0d5h,0eah,0f5h,0eah,0f5h	; 64a7  .........U......
	defb 0fah,000h,080h,040h,0a0h,040h,0a0h,050h,0a0h,001h,01fh,078h,060h,004h,0c0h,090h	; 64b7  ...@.@.P...x`...
	defb 0ffh,080h,0ffh,0dfh,0efh,037h,0d7h,0e3h,0ffh,0ffh,0f8h,0e7h,0dfh,0bfh,07fh,07fh	; 64c7  .....7..........
	defb 003h,00fh,082h,087h,0c3h,003h,0e1h,002h,001h,002h,002h,004h,004h,084h,00fh,003h	; 64d7  ................
	defb 081h,081h,004h,0c0h,0a0h,0f5h,0fah,0f5h,0fah,0f5h,0fah,0f5h,0fah,050h,0a0h,050h	; 64e7  .............P.P
	defb 0a0h,050h,0a0h,050h,0a0h,0eah,0d5h,0eah,0d5h,0eah,0d5h,0eah,0d4h,0fah,0f4h,0fah	; 64f7  .P.P............
	defb 0f4h,0fah,0f4h,0e8h,0f4h,000h,002h,0b0h,006h,0f0h,008h,0b9h,008h,0f0h,004h,090h	; 6507  ................
	defb 004h,0f9h,008h,090h,000h,002h,090h,003h,098h,082h,086h,096h,011h,090h,000h,008h	; 6517  ................
	defb 090h,008h,098h,081h,088h,007h,098h,008h,086h,008h,060h,082h,099h,090h,006h,0b9h	; 6527  ..........`.....
	defb 01eh,090h,082h,080h,098h,006h,090h,082h,080h,098h,005h,090h,013h,098h,008h,086h	; 6537  ................
	defb 008h,060h,008h,090h,008h,0b9h,01dh,090h,003h,0b9h,008h,090h,002h,0b9h,006h,090h	; 6547  .`..............
	defb 010h,098h,008h,0b9h,083h,099h,0b9h,099h,015h,090h,008h,0b9h,008h,090h,010h,098h	; 6557  ................
	defb 008h,086h,008h,060h,000h,00ch,0ffh,09ch,01fh,0c0h,0ffh,00fh,0ffh,0ffh,0feh,0e7h	; 6567  ...`............
	defb 03fh	; 6577

; ======================================================================
; CODIGO 0x6578..0x65bb  (67 bytes)
; ======================================================================


L_6578:
	call m,00000h		;6578   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	rst 38h			;657b
	rst 8			;657c
	rlca			;657d
	pop hl			;657e
	call m,03f7fh		;657f
	inc bc			;6582
	rst 38h			;6583
	rst 38h			;6584
	call m,01be1h		;6585
	and 018h		;6588
	ret po			;658a
	dec bc			;658b
	rst 38h			;658c
	adc a,h			;658d
	ld a,c			;658e
	adc a,0e3h		;658f
	ret p			;6591
	ret po			;6592
	rst 38h			;6593
	rst 38h			;6594
	cp 0c7h		;6595
	ld a,0e0h		;6597
	rlca			;6599
	dec b			;659a
	rst 38h			;659b
	add a,c			;659c
	rra			;659d
	inc bc			;659e
	nop			;659f
	inc b			;65a0
	rst 38h			;65a1
	add a,e			;65a2
	cp d			;65a3
	nop			;65a4
	nop			;65a5
	ld b,0ffh		;65a6
	ld (bc),a			;65a8
	xor d			;65a9
	add a,d			;65aa
	nop			;65ab
	ret po			;65ac
	rlca			;65ad
	ret p			;65ae
	inc b			;65af
	rst 38h			;65b0
	add a,(hl)			;65b1
	nop			;65b2
	xor d			;65b3
	xor d			;65b4
	rst 38h			;65b5
	nop			;65b6
	nop			;65b7
	inc b			;65b8
	jr $+6		;65b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65bb..0x65bf  (4 bytes)
DATA_65BB:
	defb 03ch,086h,018h,081h	; 65bb

; ======================================================================
; CODIGO 0x65bf..0x65c2  (3 bytes)
; ======================================================================


L_65BF:
	jp 081e7h		;65bf

; ----------------------------------------------------------------------
; DATOS sin identificar  0x65c2..0x6fb5  (2547 bytes)
DATA_65C2:
	defb 0ffh,005h,000h,08bh,080h,05fh,02fh,050h,0d8h,027h,003h,007h,09fh,0e7h,0ffh,005h	; 65c2  ....._/P.'......
	defb 000h,0c7h,001h,0f8h,0e4h,01bh,0c9h,0c9h,080h,0c0h,0f3h,0cfh,0ffh,004h,040h,003h	; 65d2  ..............@.
	defb 083h,010h,005h,001h,020h,001h,002h,002h,006h,006h,048h,086h,0e2h,020h,002h,040h	; 65e2  .... .....H.. .@
	defb 000h,024h,070h,020h,008h,00ch,00ch,002h,044h,00eh,004h,010h,020h,060h,040h,006h	; 65f2  .$p ....D... `@.
	defb 0cfh,0c6h,040h,080h,080h,036h,01ah,006h,003h,001h,001h,018h,09ah,001h,000h,006h	; 6602  ..@..6..........
	defb 006h,081h,081h,0c2h,0cch,040h,040h,080h,080h,004h,000h,091h,030h,008h,005h,006h	; 6612  .....@@.....0...
	defb 002h,005h,00fh,00fh,0d0h,0b0h,060h,0e0h,0c0h,0a0h,0f0h,0f0h,0e0h,007h,0f0h,081h	; 6622  ......`.........
	defb 0e0h,00eh,0f0h,093h,0ffh,000h,000h,001h,002h,005h,005h,002h,001h,000h,0e0h,0f0h	; 6632  ................
	defb 0a8h,0b4h,0b4h,0a8h,050h,0e0h,0e0h,003h,040h,002h,0e0h,081h,0f0h,006h,000h,08ah	; 6642  ....P...@.......
	defb 0e0h,0f8h,0f8h,007h,007h,07fh,07fh,03fh,01fh,0ffh,004h,0f0h,094h,000h,0aah,0aah	; 6652  .......?........
	defb 0ffh,0f8h,0feh,0f4h,0beh,09ah,04ch,0feh,0feh,03fh,03fh,01fh,00fh,0ffh,0aah,0aah	; 6662  ......L..??.....
	defb 0ffh,000h,081h,098h,03eh,086h,081h,066h,00fh,086h,081h,099h,005h,010h,083h,0bah	; 6672  ....>..f........
	defb 0a9h,0a9h,005h,081h,008h,061h,083h,0bah,0a9h,098h,004h,0f8h,002h,0e8h,003h,0f8h	; 6682  .....a..........
	defb 002h,0e8h,085h,081h,085h,064h,065h,093h,006h,0b8h,08ah,085h,083h,098h,0c8h,084h	; 6692  .....de.........
	defb 081h,081h,061h,061h,098h,006h,0a8h,08eh,087h,082h,0a8h,087h,085h,081h,081h,061h	; 66a2  ..aa...........a
	defb 061h,091h,0d1h,0f1h,0d1h,0d1h,003h,091h,081h,0f1h,003h,091h,086h,061h,091h,0f1h	; 66b2  a............a..
	defb 061h,061h,0d1h,003h,0f1h,003h,0d1h,084h,0f1h,0d1h,0d1h,061h,003h,0f1h,084h,061h	; 66c2  aa.........a...a
	defb 091h,061h,061h,003h,0d1h,009h,061h,082h,0d1h,0f1h,004h,0d1h,005h,061h,009h,091h	; 66d2  .aa...a......a..
	defb 003h,061h,083h,051h,041h,051h,005h,061h,084h,051h,041h,051h,091h,014h,081h,002h	; 66e2  .a.QAQ.a.QAQ....
	defb 061h,081h,091h,003h,051h,096h,0a1h,0b1h,0f1h,0b1h,0a1h,041h,021h,051h,0a1h,0b1h	; 66f2  a...Q......A!Q..
	defb 0f1h,0b1h,0a1h,041h,071h,051h,041h,041h,071h,051h,041h,0d9h,007h,0f8h,082h,0d8h	; 6702  ...AqQAAqQA.....
	defb 087h,003h,081h,002h,061h,081h,099h,005h,061h,093h,0bah,0a9h,095h,071h,071h,0f7h	; 6712  ....a...a....qq.
	defb 074h,074h,054h,041h,051h,041h,041h,051h,041h,010h,0bah,0a9h,090h,000h,004h,000h	; 6722  ttTAQAAQA.......
	defb 084h,007h,00fh,03fh,07fh,007h,000h,081h,0e0h,006h,000h,082h,001h,00fh,006h,000h	; 6732  ...?............
	defb 082h,0b7h,087h,006h,000h,082h,0fch,0ffh,003h,000h,085h,080h,0c0h,0e0h,0f0h,0f8h	; 6742  ................
	defb 005h,000h,08ch,001h,003h,007h,000h,000h,0c0h,0f0h,0f8h,0fch,0feh,0feh,01bh,007h	; 6752  ................
	defb 000h,085h,0f8h,0fch,0fch,0feh,0feh,003h,0ffh,002h,00fh,003h,01fh,003h,03fh,002h	; 6762  ..............?.
	defb 0ffh,086h,07fh,03eh,03eh,01ch,000h,000h,003h,03fh,088h,01fh,01eh,00ch,000h,000h	; 6772  ...>>....?......
	defb 0f0h,0c0h,080h,007h,000h,081h,00fh,003h,0ffh,082h,003h,03fh,016h,0ffh,002h,003h	; 6782  ...........?....
	defb 002h,000h,081h,0f0h,003h,0ffh,081h,0f0h,007h,0ffh,082h,0e7h,0c3h,004h,0ffh,002h	; 6792  ................
	defb 00fh,005h,000h,086h,080h,0f8h,0feh,0ffh,080h,0f8h,008h,0ffh,002h,00fh,081h,001h	; 67a2  ................
	defb 004h,000h,087h,0f8h,0feh,0c0h,0f0h,0f8h,0fch,0fch,004h,0feh,08ah,01ch,07fh,01fh	; 67b2  ................
	defb 007h,003h,07fh,001h,003h,003h,03fh,004h,000h,089h,003h,00fh,03fh,0ffh,003h,00fh	; 67c2  ......?.....?...
	defb 01fh,03fh,03fh,003h,07fh,087h,038h,000h,0fch,000h,000h,001h,01fh,007h,0ffh,002h	; 67d2  .??...8.........
	defb 0f8h,085h,0c0h,000h,000h,0cfh,000h,008h,0ffh,002h,0c0h,006h,000h,081h,0f0h,007h	; 67e2  ................
	defb 0ffh,002h,03fh,004h,000h,081h,0fch,003h,0ffh,08ch,080h,0f0h,0fch,0ffh,080h,0c0h	; 67f2  ..?.............
	defb 0e0h,0c0h,0feh,0f8h,000h,000h,003h,001h,003h,003h,002h,007h,004h,003h,003h,001h	; 6802  ................
	defb 087h,000h,0ffh,07fh,03fh,01fh,007h,001h,004h,000h,081h,080h,003h,0c0h,002h,0e0h	; 6812  ....?...........
	defb 003h,0c0h,002h,080h,003h,000h,082h,00fh,003h,006h,000h,08dh,0feh,0fch,0f8h,0f0h	; 6822  ................
	defb 0e0h,0c0h,080h,000h,00fh,007h,003h,003h,001h,003h,000h,003h,0ffh,082h,0feh,0e0h	; 6832  ................
	defb 003h,000h,082h,007h,001h,00bh,000h,083h,03eh,0ffh,0fch,003h,0f0h,003h,0e0h,00ah	; 6842  ........>.......
	defb 0c0h,005h,000h,083h,0c0h,0e0h,0f0h,006h,003h,004h,007h,002h,00fh,088h,01fh,03fh	; 6852  ...............?
	defb 03fh,07fh,000h,0c0h,0f0h,0fch,003h,0ffh,084h,03fh,0fch,03fh,00fh,003h,007h,002h	; 6862  ?........?.?....
	defb 003h,085h,0f0h,0f8h,0f8h,0fch,0fch,003h,0feh,008h,0ffh,088h,000h,060h,0f8h,0fch	; 6872  .............`..
	defb 0feh,0feh,0ffh,0ffh,007h,000h,081h,0c0h,008h,0ffh,004h,000h,004h,0ffh,002h,000h	; 6882  ................
	defb 082h,001h,03fh,009h,0ffh,008h,000h,08bh,01fh,000h,000h,0e0h,01fh,0e0h,0f0h,00eh	; 6892  ..?.............
	defb 0f8h,0f8h,001h,003h,007h,002h,006h,0c4h,002h,000h,000h,03fh,07fh,07fh,041h,041h	; 68a2  ...........?..AA
	defb 063h,03eh,01ch,063h,063h,07fh,063h,063h,036h,01ch,000h,000h,0feh,0feh,00ch,018h	; 68b2  c>.cc.cc6.......
	defb 00ch,0feh,0feh,000h,01ch,036h,063h,063h,07fh,063h,003h,080h,0c0h,0f0h,0f8h,0feh	; 68c2  .....6cc.c......
	defb 00fh,03fh,0ffh,003h,007h,00fh,01fh,01fh,03fh,080h,080h,000h,000h,006h,01fh,070h	; 68d2  .?......?......p
	defb 0f8h,0fch,0feh,000h,003h,007h,00fh,00fh,01fh,01fh,03fh,000h,003h,0e0h,094h,060h	; 68e2  ..........?....`
	defb 040h,040h,000h,0f8h,0fch,0feh,0feh,07fh,03fh,03fh,01fh,0c0h,0c0h,0e0h,0f0h,0f8h	; 68f2  @@......??......
	defb 0fch,07fh,01fh,003h,000h,002h,063h,08bh,036h,01ch,000h,07fh,07fh,030h,018h,030h	; 6902  ......c.6....0.0
	defb 07fh,07fh,00fh,004h,000h,08dh,07fh,077h,063h,000h,000h,03fh,030h,030h,03eh,030h	; 6912  .......wc..?00>0
	defb 0c0h,000h,041h,003h,049h,002h,07fh,002h,0c0h,085h,000h,063h,077h,07fh,00bh,003h	; 6922  ..A.I......cw...
	defb 003h,004h,000h,084h,001h,00fh,03fh,07fh,004h,000h,082h,0f8h,007h,005h,000h,098h	; 6932  ......?.........
	defb 03eh,0c1h,037h,0cdh,0f2h,0c0h,00fh,03fh,0ffh,080h,0e0h,0fch,0dfh,0fch,0f0h,0c0h	; 6942  >.7....?........
	defb 000h,000h,01ch,03eh,0fah,0f8h,0ffh,03fh,005h,000h,082h,0f8h,0e0h,006h,000h,083h	; 6952  ...>...?........
	defb 019h,006h,001h,005h,000h,0a8h,0dfh,0aah,055h,082h,070h,00fh,000h,000h,0fch,0ffh	; 6962  ........U.p.....
	defb 0bfh,0eeh,055h,000h,0ffh,000h,02dh,0c3h,0fch,0ffh,02dh,056h,000h,0ffh,00fh,05fh	; 6972  ..U...-...-V..._
	defb 007h,0ffh,0eah,050h,00fh,0f0h,0fah,0eah,0f4h,054h,088h,070h,080h,000h,008h,007h	; 6982  ...P.....T.p....
	defb 003h,000h,085h,080h,0c0h,0e0h,0f0h,0fch,006h,000h,084h,0c0h,0f0h,000h,0f0h,006h	; 6992  ................
	defb 0ffh,002h,000h,096h,01eh,07fh,0f9h,01fh,00fh,006h,01ch,03eh,063h,041h,041h,07fh	; 69a2  ...........>cAA.
	defb 07fh,000h,067h,06eh,07ch,066h,063h,063h,07eh,000h,000h,090h,01ch,03eh,063h,041h	; 69b2  ..gn|fcc~....>cA
	defb 041h,07fh,07fh,000h,067h,06eh,07ch,066h,063h,063h,07eh,000h,000h,076h,0e0h,002h	; 69c2  A...gn|fcc~..v..
	defb 0feh,005h,0ffh,081h,0eeh,004h,000h,004h,0eeh,008h,0ffh,081h,0feh,007h,0e0h,002h	; 69d2  ................
	defb 0feh,008h,0f0h,005h,0feh,00ah,0e0h,00bh,0feh,008h,0e0h,00ah,0feh,005h,0e0h,003h	; 69e2  ................
	defb 0feh,009h,0e0h,00ah,0feh,081h,0e0h,00ch,0feh,005h,0e0h,00ah,0feh,005h,0e0h,00bh	; 69f2  ................
	defb 0feh,009h,0e0h,008h,0feh,004h,0e0h,056h,090h,031h,096h,002h,090h,007h,096h,020h	; 6a02  .......V.1.....
	defb 060h,020h,080h,005h,098h,003h,080h,08ah,096h,0a9h,096h,096h,0a9h,096h,096h,0a9h	; 6a12  ` ..............
	defb 0e6h,0e6h,006h,0f6h,083h,060h,0a0h,0a0h,01ch,0a6h,081h,0a9h,005h,060h,009h,086h	; 6a22  .....`.......`..
	defb 002h,098h,004h,060h,004h,086h,002h,090h,007h,060h,002h,0e6h,005h,0f6h,004h,096h	; 6a32  ...`.....`......
	defb 004h,090h,006h,098h,002h,090h,003h,080h,00ch,0a8h,005h,080h,00ah,0a8h,002h,080h	; 6a42  ................
	defb 004h,0a6h,002h,0a8h,003h,086h,003h,0a6h,004h,0a9h,006h,0f8h,002h,0d8h,005h,0f8h	; 6a52  ................
	defb 003h,0fdh,004h,0f8h,085h,0fdh,0d0h,0f0h,0d0h,086h,003h,098h,002h,0f9h,002h,0d0h	; 6a62  ................
	defb 005h,090h,084h,0f0h,0d0h,0d0h,098h,007h,090h,081h,080h,007h,090h,00bh,0d0h,005h	; 6a72  ................
	defb 070h,082h,0d0h,0ddh,003h,0d0h,003h,070h,003h,0d0h,081h,0ddh,003h,0d0h,089h,070h	; 6a82  p......p.......p
	defb 0fdh,0d0h,0d0h,0ddh,0d0h,0d0h,070h,070h,004h,0d0h,004h,070h,008h,090h,008h,060h	; 6a92  ......pp...p...`
	defb 010h,080h,004h,0f0h,084h,0f7h,0f0h,0f0h,070h,010h,0a8h,000h,010h,0a8h,000h,085h	; 6aa2  ........p.......
	defb 0a8h,0c0h,07ch,01ch,007h,003h,000h,08ah,0f9h,0f1h,0e2h,094h,080h,040h,081h,000h	; 6ab2  ..|..........@..
	defb 0a6h,056h,003h,00ch,083h,038h,0e1h,087h,003h,010h,089h,0a0h,040h,080h,080h,000h	; 6ac2  .V...8......@...
	defb 010h,010h,0e0h,080h,004h,000h,002h,001h,082h,002h,01ch,003h,000h,08eh,08fh,018h	; 6ad2  ................
	defb 018h,070h,020h,020h,060h,0c0h,000h,013h,0ech,0b9h,0c7h,080h,003h,000h,084h,080h	; 6ae2  .p  `...........
	defb 040h,040h,080h,004h,000h,084h,090h,082h,044h,038h,004h,000h,0b7h,0cah,0c9h,081h	; 6af2  @@......D8......
	defb 089h,031h,0c2h,01ch,0e0h,03ch,0c0h,0c0h,080h,002h,01ch,0e0h,080h,040h,000h,024h	; 6b02  .1...<.......@.$
	defb 080h,000h,024h,000h,002h,0d0h,080h,048h,080h,090h,000h,080h,000h,000h,020h,000h	; 6b12  ..$....H...... .
	defb 090h,0c0h,0a0h,0c4h,080h,0c8h,040h,0a0h,040h,0a0h,048h,020h,0c0h,000h,002h,000h	; 6b22  ......@.@.H ....
	defb 000h,040h,000h,022h,009h,000h,010h,0ffh,006h,000h,09ah,080h,0e0h,00fh,00fh,007h	; 6b32  .@."............
	defb 003h,001h,001h,003h,007h,000h,01ch,032h,022h,039h,032h,00ch,0ffh,0fch,0e0h,000h	; 6b42  .......2"92.....
	defb 000h,001h,003h,003h,007h,004h,000h,08ch,001h,003h,003h,007h,007h,00fh,01fh,01fh	; 6b52  ................
	defb 03fh,03fh,07fh,07fh,003h,000h,004h,001h,005h,003h,004h,007h,003h,000h,085h,001h	; 6b62  ??..............
	defb 003h,007h,00fh,01fh,006h,000h,096h,001h,007h,007h,00fh,00fh,01fh,03eh,07fh,0fah	; 6b72  .............>..
	defb 0ech,007h,00fh,03fh,0e8h,0feh,0a0h,0eah,0b4h,048h,0a0h,000h,0c9h,007h,000h,081h	; 6b82  ...?.....H......
	defb 0d0h,008h,000h,082h,060h,01eh,004h,000h,0eah,003h,00fh,01fh,01fh,00fh,007h,01fh	; 6b92  ....`...........
	defb 03bh,0feh,0d8h,0fdh,070h,0dbh,0ech,050h,0a4h,059h,020h,080h,001h,01fh,01fh,0f0h	; 6ba2  ....p..P.Y .....
	defb 0f8h,0f8h,078h,018h,000h,000h,004h,090h,040h,0a0h,042h,0a0h,0fch,0ffh,0ffh,09fh	; 6bb2  ..x.....@.B.....
	defb 03fh,0ffh,0feh,0feh,0f0h,0c0h,080h,03fh,03eh,03eh,03ch,03ch,038h,018h,0b7h,047h	; 6bc2  ?......?>><<8..G
	defb 007h,08fh,000h,000h,0c8h,07fh,07fh,03fh,07fh,0fch,0d2h,0e8h,0d4h,0f0h,0a8h,0dch	; 6bd2  .......?........
	defb 0aah,0d0h,0a4h,0d9h,06ah,0b7h,06fh,0eah,0d0h,0c8h,080h,050h,080h,000h,040h,0eah	; 6be2  ....j.o....P..@.
	defb 0edh,0d6h,0e8h,0feh,0ach,0feh,0feh,0f4h,0f2h,0a8h,0f0h,0a4h,0c0h,050h,080h,0a0h	; 6bf2  .............P..
	defb 0c9h,0feh,080h,004h,0c0h,002h,000h,08bh,001h,003h,00fh,03fh,00fh,007h,0f6h,003h	; 6c02  ...........?....
	defb 007h,00fh,00fh,003h,01fh,003h,0ffh,093h,0e0h,0f0h,0e8h,0b1h,0d4h,0e8h,042h,090h	; 6c12  ..............B.
	defb 040h,000h,000h,040h,000h,0fbh,0dfh,00fh,01fh,03fh,03fh,003h,07fh,08fh,001h,007h	; 6c22  @..@.....??.....
	defb 0feh,0f8h,0e0h,080h,001h,00fh,0f0h,0e4h,091h,044h,0feh,0ffh,0f5h,004h,000h,090h	; 6c32  .........D......
	defb 007h,07ch,0f4h,0b0h,080h,07eh,07fh,07dh,0f7h,0feh,0fah,0f5h,0c4h,07eh,00dh,003h	; 6c42  .|...~.}.....~..
	defb 004h,000h,084h,007h,003h,003h,001h,004h,000h,085h,00fh,07fh,080h,09fh,0f0h,003h	; 6c52  ................
	defb 000h,084h,00fh,0ffh,07fh,0c0h,005h,000h,084h,006h,01ah,034h,028h,008h,000h,084h	; 6c62  ...........4(...
	defb 001h,003h,007h,007h,003h,00fh,081h,007h,003h,001h,0a0h,0f0h,087h,01eh,03eh,07ch	; 6c72  ..............>|
	defb 060h,0f8h,0d0h,0c4h,0c4h,088h,0fch,0feh,0bch,028h,0e8h,074h,0fah,070h,07eh,098h	; 6c82  `........(.t.p~.
	defb 0c0h,0b0h,03eh,000h,000h,080h,0e0h,0a0h,0d0h,08ch,0c4h,005h,000h,085h,03eh,070h	; 6c92  ..>...........>p
	defb 0d8h,000h,001h,004h,003h,09ah,001h,000h,03ch,07eh,016h,003h,07eh,03eh,07eh,03ch	; 6ca2  ........<~..~>~<
	defb 0c3h,0e0h,074h,0b8h,0a1h,087h,078h,000h,018h,03ch,072h,0f2h,0e1h,0a3h,04ch,030h	; 6cb2  ..t...x..<r...L0
	defb 005h,000h,083h,03eh,070h,0c0h,004h,000h,093h,03ch,072h,0f9h,059h,0f4h,0e0h,080h	; 6cc2  ...>p....<r.Y...
	defb 0fch,0e0h,0f3h,0f8h,0c0h,0f8h,0f4h,0a0h,0d2h,080h,050h,080h,003h,000h,083h,010h	; 6cd2  ..........P.....
	defb 038h,010h,003h,000h,086h,004h,002h,009h,026h,014h,008h,003h,000h,092h,071h,04ah	; 6ce2  8.......&.....qJ
	defb 049h,048h,048h,070h,000h,0c0h,020h,020h,058h,080h,040h,000h,003h,007h,003h,001h	; 6cf2  IHHp..  X.@.....
	defb 007h,000h,085h,002h,004h,00ch,00eh,006h,005h,000h,088h,07eh,089h,0d0h,00eh,00ch	; 6d02  ...........~....
	defb 058h,0a1h,07eh,009h,000h,086h,080h,0c0h,0e0h,020h,040h,080h,005h,000h,081h,007h	; 6d12  X.~...... @.....
	defb 004h,00fh,097h,006h,00dh,007h,0d0h,0e8h,062h,098h,041h,0f6h,08ch,003h,0a0h,0f0h	; 6d22  ........b.A.....
	defb 0d0h,0d0h,0b0h,0d0h,090h,0a0h,00ch,01eh,01eh,00ch,006h,000h,086h,007h,00fh,01fh	; 6d32  ................
	defb 03fh,03ch,064h,000h,083h,086h,098h,098h,056h,061h,003h,081h,002h,061h,086h,081h	; 6d42  ?<d.....Va...a..
	defb 061h,051h,041h,041h,071h,003h,041h,081h,051h,020h,041h,018h,000h,006h,0f1h,002h	; 6d52  aQAAq.A.Q A.....
	defb 0e1h,004h,0f1h,002h,091h,08ch,0f1h,091h,081h,091h,0f1h,091h,081h,081h,061h,011h	; 6d62  ..............a.
	defb 081h,091h,041h,051h,084h,054h,051h,054h,051h,003h,041h,019h,071h,002h,051h,002h	; 6d72  ..AQ.TQTQ.A.q.Q.
	defb 041h,004h,051h,082h,054h,051h,008h,054h,002h,0e4h,081h,0f1h,007h,0e1h,006h,041h	; 6d82  A.Q.TQ.T.......A
	defb 003h,0e1h,003h,0f1h,081h,0feh,005h,0f5h,086h,0f4h,0f5h,0f4h,0f5h,0f4h,0f4h,004h	; 6d92  ................
	defb 041h,004h,054h,083h,065h,051h,051h,01ah,054h,082h,051h,054h,003h,051h,00ah,041h	; 6da2  A.T.eQQ.T.QT.Q.A
	defb 004h,064h,081h,084h,005h,064h,084h,065h,086h,098h,054h,007h,0f5h,004h,0e5h,002h	; 6db2  .d...d.e..T.....
	defb 051h,002h,041h,081h,051h,009h,041h,007h,064h,002h,086h,087h,061h,081h,081h,091h	; 6dc2  Q.A.Q.A.d...a...
	defb 051h,051h,075h,003h,054h,003h,041h,005h,071h,002h,051h,082h,041h,084h,006h,041h	; 6dd2  QQu.T.A.q.Q.A..A
	defb 084h,051h,054h,051h,051h,005h,071h,003h,051h,005h,071h,002h,065h,002h,098h,004h	; 6de2  .QTQQ.q.Q.q.e...
	defb 091h,083h,086h,081h,098h,006h,091h,083h,0f1h,091h,081h,004h,061h,006h,071h,081h	; 6df2  ............a.q.
	defb 0e1h,005h,0f1h,002h,091h,002h,061h,006h,0f9h,08dh,098h,091h,086h,098h,098h,086h	; 6e02  ......a.........
	defb 081h,081h,061h,086h,0f8h,0f9h,0f9h,004h,098h,081h,086h,005h,091h,083h,081h,061h	; 6e12  ..a............a
	defb 061h,006h,0f1h,082h,0f6h,098h,004h,0f1h,006h,091h,002h,098h,002h,086h,002h,061h	; 6e22  a..............a
	defb 083h,0f8h,098h,086h,005h,061h,088h,091h,0f1h,091h,091h,081h,081h,061h,061h,006h	; 6e32  .....a.......aa.
	defb 0f1h,082h,0f6h,098h,005h,0f1h,08dh,091h,081h,061h,086h,098h,098h,086h,086h,061h	; 6e42  .........a.....a
	defb 081h,081h,041h,051h,008h,041h,082h,0a1h,0f1h,01bh,0a1h,002h,071h,081h,0f1h,006h	; 6e52  ..AQ.A......q...
	defb 0e1h,006h,0f1h,081h,071h,006h,0f1h,086h,0f7h,075h,075h,0e4h,0e1h,0e4h,00bh,0e1h	; 6e62  ....q....uu.....
	defb 084h,041h,0e1h,041h,0e1h,007h,071h,084h,051h,071h,0f1h,051h,003h,0f1h,083h,0f5h	; 6e72  .A.A..q.Qq.Q....
	defb 054h,0f5h,005h,0e4h,08bh,041h,051h,041h,041h,0e1h,051h,0e1h,041h,0b1h,0b1h,0a1h	; 6e82  T....AQAA.Q.A...
	defb 008h,091h,002h,0f1h,083h,091h,0f8h,0f8h,000h,081h,001h,003h,003h,003h,007h,081h	; 6e92  ................
	defb 00fh,003h,000h,086h,018h,03ch,03ch,018h,000h,030h,003h,070h,008h,0e0h,003h,070h	; 6ea2  .....<<..0.p...p
	defb 081h,030h,003h,00fh,004h,01fh,08ah,03fh,002h,004h,00ch,00ch,01eh,01eh,09eh,073h	; 6eb2  .0.....?.......s
	defb 080h,003h,0c0h,003h,0e0h,004h,0f0h,004h,0f8h,096h,0fch,000h,0c0h,0c0h,03fh,0ffh	; 6ec2  ..............?.
	defb 004h,0fbh,000h,0c0h,0cch,00ch,0f3h,020h,0dfh,0ffh,0ffh,040h,0bfh,006h,006h,0f9h	; 6ed2  ....... ...@....
	defb 009h,0ffh,002h,001h,082h,038h,080h,006h,000h,086h,018h,03ch,07eh,07eh,07fh,07fh	; 6ee2  .....8.....<~~..
	defb 003h,0ffh,006h,0fdh,0b9h,0ddh,0dfh,0ddh,0ddh,0d9h,098h,088h,088h,0ffh,0f6h,0f5h	; 6ef2  ................
	defb 0eeh,0f0h,0e6h,0e5h,0f6h,0f5h,0f1h,07fh,0b1h,015h,0d1h,07fh,0fbh,011h,01dh,0b0h	; 6f02  ................
	defb 01ah,050h,01fh,058h,01ah,058h,0ffh,00fh,0afh,01fh,0afh,0afh,08fh,0bfh,0ffh,0ffh	; 6f12  .P.X.X..........
	defb 0fbh,0fbh,0f7h,0afh,09fh,08fh,0fch,0f8h,0e0h,001h,007h,0ffh,000h,0c0h,005h,0ffh	; 6f22  ................
	defb 0a7h,0fah,0bfh,07fh,0d5h,0aah,0d5h,0eah,0d5h,0eah,0f5h,0eah,0f5h,0fah,0f5h,0eah	; 6f32  ................
	defb 0f5h,0eah,0d5h,0eah,040h,0a0h,050h,0a0h,050h,0a0h,050h,0a0h,0aah,0d5h,0eah,0d5h	; 6f42  ....@.P.P.P.....
	defb 0eah,0d5h,0eah,0d5h,010h,003h,007h,04fh,003h,00fh,099h,027h,000h,0c4h,0e0h,0f0h	; 6f52  .......O...'....
	defb 0f0h,0d0h,0d2h,0a0h,003h,000h,003h,000h,003h,000h,003h,001h,0c0h,000h,0c0h,000h	; 6f62  ................
	defb 0c0h,000h,0c0h,080h,000h,081h,0b9h,02eh,0f9h,081h,097h,004h,0f9h,00ch,0e9h,003h	; 6f72  ................
	defb 0f9h,002h,098h,082h,0f9h,098h,004h,0f9h,082h,098h,0f9h,003h,098h,084h,0f9h,098h	; 6f82  ................
	defb 0f9h,0f9h,00ah,098h,00bh,0b9h,003h,0f9h,005h,0fbh,081h,0f7h,00dh,0feh,081h,0e9h	; 6f92  ................
	defb 02eh,091h,022h,098h,008h,086h,00ah,0f1h,007h,0e1h,005h,0a1h,083h,091h,0a1h,0e1h	; 6fa2  ..".............
	defb 007h,091h,000h	; 6fb2

; ----------------------------------------------------------------------
; DATOS rachas_6FB5: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:60B6 (125 bytes)
;   0x6fb5..0x7032  (125 bytes)
DATA_rachas_6FB5:
	defb 04fh,000h,082h,02eh,02fh,01eh,000h,082h,030h,031h,055h,000h,095h,05dh,044h,04bh	; 6fb5  O.../...01U..]DK
	defb 025h,06dh,06eh,067h,03ah,04bh,000h,04ah,03bh,03dh,041h,058h,032h,037h,05fh,04ah	; 6fc5  %mng:K.J.=AX27_J
	defb 055h,026h,04dh,000h,091h,084h,045h,03dh,044h,06dh,06eh,04bh,025h,069h,046h,033h	; 6fd5  U&M...E=DmnK%iF3
	defb 046h,054h,05fh,057h,059h,054h,034h,000h,088h,043h,05ch,034h,025h,085h,03dh,033h	; 6fe5  FT_WYT4..C\4%.=3
	defb 026h,036h,000h,08ah,03fh,055h,037h,044h,025h,06dh,06eh,03bh,040h,064h,035h,000h	; 6ff5  &6..?U7D%mn.@d5.
	defb 08ch,032h,041h,058h,03dh,033h,000h,06fh,070h,06eh,071h,07fh,05eh,032h,000h,090h	; 7005  .2AX=3.opnq.^2..
	defb 086h,033h,043h,06ch,03dh,044h,03dh,050h,033h,057h,05fh,049h,05fh,037h,058h,026h	; 7015  .3Cl=D=P3W_I_7X&
	defb 05dh,000h,087h,074h,075h,04ah,087h,088h,057h,059h,064h,000h,000h	; 7025  ]..tuJ..WYd..

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7032..0x73ff  (973 bytes)
DATA_7032:
	defb 07fh,000h,07fh,000h,00ah,000h,082h,001h,002h,004h,011h,08ah,00dh,011h,011h,010h	; 7032  ................
	defb 011h,012h,013h,014h,015h,005h,010h,000h,090h,003h,004h,016h,017h,018h,019h,01ah	; 7042  ................
	defb 00bh,00eh,01bh,01ch,01dh,01eh,01fh,020h,021h,010h,000h,090h,008h,009h,022h,023h	; 7052  ....... !....."#
	defb 024h,025h,011h,026h,027h,011h,028h,029h,01eh,01fh,020h,021h,010h,000h,090h,006h	; 7062  $%.&'.().. !....
	defb 007h,02bh,02ch,02dh,02eh,02fh,00ch,00fh,030h,011h,031h,032h,033h,034h,00ah,07fh	; 7072  .+,-./..0.1234..
	defb 000h,00fh,000h,089h,05dh,044h,04bh,000h,074h,075h,067h,03eh,026h,037h,000h,098h	; 7082  ....]DK.tug>&7..
	defb 05dh,044h,04ah,03dh,089h,045h,04bh,000h,029h,08bh,045h,08ch,08dh,06fh,070h,06eh	; 7092  ]DJ=.EK.).E..opn
	defb 071h,078h,02ch,02ah,000h,067h,03eh,026h,028h,000h,091h,08eh,08fh,05eh,090h,03dh	; 70a2  qx,*.g>&(....^.=
	defb 046h,064h,058h,000h,033h,05ch,05fh,046h,091h,04ah,092h,047h,02fh,000h,096h,029h	; 70b2  FdX.3\_F.J.G/..)
	defb 08bh,02ah,000h,042h,061h,02ch,054h,05fh,05eh,000h,032h,041h,035h,045h,059h,050h	; 70c2  .*.Ba,T_^.2A5EYP
	defb 05fh,04ah,067h,03eh,026h,024h,000h,000h,07fh,000h,009h,000h,086h,001h,00fh,011h	; 70d2  _Jg>&$..........
	defb 013h,016h,002h,005h,000h,084h,003h,004h,005h,002h,011h,000h,090h,01bh,010h,012h	; 70e2  ................
	defb 014h,017h,019h,006h,000h,000h,007h,01ch,01eh,020h,022h,024h,008h,00fh,000h,091h	; 70f2  ......... "$....
	defb 030h,03bh,000h,000h,009h,018h,01ah,00ah,000h,000h,00bh,01dh,01fh,021h,023h,015h	; 7102  0............!#.
	defb 025h,00eh,000h,083h,026h,031h,038h,005h,000h,085h,00ch,000h,000h,00dh,00eh,013h	; 7112  %...&18.........
	defb 000h,084h,061h,032h,039h,062h,00dh,000h,083h,04ah,037h,029h,00ch,000h,085h,027h	; 7122  ..a29b...J7)...'
	defb 041h,044h,042h,03ah,00bh,000h,084h,067h,043h,034h,066h,00dh,000h,086h,028h,036h	; 7132  ADB:...gC4f...(6
	defb 033h,045h,047h,063h,006h,000h,087h,068h,049h,04bh,039h,039h,035h,02ah,00eh,000h	; 7142  3EGc...hIK995*..
	defb 093h,02bh,04ch,048h,03ch,03ch,064h,04eh,050h,03dh,03eh,069h,06bh,06ch,052h,046h	; 7152  .+LH<<dNP=>iklRF
	defb 053h,02ch,000h,065h,00ch,000h,091h,06ah,000h,02dh,04dh,06dh,06eh,051h,03fh,03fh	; 7162  S,.e...j.-MmnQ??
	defb 040h,04fh,054h,055h,056h,057h,02eh,058h,012h,000h,083h,02fh,059h,05ah,005h,000h	; 7172  @OTUVW.X.../YZ..
	defb 087h,05bh,05ch,05dh,05eh,05fh,060h,065h,04dh,000h,091h,05dh,044h,04ah,093h,094h	; 7182  .[\]^_`eM..]DJ..
	defb 04bh,000h,029h,06dh,06eh,02ah,000h,033h,034h,049h,05fh,026h,02fh,000h,093h,02ch	; 7192  K.)mn*.34I_&/..,
	defb 095h,03ah,05fh,053h,033h,06fh,070h,06eh,071h,072h,073h,06eh,03dh,044h,03bh,03ch	; 71a2  .:_S3opnqrsn=D.<
	defb 035h,041h,02dh,000h,091h,05dh,044h,04ah,08bh,05eh,000h,096h,097h,068h,086h,033h	; 71b2  5A-..]DJ.^...h.3
	defb 043h,06ch,03dh,057h,05ah,026h,02fh,000h,08eh,04fh,05fh,050h,000h,098h,03ch,05bh	; 71c2  Cl=WZ&/..O_P..<[
	defb 04eh,05fh,055h,063h,042h,060h,027h,02ch,000h,000h,07fh,000h,005h,000h,088h,07bh	; 71d2  N_UcB`',.......{
	defb 07fh,000h,000h,081h,000h,000h,07bh,004h,000h,08bh,0adh,084h,0b0h,0b1h,070h,071h	; 71e2  ......{.......pq
	defb 072h,085h,000h,0b7h,077h,009h,000h,084h,080h,082h,07bh,083h,006h,000h,08ch,0b8h	; 71f2  r...w.....{.....
	defb 000h,000h,0afh,0b2h,07ah,074h,075h,000h,08ch,0a7h,090h,00dh,000h,084h,07bh,080h	; 7202  ....ztu.......{.
	defb 000h,0bdh,004h,000h,08ah,0cbh,0b3h,000h,06fh,076h,000h,0b8h,08bh,093h,07eh,00ch	; 7212  ........ov....~.
	defb 000h,095h,081h,000h,000h,081h,07bh,07bh,07fh,000h,0adh,0b5h,0bbh,079h,082h,000h	; 7222  ......{{.....y..
	defb 085h,000h,087h,09ah,094h,096h,083h,00bh,000h,081h,0b6h,004h,000h,090h,081h,07bh	; 7232  ...............{
	defb 07fh,080h,07bh,078h,0adh,000h,082h,000h,000h,088h,0a1h,097h,0a2h,095h,00dh,000h	; 7242  ..{x............
	defb 084h,0aeh,0c3h,0c5h,07fh,004h,000h,08ch,0b8h,000h,000h,0b9h,0bah,089h,09dh,098h	; 7252  ................
	defb 09ch,0a4h,09fh,07dh,00ah,000h,096h,080h,000h,0c7h,0c8h,0c9h,000h,000h,085h,000h	; 7262  ...}............
	defb 000h,07fh,000h,0b5h,0bbh,079h,08ah,09bh,099h,0a0h,0a5h,0a8h,07ch,00ch,000h,084h	; 7272  .....y......|...
	defb 0c1h,0c4h,0c6h,0adh,004h,000h,08bh,0b9h,080h,000h,078h,000h,0aah,0abh,0ach,086h	; 7282  ..........x.....
	defb 08eh,0bch,00ah,000h,083h,082h,000h,0cah,004h,000h,08eh,082h,000h,0bdh,000h,0b7h	; 7292  ................
	defb 073h,000h,0b8h,000h,000h,0bfh,0c0h,08dh,0a3h,010h,000h,084h,082h,000h,000h,080h	; 72a2  s...............
	defb 004h,000h,087h,0adh,000h,000h,0beh,092h,0a6h,09eh,00dh,000h,081h,0bdh,004h,000h	; 72b2  ................
	defb 081h,082h,004h,000h,081h,082h,004h,000h,085h,0c2h,000h,0a9h,08fh,091h,02dh,000h	; 72c2  ..............-.
	defb 093h,040h,04ah,06dh,06eh,064h,000h,069h,034h,055h,058h,099h,09ah,091h,09bh,047h	; 72d2  .@Jmnd.i4UX....G
	defb 09ch,09dh,09eh,05eh,02dh,000h,093h,037h,050h,035h,025h,09eh,09fh,092h,04ah,08bh	; 72e2  ...^-..7P5%...J.
	defb 05eh,034h,06ah,063h,045h,05ah,058h,03dh,033h,026h,02dh,000h,092h,040h,034h,033h	; 72f2  ^4jcEZX=3&-..@43
	defb 034h,041h,058h,0a1h,0a2h,04ah,09eh,09fh,092h,04ah,06fh,076h,077h,073h,027h,02eh	; 7302  4AX..J...Jovws'.
	defb 000h,092h,032h,05bh,04bh,069h,046h,033h,0a3h,035h,044h,054h,06dh,06eh,04ah,0a4h	; 7312  ..2[KiF3.5DTmnJ.
	defb 0c7h,055h,068h,026h,028h,000h,000h,07fh,000h,02eh,000h,086h,061h,060h,000h,000h	; 7322  .Uh&(.......a`..
	defb 055h,056h,016h,000h,081h,04bh,003h,000h,081h,062h,004h,000h,081h,057h,004h,000h	; 7332  UV...K...b...W..
	defb 081h,04bh,010h,000h,090h,04ah,04ch,000h,000h,05dh,035h,035h,063h,058h,035h,035h	; 7342  .K...JL..]55cX55
	defb 052h,000h,000h,04ah,04ch,00fh,000h,092h,048h,049h,04ah,04bh,000h,05fh,03eh,03eh	; 7352  R..JL...HIJK._>>
	defb 064h,059h,03eh,03eh,054h,000h,048h,049h,04ah,04bh,00fh,000h,091h,04dh,04eh,04fh	; 7362  dY>>T.HIJK...MNO
	defb 05eh,03ah,03ah,042h,046h,044h,042h,03ah,03ah,053h,000h,04dh,04eh,04fh,00fh,000h	; 7372  ^::BFDB::S.MNO..
	defb 090h,050h,051h,000h,05fh,03eh,03eh,043h,047h,045h,043h,03eh,03eh,054h,000h,050h	; 7382  .PQ._>>CGEC>>T.P
	defb 051h,010h,000h,090h,066h,05bh,05eh,03bh,03ch,037h,03dh,039h,036h,039h,037h,038h	; 7392  Q...f[^.<7=96978
	defb 039h,053h,066h,05bh,00eh,000h,002h,03fh,083h,05ch,067h,065h,00ah,041h,085h,05ah	; 73a2  9Sf[...?.\ge.A.Z
	defb 05ch,067h,03fh,03fh,06ch,000h,08fh,040h,046h,033h,046h,05dh,03ah,068h,025h,05dh	; 73b2  \g??l..@F3F]:h%]
	defb 044h,05eh,04dh,039h,053h,041h,031h,000h,08dh,006h,092h,04ah,079h,07ah,02ch,079h	; 73c2  D^M9SA1....Jyz,y
	defb 07bh,07ch,07dh,074h,02ch,064h,033h,000h,08dh,09eh,09fh,092h,04ah,08bh,05eh,045h	; 73d2  {|}t,d3.....J.^E
	defb 059h,054h,069h,03eh,041h,053h,033h,000h,091h,099h,09ah,091h,09bh,047h,0a7h,03ah	; 73e2  YTi>AS3......G.:
	defb 044h,025h,0a8h,06bh,0a9h,063h,041h,05fh,055h,026h,029h,000h,000h	; 73f2  D%.k.cA_U&)..

; ----------------------------------------------------------------------
; DATOS rachas_73FF: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p08:9AEB (295 bytes)
;   0x73ff..0x7526  (295 bytes)
DATA_rachas_73FF:
	defb 0a8h,000h,007h,000h,007h,03dh,07dh,07eh,06dh,07ah,03ah,03dh,01eh,007h,018h,037h	; 73ff  .....=}~mz:=...7
	defb 06dh,000h,0e0h,000h,0e0h,0bch,0beh,07eh,0b6h,05eh,05ch,0bch,078h,0e0h,008h,06ch	; 740f  m......~.^\.x..l
	defb 0b6h,000h,000h,01fh,078h,0c0h,080h,000h,010h,00ah,000h,086h,0f8h,01eh,003h,001h	; 741f  ....x...........
	defb 000h,008h,009h,000h,089h,001h,007h,00dh,00dh,004h,003h,006h,003h,004h,004h,00fh	; 742f  ................
	defb 08ch,007h,03bh,000h,080h,0e0h,0b0h,0b0h,020h,0c0h,060h,0c0h,020h,004h,0f0h,0a2h	; 743f  ........ .`. ...
	defb 0e0h,0dch,007h,00eh,018h,012h,012h,01bh,01ch,039h,07ch,0fbh,0f0h,0b0h,030h,010h	; 744f  .........9|...0.
	defb 038h,0c4h,0e0h,070h,018h,048h,048h,0d8h,038h,09ch,03eh,0dfh,00fh,00dh,00ch,008h	; 745f  8..p.HH.8.>.....
	defb 01ch,023h,005h,000h,002h,003h,083h,00bh,00dh,007h,00ah,000h,092h,010h,0a8h,0aah	; 746f  .#..............
	defb 0f4h,0ceh,0b6h,0fch,000h,000h,060h,060h,000h,01eh,021h,040h,080h,080h,060h,003h	; 747f  ......``..!@..`.
	defb 040h,0e3h,070h,013h,060h,098h,0a6h,091h,07fh,0ech,012h,001h,002h,001h,051h,051h	; 748f  @.p.`.........QQ
	defb 00ah,031h,049h,002h,0feh,046h,004h,018h,0ffh,000h,04fh,058h,045h,015h,015h,000h	; 749f  .1I..F....OXE...
	defb 067h,040h,02fh,000h,06ah,060h,000h,01ch,000h,000h,0e2h,012h,0a0h,0a8h,0a8h,000h	; 74af  g@/.j`..........
	defb 0c6h,002h,0e4h,000h,0a6h,006h,000h,038h,000h,04fh,0b0h,0a7h,0bah,06ah,02ah,07fh	; 74bf  .......8.O...j*.
	defb 098h,0bfh,050h,07fh,095h,09fh,07fh,022h,0ffh,0f2h,01dh,0edh,05fh,056h,054h,0feh	; 74cf  ..P...."...._VT.
	defb 039h,0fdh,01ah,0feh,059h,0f9h,0feh,044h,0ffh,002h,000h,002h,000h,000h,001h,002h	; 74df  9...Y..D........
	defb 009h,08dh,024h,066h,049h,004h,000h,083h,080h,000h,080h,003h,000h,086h,080h,020h	; 74ef  ..$fI..........
	defb 062h,048h,0cch,024h,005h,000h,09fh,002h,001h,007h,004h,004h,00dh,086h,012h,09bh	; 74ff  bH.$............
	defb 098h,0b6h,073h,02dh,025h,0ffh,000h,080h,000h,0c0h,040h,040h,060h,0c2h,090h,0b2h	; 750f  ..s-%.....@@`...
	defb 032h,0dah,09ch,068h,048h,0feh,000h	; 751f

; ----------------------------------------------------------------------
; DATOS rachas_7526: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); se solapan 2 bloques: (rachas3_7526 7526-7A9D); lo
;   leen p07:611C, p07:61A2, p07:61CA, p07:7C7E, p07:7DC9, p07:609F, p07:61B6
;   (1399 bytes)
;   0x7526..0x7a9d  (1399 bytes)
DATA_rachas_7526:
	defb 006h,000h,082h,060h,030h,005h,000h,084h,020h,050h,020h,000h,005h,018h,08eh,000h	; 7526  ...`0... P .....
	defb 018h,000h,03ch,066h,066h,00ch,018h,000h,018h,000h,07ch,044h,05ch,003h,050h,083h	; 7536  ..<ff.....|D\.P.
	defb 070h,000h,00eh,003h,00ah,083h,03ah,022h,03eh,003h,000h,082h,032h,04ch,007h,000h	; 7546  p.....:">...2L..
	defb 081h,07eh,009h,000h,0adh,049h,000h,000h,007h,01fh,03dh,03dh,07dh,07eh,07dh,000h	; 7556  .~...I....==}~}.
	defb 0e0h,0f8h,0bch,0bch,0beh,07eh,0beh,07ah,03ah,03dh,01eh,007h,018h,037h,00dh,05eh	; 7566  .....~.z:=...7.^
	defb 05ch,0bch,078h,0e0h,008h,06ch,0b0h,008h,03eh,010h,01eh,033h,055h,059h,02ah,000h	; 7576  \.x..l..>..3UY*.
	defb 000h,042h,003h,041h,0b5h,050h,020h,000h,03ch,000h,07ch,002h,002h,004h,038h,000h	; 7586  .B.A.P .<.|...8.
	defb 008h,03eh,004h,008h,014h,024h,043h,000h,010h,03ah,011h,03ch,052h,052h,024h,000h	; 7596  .>...$C..:.<RR$.
	defb 020h,024h,07ah,029h,029h,028h,050h,000h,010h,07eh,008h,07eh,004h,040h,03ch,000h	; 75a6   $z))(P..~.~.@<.
	defb 004h,008h,010h,020h,010h,008h,004h,000h,044h,05eh,004h,044h,092h,028h,000h,03ch	; 75b6  ... ....D^.D.(.<
	defb 002h,004h,000h,000h,020h,01eh,000h,010h,07eh,008h,03ch,046h,040h,038h,000h,003h	; 75c6  .... ...~.<F@8..
	defb 020h,002h,021h,0b6h,022h,01ch,000h,004h,07eh,004h,01ch,01ch,004h,038h,000h,024h	; 75d6   .!."...~....8.$
	defb 024h,0ffh,024h,024h,020h,01eh,000h,012h,014h,07fh,008h,010h,010h,00ch,000h,020h	; 75e6  $.$$ ..........
	defb 070h,027h,020h,020h,028h,047h,000h,008h,07eh,010h,03ch,062h,002h,01ch,000h,000h	; 75f6  p'  (G..~.<b....
	defb 01eh,061h,001h,001h,002h,00ch,000h,07fh,004h,008h,003h,010h,094h,00eh,000h,020h	; 7606  .a.............
	defb 026h,018h,020h,040h,040h,03eh,000h,022h,071h,024h,024h,04ch,016h,00ch,000h,040h	; 7616  &. @@>."q$$L...@
	defb 04fh,003h,040h,095h,048h,027h,000h,024h,02eh,035h,059h,059h,056h,025h,000h,020h	; 7626  O.@.H'.$.5YYV%.
	defb 02eh,071h,021h,027h,069h,026h,000h,01ch,02ah,003h,049h,08eh,051h,022h,000h,044h	; 7636  .q!'i&..*.I.Q".D
	defb 05eh,044h,044h,04ch,056h,02ch,000h,010h,074h,027h,003h,044h,0e2h,038h,000h,010h	; 7646  ^DDLV,..t'.D.8..
	defb 00ch,004h,008h,045h,045h,018h,000h,000h,010h,028h,044h,002h,001h,000h,000h,05eh	; 7656  ...EE....(D....^
	defb 044h,05eh,044h,04ch,056h,02ch,000h,03eh,004h,03eh,004h,01ch,026h,018h,000h,030h	; 7666  D^DLV,.>.>..&..0
	defb 012h,012h,03eh,053h,052h,024h,000h,010h,07ch,010h,073h,052h,061h,03eh,000h,022h	; 7676  ..>SR$..|.sRa>."
	defb 02eh,033h,055h,055h,059h,02ah,000h,010h,078h,020h,078h,022h,022h,01ch,000h,024h	; 7686  .3UUY*..x x""..$
	defb 01fh,075h,011h,012h,008h,008h,000h,008h,05eh,055h,065h,045h,04eh,024h,000h,010h	; 7696  .u......^UeEN$..
	defb 00eh,008h,008h,038h,04ch,032h,000h,008h,004h,010h,01eh,021h,001h,00eh,000h,004h	; 76a6  ...8L2.....!....
	defb 022h,0cbh,002h,004h,018h,000h,03ch,008h,010h,03ch,042h,01ah,01ch,000h,020h,028h	; 76b6  ".....<..<B... (
	defb 074h,024h,024h,065h,022h,000h,03ch,008h,010h,03ch,042h,002h,01ch,000h,020h,02eh	; 76c6  t$$e".<..<B... .
	defb 071h,021h,021h,061h,022h,000h,008h,03eh,010h,03ah,00ch,030h,01eh,000h,008h,010h	; 76d6  q!!a"..>.:.0....
	defb 020h,038h,024h,045h,042h,000h,000h,008h,06ch,03ah,064h,010h,018h,000h,000h,008h	; 76e6   8$EB...l:d.....
	defb 05ch,02ah,02ah,00ch,010h,000h,000h,008h,00eh,008h,018h,02ch,01ah,003h,000h,0a9h	; 76f6  \**........,....
	defb 01ch,062h,002h,004h,008h,00ah,025h,024h,07ah,029h,029h,028h,050h,00ah,015h,07eh	; 7706  .b....%$z))(P..~
	defb 008h,07eh,004h,040h,03ch,00ah,025h,020h,020h,021h,021h,022h,01ch,00ah,025h,070h	; 7716  .~.@<.%  !!"..%p
	defb 027h,020h,020h,028h,047h,00ah,07dh,008h,010h,003h,020h,095h,01ch,00ah,025h,026h	; 7726  '  (G.}... ...%&
	defb 018h,020h,040h,040h,03eh,00ah,045h,05eh,044h,044h,04ch,056h,02ch,00ah,015h,074h	; 7736  . @@>.E^DDLV,..t
	defb 027h,003h,044h,08eh,038h,00ah,015h,00ch,004h,008h,045h,045h,018h,00ah,005h,020h	; 7746  '.D.8.....EE...
	defb 020h,022h,003h,041h,092h,00ah,005h,03eh,022h,042h,004h,008h,030h,003h,003h,07eh	; 7756   ".A...>"B..0..~
	defb 002h,002h,004h,008h,030h,000h,07fh,004h,041h,0a4h,07fh,041h,000h,03eh,000h,07fh	; 7766  ....0...A..A.>..
	defb 001h,002h,00ch,030h,000h,03ch,003h,03ch,007h,000h,03ch,007h,000h,060h,011h,001h	; 7776  ...0.<.<..<..`..
	defb 002h,002h,00ch,070h,000h,01fh,011h,029h,006h,002h,004h,018h,000h,03fh,005h,001h	; 7786  ...p...).....?..
	defb 081h,03fh,003h,000h,002h,015h,084h,001h,002h,00ch,000h,003h,029h,09eh,001h,002h	; 7796  .?..........)...
	defb 006h,018h,000h,07fh,001h,002h,024h,018h,008h,004h,000h,07eh,002h,004h,008h,014h	; 77a6  ......$....~....
	defb 022h,041h,002h,005h,017h,028h,044h,002h,001h,000h,000h,07eh,003h,002h,083h,004h	; 77b6  "A...(D....~....
	defb 008h,030h,003h,000h,08ah,03fh,005h,005h,00eh,018h,000h,003h,00ch,018h,068h,003h	; 77c6  .0...?........h.
	defb 008h,0ffh,00ah,025h,03fh,024h,044h,004h,008h,010h,000h,008h,008h,010h,014h,022h	; 77d6  ...%?$D........"
	defb 02fh,071h,00ah,065h,010h,061h,012h,002h,00ch,070h,000h,002h,002h,012h,00ch,004h	; 77e6  /q.e.a...p......
	defb 00ah,031h,000h,07fh,001h,00ah,00ch,008h,010h,020h,000h,008h,07fh,008h,008h,02ah	; 77f6  .1....... .....*
	defb 049h,008h,004h,01fh,064h,07fh,062h,07fh,06ah,006h,014h,077h,036h,077h,000h,015h	; 7806  I...d.b.j..w6w..
	defb 052h,04fh,008h,014h,02ah,05dh,01ch,012h,014h,01ah,000h,03eh,022h,022h,03eh,022h	; 7816  RO..*].....>"">"
	defb 022h,03eh,020h,077h,001h,077h,004h,074h,055h,077h,00ah,07dh,004h,008h,000h,000h	; 7826  "> w.w.tUw.}....
	defb 040h,03ch,000h,07fh,020h,034h,057h,074h,025h,043h,022h,07fh,03eh,07fh,05dh,034h	; 7836  @<.. 4Wt%C".>.]4
	defb 00ch,038h,034h,01eh,038h,07fh,03eh,06ah,02ah,008h,027h,075h,02bh,036h,000h,03eh	; 7846  .84.8.>j*.'u+6.>
	defb 01ch,099h,07fh,008h,07fh,041h,03eh,008h,07fh,008h,018h,008h,07fh,049h,03eh,02ah	; 7856  .....A>......I>*
	defb 03eh,02ah,03eh,000h,024h,077h,028h,035h,05eh,016h,065h,003h,03eh,086h,028h,03eh	; 7866  >*>.$w(5^.e.>.(>
	defb 07eh,008h,07fh,000h,004h,008h,0a0h,014h,022h,041h,008h,07fh,041h,02eh,024h,06eh	; 7876  ~......."A..A.$n
	defb 02eh,02eh,024h,077h,029h,079h,055h,076h,056h,059h,000h,028h,028h,07fh,048h,03eh	; 7886  ..$w)yUvVY.((.H>
	defb 008h,07fh,000h,07fh,02ah,02ah,07fh,003h,008h,0ech,040h,07fh,05ch,0beh,00ah,03ah	; 7896  ....**....@.\..:
	defb 019h,065h,024h,077h,00ah,072h,00fh,072h,052h,072h,000h,008h,008h,02ah,029h,049h	; 78a6  .e$w.r.rRr...*)I
	defb 008h,018h,004h,07fh,034h,032h,07dh,0ffh,055h,04eh,02ah,07fh,03eh,07fh,049h,03eh	; 78b6  ....42}.UN*.>.I>
	defb 02ah,008h,000h,008h,07fh,008h,01ch,02ah,05dh,008h,000h,02ch,077h,035h,03dh,029h	; 78c6  *......*]..,w5=)
	defb 06ch,033h,002h,02ah,02fh,07bh,02bh,02ah,038h,047h,005h,07fh,024h,035h,07eh,034h	; 78d6  l3.*/{+*8G..$5~4
	defb 02eh,045h,02ah,02eh,07fh,02eh,06eh,07fh,02ah,02ah,07ch,07ch,0feh,060h,06eh,06ah	; 78e6  .E*...n.**||.`nj
	defb 0a4h,02ah,000h,04fh,0e8h,02fh,0cah,052h,0e2h,01fh,00ah,03eh,00ch,07fh,018h,02eh	; 78f6  .*.O./.R...>....
	defb 042h,01eh,024h,024h,07fh,0c4h,003h,044h,0a4h,05fh,008h,07fh,020h,03eh,000h,02ah	; 7906  B.$$...D._.. >.*
	defb 065h,05eh,000h,000h,01fh,011h,021h,04ah,004h,002h,010h,020h,07fh,041h,05dh,055h	; 7916  e^....!J... .A]U
	defb 05dh,043h,07ch,035h,054h,0ffh,054h,055h,052h,091h,000h,008h,07fh,003h,022h,083h	; 7926  ]C|5T.TUR.....".
	defb 014h,07fh,000h,005h,03eh,09bh,015h,067h,000h,020h,03fh,042h,0dah,05ah,042h,046h	; 7936  ....>..g. ?B.ZBF
	defb 000h,07eh,042h,07eh,042h,07eh,042h,07eh,000h,04fh,0e8h,02fh,0c9h,056h,0e5h,01fh	; 7946  .~B~B~B~.O./.V..
	defb 000h,004h,03eh,0efh,015h,052h,04fh,010h,07eh,042h,07eh,042h,07eh,042h,07eh,000h	; 7956  ..>..RO.~B~B~B~.
	defb 018h,024h,042h,0bdh,014h,024h,048h,000h,008h,008h,07fh,008h,014h,022h,041h,000h	; 7966  .$B..$H......"A.
	defb 05fh,0e5h,045h,045h,055h,069h,002h,02ch,03fh,060h,0deh,040h,05eh,052h,05eh,024h	; 7976  _.EEUi.,?`.@^R^$
	defb 024h,077h,0ddh,075h,053h,050h,04fh,008h,07fh,02ah,02ah,07fh,01ch,02ah,049h,000h	; 7986  $w.uSPO..**..*I.
	defb 020h,03fh,044h,03eh,024h,07fh,004h,003h,009h,07eh,008h,008h,07fh,004h,004h,010h	; 7996   ?D>$....~......
	defb 0feh,010h,0feh,0aah,0feh,0bah,096h,05fh,0e4h,048h,0e7h,0ddh,0deh,0c5h,05fh,06eh	; 79a6  ......._.H...._n
	defb 064h,05fh,06ah,075h,06eh,044h,05fh,000h,03eh,004h,008h,07fh,004h,004h,018h,00ah	; 79b6  d_junD_.>.......
	defb 03dh,000h,07fh,003h,008h,0eeh,010h,000h,020h,020h,038h,024h,022h,020h,020h,00ah	; 79c6  =.......  8$"  .
	defb 005h,010h,028h,044h,002h,001h,000h,00ah,05dh,044h,05eh,044h,04ch,056h,02ch,000h	; 79d6  ..(D....]D^DLV,.
	defb 008h,07fh,009h,009h,011h,011h,022h,000h,020h,03fh,055h,07dh,015h,02dh,047h,000h	; 79e6  ......". ?U}.-G.
	defb 01eh,004h,03fh,004h,07fh,004h,018h,002h,025h,026h,0ffh,024h,024h,020h,01eh,008h	; 79f6  ..?.....%&.$$ ..
	defb 07fh,040h,07eh,042h,054h,048h,084h,000h,048h,07fh,06fh,0b5h,065h,0a9h,023h,00ah	; 7a06  .@~BTH..H.o.e.#.
	defb 025h,028h,0feh,010h,020h,020h,018h,02ah,07fh,014h,03eh,01ch,03eh,01ch,06bh,002h	; 7a16  %(..  .*..>.>.k.
	defb 015h,07eh,008h,038h,038h,008h,030h,00ah,045h,046h,058h,060h,040h,040h,03eh,00ah	; 7a26  .~.88.0.EFX`@@>.
	defb 005h,020h,020h,022h,003h,041h,085h,002h,005h,027h,020h,022h,003h,041h,0a3h,000h	; 7a36  .  ".A...' ".A..
	defb 004h,07fh,00ch,00ch,014h,024h,04ch,00ah,00dh,07fh,008h,02ah,029h,049h,018h,000h	; 7a46  .....$L....*)I..
	defb 03eh,022h,03eh,008h,02eh,038h,04fh,008h,07fh,03eh,03eh,07fh,07fh,03eh,008h,00ah	; 7a56  >">..8O..>>..>..
	defb 005h,07fh,004h,001h,084h,07fh,000h,000h,07fh,004h,008h,085h,07fh,000h,03eh,010h	; 7a66  ..............>.
	defb 07fh,003h,010h,091h,00fh,00bh,00dh,07fh,008h,02ah,029h,049h,018h,00ah,005h,01eh	; 7a76  .........*)I....
	defb 061h,001h,001h,002h,00ch,090h,0c0h,060h,078h,07eh,0bfh,0bfh,07fh,0f0h,000h,000h	; 7a86  a......`x~......
	defb 000h,000h,0e0h,0feh,080h,000h,000h	; 7a96

; ----------------------------------------------------------------------
; DATOS resto_7A9D: lo apuntan con el banco puesto p07:62C9 (0x7A9D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:62C9 (366 bytes)
;   0x7a9d..0x7c0b  (366 bytes)
DATA_resto_7A9D:
	defb 0bdh,07ah,006h,03ah,0d7h,07ah,006h,03ah,019h,07bh,006h,03ah,05fh,07bh,006h,03ah	; 7a9d  .z.:.z.:.{.:_{.:
	defb 09ch,07bh,006h,03ah,0e1h,07bh,00ah,039h,043h,07bh,086h,03ah,0efh,07bh,00bh,03ah	; 7aad  .{.:.{.9C{.:.{.:
	defb 032h,032h,000h,03dh,05fh,069h,037h,063h,041h,026h,0feh,04fh,046h,025h,09eh,09fh	; 7abd  22.=_i7cA&.OF%..
	defb 092h,04ah,08bh,000h,0aah,044h,051h,057h,026h,0ffh,03bh,05bh,064h,09eh,09fh,092h	; 7acd  .J...DQW&..[d...
	defb 04ah,08bh,037h,033h,046h,026h,0feh,0abh,055h,025h,03dh,062h,034h,054h,046h,033h	; 7add  J.73F&..U%=b4TF3
	defb 054h,05fh,06ah,063h,037h,03dh,055h,046h,032h,026h,0feh,035h,058h,033h,0ach,047h	; 7aed  T_jc7=UF2&.5X3.G
	defb 036h,034h,044h,000h,045h,059h,0adh,03dh,041h,033h,034h,04ah,047h,0feh,082h,083h	; 7afd  64D.EY.=A34JG...
	defb 058h,03dh,061h,034h,046h,063h,044h,038h,041h,05dh,026h,0ffh,05dh,044h,04bh,000h	; 7b0d  X=a4FcD8A]&.]DK.
	defb 054h,063h,045h,02dh,0abh,045h,033h,034h,037h,026h,000h,092h,0a6h,064h,0feh,0a5h	; 7b1d  TcE-.E347&...d..
	defb 05bh,037h,03ah,045h,05ah,000h,032h,041h,041h,037h,033h,054h,05fh,055h,0aeh,045h	; 7b2d  [7:EZ.2AA73T_U.E
	defb 063h,041h,04ah,047h,026h,0ffh,03dh,060h,032h,046h,033h,025h,05dh,044h,04ah,0a3h	; 7b3d  cAJG&.=`2F3%]DJ.
	defb 035h,045h,05ah,08bh,05eh,0feh,06fh,070h,06eh,071h,072h,073h,06eh,03dh,041h,05ch	; 7b4d  5EZ.^.opnqrsn=A\
	defb 027h,0ffh,034h,05fh,047h,060h,025h,055h,053h,045h,03bh,026h,09eh,09fh,092h,037h	; 7b5d  '.4_G`%USE.&...7
	defb 044h,0feh,082h,083h,055h,046h,033h,05fh,055h,03ch,037h,033h,025h,0afh,0b0h,047h	; 7b6d  D...UF3_U<73%..G
	defb 045h,063h,044h,0feh,054h,063h,045h,0b1h,0b2h,046h,054h,05fh,04bh,0abh,037h,0feh	; 7b7d  EcD.TcE..FT_K.7.
	defb 036h,033h,036h,033h,000h,05dh,037h,063h,044h,039h,05ah,055h,05ch,026h,0ffh,040h	; 7b8d  6363.]7cD9ZU\&.@
	defb 05bh,05eh,0b3h,066h,044h,000h,0b4h,04ah,091h,050h,05dh,063h,044h,03bh,057h,026h	; 7b9d  [^.fD..J.P]cD.W&
	defb 0feh,050h,041h,0abh,0b6h,037h,03eh,065h,044h,0b5h,044h,051h,041h,058h,0feh,042h	; 7bad  .PA..7>eD.DQAX.B
	defb 063h,045h,04bh,000h,050h,03dh,047h,046h,063h,045h,05ah,055h,05ch,026h,0feh,04fh	; 7bbd  cEK.P=GFcEZU\&.O
	defb 046h,025h,040h,05fh,084h,050h,068h,000h,032h,05fh,066h,062h,034h,064h,05fh,06ah	; 7bcd  F%@_.Ph.2_fb4d_j
	defb 059h,055h,027h,0ffh,032h,05fh,03ch,05fh,04ah,08bh,04bh,000h,0abh,067h,03eh,037h	; 7bdd  YU'.2_<_J.K..g>7
	defb 028h,0ffh,000h,000h,03bh,04ah,07eh,02ch,07fh,0feh,032h,05fh,050h,03dh,000h,078h	; 7bed  (....J~,..2_P=.x
	defb 080h,081h,047h,0feh,03fh,05fh,04fh,034h,064h,035h,035h,068h,026h,0ffh	; 7bfd  ..G.?_O4d55h&.

; ----------------------------------------------------------------------
; DATOS lista_7C0B: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p07:7DE4 (10 bytes)
;   0x7c0b..0x7c15  (10 bytes)
DATA_lista_7C0B:
	defb 08ch,039h,01eh,012h,00fh,000h,00fh,018h,00eh,0ffh	; 7c0b  .9........

; ----------------------------------------------------------------------
; DATOS lista_7C15: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p07:6130 (34 bytes)
;   0x7c15..0x7c37  (34 bytes)
DATA_lista_7C15:
	defb 06ah,039h,0a0h,000h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,000h,0a0h,0feh,068h	; 7c15  j9.............h
	defb 038h,015h,019h,018h,00bh,017h,013h,000h,000h,01ah,01ch,00fh,01dh,00fh,018h,01eh	; 7c25  8...............
	defb 01dh,0ffh	; 7c35

; ======================================================================
; CODIGO 0x7c37..0x7c5e  (39 bytes)
; ======================================================================


L_7C37:
	call 04f0dh		;7c37
	call 04319h		;7c3a
	xor a			;7c3d
	ld (0e22ah),a		;7c3e
	ld a,002h		;7c41
	ld (0e222h),a		;7c43
	ld hl,00000h		;7c46
	ld (0e223h),hl		;7c49
	ld hl,00000h		;7c4c
	ld (0e216h),hl		;7c4f
	ret			;7c52
L_7C53:
	call L_607C		;7c53
	ld bc,(0e223h)		;7c56
	ld a,c			;7c5a
	call 0408fh		;7c5b

; ----------------------------------------------------------------------
; DATOS tabla_7C5E: 6 destinos del despachador p00:408F (call en p07:7C5B, el
;   indice en A): 7C6A, 7CB5, 7CF3, 7D5F, 7D88, 7DB1; lo leen p07:7C5B (12
;   bytes)
;   0x7c5e..0x7c6a  (12 bytes)
DATA_tabla_7C5E:
	defw 07c6ah,07cb5h,07cf3h,07d5fh,07d88h,07db1h	; 7c5e

; ======================================================================
; CODIGO 0x7c6a..0x7c6e  (4 bytes)
; ======================================================================


L_7C6A:
	ld a,b			;7c6a
	call 0408fh		;7c6b

; ----------------------------------------------------------------------
; DATOS tabla_7C6E: 2 destinos del despachador p00:408F (call en p07:7C6B, el
;   indice en A): 7C72, 7CAB; lo leen p07:7C6B (4 bytes)
;   0x7c6e..0x7c72  (4 bytes)
DATA_tabla_7C6E:
	defw 07c72h,07cabh	; 7c6e  -> L_7C72 L_7CAB

; ======================================================================
; CODIGO 0x7c72..0x7cb9  (71 bytes)
; ======================================================================


L_7C72:
	call 04f0dh		;7c72
	call 05705h		;7c75
	ld de,07526h		;7c78
	ld hl,03128h		;7c7b
	call 04f7fh		;7c7e
	ld hl,01008h		;7c81
	ld bc,005c0h		;7c84
	ld a,0f0h		;7c87
	call 00056h		;7c89   ; BIOS FILVRM - Fills VRAM with value
	call L_6256		;7c8c
	ld de,07efbh		;7c8f
	ld hl,03800h		;7c92
	call 04f7fh		;7c95
	xor a			;7c98
	call L_7C9F		;7c99
	jp L_6067		;7c9c
L_7C9F:
	ld l,001h		;7c9f
	ld h,a			;7ca1
	ld (0e300h),hl		;7ca2
	ld a,001h		;7ca5
	ld (0e308h),a		;7ca7
	ret			;7caa
L_7CAB:
	call L_62B1		;7cab
	call L_7E19		;7cae
	ret c			;7cb1
	jp L_605F		;7cb2
L_7CB5:
	ld a,b			;7cb5
	call 0408fh		;7cb6

; ----------------------------------------------------------------------
; DATOS tabla_7CB9: 3 destinos del despachador p00:408F (call en p07:7CB6, el
;   indice en A): 7CBF, 7CD9, 7CE9; lo leen p07:7CB6 (6 bytes)
;   0x7cb9..0x7cbf  (6 bytes)
DATA_tabla_7CB9:
	defw 07cbfh,07cd9h,07ce9h	; 7cb9  -> L_7CBF L_7CD9 L_7CE9

; ======================================================================
; CODIGO 0x7cbf..0x7cf7  (56 bytes)
; ======================================================================


L_7CBF:
	call 04f0dh		;7cbf
	call L_6256		;7cc2
	call L_7E58		;7cc5
	ld de,07f50h		;7cc8
	ld hl,03800h		;7ccb
	call 04f7fh		;7cce
	ld a,058h		;7cd1
	call L_606C		;7cd3
	jp L_6067		;7cd6
L_7CD9:
	call L_7E70		;7cd9
	ld a,(0e310h)		;7cdc
	and a			;7cdf
	ret nz			;7ce0
	ld a,001h		;7ce1
	call L_7C9F		;7ce3
	jp L_6067		;7ce6
L_7CE9:
	call L_62B1		;7ce9
	call L_7E19		;7cec
	ret c			;7cef
	jp L_605F		;7cf0
L_7CF3:
	ld a,b			;7cf3
	call 0408fh		;7cf4

; ----------------------------------------------------------------------
; DATOS tabla_7CF7: 4 destinos del despachador p00:408F (call en p07:7CF4, el
;   indice en A): 7CFF, 7D1B, 7D48, 7D50; lo leen p07:7CF4 (8 bytes)
;   0x7cf7..0x7cff  (8 bytes)
DATA_tabla_7CF7:
	defw 07cffh,07d1bh,07d48h,07d50h	; 7cf7  -> L_7CFF L_7D1B L_7D48 L_7D50

; ======================================================================
; CODIGO 0x7cff..0x7d63  (100 bytes)
; ======================================================================


L_7CFF:
	call 04f0dh		;7cff
	call L_6256		;7d02
	ld de,07f51h		;7d05
	ld hl,03800h		;7d08
	call 04f7fh		;7d0b
	ld a,007h		;7d0e
	call L_606C		;7d10
	ld a,002h		;7d13
	call L_7C9F		;7d15
	jp L_6067		;7d18
L_7D1B:
	call L_62B1		;7d1b
	ld a,(0e220h)		;7d1e
	and a			;7d21
	ret nz			;7d22
	ld a,001h		;7d23
	call L_606C		;7d25
	call L_7D33		;7d28
	ld a,006h		;7d2b
	call L_7C9F		;7d2d
	jp L_6067		;7d30
L_7D33:
	ld hl,038b6h		;7d33
	ld a,083h		;7d36
	call L_7D40		;7d38
	inc a			;7d3b
	ld de,0001fh		;7d3c
	add hl,de			;7d3f
L_7D40:
	call 0004dh		;7d40   ; BIOS WRTVRM - Writes data in VRAM
	inc a			;7d43
	inc hl			;7d44
	jp 0004dh		;7d45   ; BIOS WRTVRM - Writes data in VRAM
L_7D48:
	ld a,(0e220h)		;7d48
	and a			;7d4b
	ret nz			;7d4c
	jp L_6067		;7d4d
L_7D50:
	call L_62B1		;7d50
	call L_7E19		;7d53
	ret c			;7d56
	ld a,012h		;7d57
	call L_606C		;7d59
	jp L_605F		;7d5c
L_7D5F:
	ld a,b			;7d5f
	call 0408fh		;7d60

; ----------------------------------------------------------------------
; DATOS tabla_7D63: 2 destinos del despachador p00:408F (call en p07:7D60, el
;   indice en A): 7D67, 7D7E; lo leen p07:7D60 (4 bytes)
;   0x7d63..0x7d67  (4 bytes)
DATA_tabla_7D63:
	defw 07d67h,07d7eh	; 7d63  -> L_7D67 L_7D7E

; ======================================================================
; CODIGO 0x7d67..0x7d8c  (37 bytes)
; ======================================================================


L_7D67:
	call 04f0dh		;7d67
	call L_6256		;7d6a
	ld de,07fa8h		;7d6d
	ld hl,03800h		;7d70
	call 04f7fh		;7d73
	ld a,003h		;7d76
	call L_7C9F		;7d78
	jp L_6067		;7d7b
L_7D7E:
	call L_62B1		;7d7e
	call L_7E19		;7d81
	ret c			;7d84
	jp L_605F		;7d85
L_7D88:
	ld a,b			;7d88
	call 0408fh		;7d89

; ----------------------------------------------------------------------
; DATOS tabla_7D8C: 2 destinos del despachador p00:408F (call en p07:7D89, el
;   indice en A): 7D90, 7DA7; lo leen p07:7D89 (4 bytes)
;   0x7d8c..0x7d90  (4 bytes)
DATA_tabla_7D8C:
	defw 07d90h,07da7h	; 7d8c  -> L_7D90 L_7DA7

; ======================================================================
; CODIGO 0x7d90..0x7db5  (37 bytes)
; ======================================================================


L_7D90:
	call 04f0dh		;7d90
	call L_6256		;7d93
	ld de,07ff6h		;7d96
	ld hl,03800h		;7d99
	call 04f7fh		;7d9c
	ld a,004h		;7d9f
	call L_7C9F		;7da1
	jp L_6067		;7da4
L_7DA7:
	call L_62B1		;7da7
	call L_7E19		;7daa
	ret c			;7dad
	jp L_605F		;7dae
L_7DB1:
	ld a,b			;7db1
	call 0408fh		;7db2

; ----------------------------------------------------------------------
; DATOS tabla_7DB5: 4 destinos del despachador p00:408F (call en p07:7DB2, el
;   indice en A): 7DBD, 7DEF, 7E03, 7E0A; lo leen p07:7DB2 (8 bytes)
;   0x7db5..0x7dbd  (8 bytes)
DATA_tabla_7DB5:
	defw 07dbdh,07defh,07e03h,07e0ah	; 7db5  -> L_7DBD L_7DEF L_7E03 L_7E0A

; ======================================================================
; CODIGO 0x7dbd..0x7e27  (106 bytes)
; ======================================================================


L_7DBD:
	call 04f0dh		;7dbd
	call 056f9h		;7dc0
	ld de,07526h		;7dc3
	ld hl,02928h		;7dc6
	call 04f7fh		;7dc9
	ld hl,00928h		;7dcc
	ld bc,00488h		;7dcf
	ld a,0f0h		;7dd2
	call 00056h		;7dd4   ; BIOS FILVRM - Fills VRAM with value
	ld hl,00808h		;7dd7
	ld bc,00120h		;7dda
	xor a			;7ddd
	call 00056h		;7dde   ; BIOS FILVRM - Fills VRAM with value
	ld de,07c0bh		;7de1
	call 04f5eh		;7de4
	ld a,005h		;7de7
	call L_7C9F		;7de9
	jp L_6067		;7dec
L_7DEF:
	ld c,00fh		;7def
	call L_62B3		;7df1
	ld hl,(0e216h)		;7df4
	ld de,01a9ah		;7df7
	rst 20h			;7dfa
	ret c			;7dfb
	xor a			;7dfc
	ld (0e309h),a		;7dfd
	jp L_6067		;7e00
L_7E03:
	call L_7E33		;7e03
	ret nz			;7e06
	jp L_6067		;7e07
L_7E0A:
	call L_7E19		;7e0a
	ret c			;7e0d
	ld hl,00000h		;7e0e
	ld (0e243h),hl		;7e11
	xor a			;7e14
	ld (0e222h),a		;7e15
	ret			;7e18
L_7E19:
	ld a,(0e223h)		;7e19
	ld de,07e27h		;7e1c
	call 044ech		;7e1f
	ld hl,(0e216h)		;7e22
	rst 20h			;7e25
	ret			;7e26

; ----------------------------------------------------------------------
; DATOS resto_7E27: lo apuntan con el banco puesto p07:7E1C (0x7E27); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:7E1C (12 bytes)
;   0x7e27..0x7e33  (12 bytes)
DATA_resto_7E27:
	defb 0edh,001h,000h,00eh,0e8h,011h,0f8h,014h,05ah,019h,0e4h,01bh	; 7e27  ........Z...

; ======================================================================
; CODIGO 0x7e33..0x7e54  (33 bytes)
; ======================================================================


L_7E33:
	ld a,(0e203h)		;7e33
	and 00fh		;7e36
	ret nz			;7e38
	ld hl,0e309h		;7e39
	ld a,(hl)			;7e3c
	inc (hl)			;7e3d
	cp 004h		;7e3e
	ret z			;7e40
	ld hl,07e54h		;7e41
	call 04085h		;7e44
	ld a,(hl)			;7e47
	ld hl,00808h		;7e48
	ld bc,00120h		;7e4b
	call 00056h		;7e4e   ; BIOS FILVRM - Fills VRAM with value
	or 0ffh		;7e51
	ret			;7e53

; ----------------------------------------------------------------------
; DATOS resto_7E54: lo apuntan con el banco puesto p07:7E41 (0x7E54); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:7E41 (4 bytes)
;   0x7e54..0x7e58  (4 bytes)
DATA_resto_7E54:
	defb 040h,050h,070h,0f0h	; 7e54

; ======================================================================
; CODIGO 0x7e58..0x7e76  (30 bytes)
; ======================================================================


L_7E58:
	ld hl,00008h		;7e58
	ld bc,007f8h		;7e5b
	ld d,002h		;7e5e
	xor a			;7e60
	call 04f3fh		;7e61
	xor a			;7e64
	ld (0e312h),a		;7e65
	ld (0e311h),a		;7e68
	inc a			;7e6b
	ld (0e310h),a		;7e6c
	ret			;7e6f
L_7E70:
	ld a,(0e311h)		;7e70
	call 0408fh		;7e73

; ----------------------------------------------------------------------
; DATOS tabla_7E76: 5 destinos del despachador p00:408F (call en p07:7E73, el
;   indice en A): 7E80, 7EAE, 7EBD, 7EC4, 7ED5; lo leen p07:7E73 (10 bytes)
;   0x7e76..0x7e80  (10 bytes)
DATA_tabla_7E76:
	defw 07e80h,07eaeh,07ebdh,07ec4h,07ed5h	; 7e76

; ======================================================================
; CODIGO 0x7e80..0x7ee7  (103 bytes)
; ======================================================================


L_7E80:
	ld hl,08245h		;7e80
	ld a,(0e312h)		;7e83
	add a,a			;7e86
	ld c,a			;7e87
	add a,a			;7e88
	add a,c			;7e89
	call 04085h		;7e8a
	call 08042h		;7e8d
	ld hl,03800h		;7e90
	ld bc,00200h		;7e93
	xor a			;7e96
	call 00056h		;7e97   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0e312h)		;7e9a
	ld de,07ee7h		;7e9d
	call 044ech		;7ea0
	ld hl,03800h		;7ea3
	call 04f7fh		;7ea6
L_7EA9:
	ld hl,0e311h		;7ea9
	inc (hl)			;7eac
	ret			;7ead
L_7EAE:
	call 08051h		;7eae
	ld a,(0e3f0h)		;7eb1
	and a			;7eb4
	ret nz			;7eb5
	ld a,001h		;7eb6
	call L_6074		;7eb8
	jr L_7EA9		;7ebb
L_7EBD:
	ld a,(0e381h)		;7ebd
	and a			;7ec0
	ret nz			;7ec1
	jr L_7EA9		;7ec2
L_7EC4:
	ld hl,0e312h		;7ec4
	inc (hl)			;7ec7
	ld a,(hl)			;7ec8
	cp 00ah		;7ec9
	jr z,L_7EE2		;7ecb
	ld hl,082bch		;7ecd
	call 0815eh		;7ed0
	jr L_7EA9		;7ed3
L_7ED5:
	call 0816bh		;7ed5
	ld a,(0e3f0h)		;7ed8
	and a			;7edb
	ret nz			;7edc
	xor a			;7edd
	ld (0e311h),a		;7ede
	ret			;7ee1
L_7EE2:
	xor a			;7ee2
	ld (0e310h),a		;7ee3
	ret			;7ee6

; ----------------------------------------------------------------------
; DATOS resto_7EE7: lo apuntan con el banco puesto p07:7E9D (0x7EE7); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p07:7E9D (20 bytes)
;   0x7ee7..0x7efb  (20 bytes)
DATA_resto_7EE7:
	defb 0b8h,096h,026h,097h,0c1h,097h,004h,098h,046h,098h,089h,098h,01fh,099h,049h,099h	; 7ee7  ..&.....F.....I.
	defb 0dch,099h,006h,09ah	; 7ef7

; ----------------------------------------------------------------------
; DATOS rachas_7EFB: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:7C95 (85 bytes)
;   0x7efb..0x7f50  (85 bytes)
DATA_rachas_7EFB:
	defb 07fh,000h,07fh,000h,00ah,000h,090h,001h,002h,070h,071h,072h,011h,00dh,011h,011h	; 7efb  .........pqr....
	defb 010h,011h,012h,013h,014h,015h,005h,010h,000h,090h,003h,004h,073h,075h,06dh,07eh	; 7f0b  ............sum~
	defb 01ah,00bh,00eh,01bh,01ch,01dh,01eh,01fh,020h,021h,010h,000h,090h,008h,009h,068h	; 7f1b  ........ !.....h
	defb 076h,06eh,074h,011h,026h,027h,011h,028h,029h,01eh,01fh,020h,021h,010h,000h,090h	; 7f2b  vnt.&'.().. !...
	defb 006h,007h,06ch,077h,06fh,011h,02fh,00ch,00fh,030h,011h,031h,032h,033h,034h,00ah	; 7f3b  ..lwo./..0.1234.
	defb 07fh,000h,009h,000h,000h	; 7f4b

; ----------------------------------------------------------------------
; DATOS rachas_7F50: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:7CCE (1 bytes)
;   0x7f50..0x7f51  (1 bytes)
DATA_rachas_7F50:
	defb 000h	; 7f50

; ----------------------------------------------------------------------
; DATOS rachas_7F51: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:7D0B (87 bytes)
;   0x7f51..0x7fa8  (87 bytes)
DATA_rachas_7F51:
	defb 07fh,000h,07fh,000h,00ah,000h,082h,001h,002h,004h,011h,08ah,00dh,011h,011h,010h	; 7f51  ................
	defb 011h,012h,013h,014h,015h,005h,010h,000h,082h,003h,004h,003h,011h,08bh,07eh,01ah	; 7f61  ..............~.
	defb 00bh,00eh,01bh,01ch,01dh,01eh,01fh,020h,021h,010h,000h,082h,008h,009h,003h,011h	; 7f71  ....... !.......
	defb 08bh,074h,011h,026h,027h,011h,028h,029h,01eh,01fh,020h,021h,010h,000h,082h,006h	; 7f81  .t.&'.().. !....
	defb 007h,004h,011h,08ah,02fh,00ch,00fh,030h,011h,031h,032h,033h,034h,00ah,07fh,000h	; 7f91  ..../..0.1234...
	defb 07fh,000h,07fh,000h,00bh,000h,000h	; 7fa1

; ----------------------------------------------------------------------
; DATOS rachas_7FA8: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:7D73 (78 bytes)
;   0x7fa8..0x7ff6  (78 bytes)
DATA_rachas_7FA8:
	defb 07fh,000h,07fh,000h,00ah,000h,082h,001h,002h,009h,011h,085h,012h,013h,014h,015h	; 7fa8  ................
	defb 005h,010h,000h,082h,003h,004h,003h,011h,08bh,07eh,07dh,00bh,00eh,087h,01ch,01dh	; 7fb8  .........~}.....
	defb 01eh,01fh,020h,021h,010h,000h,082h,008h,009h,003h,011h,08bh,074h,011h,026h,027h	; 7fc8  .. !........t.&'
	defb 011h,028h,029h,01eh,01fh,020h,021h,010h,000h,082h,006h,007h,004h,011h,08ah,02fh	; 7fd8  .().. !......../
	defb 00ch,00fh,030h,011h,031h,032h,033h,034h,00ah,07fh,000h,009h,000h,000h	; 7fe8  ..0.1234......

; ----------------------------------------------------------------------
; DATOS rachas_7FF6: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba) (sigue en el banco 8, en 0x8000); lo leen p07:7D9C
;   (10 bytes)
;   0x7ff6..0x8000  (10 bytes)
DATA_rachas_7FF6:
	defb 07fh,000h,07fh,000h,00ah,000h,083h,001h,002h,069h	; 7ff6  .........i
