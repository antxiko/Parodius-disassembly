; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 03 (se ejecuta en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS resto_A000: lo apuntan con el banco puesto p01:61B4 (0xA000); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:61B4 (2 bytes)
;   0xa000..0xa002  (2 bytes)
DATA_resto_A000:
	defb 008h,009h	; a000

; ======================================================================
; CODIGO 0xa002..0xa03c  (58 bytes)
; ======================================================================


L_A002:
	call 042b5h		;a002   ; el sonido 0x1E, su dibujo y la velocidad segun IX+0F (la direccion)
	call L_A02F		;a005
	ld de,0fd00h		;a008
	ld a,(ix+00fh)		;a00b   ; IX+0F: 0-1 y 4 sin negar; 2-3 y 5 con la velocidad al reves
	ld b,a			;a00e
	cp 002h		;a00f
	jr c,L_A01C		;a011
	cp 004h		;a013
	jr c,L_A019		;a015
	jr z,L_A01C		;a017
L_A019:
	call 0517ch		;a019   ; menos_de: DE = -DE
L_A01C:
	call 08cb3h		;a01c
	bit 2,b		;a01f   ; con el bit 2, sin velocidad en x; con el bit 0, en y al reves
	jp nz,08cd9h		;a021
	rr b		;a024
	ld de,0fd00h		;a026
	call c,0517ch		;a029   ; menos_de: DE = -DE
	jp 08cbah		;a02c
L_A02F:
	ld a,(ix+00fh)		;a02f   ; el dibujo del byte 0xA03C + IX+0F
	ld hl,0a03ch		;a032
	call 044fch		;a035   ; byte_de_hl: A = el byte HL + A
	ld (ix+01ch),a		;a038   ; guarda el dibujo del sprite
L_A03B:
	ret			;a03b

; ----------------------------------------------------------------------
; DATOS resto_A03C: lo apuntan con el banco puesto p03:A032 (0xA03C); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A032 (6 bytes)
;   0xa03c..0xa042  (6 bytes)
DATA_resto_A03C:
	defb 0d8h,0e0h,0e4h,0ech,0dch,0e8h	; a03c

; ======================================================================
; CODIGO 0xa042..0xa0f8  (182 bytes)
; ======================================================================


L_A042:
	res 1,(ix+010h)		;a042   ; sin las marcas 0 y 1 de IX+10, quieto y acelerando en x (0x80, o -0x80)
	res 0,(ix+010h)		;a046   ; pone a cero el bit 0 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	call 08ccfh		;a04a
	ld (ix+017h),002h		;a04d   ; bit 0: acelera en y; bit 1: acelera en x = 0x02
	ld a,(ix+00fh)		;a051
	ld de,00080h		;a054
	bit 0,a		;a057
	call nz,0517ch		;a059   ; menos_de: DE = -DE
	jp 08d0bh		;a05c
L_A05F:
	ld a,(0e340h)		;a05f   ; sin 0xE340 se libera
	and a			;a062
	jp z,08ab2h		;a063
	call L_A08B		;a066   ; el dibujo; la velocidad en x hasta 0x600 (0x400 con el bit 1 de IX+0F)
	bit 1,(ix+00fh)		;a069
	ld hl,00600h		;a06d
	jr z,L_A075		;a070
	ld hl,00400h		;a072
L_A075:
	call 08cc1h		;a075
	bit 7,d		;a078
	call nz,0517ch		;a07a   ; menos_de: DE = -DE
	rst 20h			;a07d
	ret nz			;a07e
	ld d,(ix+01bh)		;a07f   ; al llegar, la aceleracion cambia de signo
	ld e,(ix+01ah)		;a082   ; lee la aceleracion en x (fina)
	call 0517ch		;a085   ; menos_de: DE = -DE
	jp 08d0bh		;a088
L_A08B:
	bit 1,(ix+00fh)		;a08b   ; el color 0x0A (0x0B con el bit 1 de IX+0F)
	ld a,00ah		;a08f
	jr z,L_A094		;a091
	inc a			;a093
L_A094:
	ld (ix+01dh),a		;a094   ; guarda el color del sprite
	res 3,(ix+01ch)		;a097   ; pone a cero el bit 3 de el dibujo del sprite
	bit 7,(ix+00ah)		;a09b   ; hacia la izquierda: el bit 3 del dibujo y el color xor 1
	jr z,L_A0AD		;a09f
	set 3,(ix+01ch)		;a0a1   ; pone a uno el bit 3 de el dibujo del sprite
	ld a,(ix+01dh)		;a0a5   ; lee el color del sprite
	xor 001h		;a0a8
	ld (ix+01dh),a		;a0aa   ; guarda el color del sprite
L_A0AD:
	dec (ix+002h)		;a0ad   ; cada 4 cuadros de IX+02 el dibujo xor 4
	ld a,(ix+002h)		;a0b0
	and 003h		;a0b3
	ret nz			;a0b5
	ld a,(ix+01ch)		;a0b6   ; lee el dibujo del sprite
	xor 004h		;a0b9
	ld (ix+01ch),a		;a0bb   ; guarda el dibujo del sprite
	ret			;a0be
L_A0BF:
	set 4,(ix+010h)		;a0bf   ; al crearlo: el bit 4 de IX+10, en x = 0xF0, acelera en x
	ld (ix+01eh),000h		;a0c3   ; la cuenta de la animacion = 0x00
	ld (ix+006h),0f0h		;a0c7   ; la x = 0xF0
	ld (ix+017h),002h		;a0cb   ; bit 0: acelera en y; bit 1: acelera en x = 0x02
	ld a,(ix+00fh)		;a0cf   ; la aceleracion 0x20 (0x40 con IX+0F par)
	rra			;a0d2
	ld hl,00020h		;a0d3
	jr c,L_A0D9		;a0d6
	add hl,hl			;a0d8
L_A0D9:
	ex de,hl			;a0d9
	call 08d0bh		;a0da
	ld a,(ix+004h)		;a0dd   ; la velocidad de la tabla 0xA0F8 segun la y / 16
	rrca			;a0e0
	rrca			;a0e1
	rrca			;a0e2
	rrca			;a0e3
	dec a			;a0e4
	dec a			;a0e5
	and 007h		;a0e6
	add a,a			;a0e8
	ld hl,0a0f8h		;a0e9
	call 04085h		;a0ec   ; hl_mas_a: HL = HL + A
	ld d,(hl)			;a0ef
	inc hl			;a0f0
	ld h,(hl)			;a0f1
	ld e,000h		;a0f2
	ld l,e			;a0f4
	jp 08cdeh		;a0f5

; ----------------------------------------------------------------------
; DATOS resto_A0F8: lo apuntan con el banco puesto p03:A0E9 (0xA0F8); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A0E9 (16 bytes)
;   0xa0f8..0xa108  (16 bytes)
DATA_resto_A0F8:
	defb 0fbh,003h,0f4h,001h,0f8h,002h,0f9h,0feh,0f7h,003h,0f5h,0feh,0f6h,0ffh,0fah,0fdh	; a0f8  ................

; ======================================================================
; CODIGO 0xa108..0xa2ba  (434 bytes)
; ======================================================================


L_A108:
	ld a,(ix+01eh)		;a108   ; los dibujos 0xF8/0xFC cada 8 cuadros
	inc (ix+01eh)		;a10b   ; sube la cuenta de la animacion
	and 008h		;a10e
	ld a,0f8h		;a110
	jr z,L_A116		;a112
	ld a,0fch		;a114
L_A116:
	ld (ix+01ch),a		;a116   ; guarda el dibujo del sprite
	ret			;a119
L_A11A:
	res 1,(ix+010h)		;a11a   ; sin la marca 1 de IX+10, sin acelerar, quieto y la aceleracion en y 0x80
	ld (ix+017h),000h		;a11e   ; bit 0: acelera en y; bit 1: acelera en x = 0x00
	call 08ccfh		;a122
	ld de,00080h		;a125
	jp 08d04h		;a128
L_A12B:
	ld a,(ix+001h)		;a12b   ; paso 0: cada 8 cuadros el dibujo + 4 hasta 0xF4; luego acelera en y
	dec a			;a12e   ; en el paso 1, nada
	ret z			;a12f
	inc (ix+002h)		;a130   ; cada 8 cuadros (IX+02)
	ld a,(ix+002h)		;a133
	and 007h		;a136
	ret nz			;a138
	ld a,(ix+01ch)		;a139   ; lee el dibujo del sprite
	add a,004h		;a13c
	ld (ix+01ch),a		;a13e   ; guarda el dibujo del sprite
	cp 0f4h		;a141
	ret nz			;a143
	inc (ix+001h)		;a144
	ld (ix+017h),001h		;a147   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ret			;a14b
L_A14C:
	ld a,(0e404h)		;a14c   ; hacia el jugador, con la y movida al azar
	call L_A16C		;a14f   ; la y del jugador movida al azar (p03:A16C)
	ld h,a			;a152   ; HL = (y, x) del jugador
	ld a,(0e406h)		;a153   ; lee la x del jugador
	ld l,a			;a156
	ld a,(0e268h)		;a157   ; la rapidez 0xA0 + 3 x dificultad
	ld b,a			;a15a
	add a,a			;a15b
	add a,b			;a15c
	add a,0a0h		;a15d
	call 08c8fh		;a15f   ; la velocidad hacia ese punto (p02:8C8F)
	ld a,(0e22ch)		;a162   ; con 0xE22C, IX+0D = 1
	and a			;a165
	ret z			;a166
	ld (ix+00dh),001h		;a167   ; los golpes que le quedan (p03:A6F6) = 0x01
	ret			;a16b
L_A16C:
	ld c,a			;a16c   ; A +- (azar & 0x9C) x 2, sin pasarse de 0 a 0xFF
	call 04540h		;a16d   ; D = (azar & 0x9C) x 2
	and 09ch		;a170
	add a,a			;a172
	ld d,a			;a173
	ld a,c			;a174
	jr nc,L_A17C		;a175   ; con el bit 7 del azar, A - D (A + D si se pasa de 0)
	sub d			;a177
	ret nc			;a178
	add a,d			;a179
	add a,d			;a17a
	ret			;a17b
L_A17C:
	add a,d			;a17c   ; sin el, A + D (A - D si se pasa de 0xFF)
	ret nc			;a17d
	sub d			;a17e
	sub d			;a17f
	ret			;a180
L_A181:
	ld a,(ix+00fh)		;a181   ; con IX+0F a 0: la mitad de las veces (R) se libera
	or a			;a184
	jr nz,L_A1AB		;a185
	ld a,r		;a187
	rra			;a189
	rra			;a18a
	jp nc,08ab2h		;a18b
	ld (ix+00eh),000h		;a18e   ; IX+0E = 0
L_A192:
	ld (ix+028h),030h		;a192   ; IX+28 = 0x30 y hacia el jugador con rapidez 0x30
	ld a,030h		;a196
L_A198:
	ld e,(ix+004h)		;a198   ; lee la y
	ld d,(ix+006h)		;a19b   ; lee la x
	call 08f4bh		;a19e   ; la velocidad hacia el jugador (p02:8F4B)
	ld de,(0e8d6h)		;a1a1   ; lee la velocidad en x calculada (16 bits)
	ld hl,(0e8d4h)		;a1a5   ; lee la velocidad en y calculada (16 bits)
	jp 08cdeh		;a1a8   ; IX+09/0A e IX+07/08 = esa velocidad (p02:8CDE)
L_A1AB:
	ld a,(ix+006h)		;a1ab   ; en la mitad izquierda IX+0F = 2
	cp 078h		;a1ae
	jr nc,L_A1B7		;a1b0
	ld a,002h		;a1b2
	ld (ix+00fh),a		;a1b4
L_A1B7:
	ld (ix+02bh),003h		;a1b7   ; IX+2B = 3 vueltas, IX+29 = 8
	ld (ix+029h),008h		;a1bb
	ld a,(0e268h)		;a1bf   ; la velocidad en x -0x600 (-0x400 con dificultad menor de 6)
	cp 006h		;a1c2
	ld de,0fa00h		;a1c4
	jr nc,L_A1CB		;a1c7
	ld d,0fch		;a1c9
L_A1CB:
	ld a,(ix+00fh)		;a1cb   ; con IX+0F = 2, al reves (p00:517C)
	dec a			;a1ce
	jr z,L_A1D4		;a1cf
	call 0517ch		;a1d1   ; menos_de: DE = -DE
L_A1D4:
	ld (ix+02dh),d		;a1d4   ; IX+2D = D; la velocidad en x DE y en y 0
	call 08cbah		;a1d7
	call 08cd4h		;a1da
L_A1DD:
	ld a,(ix+00fh)		;a1dd   ; sin IX+0F, p03:A26A; si no, anima y segun su paso:
	or a			;a1e0
	jp z,L_A26A		;a1e1
	call L_A28B		;a1e4
	ld a,(ix+001h)		;a1e7   ; segun IX+01: 1 gira (p03:A223), 2 p03:A28D
	dec a			;a1ea
	jr z,L_A223		;a1eb
	dec a			;a1ed
	jp z,L_A28D		;a1ee
	dec (ix+029h)		;a1f1   ; paso 0: al acabar IX+29, el paso 1 y el sentido de giro segun la y
	ret nz			;a1f4
	ld (ix+029h),008h		;a1f5
	inc (ix+001h)		;a1f9
	ld a,(ix+004h)		;a1fc   ; lee la y
	cp 058h		;a1ff
	ld a,001h		;a201
	jr c,L_A207		;a203
	neg		;a205
L_A207:
	ld (ix+02ah),a		;a207   ; IX+2A = el sentido de giro (+1 por encima de y = 0x58, -1 por debajo); IX+02 = 2
	ld (ix+002h),002h		;a20a
	ld a,(ix+00fh)		;a20e   ; con IX+0F = 1, desde la direccion 8; si no, desde la 0 y el giro al reves
	dec a			;a211
	jr z,L_A21F		;a212
	ld a,(ix+02ah)		;a214
	neg		;a217
	ld (ix+02ah),a		;a219
	xor a			;a21c
	jr L_A240		;a21d
L_A21F:
	ld a,008h		;a21f
	jr L_A240		;a221
L_A223:
	dec (ix+002h)		;a223   ; paso 1: gira de 1 en 1 (IX+2C, 16 posiciones)
	ret nz			;a226
	ld b,008h		;a227
	ld a,(ix+00fh)		;a229
	dec a			;a22c
	jr z,L_A231		;a22d
	ld b,000h		;a22f
L_A231:
	ld (ix+002h),002h		;a231   ; cada 2 cuadros la direccion + IX+2A (de 0 a 15)
	ld a,(ix+02ch)		;a235   ; la direccion IX+2C + IX+2A
	add a,(ix+02ah)		;a238
	and 00fh		;a23b
	cp b			;a23d   ; al llegar a B (8 con IX+0F = 1, 0 si no), la vuelta esta dada (p03:A24B)
	jr z,L_A24B		;a23e
L_A240:
	ld (ix+02ch),a		;a240   ; la velocidad de la direccion IX+2C (p03:A29B)
	ld b,004h		;a243   ; B = 4: la rapidez
	call L_A29B		;a245   ; la velocidad de la direccion (p03:A29B)
	jp 08cdeh		;a248   ; a IX+09/0A e IX+07/08 (p02:8CDE)
L_A24B:
	call 08cd4h		;a24b   ; dada la vuelta: otra vez recto y una vuelta menos (IX+2B)
	ld d,(ix+02dh)		;a24e   ; la velocidad en x = IX+2D x 0x100, en y 0
	ld e,000h		;a251
	call 08cbah		;a253
	ld (ix+001h),e		;a256   ; IX+01 = 0 (recto) e IX+29 = 8
	ld (ix+029h),008h		;a259
	dec (ix+02bh)		;a25d
	ret nz			;a260
	ld (ix+001h),002h		;a261   ; sin vueltas: el paso 2 y hacia el jugador con rapidez 0xC0
	ld a,0c0h		;a265   ; rapidez 0xC0
	jp L_A198		;a267
L_A26A:
	ld b,001h		;a26a   ; sin IX+0F: espera IX+0E y va hacia el jugador
	ld a,(ix+001h)		;a26c   ; su paso
	or a			;a26f
	jr nz,L_A28D		;a270
	dec (ix+00eh)		;a272
	jr nz,L_A27F		;a275
	inc (ix+001h)		;a277
	ld a,0a0h		;a27a   ; rapidez 0xA0
	jp L_A198		;a27c
L_A27F:
	ld b,003h		;a27f   ; mientras, cada IX+28 cuadros vuelve a mirar
	call L_A28D		;a281
	dec (ix+028h)		;a284   ; IX+28 - 1; a 0, otra vez hacia el jugador (p03:A192)
	ret nz			;a287
	jp L_A192		;a288
L_A28B:
	ld b,003h		;a28b   ; cada 4 cuadros el dibujo xor 4
L_A28D:
	ld a,(0e203h)		;a28d   ; lee la cuenta de cuadros del juego
	and b			;a290   ; cada B + 1 cuadros
	ret nz			;a291
	ld a,(ix+01ch)		;a292   ; lee el dibujo del sprite
	xor 004h		;a295
	ld (ix+01ch),a		;a297   ; guarda el dibujo del sprite
	ret			;a29a
L_A29B:
	push af			;a29b   ; HL y DE = las dos componentes de la direccion A (tablas de 0xA2BA y 0xA2C2) x B
	ld hl,0a2bah		;a29c
	call 044f3h		;a29f   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld hl,00000h		;a2a2
	push bc			;a2a5
L_A2A6:
	add hl,de			;a2a6   ; x B (sumando)
	djnz L_A2A6		;a2a7
	pop bc			;a2a9
	pop af			;a2aa
	push hl			;a2ab
	ld hl,0a2c2h		;a2ac
	call 044f3h		;a2af   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld hl,00000h		;a2b2
L_A2B5:
	add hl,de			;a2b5
	djnz L_A2B5		;a2b6
	pop de			;a2b8
	ret			;a2b9

; ----------------------------------------------------------------------
; DATOS resto_A2BA: lo apuntan con el banco puesto p03:A29C (0xA2BA), p03:A2AC
;   (0xA2C2); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p03:A29C, p03:A2AC (40 bytes)
;   0xa2ba..0xa2e2  (40 bytes)
DATA_resto_A2BA:
	defb 000h,001h,0ddh,000h,0b5h,000h,080h,000h,000h,000h,080h,0ffh,04bh,0ffh,023h,0ffh	; a2ba  ............K.#.
	defb 000h,0ffh,023h,0ffh,04bh,0ffh,080h,0ffh,000h,000h,080h,000h,0b5h,000h,0ddh,000h	; a2ca  ..#.K...........
	defb 000h,001h,0ddh,000h,0b5h,000h,080h,000h	; a2da  ........

; ======================================================================
; CODIGO 0xa2e2..0xa40a  (296 bytes)
; ======================================================================


L_A2E2:
	xor a			;a2e2   ; al crearlo: la animacion a 0; con IX+0F = 1, p03:A36F
	ld (ix+01eh),a		;a2e3   ; guarda la cuenta de la animacion
	ld (ix+01fh),a		;a2e6   ; guarda el paso de la animacion
	ld a,(ix+00fh)		;a2e9
	dec a			;a2ec
	jp z,L_A36F		;a2ed
	ld (ix+017h),003h		;a2f0   ; acelera en y y en x (0x80; en y al reves por debajo de 0x40)
	ld de,00080h		;a2f4
	ld a,(ix+004h)		;a2f7   ; lee la y
	cp 040h		;a2fa
	call nc,0517ch		;a2fc   ; menos_de: DE = -DE
	call 08d04h		;a2ff
	ld de,00080h		;a302
	call 08d0bh		;a305
	call 04540h		;a308   ; la velocidad en x: -(0x200 + azar)
	and 007h		;a30b
	ld d,a			;a30d
	ld e,000h		;a30e
	srl d		;a310
	rr e		;a312
	srl d		;a314
	rr e		;a316
	ld hl,00200h		;a318
	add hl,de			;a31b
	ld (ix+025h),l		;a31c   ; guardada en IX+25/26
	ld (ix+026h),h		;a31f
	ex de,hl			;a322
	call 0517ch		;a323   ; menos_de: DE = -DE
	call 08cbah		;a326
	jp 08cd4h		;a329
L_A32C:
	call 09d20h		;a32c   ; paso 1 no hace nada; si va hacia la izquierda, la x - (1 a 4) al azar
	ld a,(ix+001h)		;a32f
	dec a			;a332
	ret z			;a333
	bit 7,(ix+00ah)		;a334   ; mira el bit 7 de la velocidad en x
	jr z,L_A350		;a338
	call 04540h		;a33a   ; B = 1 a 4 al azar
	and 003h		;a33d
	add a,001h		;a33f
	ld b,a			;a341
	ld a,(ix+006h)		;a342   ; lee la x
	sub b			;a345
	jp c,08ab2h		;a346   ; al salirse por la izquierda, se libera
	ld (ix+006h),a		;a349   ; guarda la x
	cp 00ch		;a34c   ; al llegar a x = 0x0C, p03:A36F
	jr c,L_A36F		;a34e
L_A350:
	call L_A379		;a350   ; la aceleracion hacia IX+25/26
	ld l,(ix+025h)		;a353   ; HL = IX+25/26
	ld h,(ix+026h)		;a356
	call 08cc1h		;a359   ; DE = la velocidad en x (p02:8CC1)
	bit 7,d		;a35c   ; en positivo
	call nz,0517ch		;a35e   ; menos_de: DE = -DE
	rst 20h			;a361   ; al pasar de IX+25/26:
	ret nc			;a362
	ld e,(ix+01ah)		;a363   ; lee la aceleracion en x (fina)
	ld d,(ix+01bh)		;a366   ; lee la aceleracion en x
	call 0517ch		;a369   ; menos_de: DE = -DE
	jp 08d0bh		;a36c   ; a la aceleracion en x (p02:8D0B): al reves
L_A36F:
	ld (ix+017h),000h		;a36f   ; sin acelerar, el paso siguiente y hacia el jugador
	inc (ix+001h)		;a373   ; el paso siguiente
	jp L_A382		;a376
L_A379:
	ld l,(ix+025h)		;a379
	ld h,(ix+026h)		;a37c   ; HL = IX+25/26 (p02:9E33)
	jp 09e33h		;a37f
L_A382:
	ld a,(0e268h)		;a382   ; rapidez 0x60 + 2 x dificultad
	add a,a			;a385
	add a,060h		;a386
	jp 08c82h		;a388
L_A38B:
	ld a,001h		;a38b   ; la velocidad de la direccion IX+0F con rapidez 0x90 + 2 x dificultad
	ld (0e8d3h),a		;a38d   ; 0xE8D3 = 1
	ld d,001h		;a390   ; D = 1
	ld a,(0e268h)		;a392   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;a395
	add a,090h		;a396
	ld (0e8d1h),a		;a398   ; guarda la rapidez del disparo que se calcula
	ld a,(ix+00fh)		;a39b
	cp 006h		;a39e   ; del 0 al 5 hacia un lado, del 6 en adelante hacia el otro
	jr nc,L_A3AE		;a3a0
	add a,a			;a3a2   ; del 0 al 5: 0xE8D9 = 0x28 - 8 x A y 0xE8D2 = 1
	add a,a			;a3a3
	add a,a			;a3a4
	neg		;a3a5
	add a,028h		;a3a7
	ld c,a			;a3a9
	ld a,001h		;a3aa
	jr L_A3B7		;a3ac
L_A3AE:
	sub 006h		;a3ae   ; del 6 en adelante: 0xE8D9 = 8 x (A - 6) + 8 y 0xE8D2 = 0
	add a,a			;a3b0
	add a,a			;a3b1
	add a,a			;a3b2
	add a,008h		;a3b3
	ld c,a			;a3b5
	xor a			;a3b6
L_A3B7:
	ld (0e8d2h),a		;a3b7   ; con p02:8F53 (la direccion en 0xE8D9)
	ld a,c			;a3ba
	ld (0e8d9h),a		;a3bb   ; 0xE8D9 = C
	call 08f53h		;a3be   ; la direccion (p02:8F53)
	ld de,(0e8d6h)		;a3c1   ; lee la velocidad en x calculada (16 bits)
	call 08cbah		;a3c5   ; la velocidad en x
	ld de,(0e8d4h)		;a3c8   ; lee la velocidad en y calculada (16 bits)
	jp 08cb3h		;a3cc   ; y en y
L_A3CF:
	res 2,(ix+010h)		;a3cf   ; sin moverse con su velocidad, -0x200 en y al azar, IX+02 de 0x20 a 0x3F
	call 08cd9h		;a3d3
	ld de,00200h		;a3d6
	call L_A3F4		;a3d9
	ld bc,0201fh		;a3dc
	call L_A3EC		;a3df
L_A3E2:
	ld a,r		;a3e2   ; IX+0E = 0x60 + azar (0 a 0x1F)
	and 01fh		;a3e4
	add a,060h		;a3e6
	ld (ix+00eh),a		;a3e8
	ret			;a3eb
L_A3EC:
	ld a,r		;a3ec   ; IX+02 = B + (R & C)
	and c			;a3ee
	add a,b			;a3ef
	ld (ix+002h),a		;a3f0
	ret			;a3f3
L_A3F4:
	ld a,r		;a3f4   ; la mitad de las veces al reves
	rra			;a3f6
	call c,0517ch		;a3f7   ; menos_de: DE = -DE
	jp 08cb3h		;a3fa   ; IX+07/08 = DE (la velocidad en y)
L_A3FD:
	ld hl,0a4a0h		;a3fd   ; dispara (p03:A479) y su paso; vuelve por p03:A4A0
	push hl			;a400
	call L_A479		;a401   ; dispara (p03:A479)
	ld a,(ix+001h)		;a404   ; su paso (IX+01)
	call 0408fh		;a407   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_A40A: 4 destinos del despachador p00:408F (call en p03:A407, el
;   indice en A): A412, A426, A43E, A458; lo leen p03:A407 (8 bytes)
;   0xa40a..0xa412  (8 bytes)
DATA_tabla_A40A:
	defw 0a412h,0a426h,0a43eh,0a458h	; a40a  -> L_A412 L_A426 L_A43E L_A458

; ======================================================================
; CODIGO 0xa412..0xa498  (134 bytes)
; ======================================================================


L_A412:
	ld a,(0e203h)		;a412   ; paso 0: baja 8 cada dos cuadros hasta y = 0x50
	rra			;a415   ; cada dos cuadros
	ret nc			;a416
	ld a,(ix+004h)		;a417   ; lee la y
	add a,008h		;a41a
	ld (ix+004h),a		;a41c   ; guarda la y
	cp 050h		;a41f   ; hasta y = 0x50
	ret c			;a421
	inc (ix+001h)		;a422   ; el paso siguiente
	ret			;a425
L_A426:
	ld a,(0e203h)		;a426   ; paso 1: a la derecha 8 cada dos cuadros hasta x = 0xF0
	rra			;a429   ; cada dos cuadros
	ret nc			;a42a
	ld a,(ix+006h)		;a42b   ; lee la x
	add a,008h		;a42e
	ld (ix+006h),a		;a430   ; guarda la x
	cp 0f0h		;a433   ; hasta x = 0xF0
	ret c			;a435
	inc (ix+001h)		;a436   ; el paso siguiente, en marcha
	set 2,(ix+010h)		;a439   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ret			;a43d
L_A43E:
	dec (ix+002h)		;a43e   ; paso 2: espera IX+02; entre 0x21 y 0x90 de y, si no, la velocidad en y al reves
	jr z,L_A44A		;a441   ; a 0, quieto un rato
	call L_A469		;a443   ; fuera de 0x21-0x90 en y, rebota (p02:8CF4)
	ret c			;a446
	jp 08cf4h		;a447
L_A44A:
	ld bc,0201fh		;a44a   ; una espera al azar de 0x20 a 0x3F y quieto
	call L_A3EC		;a44d   ; IX+02 = 0x20 + (R & 0x1F)
L_A450:
	res 2,(ix+010h)		;a450   ; sin moverse con su velocidad y el paso siguiente
	inc (ix+001h)		;a454   ; el paso siguiente
	ret			;a457
L_A458:
	dec (ix+002h)		;a458   ; paso 3: al acabar la espera vuelve al 2 en marcha
	ret nz			;a45b
	set 2,(ix+010h)		;a45c   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	dec (ix+001h)		;a460   ; IX+01 - 1
	ld bc,0201fh		;a463   ; IX+02 = 0x20 + (R & 0x1F)
	jp L_A3EC		;a466
L_A469:
	ld a,(ix+004h)		;a469   ; acarreo si sigue dentro: subiendo por debajo de 0x21, bajando por debajo de 0x90
	bit 7,(ix+008h)		;a46c   ; mira el bit 7 de la velocidad en y
	jr z,L_A476		;a470   ; subiendo (velocidad negativa): acarreo con y >= 0x21
	cp 021h		;a472
	ccf			;a474
	ret			;a475
L_A476:
	cp 090h		;a476   ; bajando: acarreo con y < 0x90
	ret			;a478
L_A479:
	ld a,(ix+001h)		;a479   ; del paso 2 en adelante, cada IX+0E cuadros:
	cp 002h		;a47c   ; del paso 2 en adelante
	ret c			;a47e
	dec (ix+00eh)		;a47f   ; IX+0E baja
	ret nz			;a482
	call L_A3E2		;a483   ; IX+0E otra vez (p03:A3E2)
	ld d,0d0h		;a486   ; una ficha del tipo 0x0D en (y - 0x10, x = 0xD0) y el sonido 0x10
	ld a,(ix+004h)		;a488   ; lee la y
	sub 010h		;a48b   ; E = (y - 0x10) & 0xF8
	and 0f8h		;a48d
	ld e,a			;a48f
	ld a,00dh		;a490   ; el tipo 0x0D de 0xE900 (p01:62DA)
	call 062dah		;a492
	jp 0426fh		;a495   ; sonido_10: pide el sonido 0x10

; ----------------------------------------------------------------------
; DATOS resto_A498: lo apuntan con el banco puesto p03:A62A (0xA498), p03:A58A
;   (0xA49C), p03:A3FD (0xA4A0); el tamano es lo que hay hasta lo siguiente,
;   no sale de recorrerlo; lo leen p03:A62A, p03:A58A, p03:A3FD (20 bytes)
;   0xa498..0xa4ac  (20 bytes)
DATA_resto_A498:
	defb 006h,018h,018h,006h,006h,000h,018h,002h,006h,008h,0ddh,07eh,004h,090h,0e6h,0f8h	; a498  ...........~....
	defb 032h,087h,0e3h,0c9h	; a4a8

; ======================================================================
; CODIGO 0xa4ac..0xa52d  (129 bytes)
; ======================================================================


L_A4AC:
	ld (ix+002h),00ah		;a4ac   ; IX+02 = 0x0A e IX+10 = 1
	ld (ix+010h),001h		;a4b0   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x01
	ret			;a4b4
L_A4B5:
	call L_A54B		;a4b5   ; el color; paso 1 p03:A4F5; paso 0 en la y de 0xE387
	ld a,(ix+001h)		;a4b8   ; su paso (IX+01)
	dec a			;a4bb
	jr z,L_A4F5		;a4bc
	ld a,(0e387h)		;a4be   ; paso 0: su y la de 0xE387
	ld (ix+004h),a		;a4c1   ; guarda la y
	ld a,(ix+01ch)		;a4c4   ; los dibujos de 0x80 a 0x90 de 4 en 4
	add a,004h		;a4c7
	cp 094h		;a4c9   ; hasta 0x90, luego otra vez 0x80
	jr c,L_A4CF		;a4cb
	ld a,080h		;a4cd
L_A4CF:
	ld (ix+01ch),a		;a4cf   ; guarda el dibujo del sprite
	dec (ix+002h)		;a4d2   ; al acabar IX+02, el paso 1 y la direccion hacia el jugador (IX+0F: 0 mas abajo, 1 a menos de 0x18, 2 mas arriba)
	ret nz			;a4d5
	inc (ix+001h)		;a4d6   ; el paso 1, IX+02 = 0xFF
	ld (ix+002h),0ffh		;a4d9
	ld a,(0e404h)		;a4dd   ; lee la y del jugador
	sub (ix+004h)		;a4e0   ; le resta la y
	ld b,000h		;a4e3   ; B = 0 si el jugador esta mas abajo, 2 si mas arriba
	jr nc,L_A4EB		;a4e5
	ld b,002h		;a4e7
	neg		;a4e9
L_A4EB:
	cp 018h		;a4eb   ; a menos de 0x18, B = 1
	jr nc,L_A4F1		;a4ed
	ld b,001h		;a4ef
L_A4F1:
	ld (ix+00fh),b		;a4f1   ; IX+0F = B
	ret			;a4f4
L_A4F5:
	ld a,(ix+006h)		;a4f5   ; paso 1: la x 0x10 menos; al salirse se libera
	sub 010h		;a4f8   ; x - 0x10
	ld (ix+006h),a		;a4fa   ; guarda la x
	jp c,08ab2h		;a4fd   ; al salirse, se libera
	ld a,(ix+00fh)		;a500   ; y la y y el dibujo de la tabla 0xA52D + 10 x direccion, por turno de 5
	add a,a			;a503   ; x 10
	ld b,a			;a504
	add a,a			;a505
	add a,a			;a506
	add a,b			;a507
	ld de,0a52dh		;a508
	call 0408ah		;a50b   ; de_mas_a: DE = DE + A
	ld a,(ix+002h)		;a50e   ; IX+02 + 1, de 0 a 4
	inc a			;a511
	cp 005h		;a512
	jr c,L_A517		;a514
	xor a			;a516
L_A517:
	ld (ix+002h),a		;a517
	call 044ech		;a51a   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld a,(ix+004h)		;a51d   ; lee la y
	add a,e			;a520   ; la y + E
	ld (ix+004h),a		;a521   ; guarda la y
	cp 0b0h		;a524   ; por debajo de 0xB0, se libera
	jp nc,08ab2h		;a526   ; por debajo de 0xB0, se libera
	ld (ix+01ch),d		;a529   ; guarda el dibujo del sprite
	ret			;a52c

; ----------------------------------------------------------------------
; DATOS resto_A52D: lo apuntan con el banco puesto p03:A508 (0xA52D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A508 (30 bytes)
;   0xa52d..0xa54b  (30 bytes)
DATA_resto_A52D:
	defb 002h,090h,00eh,088h,003h,084h,0f9h,08ch,004h,084h,008h,080h,0fah,084h,006h,088h	; a52d  ................
	defb 0fbh,08ch,0f9h,090h,005h,080h,0f2h,08ch,0fch,08ch,005h,080h,0f2h,08ch	; a53d  ..............

; ======================================================================
; CODIGO 0xa54b..0xa55d  (18 bytes)
; ======================================================================


L_A54B:
	call L_A552		;a54b   ; IX+1D = el color de p03:A552
	ld (ix+01dh),a		;a54e   ; guarda el color del sprite
	ret			;a551
L_A552:
	ld a,(0e203h)		;a552   ; el byte de 0xA55D + (cuadros & 15)
	and 00fh		;a555
	ld hl,0a55dh		;a557
	jp 044fch		;a55a   ; byte_de_hl: A = el byte HL + A

; ----------------------------------------------------------------------
; DATOS resto_A55D: lo apuntan con el banco puesto p03:A557 (0xA55D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A557 (16 bytes)
;   0xa55d..0xa56d  (16 bytes)
DATA_resto_A55D:
	defb 008h,00ah,005h,003h,002h,007h,005h,00fh,00dh,00bh,00dh,00bh,005h,009h,00ah,00dh	; a55d  ................

; ======================================================================
; CODIGO 0xa56d..0xa594  (39 bytes)
; ======================================================================


L_A56D:
	res 2,(ix+010h)		;a56d   ; al crearlo: sin moverse solo, -0x400 en y al azar, IX+02 de 0x40 a 0x5F
	call 08cd9h		;a571
	ld de,00400h		;a574
	call L_A3F4		;a577
	ld bc,0401fh		;a57a
	call L_A3EC		;a57d
L_A580:
	ld a,r		;a580   ; IX+0E = 0x10 + azar (0 a 0x1F)
	and 01fh		;a582
	add a,010h		;a584
	ld (ix+00eh),a		;a586
	ret			;a589
L_A58A:
	ld hl,0a49ch		;a58a   ; su paso (tabla de detras); vuelve por p03:A49C
	push hl			;a58d
	ld a,(ix+001h)		;a58e   ; su paso (IX+01)
	call 0408fh		;a591   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_A594: 6 destinos del despachador p00:408F (call en p03:A591, el
;   indice en A): A412, A426, A5A0, A5B6, A5CB, A5D6; lo leen p03:A591 (12
;   bytes)
;   0xa594..0xa5a0  (12 bytes)
DATA_tabla_A594:
	defw 0a412h,0a426h,0a5a0h,0a5b6h,0a5cbh,0a5d6h	; a594

; ======================================================================
; CODIGO 0xa5a0..0xa637  (151 bytes)
; ======================================================================


L_A5A0:
	dec (ix+002h)		;a5a0   ; paso 0: espera 0x10 y se para; mientras, dispara y rebota en y
	jr nz,L_A5AC		;a5a3
	ld (ix+002h),010h		;a5a5
	jp L_A450		;a5a9
L_A5AC:
	call L_A5F3		;a5ac
	call L_A469		;a5af   ; fuera de 0x21-0x90 en y, rebota (p02:8CF4)
	ret c			;a5b2
	jp 08cf4h		;a5b3
L_A5B6:
	dec (ix+002h)		;a5b6   ; paso 1: al acabar la espera, hacia la izquierda (-0x1000)
	ret nz			;a5b9
	ld de,0f000h		;a5ba
L_A5BD:
	call 08cbah		;a5bd   ; sin velocidad en y, el paso siguiente y en marcha
	call 08cd4h		;a5c0
	inc (ix+001h)		;a5c3
	set 2,(ix+010h)		;a5c6   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ret			;a5ca
L_A5CB:
	ld a,(ix+006h)		;a5cb   ; paso 2: al llegar a x = 0x10, hacia la derecha (0x1000)
	cp 010h		;a5ce
	ret nc			;a5d0
	ld de,01000h		;a5d1
	jr L_A5BD		;a5d4
L_A5D6:
	ld a,(ix+006h)		;a5d6   ; paso 3: al llegar a x = 0xF0, vuelve al paso 2 parado
	cp 0f0h		;a5d9
	ret c			;a5db
	ld (ix+001h),002h		;a5dc   ; IX+01 = 2
	set 2,(ix+010h)		;a5e0   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	call 08cd9h		;a5e4   ; y como al crearlo
	ld de,00400h		;a5e7
	call L_A3F4		;a5ea
	ld bc,0401fh		;a5ed
	jp L_A3EC		;a5f0
L_A5F3:
	dec (ix+00eh)		;a5f3   ; cada IX+0E cuadros: una ficha del tipo 0x1C en (y, x - 8) y el sonido 0x52
	ret nz			;a5f6
	call L_A580		;a5f7
	ld a,(ix+006h)		;a5fa   ; lee la x
	sub 008h		;a5fd
	ld d,a			;a5ff
	ld e,(ix+004h)		;a600   ; lee la y
	ld c,000h		;a603
	ld a,01ch		;a605
	call 08b20h		;a607
	jp 0439bh		;a60a   ; sonido_52: pide el sonido 0x52
L_A60D:
	res 2,(ix+010h)		;a60d   ; al crearlo: como p03:A56D
	call 08cd9h		;a611
	ld de,00400h		;a614
	call L_A3F4		;a617
	ld bc,0401fh		;a61a
	call L_A3EC		;a61d
L_A620:
	ld a,r		;a620   ; IX+0E = 0x50 + azar
	and 01fh		;a622
	add a,050h		;a624
	ld (ix+00eh),a		;a626
	ret			;a629
L_A62A:
	ld hl,0a498h		;a62a   ; dispara (p03:A65E) y su paso; vuelve por p03:A498
	push hl			;a62d
	call L_A65E		;a62e
	ld a,(ix+001h)		;a631   ; su paso (IX+01)
	call 0408fh		;a634   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_A637: 4 destinos del despachador p00:408F (call en p03:A634, el
;   indice en A): A412, A426, A63F, A652; lo leen p03:A634 (8 bytes)
;   0xa637..0xa63f  (8 bytes)
DATA_tabla_A637:
	defw 0a412h,0a426h,0a63fh,0a652h	; a637  -> L_A412 L_A426 L_A63F L_A652

; ======================================================================
; CODIGO 0xa63f..0xa916  (727 bytes)
; ======================================================================


L_A63F:
	dec (ix+002h)		;a63f   ; paso 0: espera 0x40 y se para
	jr nz,L_A64B		;a642
	ld (ix+002h),040h		;a644
	jp L_A450		;a648
L_A64B:
	call L_A469		;a64b   ; fuera de 0x21-0x90 en y, rebota (p02:8CF4)
	ret c			;a64e
	jp 08cf4h		;a64f
L_A652:
	dec (ix+002h)		;a652   ; paso 1: al acabar, otra vez en marcha
	ret nz			;a655
	dec (ix+001h)		;a656   ; IX+01 - 1
	set 2,(ix+010h)		;a659   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ret			;a65d
L_A65E:
	ld a,(ix+001h)		;a65e   ; del paso 2 en adelante, cada IX+0E cuadros: 4 fichas del tipo 0x0E en x = 0xE0
	cp 002h		;a661
	ret c			;a663
	dec (ix+00eh)		;a664   ; cada IX+0E cuadros
	ret nz			;a667
	call L_A620		;a668
	ld b,000h		;a66b   ; B = 0 a 3
L_A66D:
	push bc			;a66d
	ld d,0e0h		;a66e   ; en x = 0xE0 y su y
	ld e,(ix+004h)		;a670   ; lee la y
	ld a,00eh		;a673   ; una ficha del tipo 0x0E de 0xE900 (p01:62DA)
	call 062dah		;a675
	pop bc			;a678
	inc b			;a679   ; las 4
	ld a,b			;a67a
	cp 004h		;a67b
	jr c,L_A66D		;a67d
	jp 0426fh		;a67f   ; y el sonido 0x10
L_A682:
	ld ix,0e500h		;a682   ; los disparos del jugador contra los enemigos: los 12 de 0xE500, C = 0x10
	ld bc,00c10h		;a686   ; B = 12 fichas, C = 0x10
L_A689:
	push bc			;a689
	bit 1,(ix+010h)		;a68a   ; solo los que se pueden tocar (bit 1 de IX+10)
	jr z,L_A6A6		;a68e   ; las que no, la siguiente
	ld iy,0e470h		;a690   ; contra cada disparo (IY)
	ld de,00010h		;a694
	ld b,009h		;a697   ; los 9 disparos
L_A699:
	ld a,(iy+000h)		;a699   ; cada disparo en uso (IY): acarreo si le da
	or a			;a69c
	call nz,L_A6AF		;a69d
	jr c,L_A6A6		;a6a0   ; le dio: la ficha siguiente
	add iy,de		;a6a2   ; el siguiente (0x10 bytes)
	djnz L_A699		;a6a4
L_A6A6:
	ld de,00040h		;a6a6   ; la ficha siguiente (0x40 bytes)
	add ix,de		;a6a9   ; 0x40 bytes
	pop bc			;a6ab
	djnz L_A689		;a6ac
	ret			;a6ae
L_A6AF:
	ld a,(ix+004h)		;a6af   ; por encima: a menos de 0x10; por debajo, a menos del alto del disparo (IY+0D)
	sub (iy+003h)		;a6b2   ; la y menos la del disparo
	jp nc,L_A6C0		;a6b5
	neg		;a6b8   ; con el disparo mas abajo, a menos de C
	dec a			;a6ba
	cp c			;a6bb
	jp c,L_A6C4		;a6bc
	ret			;a6bf
L_A6C0:
	cp (iy+00dh)		;a6c0   ; con el disparo mas arriba, a menos de su alto (IY+0D)
	ret nc			;a6c3
L_A6C4:
	ld a,(ix+006h)		;a6c4   ; por la izquierda: a menos de 0x10; por la derecha, del ancho (IY+0C)
	sub (iy+005h)		;a6c7   ; la x menos la del disparo
	jp nc,L_A6D4		;a6ca
	neg		;a6cd   ; con el disparo a la derecha, a menos de C
	cp c			;a6cf
	jp c,L_A6D8		;a6d0
	ret			;a6d3
L_A6D4:
	cp (iy+00ch)		;a6d4   ; a la izquierda, a menos de su ancho (IY+0C)
	ret nc			;a6d7
L_A6D8:
	call L_A6DD		;a6d8   ; le da: acarreo
	scf			;a6db   ; acarreo: le dio
	ret			;a6dc
L_A6DD:
	ld a,(iy+000h)		;a6dd   ; los disparos de tipo 1 a 3 se acaban; los demas siguen
	cp 004h		;a6e0
	jr nc,L_A6E8		;a6e2
	ld (iy+000h),000h		;a6e4
L_A6E8:
	ld a,(ix+000h)		;a6e8   ; el tipo 0x26 va a p03:AABC; con el bit 4 de IX+10, solo se acaba el disparo
	cp 026h		;a6eb
	jp z,L_AABC		;a6ed
	bit 4,(ix+010h)		;a6f0
	jr nz,L_A76B		;a6f4
	dec (ix+00dh)		;a6f6   ; un golpe menos (IX+0D); los tipos 0x2A-0x2C suenan (0x0B) en cada golpe
	jr z,L_A706		;a6f9   ; sin golpes, p03:A706
	ld a,(ix+000h)		;a6fb
	sub 02ah		;a6fe
	cp 003h		;a700
	ret nc			;a702
	jp 04256h		;a703   ; sonido_0B: pide el sonido 0x0B
L_A706:
	ld de,00001h		;a706   ; sin golpes: los puntos (0x0001, o 0x0100 los tipos 0x2A-0x2C)
	ld a,(ix+000h)		;a709
	sub 02ah		;a70c
	cp 003h		;a70e
	jr nc,L_A715		;a710
	ld de,00100h		;a712
L_A715:
	call 05053h		;a715   ; los puntos (p00:5053)
	ld a,(ix+000h)		;a718   ; el tipo 0x12: p03:A73E; los 0x2A-0x2C: p03:A74F
	cp 012h		;a71b
	jr z,L_A73E		;a71d
	sub 02ah		;a71f
	cp 003h		;a721
	jr c,L_A74F		;a723
	call L_A772		;a725   ; a veces dispara al morir, el sonido de su clase, el grupo y una explosion (tipo 0x0F)
	call L_A78C		;a728   ; el sonido de su clase (p03:A78C)
	call L_A7AB		;a72b   ; su grupo (p03:A7AB)
	push bc			;a72e
	call 08ab2h		;a72f   ; se libera
	pop bc			;a732
	ld a,00fh		;a733   ; una ficha del tipo 0x0F en su sitio
	ld e,(ix+004h)		;a735
	ld d,(ix+006h)		;a738
	jp 08b20h		;a73b
L_A73E:
	call 08ab9h		;a73e   ; el tipo 0x12 deja un 0x15 con IX+2A
	ld a,015h		;a741
	ld e,(ix+004h)		;a743
	ld d,(ix+006h)		;a746
	ld b,(ix+02ah)		;a749
	jp 08b20h		;a74c
L_A74F:
	ld a,(ix+004h)		;a74f   ; los 0x2A-0x2C: algo en su sitio (p03:A8CA) y el sonido 0x0C
	sub 008h		;a752   ; la y - 8 (como poco 0)
	jr nc,L_A757		;a754
	xor a			;a756
L_A757:
	ld e,a			;a757
	ld a,(ix+006h)		;a758   ; la x, como mucho 0xE0
	cp 0e0h		;a75b
	jr c,L_A761		;a75d
	ld a,0e0h		;a75f
L_A761:
	ld d,a			;a761
	call L_A8CA		;a762
	call 08ab2h		;a765   ; se libera
	jp 0425bh		;a768   ; sonido_0C: pide el sonido 0x0C
L_A76B:
	ld (iy+000h),000h		;a76b   ; el disparo se acaba y el sonido 0x27
	jp 042e2h		;a76f   ; sonido_27: pide el sonido 0x27
L_A772:
	ld a,(0e24ah)		;a772   ; tras acabar la fase 6 y con la dificultad de 0x0C en adelante, una de cada 4 veces dispara al morir
	or a			;a775
	ret z			;a776
	ld a,(0e268h)		;a777   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 00ch		;a77a
	ret c			;a77c
	ld a,(0e331h)		;a77d   ; lee el azar (p00:4547 le suma 3 x A)
	and 003h		;a780
	ret nz			;a782
	ld e,(ix+004h)		;a783   ; dispara desde su sitio (p02:8EDC)
	ld d,(ix+006h)		;a786
	jp 08edch		;a789
L_A78C:
	ld a,(ix+000h)		;a78c   ; el sonido segun los bits 4-5 del primer byte de su plantilla (0x18, 0x19, 0x29 o 0x1A)
	ld l,a			;a78f
	ld h,000h		;a790   ; HL = 0x8D11 + 4 x tipo (su plantilla)
	add hl,hl			;a792
	add hl,hl			;a793
	ld de,08d11h		;a794
	add hl,de			;a797
	ld a,(hl)			;a798
	and 030h		;a799
	jp z,04297h		;a79b   ; sonido_18: pide el sonido 0x18
	sub 010h		;a79e
	jp z,0429ch		;a7a0   ; sonido_19: pide el sonido 0x19
	sub 010h		;a7a3
	jp z,042ech		;a7a5   ; sonido_29: pide el sonido 0x29
	jp 042a1h		;a7a8   ; sonido_1A: pide el sonido 0x1A
L_A7AB:
	ld c,(ix+00ch)		;a7ab   ; del grupo: si era el ultimo, C + 1 (lo da el grupo entero)
	ld a,(ix+015h)		;a7ae
	and a			;a7b1
	ret z			;a7b2
	ld c,000h		;a7b3   ; C = 0; sin grupo (IX+15), nada
	ld a,(ix+016h)		;a7b5   ; su grupo (IX+16) en 0xE390 (p01:6CBC); sin el, nada
	call 06cbch		;a7b8
	ret c			;a7bb
	ld a,(hl)			;a7bc   ; uno menos en su cuenta (el byte 3); al llegar a 0, el grupo se borra y C = 1
	inc l			;a7bd
	inc l			;a7be
	dec (hl)			;a7bf
	ret nz			;a7c0
	dec l			;a7c1
	dec l			;a7c2
	ld (hl),000h		;a7c3
	inc c			;a7c5
	ret			;a7c6
L_A7C7:
	ld a,(0e340h)		;a7c7   ; los disparos del jugador contra las fichas de 0xE900 (con 0xE340 a 0 o 2)
	or a			;a7ca
	jr z,L_A7D0		;a7cb   ; solo con 0xE340 a 0 o 2
	cp 002h		;a7cd
	ret nz			;a7cf
L_A7D0:
	ld b,008h		;a7d0   ; las 8 fichas de 0xE900 (0x10 bytes cada una)
	ld ix,0e900h		;a7d2   ; apunta a las 8 fichas de 0x10 bytes que se pintan en el escenario
L_A7D6:
	push bc			;a7d6
	ld a,(ix+000h)		;a7d7   ; lee el tipo de la ficha (0: libre)
	and a			;a7da   ; las que estan en uso
	jr z,L_A7F3		;a7db
	ld iy,0e470h		;a7dd   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	ld de,00010h		;a7e1
	ld b,009h		;a7e4   ; contra los 9 disparos (0x10 bytes cada uno)
L_A7E6:
	ld a,(iy+000h)		;a7e6   ; cada disparo en uso (IY): acarreo si le da
	or a			;a7e9
	call nz,L_A7FC		;a7ea
	jr c,L_A7F3		;a7ed   ; le dio: la ficha siguiente
	add iy,de		;a7ef   ; el siguiente (0x10 bytes)
	djnz L_A7E6		;a7f1
L_A7F3:
	ld de,00010h		;a7f3   ; la ficha siguiente
	add ix,de		;a7f6
	pop bc			;a7f8
	djnz L_A7D6		;a7f9
	ret			;a7fb
L_A7FC:
	ld a,(ix+00dh)		;a7fc   ; con IX+0D negativo no se toca; 0: el rectangulo del ancho y alto de la ficha
	or a			;a7ff
	ret m			;a800
	jr z,L_A844		;a801   ; con 0, el ancho y alto de la ficha (p03:A844)
	add a,a			;a803   ; si no, el rectangulo de la tabla 0xAD04 + 4 x IX+0D
	add a,a			;a804
	ld hl,0ad04h		;a805
	call 04085h		;a808   ; hl_mas_a: HL = HL + A
	ld (0f000h),hl		;a80b   ; la fila de la tabla, en 0xF000
	ld a,(ix+004h)		;a80e   ; la y + el desplazamiento contra la del disparo
	add a,(hl)			;a811   ; la y + el primer byte, menos la del disparo
	sub (iy+003h)		;a812
	jp nc,L_A822		;a815
	neg		;a818   ; con el disparo mas abajo, a menos del tercer byte
	dec a			;a81a
	inc hl			;a81b
	inc hl			;a81c
	cp (hl)			;a81d
	jp c,L_A826		;a81e
	ret			;a821   ; fuera
L_A822:
	cp (iy+00dh)		;a822   ; con el disparo mas arriba, a menos de su alto (IY+0D)
	ret nc			;a825
L_A826:
	ld hl,(0f000h)		;a826   ; y la x
	inc hl			;a829
	ld a,(ix+006h)		;a82a   ; la x + el segundo byte de la tabla (0xF000) contra la del disparo
	add a,(hl)			;a82d
	sub (iy+005h)		;a82e   ; menos la x del disparo
	jp nc,L_A83D		;a831
	neg		;a834   ; con el disparo a la derecha, a menos del cuarto byte: le da
	inc hl			;a836
	inc hl			;a837
	cp (hl)			;a838
	jp c,L_A87F		;a839
	ret			;a83c
L_A83D:
	cp (iy+00ch)		;a83d   ; con el disparo a la izquierda, a menos de su ancho (IY+0C): le da
	jp c,L_A87F		;a840
	ret			;a843
L_A844:
	ld a,(ix+004h)		;a844   ; con el ancho (IX+09) y el alto (IX+0A) de la ficha, en caracteres x 8
	sub (iy+003h)		;a847   ; la y contra la del disparo
	jp nc,L_A85E		;a84a
	neg		;a84d   ; con el disparo mas abajo, a menos de su alto (IX+0A) x 8
	dec a			;a84f
	ld c,(ix+00ah)		;a850   ; C = el alto (IX+0A) x 8
	sla c		;a853
	sla c		;a855
	sla c		;a857
	cp c			;a859
	jp c,L_A862		;a85a   ; dentro: la x
	ret			;a85d
L_A85E:
	cp (iy+00dh)		;a85e   ; con el disparo mas arriba, a menos de su alto (IY+0D)
	ret nc			;a861
L_A862:
	ld a,(ix+006h)		;a862   ; la x contra la del disparo
	sub (iy+005h)		;a865
	jp nc,L_A87B		;a868
	neg		;a86b   ; con el disparo a la derecha, a menos de su ancho (IX+09) x 8: le da
	ld c,(ix+009h)		;a86d   ; C = el ancho (IX+09) x 8
	sla c		;a870
	sla c		;a872
	sla c		;a874
	cp c			;a876
	jp c,L_A87F		;a877
	ret			;a87a
L_A87B:
	cp (iy+00ch)		;a87b   ; con el disparo a la izquierda, a menos de su ancho (IY+0C)
	ret nc			;a87e
L_A87F:
	call L_A884		;a87f   ; le da: acarreo
	scf			;a882   ; acarreo: le dio
	ret			;a883
L_A884:
	ld a,(iy+000h)		;a884   ; el disparo de tipo 1 a 3 se acaba
	cp 004h		;a887   ; los de tipo 4 en adelante siguen
	jr nc,L_A88F		;a889
	ld (iy+000h),000h		;a88b
L_A88F:
	dec (ix+008h)		;a88f   ; un golpe menos (IX+08); al acabar: 0x0010 puntos y el sonido 0x1A
	ret nz			;a892
	ld de,00010h		;a893   ; 0x0010 puntos
	call 05053h		;a896
	call 042a1h		;a899   ; sonido_1A: pide el sonido 0x1A
	call 06f2fh		;a89c   ; la ficha se libera y deja algo en su sitio
	ld e,(ix+004h)		;a89f   ; E = su y, D = su x
	ld d,(ix+006h)		;a8a2
	ld hl,0f8f8h		;a8a5   ; HL = 0xF8F8 (no se usa: lo pisa la tabla de detras)
	ld a,(ix+007h)		;a8a8   ; el desplazamiento de la tabla 0xAD14 + dibujo
	push de			;a8ab
	ld hl,0ad14h		;a8ac
	call 04085h		;a8af   ; hl_mas_a: HL = HL + A
	ld d,000h		;a8b2
	ld e,(hl)			;a8b4
	ex de,hl			;a8b5
	pop de			;a8b6
	ld a,l			;a8b7   ; la y + ese byte; la x igual (H = 0)
	add a,e			;a8b8
	ld e,a			;a8b9
	ld c,d			;a8ba
	ld a,h			;a8bb
	add a,d			;a8bc
	ld d,a			;a8bd
	cp 0e0h		;a8be   ; sin pasar del borde derecho
	jr c,L_A8CA		;a8c0
	bit 7,c		;a8c2   ; de 0xE0 en adelante: 0xE0 si venia de la derecha (bit 7), 0 si no
	ld d,0e0h		;a8c4
	jr nz,L_A8CA		;a8c6
	ld d,000h		;a8c8
L_A8CA:
	ld a,d			;a8ca   ; dentro de la pantalla, en el primero libre de los 4 objetos de 0xEB80
	cp 0e8h		;a8cb
	ret nc			;a8cd
	ld a,e			;a8ce   ; y con y de 0xA8 en adelante, nada
	cp 0a8h		;a8cf
	ret nc			;a8d1
	ld hl,0eb80h		;a8d2   ; los 4 objetos de 0xEB80 (8 bytes cada uno)
	ld b,004h		;a8d5
L_A8D7:
	ld a,(hl)			;a8d7   ; el primero libre de los 4 (8 bytes cada uno)
	and a			;a8d8
	jr z,L_A8E3		;a8d9
	ld a,008h		;a8db
	add a,l			;a8dd
	ld l,a			;a8de
	djnz L_A8D7		;a8df
	xor a			;a8e1   ; sin sitio: sin acarreo
	ret			;a8e2
L_A8E3:
	ld a,005h		;a8e3   ; tipo 5 - B, cuenta 4, y, x y 2: acarreo
	sub b			;a8e5
	ld (hl),a			;a8e6
	inc l			;a8e7
	ld (hl),004h		;a8e8
	inc l			;a8ea
	ld (hl),e			;a8eb
	inc l			;a8ec
	ld (hl),d			;a8ed
	inc l			;a8ee
	inc l			;a8ef
	inc l			;a8f0
	ld (hl),002h		;a8f1   ; el byte 6 = 2 y acarreo
	scf			;a8f3
	ret			;a8f4
L_A8F5:
	ld a,(0e24eh)		;a8f5   ; el rectangulo del jugador segun el personaje (0xA916 + 4 x 0xE24E)
	add a,a			;a8f8
	add a,a			;a8f9
	ld hl,0a916h		;a8fa
	call 04085h		;a8fd   ; hl_mas_a: HL = HL + A
	ld a,(0e404h)		;a900   ; lee la y del jugador
	add a,(hl)			;a903   ; E, D = su esquina; C', B' = alto y ancho
	ld e,a			;a904   ; E = la y del jugador + el byte 0
	inc hl			;a905
	ld a,(0e406h)		;a906   ; lee la x del jugador
	add a,(hl)			;a909   ; D = la x + el byte 1
	ld d,a			;a90a
	inc hl			;a90b
	ld a,(hl)			;a90c   ; C' = el byte 2 (el alto)
	exx			;a90d
	ld c,a			;a90e
	exx			;a90f
	inc hl			;a910
	ld a,(hl)			;a911   ; B' = el byte 3 (el ancho)
	exx			;a912
	ld b,a			;a913
	exx			;a914
	ret			;a915

; ----------------------------------------------------------------------
; DATOS resto_A916: lo apuntan con el banco puesto p03:A8FA (0xA916); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A8FA (20 bytes)
;   0xa916..0xa92a  (20 bytes)
DATA_resto_A916:
	defb 002h,001h,00ch,00dh,004h,001h,008h,00dh,002h,001h,00ch,00dh,002h,001h,00ch,00dh	; a916  ................
	defb 004h,001h,008h,00ch	; a926

; ======================================================================
; CODIGO 0xa92a..0xa946  (28 bytes)
; ======================================================================


L_A92A:
	ld a,(0e24eh)		;a92a   ; otro rectangulo del jugador (0xA946 + 4 x personaje): E, D y HL
	add a,a			;a92d
	add a,a			;a92e
	ld hl,0a946h		;a92f
	call 04085h		;a932   ; hl_mas_a: HL = HL + A
	ld a,(0e404h)		;a935   ; lee la y del jugador
	add a,(hl)			;a938   ; E = la y del jugador + el byte 0
	ld e,a			;a939
	inc hl			;a93a
	ld a,(0e406h)		;a93b   ; lee la x del jugador
	add a,(hl)			;a93e   ; D = la x + el byte 1
	ld d,a			;a93f
	inc hl			;a940
	ld a,(hl)			;a941   ; HL = los bytes 2 y 3
	inc hl			;a942
	ld h,(hl)			;a943
	ld l,a			;a944
	ret			;a945

; ----------------------------------------------------------------------
; DATOS resto_A946: lo apuntan con el banco puesto p03:A92F (0xA946); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A92F (20 bytes)
;   0xa946..0xa95a  (20 bytes)
DATA_resto_A946:
	defb 002h,002h,00ch,00ah,004h,002h,008h,00ah,002h,002h,00ch,00ah,002h,002h,00ch,00ah	; a946  ................
	defb 004h,002h,006h,008h	; a956

; ======================================================================
; CODIGO 0xa95a..0xaaaa  (336 bytes)
; ======================================================================


L_A95A:
	ld a,(0e400h)		;a95a   ; los disparos de los enemigos contra el jugador
	dec a			;a95d   ; sin jugador, nada
	ret m			;a95e
	call L_A8F5		;a95f   ; su rectangulo (p03:A8F5)
	ld ix,0e800h		;a962   ; apunta a los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)
	ld l,009h		;a966   ; los 9 disparos de 0xE800 (0x10 bytes cada uno)
	ld bc,00202h		;a968
	exx			;a96b
	ld de,00010h		;a96c
	exx			;a96f
	call L_A981		;a970   ; si le da, el disparo se acaba y, salvo con el efecto 5, el jugador tocado
	ret nc			;a973   ; ninguno le da
	ld (ix+000h),000h		;a974
	ld a,(0e436h)		;a978   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 005h		;a97b   ; con el efecto 5, nada mas
	ret z			;a97d
	jp L_AA5D		;a97e   ; el jugador tocado (p03:AA5D)
L_A981:
	ld a,(ix+000h)		;a981   ; cada disparo de 0xE800 en uso
	or a			;a984   ; libres o con el bit 7, el siguiente
	jr z,L_A9A0		;a985
	jp m,L_A9A0		;a987
	ld a,(ix+004h)		;a98a   ; dentro del rectangulo en y (C')
	sub e			;a98d   ; la y del disparo - E
	exx			;a98e
	cp c			;a98f
	exx			;a990
	jr c,L_A996		;a991   ; a menos de C' por arriba o por abajo
	add a,c			;a993
	jr nc,L_A9A0		;a994
L_A996:
	ld a,(ix+006h)		;a996   ; y en x (B'): acarreo
	sub d			;a999
	exx			;a99a
	cp b			;a99b
	exx			;a99c
	ret c			;a99d   ; y en x, a menos de B': acarreo
	add a,b			;a99e
	ret c			;a99f
L_A9A0:
	exx			;a9a0   ; el siguiente
	add ix,de		;a9a1
	exx			;a9a3
	dec l			;a9a4
	jr nz,L_A981		;a9a5
	xor a			;a9a7   ; ninguno: sin acarreo
	ret			;a9a8
L_A9A9:
	ld a,(0e436h)		;a9a9   ; con barrera (0xE400 = 2) y sin el efecto 5:
	cp 005h		;a9ac   ; con el efecto 5, nada
	ret z			;a9ae
	ld a,(0e400h)		;a9af   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	cp 002h		;a9b2   ; sin barrera (0xE400 = 2), nada
	ret nz			;a9b4
	ld a,(0e404h)		;a9b5   ; la barrera, delante del jugador (x + 0x0C)
	ld l,a			;a9b8   ; L = la y del jugador, H = su x + 0x0C
	ld a,(0e406h)		;a9b9   ; lee la x del jugador
	add a,00ch		;a9bc
	ld h,a			;a9be
	ld ix,0e800h		;a9bf   ; apunta a los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)
	ld de,00010h		;a9c3   ; los 9 de 0xE800
	ld b,009h		;a9c6
L_A9C8:
	ld a,(ix+000h)		;a9c8   ; cada disparo enemigo que entra en ella se acaba y le quita un golpe
	and a			;a9cb   ; las que estan en uso y sin el bit 7
	jp z,L_A9E6		;a9cc
	jp m,L_A9E6		;a9cf
	ld a,l			;a9d2   ; en y, de 2 por encima a 0x10 por debajo de la barrera (L)
	sub (ix+004h)		;a9d3
	add a,010h		;a9d6
	cp 013h		;a9d8
	jr nc,L_A9E6		;a9da
	ld a,h			;a9dc   ; en x, de 2 a 0x0C a la derecha de la barrera (H)
	sub (ix+006h)		;a9dd
	add a,00ch		;a9e0
	cp 00bh		;a9e2
	jr c,L_A9EB		;a9e4
L_A9E6:
	add ix,de		;a9e6   ; el siguiente
	djnz L_A9C8		;a9e8
	ret			;a9ea
L_A9EB:
	ld (ix+000h),000h		;a9eb   ; se acaba y la barrera, un golpe menos (p03:AA1F)
	jp L_AA1F		;a9ef
L_A9F2:
	ld a,(0e436h)		;a9f2   ; con barrera: los enemigos que la tocan (salvo los objetos 0x20-0x28 y 0x2A-0x2C) mueren
	cp 005h		;a9f5
	ret z			;a9f7   ; con el efecto 5, nada
	ld a,(0e400h)		;a9f8   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	cp 002h		;a9fb
	ret nz			;a9fd   ; sin barrera, nada
	ld a,(0e404h)		;a9fe   ; lee la y del jugador
	ld e,a			;aa01   ; E = la y del jugador, D = su x + 0x0C
	ld a,(0e406h)		;aa02   ; lee la x del jugador
	add a,00ch		;aa05
	ld d,a			;aa07
	ld hl,00c10h		;aa08   ; el rectangulo: 0x10 en y, 0x10 a la izquierda y 0x0C a la derecha
	call L_AA66		;aa0b
	ret nc			;aa0e   ; ninguno la toca
	ld a,(ix+000h)		;aa0f   ; los objetos (0x20-0x28) y los 0x2A-0x2C no mueren
	sub 020h		;aa12
	cp 009h		;aa14
	ret c			;aa16
	sub 00ah		;aa17
	cp 003h		;aa19
	ret c			;aa1b
	call L_A706		;aa1c   ; los demas, si (p03:A706)
L_AA1F:
	ld hl,0e401h		;aa1f   ; un golpe menos de la barrera; al acabar: sin barrera (0xE400 = 1)
	dec (hl)			;aa22   ; un golpe menos de la barrera
	ret nz			;aa23
	xor a			;aa24   ; sin golpes: 0xE401 y 0xE256 a 0 y el jugador normal (0xE400 = 1)
	ld (0e401h),a		;aa25   ; guarda los golpes que aguanta la barrera (0x0A, 0x14 con 0xE26F)
	ld (0e256h),a		;aa28
	inc a			;aa2b
	ld (0e400h),a		;aa2c   ; guarda el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	call 084b7h		;aa2f   ; el dibujo del personaje, la tabla de nombres y la barra
	call 04676h		;aa32
	jp 06578h		;aa35
L_AA38:
	ld a,(0e400h)		;aa38   ; el jugador contra los enemigos (los que llevan el bit 0 de IX+10)
	inc a			;aa3b   ; con 0xE400 = 0xFF, nada
	ret z			;aa3c
	call L_A92A		;aa3d   ; su rectangulo (p03:A92A) contra los enemigos
	call L_AA66		;aa40
	ret nc			;aa43   ; ninguno lo toca
	ld a,(ix+000h)		;aa44   ; los tipos 0x20-0x28 se recogen (p03:AAA2)
	sub 020h		;aa47
	cp 009h		;aa49
	jp c,L_AAA2		;aa4b
	sub 00ah		;aa4e   ; los 0x2A-0x2C tocan al jugador sin morir; los demas mueren
	cp 003h		;aa50
	jr c,L_AA5D		;aa52
	call L_A706		;aa54   ; los demas mueren (p03:A706); con el efecto 5, el jugador no
	ld a,(0e436h)		;aa57   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 005h		;aa5a
	ret z			;aa5c
L_AA5D:
	ld a,(0e202h)		;aa5d   ; en partida (bit 6 de 0xE202), el jugador tocado
	bit 6,a		;aa60   ; solo en partida (bit 6 de 0xE202)
	ret z			;aa62
	jp 0872dh		;aa63   ; el jugador tocado (p02:872D)
L_AA66:
	ld ix,0e500h		;aa66   ; el primer enemigo de 0xE500 dentro del rectangulo (C, L en y; C, H en x)
	ld bc,00c10h		;aa6a   ; B = 12 fichas, C = 0x10
	exx			;aa6d
	ld de,00040h		;aa6e   ; DE' = 0x40 bytes por ficha
	exx			;aa71
L_AA72:
	bit 0,(ix+010h)		;aa72   ; mira el bit 0 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	jr z,L_AA9A		;aa76
	ld a,(ix+004h)		;aa78   ; lee la y
	sub e			;aa7b   ; la y menos la del jugador
	jp nc,L_AA88		;aa7c
	neg		;aa7f   ; por encima, a menos de C
	cp c			;aa81
	jp c,L_AA8B		;aa82
	jp L_AA9A		;aa85
L_AA88:
	cp l			;aa88   ; por debajo, a menos de L
	jr nc,L_AA9A		;aa89
L_AA8B:
	ld a,(ix+006h)		;aa8b   ; la x: a menos de C por la izquierda o de H por la derecha (acarreo)
	sub d			;aa8e
	jp nc,L_AA98		;aa8f
	neg		;aa92
	cp c			;aa94
	jr nc,L_AA9A		;aa95
	ret			;aa97
L_AA98:
	cp h			;aa98
	ret c			;aa99
L_AA9A:
	exx			;aa9a   ; la siguiente (0x40 bytes); ninguna, sin acarreo
	add ix,de		;aa9b
	exx			;aa9d
	djnz L_AA72		;aa9e
	xor a			;aaa0
L_AAA1:
	ret			;aaa1
L_AAA2:
	ld a,(ix+000h)		;aaa2   ; lo que se recoge: la rutina de su tipo (0x20 en adelante)
	sub 020h		;aaa5   ; su tipo - 0x20 (tabla de detras)
	call 0408fh		;aaa7   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_AAAA: 9 destinos del despachador p00:408F (call en p03:AAA7, el
;   indice en A): AACF, AAEC, AB25, AAFD, AAFD, AB14, AABC, AAA1, AADE; lo
;   leen p03:AAA7 (18 bytes)
;   0xaaaa..0xaabc  (18 bytes)
DATA_tabla_AAAA:
	defw 0aacfh,0aaech,0ab25h,0aafdh,0aafdh,0ab14h,0aabch,0aaa1h	; aaaa
	defw 0aadeh	; aaba  -> L_AADE

; ======================================================================
; CODIGO 0xaabc..0xab69  (173 bytes)
; ======================================================================


L_AABC:
	ld a,(ix+00ch)		;aabc   ; el tipo 0x26 deja otro del tipo 0x20 + IX+0C en su sitio
	push af			;aabf   ; el tipo nuevo, 0x20 + IX+0C, en su sitio (p02:8B20) y esta se libera (p02:8AB2)
	call 08ab2h		;aac0
	pop af			;aac3
	add a,020h		;aac4
	ld e,(ix+004h)		;aac6
	ld d,(ix+006h)		;aac9
	jp 08b20h		;aacc
L_AACF:
	call 08ab2h		;aacf   ; tipo 0x20: 5 puntos, el sonido 0x22 y la casilla siguiente de la barra (p01:6600)
	ld de,00005h		;aad2   ; 5 puntos
	call 05053h		;aad5
	call 042c9h		;aad8   ; sonido_22: pide el sonido 0x22
	jp 06600h		;aadb
L_AADE:
	ld a,001h		;aade   ; 0xE274 = 1 y 5 puntos
	ld (0e274h),a		;aae0
	call 08ab2h		;aae3   ; se libera
	ld de,00005h		;aae6
	jp 05053h		;aae9
L_AAEC:
	call 08ab2h		;aaec   ; 5 puntos, el sonido 0x06 y el efecto 8 (p03:AC87)
	ld de,00005h		;aaef
	call 05053h		;aaf2
	call 0423dh		;aaf5   ; el sonido 0x06
	ld a,008h		;aaf8
	jp L_AC87		;aafa
L_AAFD:
	call L_AB33		;aafd   ; se queda en pantalla (tipo 0x27), puntos de la tabla de 0xAB67 y el sonido 0x4F
	call L_AB50		;ab00
	ld a,(0e336h)		;ab03   ; el dibujo 0xC0 + 4 x 0xE336 y el color 0x0B
	add a,a			;ab06   ; dibujo 0xC0 + 4 x 0xE336
	add a,a			;ab07
	add a,0c0h		;ab08
	ld (ix+01ch),a		;ab0a
	ld (ix+01dh),00bh		;ab0d   ; color 0x0B
	jp 04387h		;ab11   ; y el sonido 0x4F
L_AB14:
	call 08ab2h		;ab14   ; 5 puntos, el sonido 0x08 y el efecto 5
	ld de,00005h		;ab17
	call 05053h		;ab1a
	call 04247h		;ab1d   ; el sonido 0x08
	ld a,005h		;ab20
	jp L_AC87		;ab22
L_AB25:
	call L_AB33		;ab25   ; se queda (tipo 0x27) con el dibujo 0xC0 y una vida mas
	ld (ix+01ch),0c0h		;ab28   ; dibujo 0xC0 y color 9
	ld (ix+01dh),009h		;ab2c
	jp 050dbh		;ab30   ; una vida mas (p00:50DB)
L_AB33:
	ld a,(ix+000h)		;ab33   ; pasa al tipo 0x27 (el tipo de antes en IX+28) quieto 0x0A cuadros
	ld (ix+028h),a		;ab36   ; el tipo de antes en IX+28; ahora el 0x27
	ld (ix+000h),027h		;ab39
	ld a,(ix+004h)		;ab3d   ; IX+29 = su y
	ld (ix+029h),a		;ab40
	ld (ix+00bh),080h		;ab43   ; IX+0B = 0x80, IX+10 = 8 e IX+02 = 0x0A
	ld (ix+010h),008h		;ab47
	ld (ix+002h),00ah		;ab4b
	ret			;ab4f
L_AB50:
	call L_AB5C		;ab50   ; 0xE336 + 1 (hasta 7) y los puntos de 0xAB69 que tocan
	ld de,L_AB67		;ab53   ; los puntos de la palabra 0xAB67 + 2 x 0xE336 (p00:5053)
	call 044ech		;ab56   ; palabra_de_de: DE = la palabra DE + 2 x A
	jp 05053h		;ab59
L_AB5C:
	ld hl,0e336h		;ab5c   ; 0xE336 + 1, como mucho 7
	ld a,(hl)			;ab5f
	inc a			;ab60
	cp 008h		;ab61
	jr c,L_AB67		;ab63
	ld a,007h		;ab65
L_AB67:
	ld (hl),a			;ab67
	ret			;ab68

; ----------------------------------------------------------------------
; DATOS puntos_AB69: 7 palabras en BCD (0x0001, 0x0002, 0x0005, 0x0010,
;   0x0020, 0x0050, 0x0100), una por 0xE336 + 1 (p03:AB53: 0xAB67 + 2 x A),
;   que p03:AB59 pasa a p00:5053; lo leen p03:AB56 (14 bytes)
;   0xab69..0xab77  (14 bytes)
DATA_puntos_AB69:
	defw 00001h,00002h,00005h,00010h,00020h,00050h,00100h	; ab69

; ======================================================================
; CODIGO 0xab77..0xaca4  (301 bytes)
; ======================================================================


L_AB77:
	ld a,(0e9e0h)		;ab77   ; los disparos del jugador contra el objeto de 0xE9E0
	or a			;ab7a
	ret z			;ab7b
	ld a,(0e9e5h)		;ab7c   ; con 0xE9E5 distinto de 0, nada
	and a			;ab7f
	ret nz			;ab80
	ld iy,0e470h		;ab81   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	ld de,00010h		;ab85   ; los 9 disparos (0x10 bytes); B = 9, C = 0x10
	ld bc,00910h		;ab88
L_AB8B:
	ld a,(iy+000h)		;ab8b   ; cada disparo en uso
	or a			;ab8e
	jr z,L_AB95		;ab8f
	call L_AB9E		;ab91
	ret c			;ab94   ; le dio
L_AB95:
	add iy,de		;ab95
	djnz L_AB8B		;ab97
	xor a			;ab99   ; ninguno le da: 0xE9EC = 0
	ld (0e9ech),a		;ab9a
	ret			;ab9d
L_AB9E:
	ld a,(0e9e2h)		;ab9e   ; dentro de 0x10 en y y en x (o del alto y ancho del disparo)
	sub (iy+003h)		;aba1   ; la y del objeto (0xE9E2) menos la del disparo
	jp nc,L_ABAE		;aba4
	neg		;aba7
	cp c			;aba9
	jp c,L_ABB2		;abaa
	ret			;abad
L_ABAE:
	cp (iy+00dh)		;abae
	ret nc			;abb1
L_ABB2:
	ld a,(0e9e4h)		;abb2   ; y en x: con el disparo a la derecha, a menos de C; a la izquierda, a menos de su ancho (IY+0C)
	sub (iy+005h)		;abb5   ; la x del objeto (0xE9E4) menos la del disparo
	jp nc,L_ABC2		;abb8
	neg		;abbb
	cp c			;abbd
	jp c,L_ABC6		;abbe
	ret			;abc1
L_ABC2:
	cp (iy+00ch)		;abc2
	ret nc			;abc5
L_ABC6:
	call L_ABD8		;abc6   ; le da; los disparos de tipo 4 a 7 siguen
	ld a,(iy+000h)		;abc9   ; los disparos de tipo 4 a 7 siguen; los demas se acaban
	sub 004h		;abcc
	cp 004h		;abce
	jr c,L_ABD6		;abd0
	ld (iy+000h),000h		;abd2
L_ABD6:
	scf			;abd6   ; acarreo: le dio
	ret			;abd7
L_ABD8:
	ld hl,0e9ech		;abd8   ; la primera vez (0xE9EC): el sonido 0x2A
	ld a,(hl)			;abdb
	ld (hl),001h		;abdc   ; 0xE9EC = 1 (ya le dieron)
	and a			;abde
	ret nz			;abdf
	call 042f1h		;abe0   ; sonido_2A: pide el sonido 0x2A
	ld hl,(0e9e8h)		;abe3   ; su velocidad en x (0xE9E8, p01:6A72) + 0x3C0 (0x280 sin el bit 7), como mucho 0x800
	bit 7,h		;abe6
	ld de,003c0h		;abe8
	jr nz,L_ABF0		;abeb
	ld de,00280h		;abed
L_ABF0:
	add hl,de			;abf0
	ld a,h			;abf1
	cp 008h		;abf2
	jr c,L_ABF9		;abf4
	ld hl,00800h		;abf6
L_ABF9:
	ld (0e9e8h),hl		;abf9
	ld hl,00180h		;abfc   ; y la de y (0xE9E6): 0x180; -0x180 de y = 0x60 en adelante
	ld a,(0e9e2h)		;abff
	cp 060h		;ac02
	jr c,L_AC09		;ac04
	ld hl,0fe80h		;ac06
L_AC09:
	ld (0e9e6h),hl		;ac09
	ld hl,0e9edh		;ac0c   ; 0xE9ED cuenta los disparos: cada 2, si no hay 0xE26E, su valor sube (de 8 a 1)
	inc (hl)			;ac0f
	ld a,(hl)			;ac10
	cp 002h		;ac11
	ret c			;ac13
	ld (hl),000h		;ac14
	ld a,(0e26eh)		;ac16
	and a			;ac19
	ret nz			;ac1a
	ld hl,0e9e0h		;ac1b   ; apunta a el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	ld a,(hl)			;ac1e
	inc a			;ac1f
	cp 009h		;ac20
	jr c,L_AC26		;ac22
	ld a,001h		;ac24
L_AC26:
	ld (hl),a			;ac26
L_AC27:
	ld de,06a4bh		;ac27   ; su color: el byte 0x6A4B + valor
	call 0408ah		;ac2a   ; de_mas_a: DE = DE + A
	ld a,(de)			;ac2d
	ld (0e9ebh),a		;ac2e
	ret			;ac31
L_AC32:
	ld a,(0e400h)		;ac32   ; el jugador contra el objeto de 0xE9E0
	or a			;ac35   ; sin jugador, nada
	ret z			;ac36
	ld a,(0e9e0h)		;ac37   ; lee el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	or a			;ac3a   ; sin el objeto, nada
	ret z			;ac3b
	ld a,(0e9e5h)		;ac3c   ; con 0xE9E5 distinto de 0, nada
	and a			;ac3f
	ret nz			;ac40
	ld a,(0e404h)		;ac41   ; su rectangulo: (y + 4, x + 1)
	add a,004h		;ac44
	ld e,a			;ac46
	ld a,(0e406h)		;ac47   ; lee la x del jugador
	inc a			;ac4a
	ld d,a			;ac4b
	ld a,(0e9e2h)		;ac4c   ; el objeto a menos de 0x10 por arriba u 8 por abajo
	sub e			;ac4f   ; la y del objeto menos E
	jp nc,L_AC5B		;ac50
	neg		;ac53
	cp 010h		;ac55
	jp c,L_AC5E		;ac57
	ret			;ac5a
L_AC5B:
	cp 008h		;ac5b
	ret nc			;ac5d
L_AC5E:
	ld a,(0e9e4h)		;ac5e   ; y de 0x10 por la izquierda o 0x0C por la derecha
	sub d			;ac61   ; la x del objeto menos D
	jp nc,L_AC6D		;ac62
	neg		;ac65
	cp 010h		;ac67
	jp c,L_AC70		;ac69
	ret			;ac6c
L_AC6D:
	cp 00ch		;ac6d
	ret nc			;ac6f
L_AC70:
	ld de,00030h		;ac70   ; lo coge: 0x30 puntos y el objeto desaparece
	call 05053h		;ac73   ; 0x30 puntos
	ld hl,0e9e0h		;ac76   ; apunta a el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	ld a,(hl)			;ac79   ; su valor; el objeto a 0
	ld (hl),000h		;ac7a
	ld hl,0acb3h		;ac7c   ; el efecto del byte 0xACB3 + valor; con 0, p00:45C3 (los enemigos de la pantalla)
	call 04085h		;ac7f   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;ac82
	and a			;ac83
	jp z,045c3h		;ac84   ; el valor 1: p00:45C3
L_AC87:
	ld hl,0e436h		;ac87   ; 0xE436 = el efecto nuevo; si el de antes era el 5, p03:ACFC
	ld c,(hl)			;ac8a   ; C = el efecto de antes
	ld (hl),a			;ac8b
	ld a,c			;ac8c
	cp 005h		;ac8d
	call z,L_ACFC		;ac8f
	ld a,(0e436h)		;ac92   ; sin efecto, el sonido 0x08; con el, el 0x06
	push af			;ac95
	call z,04247h		;ac96   ; sonido_08: pide el sonido 0x08
	pop af			;ac99
	call nz,0423dh		;ac9a   ; sonido_06: pide el sonido 0x06
	ld a,(0e436h)		;ac9d   ; y la rutina del efecto (tabla de detras)
	dec a			;aca0   ; el efecto - 1 (tabla de detras): 1 al 8
	call 0408fh		;aca1   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_ACA4: 8 destinos del despachador p00:408F (call en p03:ACA1, el
;   indice en A): ACBF, ACCA, ACCE, ACD2, ACD6, ACF0, ACF4, ACF8; lo leen
;   p03:ACA1 (16 bytes)
;   0xaca4..0xacb4  (16 bytes)
DATA_tabla_ACA4:
	defw 0acbfh,0accah,0acceh,0acd2h,0acd6h,0acf0h,0acf4h,0acf8h	; aca4

; ----------------------------------------------------------------------
; DATOS por_A_ACB4: 8 bytes, uno por 0xE9E0 de 1 a 8 (p03:AC7C: 0xACB3 + A);
;   un 0 salta a p00:45C3; lo leen p03:AC82 (8 bytes)
;   0xacb4..0xacbc  (8 bytes)
DATA_por_A_ACB4:
	defb 000h,007h,006h,003h,002h,005h,004h,001h	; acb4  ........

; ======================================================================
; CODIGO 0xacbc..0xad08  (76 bytes)
; ======================================================================


L_ACBC:
	jp 06542h		;acbc   ; la barra (p01:6542)
L_ACBF:
	ld a,060h		;acbf   ; el reloj a 0x60 (en BCD) con 0x3C cuadros por paso
L_ACC1:
	ld l,03ch		;acc1   ; 0xE21F = 0x3C y 0xE220 = A; y la barra
	ld h,a			;acc3
	ld (0e21fh),hl		;acc4   ; guarda la cuenta de 0x3C cuadros del reloj y el byte siguiente (16 bits)
	jp 06542h		;acc7
L_ACCA:
	ld a,030h		;acca   ; el reloj a 0x30
	jr L_ACC1		;accc
L_ACCE:
	ld a,005h		;acce   ; el reloj a 5
	jr L_ACC1		;acd0
L_ACD2:
	ld a,060h		;acd2   ; el efecto 4: el reloj a 0x60
	jr L_ACC1		;acd4
L_ACD6:
	call 04501h		;acd6   ; las rachas de 0xBCB5, el dibujo 0x0F y el color 4 del jugador
	ld a,00fh		;acd9
	ld (0e408h),a		;acdb
	ld a,004h		;acde
	ld (0e40ah),a		;ace0
	ld a,(0e241h)		;ace3   ; el reloj a 0x20 (0x45 de la fase 7 en adelante)
	cp 007h		;ace6
	ld a,020h		;ace8
	jr c,L_ACEE		;acea
	ld a,045h		;acec
L_ACEE:
	jr L_ACC1		;acee
L_ACF0:
	ld a,030h		;acf0   ; el 6: el reloj a 0x30
	jr L_ACC1		;acf2
L_ACF4:
	ld a,030h		;acf4   ; el 7: a 0x30
	jr L_ACC1		;acf6
L_ACF8:
	ld a,030h		;acf8   ; el 8: a 0x30
	jr L_ACC1		;acfa
L_ACFC:
	ld a,(0e436h)		;acfc   ; sin el efecto 5: la tabla de nombres del personaje y su dibujo
	cp 005h		;acff   ; con el efecto 5, nada
	ret z			;ad01
	call 04511h		;ad02   ; las rachas del personaje (p00:4511) y p02:84B7
	jp 084b7h		;ad05

; ----------------------------------------------------------------------
; DATOS resto_AD08: lo apuntan con el banco puesto p03:A8AC (0xAD14); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:A8AC (44 bytes)
;   0xad08..0xad34  (44 bytes)
DATA_resto_AD08:
	defb 008h,008h,008h,008h,004h,004h,010h,010h,030h,000h,010h,010h,008h,008h,0f8h,0f8h	; ad08  ........0.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad18  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad28  ............

; ======================================================================
; CODIGO 0xad34..0xaf13  (479 bytes)
; ======================================================================


L_AD34:
	ld ix,0e980h		;ad34   ; los disparos del jugador contra el jefe (0xE980)
	call 061ceh		;ad38   ; sin jefe, o caido (0xE345), nada
	ret z			;ad3b
	ld a,(0e345h)		;ad3c   ; lee 1 cuando el jefe ha caido
	and a			;ad3f
	ret nz			;ad40
	ld a,(ix+000h)		;ad41   ; con la ficha en uso
	and a			;ad44
	jr z,L_AD52		;ad45
	ld c,000h		;ad47   ; C = 0: su punto (IX+13/14)
	ld l,(ix+013h)		;ad49   ; lee la y del punto donde se le da
	ld h,(ix+014h)		;ad4c   ; lee la x del punto donde se le da
	call L_AD6A		;ad4f
L_AD52:
	ld a,(0e340h)		;ad52   ; el jefe 5 tiene otra ficha (0xE9A0); el 4 en el paso 3, otro punto (IX+15/16)
	cp 005h		;ad55
	jr z,L_AD85		;ad57
	cp 004h		;ad59
	ret nz			;ad5b
	ld a,(0e341h)		;ad5c   ; el jefe 4, solo en su paso 3
	cp 003h		;ad5f
	ret nz			;ad61
	ld c,001h		;ad62
	ld l,(ix+015h)		;ad64   ; el otro punto (IX+15/16), con C = 1
	ld h,(ix+016h)		;ad67
L_AD6A:
	ld iy,0e470h		;ad6a   ; contra cada disparo
	ld b,009h		;ad6e   ; B = 9 disparos
L_AD70:
	push bc			;ad70   ; cada disparo en uso contra el punto HL (p03:AD98)
	ld a,(iy+000h)		;ad71   ; cada disparo en uso
	or a			;ad74
	jr z,L_AD7C		;ad75
	push hl			;ad77
	call L_AD98		;ad78
	pop hl			;ad7b
L_AD7C:
	ld de,00010h		;ad7c   ; el siguiente (0x10 bytes)
	add iy,de		;ad7f   ; el siguiente
	pop bc			;ad81
	djnz L_AD70		;ad82
	ret			;ad84
L_AD85:
	ld ix,0e9a0h		;ad85   ; apunta a la otra ficha del jefe 5
	ld a,(ix+000h)		;ad89   ; la segunda ficha, si esta
	and a			;ad8c
	ret z			;ad8d
	ld c,000h		;ad8e   ; C = 0: su punto
	ld l,(ix+013h)		;ad90   ; lee la y del punto donde se le da
	ld h,(ix+014h)		;ad93   ; lee la x del punto donde se le da
	jr L_AD6A		;ad96
L_AD98:
	ld a,c			;ad98   ; el rectangulo del punto: 0x10 x 0x10 (0x80 x 0x80 con C = 1)
	ld (0e3d9h),a		;ad99   ; 0xE3D9 = C y 0xE3D7 = el punto; BC = el rectangulo
	ld (0e3d7h),hl		;ad9c   ; 0xE3D7 = el punto (y, x)
	call L_AE64		;ad9f   ; BC = el rectangulo (p03:AE64)
	ld hl,0e3d7h		;ada2
	ld a,(hl)			;ada5   ; en y: con el disparo por debajo, a menos de C; por encima, a menos de su alto (IY+0D)
	inc a			;ada6   ; la y + 1 menos la del disparo
	sub (iy+003h)		;ada7
	jp nc,L_ADB4		;adaa
	neg		;adad
	cp c			;adaf
	jp c,L_ADB8		;adb0
	ret			;adb3
L_ADB4:
	cp (iy+00dh)		;adb4
	ret nc			;adb7
L_ADB8:
	inc l			;adb8   ; en x: con el disparo a la derecha, a menos de B; a la izquierda, a menos de su ancho (IY+0C)
	ld a,(hl)			;adb9   ; la x menos la del disparo
	sub (iy+005h)		;adba
	jp nc,L_ADC7		;adbd
	neg		;adc0
	cp b			;adc2
	jp c,L_ADCB		;adc3
	ret			;adc6
L_ADC7:
	cp (iy+00ch)		;adc7
	ret nc			;adca
L_ADCB:
	ld a,(0e3d9h)		;adcb   ; le da (C = 0): el disparo se acaba y un golpe menos (IX+12)
	and a			;adce
	jr nz,L_ADEF		;adcf
	ld (iy+000h),000h		;add1   ; el disparo se acaba
	dec (ix+012h)		;add5   ; un golpe menos; sin golpes, p03:AE15
	jp m,L_AE15		;add8
	call L_AE0A		;addb   ; el sonido del golpe y una ficha del tipo 0x0F donde le dio
	ld e,(iy+003h)		;adde   ; E = la y del disparo, D = la x del punto
	ld a,(ix+014h)		;ade1   ; lee la x del punto donde se le da
L_ADE4:
	ld d,a			;ade4
	call L_AE2F		;ade5   ; lo que hace el jefe al recibir (p03:AE2F)
	ld a,00fh		;ade8   ; una ficha del tipo 0x0F (p02:8B20)
	ld c,000h		;adea
	jp 08b20h		;adec
L_ADEF:
	ld (iy+000h),000h		;adef   ; con C = 1: IX+17 = 1 y el sonido 0x0B
	ld (ix+017h),001h		;adf3   ; IX+17 = 1
	call 04256h		;adf7   ; sonido_0B: pide el sonido 0x0B
	ld e,(iy+003h)		;adfa   ; E = la y del disparo, D = la x del otro punto
	ld a,(ix+016h)		;adfd
	cp (iy+005h)		;ae00   ; D = la mayor de las dos x: la del punto o la del disparo
	jr nc,L_ADE4		;ae03
	ld a,(iy+005h)		;ae05
	jr L_ADE4		;ae08
L_AE0A:
	ld a,(0e340h)		;ae0a   ; el sonido 0x2E con el jefe 4, el 0x0B con los demas
	cp 004h		;ae0d
	jp z,04305h		;ae0f   ; sonido_2E: pide el sonido 0x2E
	jp 04256h		;ae12   ; sonido_0B: pide el sonido 0x0B
L_AE15:
	ld a,(0e340h)		;ae15   ; sin golpes: el jefe 5 marca IX+1E
	cp 005h		;ae18
	jr nz,L_AE21		;ae1a
	ld (ix+01eh),001h		;ae1c   ; el jefe 5: IX+1E = 1 (cae en p03:B9E8)
	ret			;ae20
L_AE21:
	ld a,001h		;ae21   ; los demas caen: 0xE345 = 1, 0xE34F = 1 y 0x0100 puntos
	ld (0e345h),a		;ae23   ; guarda 1 cuando el jefe ha caido
	ld (0e34fh),a		;ae26   ; 0xE34F = 1
	ld de,00100h		;ae29   ; 0x0100 puntos (p00:5053)
	jp 05053h		;ae2c
L_AE2F:
	ld a,(0e340h)		;ae2f   ; lo que hace cada jefe al recibir: 1 se marca cada 8; 2 parpadea; 6 y 7 IX+17
	cp 001h		;ae32
	jr z,L_AE4B		;ae34
	cp 002h		;ae36   ; jefe 2: p03:AE5B
	jr z,L_AE5B		;ae38
	cp 006h		;ae3a   ; el jefe 6: p03:AE46
	jr z,L_AE46		;ae3c
	cp 007h		;ae3e   ; jefe 7 (y el 6, p03:AE46): IX+17 = 1
	ret nz			;ae40
	ld (ix+017h),001h		;ae41   ; IX+17 = 1
	ret			;ae45
L_AE46:
	ld (ix+017h),001h		;ae46   ; IX+17 = 1
	ret			;ae4a
L_AE4B:
	ld a,(0e22ch)		;ae4b   ; jefe 1: sin 0xE22C = 1, cada 8 golpes el bit 7 de IX+00
	dec a			;ae4e   ; con 0xE22C = 1, nada
	ret z			;ae4f
	ld a,(ix+012h)		;ae50   ; con los golpes multiplo de 8
	and 007h		;ae53
	ret nz			;ae55
	set 7,(ix+000h)		;ae56   ; el bit 7 de IX+00
	ret			;ae5a
L_AE5B:
	ld (ix+01ah),001h		;ae5b   ; jefe 2: IX+1A = 1 e IX+1B = 0x10 (la pieza 2 parpadea, p03:B328)
	ld (ix+01bh),010h		;ae5f   ; IX+1B = 0x10
	ret			;ae63
L_AE64:
	ld a,(0e3d9h)		;ae64   ; BC = el rectangulo
	and a			;ae67   ; con C = 0, 0x10 x 0x10
	ld bc,01010h		;ae68
	ret z			;ae6b
	ld bc,08080h		;ae6c   ; con C = 1, 0x80 x 0x80
	ret			;ae6f
L_AE70:
	call 04553h		;ae70   ; sin enemigos en pantalla, 0xE343 baja
	ret nz			;ae73   ; con enemigos, nada
	ld hl,0e343h		;ae74   ; 0xE343 baja hasta 0 (Z al llegar)
	ld a,(hl)			;ae77
	and a			;ae78
	ret z			;ae79
	dec (hl)			;ae7a
	ret			;ae7b
L_AE7C:
	ld c,000h		;ae7c   ; la y 8 menos cada 8 cuadros; Z al llegar a DE
	jr L_AE82		;ae7e
L_AE80:
	ld c,001h		;ae80   ; la y 8 mas
L_AE82:
	and a			;ae82   ; cada 8 cuadros
	dec (ix+002h)		;ae83   ; cada 8 cuadros (IX+02)
	ret nz			;ae86
	ld (ix+002h),008h		;ae87
	ld l,(ix+003h)		;ae8b   ; la y (16 bits) 8 menos con C = 0, 8 mas con C = 1
	ld h,(ix+004h)		;ae8e
	push de			;ae91   ; DE = -8 o +8 segun C
	bit 0,c		;ae92
	ld de,0fff8h		;ae94
	jr z,L_AE9C		;ae97
	ld de,00008h		;ae99
L_AE9C:
	add hl,de			;ae9c   ; la y (16 bits) + DE
	ld (ix+003h),l		;ae9d   ; guarda la y del jefe (16 bits; pieza 1)
	ld (ix+004h),h		;aea0
	pop de			;aea3   ; Z si llega a DE
	or a			;aea4   ; y contra DE: Z al llegar
	sbc hl,de		;aea5
	ret			;aea7
L_AEA8:
	ld a,008h		;aea8   ; la x +-8 (segun E) cada 8 cuadros; Z al llegar a C
	jr L_AEAE		;aeaa
L_AEAC:
	ld a,001h		;aeac   ; lo mismo cada cuadro
L_AEAE:
	and a			;aeae
	dec (ix+002h)		;aeaf   ; cada A cuadros (IX+02)
	ret nz			;aeb2
	ld (ix+002h),a		;aeb3   ; IX+02 = A otra vez
	ld a,(ix+005h)		;aeb6   ; la x 8 mas con el bit 0 de E, 8 menos sin el
	ld b,008h		;aeb9   ; B = +8 con el bit 0 de E, -8 sin el
	bit 0,e		;aebb
	jr nz,L_AEC1		;aebd
	ld b,0f8h		;aebf
L_AEC1:
	add a,b			;aec1   ; la x + B; Z al llegar a C
	ld (ix+005h),a		;aec2   ; guarda la x del jefe (16 bits; pieza 1)
	cp c			;aec5
	ret			;aec6
L_AEC7:
	ld hl,(0e343h)		;aec7   ; 0xE343/0xE344 (16 bits) baja; al llegar a 0, p03:AF52
	dec hl			;aeca   ; 0xE343 (16 bits) - 1
	ld (0e343h),hl		;aecb
	ld a,h			;aece
	or l			;aecf
	ret nz			;aed0
	call L_AF52		;aed1   ; a 0: p03:AF52 y el paso siguiente
L_AED4:
	ld hl,0e341h		;aed4   ; 0xE341 + 1: el paso del jefe
	inc (hl)			;aed7
	ret			;aed8
L_AED9:
	dec (ix+002h)		;aed9   ; al caer: cada IX+02 cuadros un objeto de 0xEB80 (p03:A8CA), IX+1B veces
	ret nz			;aedc
	dec (ix+01bh)		;aedd   ; IX+1B - 1
	jr z,L_AEEE		;aee0
	ld a,(ix+01bh)		;aee2   ; DE = la palabra 0xAF11 + 2 x IX+1B: donde sale el objeto
	ld hl,0af11h		;aee5
	call 044f3h		;aee8   ; palabra_de_hl: DE = la palabra HL + 2 x A
	jp L_AF7D		;aeeb   ; un objeto ahi (p03:AF7D)
L_AEEE:
	ld (ix+001h),000h		;aeee   ; acabadas: en el jefe 5, solo si las dos fichas han caido
	ld a,(0e340h)		;aef2   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 005h		;aef5   ; en el jefe 5, solo con las dos fichas libres
	jr nz,L_AF01		;aef7
	ld a,(0e980h)		;aef9   ; lee el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld hl,0e9a0h		;aefc   ; apunta a la otra ficha del jefe 5
	or (hl)			;aeff
	ret nz			;af00
L_AF01:
	call 04224h		;af01   ; el sonido 1 y se acaba: 0xE340, 0xE980 y 0xE34F a 0, 0xE342 = 1
L_AF04:
	xor a			;af04
	ld (0e340h),a		;af05   ; guarda el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	ld (0e980h),a		;af08   ; guarda el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld (0e34fh),a		;af0b   ; 0xE34F = 0
	inc a			;af0e
	ld (0e342h),a		;af0f   ; 0xE342 = 1
	ret			;af12

; ----------------------------------------------------------------------
; DATOS tabla_AF13: 3 palabras, una por IX+1B de 1 a 3 (p03:AEE5: 0xAF11 + 2 x
;   A, la cuenta que baja p03:AEDD); lo leen p03:AEE8 (6 bytes)
;   0xaf13..0xaf19  (6 bytes)
DATA_tabla_AF13:
	defw 01008h,00830h,02010h	; af13

; ======================================================================
; CODIGO 0xaf19..0xaff7  (222 bytes)
; ======================================================================


L_AF19:
	call L_AF37		;af19   ; su punto: IX+13/14 = la posicion + DE y C
	ld a,(0e340h)		;af1c   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 004h		;af1f
	ret nz			;af21
	ld hl,(0e993h)		;af22   ; en el jefe 4, ese punto pasa a ser el otro (IX+15/16) y el suyo, (y = 0x20, x = 0xA0)
	ld de,0a020h		;af25   ; DE = 0xA020
	ld (0e995h),hl		;af28
	ex de,hl			;af2b
	ld (0e993h),hl		;af2c
	ld a,(0e998h)		;af2f   ; con la columna (0xE998) por debajo de 6, ese punto fuera
	cp 006h		;af32
	jr c,L_AF4D		;af34
	ret			;af36
L_AF37:
	ld l,(ix+003h)		;af37   ; fuera de la pantalla, el punto en 0xE0
	ld h,(ix+004h)		;af3a   ; HL = la y (16 bits) + DE
	add hl,de			;af3d   ; la y + DE; con el byte alto distinto de 0, fuera
	ld a,h			;af3e
	and a			;af3f
	jr nz,L_AF4D		;af40
	ld (ix+013h),l		;af42   ; IX+13 = esa y, IX+14 = la x + C
	ld a,(ix+005h)		;af45   ; lee la x del jefe (16 bits; pieza 1)
	add a,c			;af48
	ld (ix+014h),a		;af49   ; guarda la x del punto donde se le da
	ret			;af4c
L_AF4D:
	ld (ix+013h),0e0h		;af4d   ; fuera: la y del punto en 0xE0
	ret			;af51
L_AF52:
	ld de,00000h		;af52   ; se acaba el tiempo: 4 objetos de 0xEB80 y la ficha libre
	ld (ix+01bh),004h		;af55   ; IX+1B = 4 objetos
	ld b,(ix+000h)		;af59   ; B = IX+00 y la ficha libre
	xor a			;af5c
	ld (ix+000h),a		;af5d
	ld a,(0e340h)		;af60   ; en el jefe 5, el sonido 0x29 si queda la otra ficha
	cp 005h		;af63
	jr nz,L_AF7A		;af65
	bit 7,b		;af67   ; la otra ficha: 0xE980 si esta era la de la derecha (bit 7), 0xE9A0 si no
	ld hl,0e980h		;af69   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	jr nz,L_AF71		;af6c
	ld hl,0e9a0h		;af6e   ; apunta a la otra ficha del jefe 5
L_AF71:
	ld a,(hl)			;af71
	and a			;af72
	jr z,L_AF7A		;af73
	call 042ech		;af75   ; sonido_29: pide el sonido 0x29
	jr L_AF7D		;af78
L_AF7A:
	call 0425bh		;af7a   ; si no, el sonido 0x0C
L_AF7D:
	ld a,(ix+01bh)		;af7d   ; IX+02 = 0x3C la ultima vez, 8 las demas; un objeto de 0xEB80 en su sitio + E
	dec a			;af80
	ld a,03ch		;af81
	jr z,L_AF87		;af83
	ld a,008h		;af85
L_AF87:
	ld (ix+002h),a		;af87   ; IX+02 = la espera; el objeto en (y + E, x + D), si esta en la pantalla
	ld l,(ix+003h)		;af8a   ; lee la y del jefe (16 bits; pieza 1)
	ld h,(ix+004h)		;af8d   ; la y + E
	ld a,e			;af90
	call 04085h		;af91   ; hl_mas_a: HL = HL + A
	ld a,h			;af94   ; fuera de la pantalla, nada
	and a			;af95
	ret nz			;af96
	ld e,l			;af97
	ld a,(ix+005h)		;af98   ; lee la x del jefe (16 bits; pieza 1)
	add a,d			;af9b   ; D = la x + D
	ld d,a			;af9c
	jp L_A8CA		;af9d   ; el objeto (p03:A8CA)
L_AFA0:
	ld l,(ix+003h)		;afa0   ; las piezas 2 y 3: la posicion + los 4 bytes de la tabla BC (en el jefe 2, la y al reves)
	ld h,(ix+004h)		;afa3
	ld d,000h		;afa6   ; la pieza 2: la y + el byte 0 de BC (al reves en el jefe 2)
	ld a,(bc)			;afa8
	inc bc			;afa9
	ld e,a			;afaa
	ld a,(0e340h)		;afab   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 002h		;afae
	call z,0517ch		;afb0   ; menos_de: DE = -DE
	add hl,de			;afb3
	ld (ix+00ah),l		;afb4   ; guarda la y de la pieza 2
	ld (ix+00bh),h		;afb7
	ld l,(ix+003h)		;afba   ; lee la y del jefe (16 bits; pieza 1)
	ld h,(ix+004h)		;afbd
	ld a,(bc)			;afc0   ; la pieza 3: la y + el byte 1
	inc bc			;afc1
	ld d,000h		;afc2
	ld e,a			;afc4
	ld a,(0e340h)		;afc5   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 002h		;afc8
	call z,0517ch		;afca   ; menos_de: DE = -DE
	add hl,de			;afcd
	ld (ix+00eh),l		;afce   ; guarda la y de la pieza 3
	ld (ix+00fh),h		;afd1
	ld l,(ix+005h)		;afd4   ; lee la x del jefe (16 bits; pieza 1)
	ld h,(ix+006h)		;afd7
	ld a,(bc)			;afda   ; la pieza 2: la x + el byte 2
	inc bc			;afdb
	ld e,a			;afdc
	ld d,000h		;afdd
	add hl,de			;afdf
	ld (ix+00ch),l		;afe0   ; guarda la x de la pieza 2
	ld (ix+00dh),h		;afe3
	ld l,(ix+005h)		;afe6   ; lee la x del jefe (16 bits; pieza 1)
	ld h,(ix+006h)		;afe9
	ld a,(bc)			;afec   ; la pieza 3: la x + el byte 3
	inc bc			;afed
	ld e,a			;afee
	add hl,de			;afef
	ld (ix+010h),l		;aff0   ; guarda la x de la pieza 3
	ld (ix+011h),h		;aff3
	ret			;aff6

; ----------------------------------------------------------------------
; DATOS resto_AFF7: lo apuntan con el banco puesto p01:6182 (0xAFF7), p00:4050
;   (0xB000), p00:40C9 (0xB000), p00:4124 (0xB000), p00:413A (0xB000),
;   p00:4158 (0xB000); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p01:6182, p00:4050, p00:40C9, p00:4124, p00:413A,
;   p00:4158 (128 bytes)
;   0xaff7..0xb077  (128 bytes)
DATA_resto_AFF7:
	defb 085h,086h,086h,086h,086h,086h,086h,086h,086h,086h,086h,087h,08bh,000h,000h,000h	; aff7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,08ch,088h,089h,089h,089h,089h,089h,089h,08dh	; b007  ................
	defb 089h,089h,089h,08ah,000h,000h,000h,000h,000h,000h,000h,08eh,000h,000h,000h,000h	; b017  ................
	defb 067h,061h,060h,03bh,060h,02eh,050h,034h,064h,028h,000h,033h,047h,042h,04bh,000h	; b027  ga`.`.P4d(.3GBK.
	defb 038h,043h,028h,000h,000h,033h,047h,042h,04bh,000h,051h,03bh,028h,000h,000h,000h	; b037  8C(..3GBK.Q.(...
	defb 04dh,039h,05eh,03bh,028h,000h,000h,000h,04eh,05ah,068h,03eh,048h,000h,055h,06ah	; b047  M9^.(...NZh>H.Uj
	defb 05bh,027h,000h,000h,000h,000h,06fh,02dh,000h,000h,000h,000h,000h,000h,000h,000h	; b057  ['....o-........
	defb 08fh,090h,091h,000h,000h,000h,000h,000h,000h,000h,092h,02dh,000h,000h,000h,000h	; b067  ...........-....

; ======================================================================
; CODIGO 0xb077..0xb081  (10 bytes)
; ======================================================================


L_B077:
	ld ix,0e980h		;b077   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;b07b   ; el jefe 1 (p01:6095 + 0xE340): su paso en 0xE341
	call 0408fh		;b07e   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B081: 8 destinos del despachador p00:408F (call en p03:B07E, el
;   indice en A): B091, B0D7, B0EC, B11E, B13D, B150, AEC7, AED9; lo leen
;   p03:B07E (16 bytes)
;   0xb081..0xb091  (16 bytes)
DATA_tabla_B081:
	defw 0b091h,0b0d7h,0b0ech,0b11eh,0b13dh,0b150h,0aec7h,0aed9h	; b081

; ======================================================================
; CODIGO 0xb091..0xb0cd  (60 bytes)
; ======================================================================


L_B091:
	call L_AE70		;b091   ; paso 0: espera a que no haya enemigos y 0xE343 llegue a 0
	ret nz			;b094
	ld a,03fh		;b095   ; sus graficos y su ficha de 0xB0CD (y = 0x30, x = 0xF8) con 0x3F golpes
	ld hl,0b0cdh		;b097
	call L_B0A7		;b09a
	ld (ix+01bh),004h		;b09d   ; IX+1B = 4, sus piezas y el paso siguiente
	call L_B161		;b0a1
	jp L_AED4		;b0a4
L_B0A7:
	push hl			;b0a7   ; sus graficos (p00:446B) y los 10 primeros bytes de la ficha de la tabla HL
	push af			;b0a8
	call 0446bh		;b0a9
	pop af			;b0ac
	pop hl			;b0ad
	ld de,0e980h		;b0ae   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	jr L_B0B6		;b0b1
L_B0B3:
	ld de,0e9a0h		;b0b3   ; apunta a la otra ficha del jefe 5
L_B0B6:
	ld bc,0000ah		;b0b6   ; golpes = A y su punto fuera (0xE0); en el jefe 4 tambien el otro
	ldir		;b0b9
	ld (ix+012h),a		;b0bb   ; guarda los golpes que le quedan al jefe
	ld c,0e0h		;b0be
	ld (ix+013h),c		;b0c0   ; guarda la y del punto donde se le da
	ld a,(0e340h)		;b0c3   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 004h		;b0c6
	ret nz			;b0c8
	ld (ix+015h),c		;b0c9
	ret			;b0cc

; ----------------------------------------------------------------------
; DATOS resto_B0CD: lo apuntan con el banco puesto p03:B097 (0xB0CD); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B097 (10 bytes)
;   0xb0cd..0xb0d7  (10 bytes)
DATA_resto_B0CD:
	defb 001h,000h,008h,030h,000h,0f8h,000h,000h,003h,004h	; b0cd  ...0......

; ======================================================================
; CODIGO 0xb0d7..0xb196  (191 bytes)
; ======================================================================


L_B0D7:
	ld c,080h		;b0d7   ; paso 1: entra hacia la izquierda, 8 cada 8 cuadros, hasta x = 0x80
	ld e,000h		;b0d9
	call L_AEA8		;b0db   ; la x 8 menos cada 8 cuadros (p03:AEA8)
	ld (ix+01eh),008h		;b0de   ; IX+1E = 8 e IX+1C = 1
	ld (ix+01ch),001h		;b0e2
	call z,L_AED4		;b0e6   ; al llegar, el paso siguiente
	jp L_B161		;b0e9
L_B0EC:
	dec (ix+01ch)		;b0ec   ; paso 2: cada 8 cuadros una ficha del tipo 0x12 en (y = 0x4C, x = 0x84), 8 veces
	ret nz			;b0ef
	call L_B161		;b0f0   ; sus piezas
	ld (ix+01dh),000h		;b0f3   ; IX+1D = 0
	ld de,0844ch		;b0f7
	ld bc,00100h		;b0fa   ; BC = 0x0100 y el tipo 0x12 (p02:8B20)
	ld a,012h		;b0fd
	call 08b20h		;b0ff
	ld (ix+01ch),008h		;b102   ; IX+1C = 8
	dec (ix+01eh)		;b106   ; IX+1E baja
	ret nz			;b109
	xor a			;b10a   ; acabadas: IX+19 e IX+1A a 0, IX+02 = 8, sus esperas y el paso siguiente
	ld (ix+01ah),a		;b10b
	ld (ix+019h),a		;b10e
	ld (ix+002h),008h		;b111
	call L_B263		;b115   ; sus esperas (p03:B263 y p03:B1F9)
	call L_B1F9		;b118
	jp L_AED4		;b11b
L_B11E:
	call L_B1D9		;b11e   ; paso 3: se mueve, dispara y su punto en (y + 0x38, x)
	call L_B1B4		;b121   ; su disparo (p03:B1B4)
	call L_B161		;b124   ; sus piezas
	ld de,00038h		;b127
	ld c,000h		;b12a
	call L_AF19		;b12c
L_B12F:
	ld a,(0e345h)		;b12f   ; lee 1 cuando el jefe ha caido
	and a			;b132
	ret z			;b133
	ld hl,0000fh		;b134   ; al caer, 0xE343 = 0x0F y el paso siguiente
	ld (0e343h),hl		;b137   ; 0xE343 = 0x000F (16 bits)
	jp L_AED4		;b13a
L_B13D:
	ld (ix+002h),03ch		;b13d   ; paso 4: IX+02 = 0x3C y los dibujos 2 y 7 en las piezas 2 y 3
	ld (ix+01ch),000h		;b141   ; IX+1C = 0
	ld (ix+008h),002h		;b145   ; el dibujo de la pieza 2 = 0x02
	ld (ix+009h),007h		;b149   ; el dibujo de la pieza 3 = 0x07
	jp L_AED4		;b14d
L_B150:
	call L_B161		;b150   ; paso 5: parpadea hasta que no queden enemigos y acabe IX+02
	call L_B19A		;b153   ; parpadea (p03:B19A)
	call 04553h		;b156   ; con enemigos (p00:4553), espera
	ret nz			;b159
	dec (ix+002h)		;b15a   ; IX+02 baja
	ret nz			;b15d
	jp L_AED4		;b15e
L_B161:
	ld bc,0b196h		;b161   ; sus piezas (tabla 0xB196); IX+15/16 = (y + 0x2C, x + 0x24), que lee p02:9D74
	call L_AFA0		;b164   ; sus piezas (p03:AFA0)
	ld a,(ix+005h)		;b167   ; lee la x del jefe (16 bits; pieza 1)
	add a,024h		;b16a
	ld (ix+016h),a		;b16c
	ld a,(ix+003h)		;b16f   ; lee la y del jefe (16 bits; pieza 1)
	add a,02ch		;b172
	ld (ix+015h),a		;b174
	ld a,(0e341h)		;b177   ; salvo en el paso 5, la pieza 3: el dibujo 4 con IX+1B por debajo de 5, el 5 si no
	cp 005h		;b17a
	ret z			;b17c
	ld a,(ix+01bh)		;b17d   ; IX+1B por debajo de 5: el 4
	cp 005h		;b180
	ld a,004h		;b182
	jr c,L_B188		;b184
	ld a,005h		;b186
L_B188:
	ld (ix+009h),a		;b188   ; guarda el dibujo de la pieza 3
	ld a,(ix+012h)		;b18b   ; lee los golpes que le quedan al jefe
	cp 018h		;b18e
	ret nc			;b190
	ld (ix+009h),007h		;b191   ; con menos de 0x18 golpes, el 7
	ret			;b195

; ----------------------------------------------------------------------
; DATOS resto_B196: lo apuntan con el banco puesto p03:B161 (0xB196); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B161 (4 bytes)
;   0xb196..0xb19a  (4 bytes)
DATA_resto_B196:
	defb 030h,000h,020h,000h	; b196

; ======================================================================
; CODIGO 0xb19a..0xb27e  (228 bytes)
; ======================================================================


L_B19A:
	inc (ix+01ch)		;b19a   ; cada 4 cuadros de IX+1C, los dibujos de las piezas 2 y 3 xor 1
	ld a,(ix+01ch)		;b19d   ; cada 4 cuadros
	and 003h		;b1a0
	ret nz			;b1a2
	ld a,(ix+008h)		;b1a3   ; lee el dibujo de la pieza 2
	xor 001h		;b1a6
	ld (ix+008h),a		;b1a8   ; guarda el dibujo de la pieza 2
	ld a,(ix+009h)		;b1ab   ; lee el dibujo de la pieza 3
	xor 001h		;b1ae
	ld (ix+009h),a		;b1b0   ; guarda el dibujo de la pieza 3
	ret			;b1b3
L_B1B4:
	call 06f02h		;b1b4   ; con el efecto 3, quieto; si no, sube y baja (p03:B21A)
	ret c			;b1b7
	call L_B21A		;b1b8   ; sube y baja
	ld a,(ix+001h)		;b1bb   ; IX+01 = 1: dispara (p03:B222)
	dec a			;b1be
	jp z,L_B222		;b1bf
	ld a,(ix+012h)		;b1c2   ; lee los golpes que le quedan al jefe
	cp 018h		;b1c5
	jr c,L_B1CD		;b1c7
	dec (ix+01ch)		;b1c9   ; con 0x18 golpes o mas, espera IX+1C; con menos, dispara seguido
	ret nz			;b1cc
L_B1CD:
	inc (ix+001h)		;b1cd   ; IX+01 + 1: 0x0C rafagas de 4 cuadros
	ld (ix+01eh),00ch		;b1d0   ; IX+1E = 0x0C
L_B1D4:
	ld (ix+01ch),004h		;b1d4   ; IX+1C = 4
	ret			;b1d8
L_B1D9:
	dec (ix+01fh)		;b1d9   ; cada IX+1F cuadros IX+1B sube hasta 8 o baja hasta 1 (IX+1D el sentido)
	ret nz			;b1dc
	ld a,(ix+01dh)		;b1dd   ; IX+1D: 0 baja, 1 sube
	and a			;b1e0
	ld a,(ix+01bh)		;b1e1
	jr z,L_B1F0		;b1e4
	inc a			;b1e6   ; sube IX+1B; hasta 8
	cp 005h		;b1e7
	call z,L_B20D		;b1e9   ; al llegar a 5 subiendo, el sonido 0x46 (con 0x18 golpes o mas)
	cp 008h		;b1ec
	jr L_B1F3		;b1ee
L_B1F0:
	dec a			;b1f0   ; baja IX+1B; hasta 1
	cp 001h		;b1f1
L_B1F3:
	ld (ix+01bh),a		;b1f3
	call z,L_B204		;b1f6   ; en los extremos cambia de sentido
L_B1F9:
	call 04540h		;b1f9   ; IX+1F = 0x10 + (azar & 0x1C)
	and 01ch		;b1fc   ; azar & 0x1C
	add a,010h		;b1fe
	ld (ix+01fh),a		;b200
	ret			;b203
L_B204:
	ld a,(ix+01dh)		;b204   ; IX+1D xor 1
	xor 001h		;b207   ; xor 1
	ld (ix+01dh),a		;b209
	ret			;b20c
L_B20D:
	push af			;b20d
	ld a,(ix+012h)		;b20e   ; lee los golpes que le quedan al jefe
	cp 018h		;b211   ; con 0x18 golpes o mas
	jr c,L_B218		;b213
	call 04369h		;b215   ; sonido_46: pide el sonido 0x46
L_B218:
	pop af			;b218   ; A sin tocar
	ret			;b219
L_B21A:
	ld a,008h		;b21a   ; cada 8 cuadros la y 8 mas o menos, entre 0 y 0x40 (p03:B829)
	ld hl,00040h		;b21c   ; HL = 0x40 (el tope en y)
	jp L_B829		;b21f
L_B222:
	dec (ix+01ch)		;b222   ; cada 4 cuadros IX+1A + 1: la pieza 2 con el dibujo 2 en los impares, el 1 y un disparo en los pares
	ret nz			;b225
	call L_B1D4		;b226   ; IX+1C = 4
	ld a,(ix+01ah)		;b229   ; IX+1A + 1; al cuarto, p03:B253
	inc a			;b22c
	cp 004h		;b22d   ; a la cuarta, p03:B253
	jr z,L_B253		;b22f
	ld (ix+01ah),a		;b231
	and 001h		;b234   ; impar: 2, par: 1
	ld a,002h		;b236
	jr nz,L_B23C		;b238
	ld a,001h		;b23a
L_B23C:
	ld (ix+008h),a		;b23c   ; guarda el dibujo de la pieza 2
	cp 001h		;b23f   ; solo con el 1, el disparo
	ret nz			;b241
	ld e,(ix+00ah)		;b242   ; una ficha del tipo 0x11 en la pieza 2 y el sonido 0x0E
	ld d,(ix+00ch)		;b245   ; lee la x de la pieza 2
	ld a,011h		;b248   ; el tipo 0x11 (p02:8B20)
	ld bc,00000h		;b24a
	call 08b20h		;b24d
	jp 04265h		;b250   ; sonido_0E: pide el sonido 0x0E
L_B253:
	ld (ix+01ah),000h		;b253   ; a la cuarta, el dibujo 3 y una rafaga menos (IX+1E)
	ld (ix+008h),003h		;b257   ; el dibujo de la pieza 2 = 0x03
	dec (ix+01eh)		;b25b   ; IX+1E baja
	ret nz			;b25e
	xor a			;b25f   ; sin rafagas, IX+01 = 0
	ld (ix+001h),a		;b260
L_B263:
	ld c,021h		;b263   ; IX+1C = 0x21 - 2 x dificultad
	call L_B26C		;b265
	ld (ix+01ch),a		;b268   ; IX+1C = A
	ret			;b26b
L_B26C:
	ld a,(0e268h)		;b26c   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;b26f   ; A = C - 2 x dificultad
	neg		;b270   ; C - 2 x dificultad
	add a,c			;b272
	ret			;b273
L_B274:
	ld ix,0e980h		;b274   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;b278   ; el jefe 2: su paso en 0xE341
	call 0408fh		;b27b   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B27E: 3 destinos del despachador p00:408F (call en p03:B27B, el
;   indice en A): B284, B2A5, B2FA; lo leen p03:B27B (6 bytes)
;   0xb27e..0xb284  (6 bytes)
DATA_tabla_B27E:
	defw 0b284h,0b2a5h,0b2fah	; b27e  -> L_B284 L_B2A5 L_B2FA

; ======================================================================
; CODIGO 0xb284..0xb29b  (23 bytes)
; ======================================================================


L_B284:
	ld a,01fh		;b284   ; paso 0: sus graficos y su ficha de 0xB29B (y = 0x58, x = 0x70) con 0x1F golpes
	ld hl,0b29bh		;b286
	call L_B0A7		;b289   ; sus graficos y su ficha (p03:B0A7)
	call L_B322		;b28c   ; sus piezas, IX+02 = 0x10, sus disparos y la pieza 2 con el dibujo 0x0A; el paso siguiente
	call L_B3C0		;b28f   ; IX+02 = 0x10
	call L_B351		;b292   ; sus disparos (p03:B351)
	call L_B341		;b295   ; la pieza 2 con el dibujo 0x0A (p03:B341)
	jp L_AED4		;b298

; ----------------------------------------------------------------------
; DATOS resto_B29B: lo apuntan con el banco puesto p03:B286 (0xB29B); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B286 (10 bytes)
;   0xb29b..0xb2a5  (10 bytes)
DATA_resto_B29B:
	defb 002h,000h,008h,058h,000h,070h,000h,008h,00ah,030h	; b29b  ...X.p...0

; ======================================================================
; CODIGO 0xb2a5..0xb349  (164 bytes)
; ======================================================================


L_B2A5:
	call L_B301		;b2a5   ; paso 1: se mueve, dispara y su punto en (y, x + 8)
	call L_B322		;b2a8   ; sus piezas
	ld de,00000h		;b2ab   ; DE = 0, C = 8
	ld c,008h		;b2ae
	call L_AF19		;b2b0
	ld a,(ix+01bh)		;b2b3   ; con IX+1B que no sea multiplo de 4, o la pieza 1 con el dibujo 8, no se le puede dar
	and 003h		;b2b6
	jr nz,L_B2C1		;b2b8
	ld a,(0e987h)		;b2ba   ; o la pieza 1 en el dibujo 8
	cp 008h		;b2bd
	jr nz,L_B2C5		;b2bf
L_B2C1:
	ld (ix+013h),0e0h		;b2c1   ; la y del punto donde se le da = 0xE0
L_B2C5:
	ld a,(0e345h)		;b2c5   ; lee 1 cuando el jefe ha caido
	and a			;b2c8
	jr nz,L_B2E3		;b2c9
	ld hl,(0e333h)		;b2cb   ; sin caer, 0xE333 (0x258 de p02:8796) baja; al llegar a 0 se va
	dec hl			;b2ce   ; 0xE333 - 1
	ld (0e333h),hl		;b2cf
	ld a,h			;b2d2
	or l			;b2d3
	ret nz			;b2d4
	ld (ix+007h),008h		;b2d5   ; la pieza 1 con el dibujo 8, IX+02 = 1, IX+1B = 1 y el paso siguiente
	inc a			;b2d9
	ld (ix+002h),a		;b2da   ; IX+02 = 1 e IX+1B = 1
	ld (ix+01bh),a		;b2dd
	jp L_AED4		;b2e0
L_B2E3:
	ld a,(ix+01bh)		;b2e3   ; al caer: los dibujos 9 y 0x0A, 4 fichas del tipo 0x1A y el paso siguiente
	and a			;b2e6
	ret nz			;b2e7
	ld (ix+01bh),001h		;b2e8   ; IX+1B = 1
	ld (ix+007h),009h		;b2ec   ; el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta) = 0x09
	ld (ix+008h),00ah		;b2f0   ; el dibujo de la pieza 2 = 0x0A
	call L_B3D4		;b2f4   ; 4 fichas del tipo 0x1A (p03:B3D4)
	jp L_AED4		;b2f7
L_B2FA:
	dec (ix+002h)		;b2fa   ; paso 2: al acabar IX+02, se acaba (p03:AF04)
	ret nz			;b2fd
	jp L_AF04		;b2fe   ; se acaba (p03:AF04)
L_B301:
	call 06f02h		;b301   ; con el efecto 3, quieto; si no, sus disparos
	ret c			;b304
	call L_B34D		;b305   ; sus disparos (p03:B34D)
	ld a,(ix+001h)		;b308   ; IX+01 = 1: p03:B3AB
	dec a			;b30b
	jp z,L_B3AB		;b30c
	dec (ix+002h)		;b30f   ; al acabar IX+02, IX+01 + 1, el dibujo de la pieza 1 + 1 e IX+19 = 8
	ret nz			;b312
	inc (ix+001h)		;b313   ; IX+01 + 1
	inc (ix+007h)		;b316   ; sube el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	ld (ix+019h),008h		;b319   ; IX+19 = 8
L_B31D:
	ld (ix+002h),008h		;b31d   ; IX+02 = 8
	ret			;b321
L_B322:
	ld bc,0b349h		;b322   ; sus piezas (tabla 0xB349)
	call L_AFA0		;b325
	ld a,(ix+01ah)		;b328   ; con IX+1A, IX+1B baja: el dibujo de la pieza 2 xor 1 cada 4; al acabar, IX+1A = 0
	and a			;b32b
	ret z			;b32c
	dec (ix+01bh)		;b32d   ; IX+1B baja; a 0, p03:B341
	jr z,L_B341		;b330
	ld a,(ix+01bh)		;b332   ; cada 4
	and 003h		;b335
	ret nz			;b337
	ld a,(ix+008h)		;b338   ; lee el dibujo de la pieza 2
	xor 001h		;b33b
L_B33D:
	ld (ix+008h),a		;b33d   ; guarda el dibujo de la pieza 2
	ret			;b340
L_B341:
	ld (ix+01ah),000h		;b341   ; IX+1A = 0 y la pieza 2 con el dibujo 0x0A
	ld a,00ah		;b345   ; A = 0x0A
	jr L_B33D		;b347

; ----------------------------------------------------------------------
; DATOS resto_B349: lo apuntan con el banco puesto p03:B322 (0xB349); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B322 (4 bytes)
;   0xb349..0xb34d  (4 bytes)
DATA_resto_B349:
	defb 010h,010h,060h,018h	; b349

; ======================================================================
; CODIGO 0xb34d..0xb3fa  (173 bytes)
; ======================================================================


L_B34D:
	call L_B372		;b34d   ; al acabar la rafaga (p03:B372), otra
	ret nz			;b350
L_B351:
	ld (ix+009h),030h		;b351   ; la pieza 3 con el dibujo 0x30; IX+1E = 4 + (dificultad / 2 & 7) disparos
	ld a,(0e268h)		;b355   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	rra			;b358   ; dificultad / 2 & 7, + 4
	and 007h		;b359
	add a,004h		;b35b
	ld (ix+01eh),a		;b35d   ; IX+1E = A
	call 04540h		;b360   ; IX+1F = 8 + (azar & 0x38) - dificultad
	and 038h		;b363   ; azar & 0x38, + 8
	add a,008h		;b365
	ld b,a			;b367
	ld a,(0e268h)		;b368   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	neg		;b36b
	add a,b			;b36d
	ld (ix+01fh),a		;b36e   ; IX+1F = A
	ret			;b371
L_B372:
	dec (ix+01fh)		;b372   ; cada IX+1F cuadros (luego cada 4) el dibujo de la pieza 3 xor 1
	ret nz			;b375
	ld (ix+01fh),004h		;b376   ; IX+1F = 4
	ld a,(ix+009h)		;b37a   ; lee el dibujo de la pieza 3
	xor 001h		;b37d
	ld (ix+009h),a		;b37f   ; guarda el dibujo de la pieza 3
	cp 031h		;b382   ; con el dibujo 0x31, una ficha del tipo 0x1E en (y - 4, x + 0x10 o 0x18 al azar)
	ret nz			;b384
	ld a,(ix+003h)		;b385   ; lee la y del jefe (16 bits; pieza 1)
	sub 004h		;b388   ; E = la y - 4
	ld e,a			;b38a
	call 04540h		;b38b
	rra			;b38e   ; un bit del azar: B = 0x10 o 0x18
	rra			;b38f
	rra			;b390
	ld b,010h		;b391
	jr c,L_B397		;b393
	ld b,018h		;b395
L_B397:
	ld a,(ix+005h)		;b397   ; lee la x del jefe (16 bits; pieza 1)
	add a,b			;b39a
	ld d,a			;b39b   ; D = la x + B
	ld a,01eh		;b39c   ; el tipo 0x1E (p02:8B20)
	ld bc,00000h		;b39e
	call 08b20h		;b3a1
	call 04260h		;b3a4   ; sonido_0D: pide el sonido 0x0D
	dec (ix+01eh)		;b3a7   ; y un disparo menos de la rafaga
	ret			;b3aa
L_B3AB:
	dec (ix+002h)		;b3ab   ; cada 8 cuadros una ficha del tipo 0x13 en su sitio, IX+19 veces
	ret nz			;b3ae
	call L_B31D		;b3af   ; IX+02 = 8
	call L_B3C6		;b3b2   ; una ficha del tipo 0x13 (p03:B3C6)
	dec (ix+019h)		;b3b5   ; IX+19 baja
	ret nz			;b3b8
	xor a			;b3b9   ; acabadas: IX+01 = 0 y el dibujo de la pieza 1 - 1
	ld (ix+001h),a		;b3ba   ; IX+01 = 0
	dec (ix+007h)		;b3bd   ; baja el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
L_B3C0:
	ld a,010h		;b3c0   ; IX+02 = 0x10
	ld (ix+002h),a		;b3c2
	ret			;b3c5
L_B3C6:
	ld e,(ix+003h)		;b3c6   ; una ficha del tipo 0x13 en su sitio
	ld d,(ix+005h)		;b3c9   ; lee la x del jefe (16 bits; pieza 1)
	ld a,013h		;b3cc   ; el tipo 0x13 (p02:8B20)
	ld bc,00000h		;b3ce
	jp 08b20h		;b3d1
L_B3D4:
	ld a,087h		;b3d4   ; IX+02 = 0x87 y 4 fichas del tipo 0x1A: x de la tabla 0xB3FA, y = 0x40 o 0x38
	ld (ix+002h),a		;b3d6   ; IX+02 = 0x87
	ld b,004h		;b3d9   ; B = 4
L_B3DB:
	push bc			;b3db
	dec b			;b3dc   ; el byte 0xB3FA + B - 1
	ld a,b			;b3dd
	ld hl,0b3fah		;b3de
	call 044fch		;b3e1   ; byte_de_hl: A = el byte HL + A
	ld d,a			;b3e4   ; D = esa x
	bit 1,b		;b3e5   ; E = 0x40 o 0x38 segun el bit 1 de B - 1
	ld e,040h		;b3e7
	jr z,L_B3ED		;b3e9
	ld e,038h		;b3eb
L_B3ED:
	ld a,01ah		;b3ed   ; y el sonido 0x45
	ld c,000h		;b3ef   ; C = 0 (p02:8B20)
	call 08b20h		;b3f1
	pop bc			;b3f4
	djnz L_B3DB		;b3f5   ; las 4
	jp 04364h		;b3f7   ; sonido_45: pide el sonido 0x45

; ----------------------------------------------------------------------
; DATOS resto_B3FA: lo apuntan con el banco puesto p03:B3DE (0xB3FA); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B3DE (4 bytes)
;   0xb3fa..0xb3fe  (4 bytes)
DATA_resto_B3FA:
	defb 0a9h,0f7h,0beh,0e2h	; b3fa

; ======================================================================
; CODIGO 0xb3fe..0xb408  (10 bytes)
; ======================================================================


L_B3FE:
	ld ix,0e980h		;b3fe   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;b402   ; el jefe 3: su paso en 0xE341
	call 0408fh		;b405   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B408: 12 destinos del despachador p00:408F (call en p03:B405, el
;   indice en A): B420, B447, B47B, B4C3, B4D2, B523, B53A, B547, B579, AED9,
;   B562, B56B; lo leen p03:B405 (24 bytes)
;   0xb408..0xb420  (24 bytes)
DATA_tabla_B408:
	defw 0b420h,0b447h,0b47bh,0b4c3h,0b4d2h,0b523h,0b53ah,0b547h	; b408
	defw 0b579h,0aed9h,0b562h,0b56bh	; b418  -> L_B579 L_AED9 L_B562 L_B56B

; ======================================================================
; CODIGO 0xb420..0xb43d  (29 bytes)
; ======================================================================


L_B420:
	ld (ix+018h),000h		;b420   ; paso 0: sin letrero (IX+18 = 0xE998, p01:6176); espera a que no haya enemigos y 0xE343 llegue a 0
	call L_AE70		;b424
	ret nz			;b427
	ld (ix+017h),000h		;b428   ; IX+17 = 0, sus graficos y su ficha de 0xB43D (y = 0x50, x = 0xF8) con 0x1F golpes
	ld a,01fh		;b42c
	ld hl,0b43dh		;b42e
	call L_B0A7		;b431
	call L_B465		;b434   ; sus piezas, el paso siguiente y 0xE880 = 0x81 (como p02:83F9)
	ld a,081h		;b437
	ld (0e880h),a		;b439
	ret			;b43c

; ----------------------------------------------------------------------
; DATOS resto_B43D: lo apuntan con el banco puesto p03:B42E (0xB43D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B42E (10 bytes)
;   0xb43d..0xb447  (10 bytes)
DATA_resto_B43D:
	defb 003h,0ffh,008h,050h,000h,0f8h,000h,00ch,00fh,010h	; b43d  ...P......

; ======================================================================
; CODIGO 0xb447..0xb46b  (36 bytes)
; ======================================================================


L_B447:
	ld c,080h		;b447   ; paso 1: entra hacia la izquierda, 8 cada 8 cuadros, hasta pasar de x = 0x80
	ld e,000h		;b449
	call L_AEA8		;b44b
	jp nc,L_B5A9		;b44e
	call 04540h		;b451   ; IX+15 = su forma (0, 1 o 2): el byte 0xB46B + (azar / 4 & 0x0F)
	rra			;b454
	rra			;b455
	and 00fh		;b456
	ld hl,0b46bh		;b458
	call 044fch		;b45b   ; byte_de_hl: A = el byte HL + A
	ld (ix+015h),a		;b45e
	ld (ix+018h),001h		;b461   ; y el letrero 1
L_B465:
	call L_B5A9		;b465   ; sus piezas y el paso siguiente
	jp L_AED4		;b468

; ----------------------------------------------------------------------
; DATOS resto_B46B: lo apuntan con el banco puesto p03:B458 (0xB46B); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B458 (16 bytes)
;   0xb46b..0xb47b  (16 bytes)
DATA_resto_B46B:
	defb 000h,001h,000h,002h,001h,000h,002h,001h,000h,002h,001h,002h,001h,000h,002h,001h	; b46b  ................

; ======================================================================
; CODIGO 0xb47b..0xb48f  (20 bytes)
; ======================================================================


L_B47B:
	dec (ix+002h)		;b47b   ; paso 2: cada 8 cuadros IX+01 + 1 y el movimiento de la tabla de detras
	ret nz			;b47e
	ld (ix+002h),008h		;b47f
	inc (ix+001h)		;b483
	ld a,(ix+001h)		;b486
	cp 006h		;b489
	ret nc			;b48b
	call 0408fh		;b48c   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B48F: 6 destinos del despachador p00:408F (call en p03:B48C, el
;   indice en A): B49B, B49F, B49B, B49F, B49B, B4AB; lo leen p03:B48C (12
;   bytes)
;   0xb48f..0xb49b  (12 bytes)
DATA_tabla_B48F:
	defw 0b49bh,0b49fh,0b49bh,0b49fh,0b49bh,0b4abh	; b48f

; ======================================================================
; CODIGO 0xb49b..0xb5a4  (265 bytes)
; ======================================================================


L_B49B:
	ld b,0f8h		;b49b   ; la y 8 menos
	jr L_B4A1		;b49d
L_B49F:
	ld b,008h		;b49f   ; la y 8 mas
L_B4A1:
	ld a,(ix+003h)		;b4a1   ; y sus piezas
	add a,b			;b4a4
	ld (ix+003h),a		;b4a5   ; guarda la y del jefe (16 bits; pieza 1)
	jp L_B5A9		;b4a8
L_B4AB:
	call L_B49F		;b4ab   ; la sexta: 8 mas, el sonido 0x13 y la pieza 1 con el dibujo 0x0C + forma
	call 0427eh		;b4ae   ; sonido_13: pide el sonido 0x13
	ld a,(ix+015h)		;b4b1
	add a,00ch		;b4b4
	ld (ix+007h),a		;b4b6   ; guarda el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	cp 00eh		;b4b9   ; con el dibujo 0x0E, y = 0x40
	call z,L_B50B		;b4bb
	call L_B5A9		;b4be
	jr L_B4E8		;b4c1
L_B4C3:
	ld hl,0e343h		;b4c3   ; paso 3: al acabar 0xE343, el letrero 6 + forma
	dec (hl)			;b4c6
	ret nz			;b4c7
	ld a,(ix+015h)		;b4c8
	add a,006h		;b4cb
	ld (ix+018h),a		;b4cd
	jr L_B4E8		;b4d0
L_B4D2:
	ld hl,0e343h		;b4d2   ; paso 4: al acabar 0xE343, el resultado de p03:B58A
	dec (hl)			;b4d5
	ret nz			;b4d6
	call L_B58A		;b4d7
	dec a			;b4da   ; 1: p03:B4EE; 2: p03:B4FB; 0: el letrero 4 y a pelear (paso 5)
	jr z,L_B4EE		;b4db
	dec a			;b4dd
	jr z,L_B4FB		;b4de
	ld (ix+001h),000h		;b4e0
	ld (ix+018h),004h		;b4e4
L_B4E8:
	call L_BA0A		;b4e8   ; 0xE343 = 0x1E y el paso siguiente
	jp L_AED4		;b4eb
L_B4EE:
	ld (ix+018h),003h		;b4ee   ; el letrero 3, 0xE343 = 0x30 y el paso 0x0A
	ld a,030h		;b4f2
	ld (0e343h),a		;b4f4
	ld a,00ah		;b4f7
	jr L_B507		;b4f9
L_B4FB:
	ld (ix+018h),002h		;b4fb   ; el letrero 2, 0xE343 = 0x1E y el paso 8
	ld hl,0001eh		;b4ff   ; 0xE343 = 0x1E (16 bits)
	ld (0e343h),hl		;b502
	ld a,008h		;b505
L_B507:
	ld (0e341h),a		;b507   ; 0xE341 = A: salta a ese paso
	ret			;b50a
L_B50B:
	ld (ix+003h),040h		;b50b   ; y = 0x40
	ret			;b50f
L_B510:
	xor a			;b510   ; las 3 piezas de 0xE3A0 a 0 y la que lleva el jugador (0xEB78) fuera
	ld hl,0e3a0h		;b511   ; el primer byte de cada una
	ld de,00008h		;b514
	ld b,003h		;b517
L_B519:
	ld (hl),a			;b519   ; 0 en el primer byte de cada una (8 bytes)
	add hl,de			;b51a   ; 8 bytes
	djnz L_B519		;b51b
	ld a,0e0h		;b51d   ; y el sprite 0xEB78 fuera (y = 0xE0)
	ld (0eb78h),a		;b51f
	ret			;b522
L_B523:
	xor a			;b523   ; paso 5: al acabar 0xE343, sin letrero, un movimiento, sin piezas y el paso siguiente
	call L_B531		;b524
	ret nz			;b527
	call L_B664		;b528   ; un movimiento nuevo (p03:B664)
	call L_B510		;b52b   ; sin piezas (p03:B510)
	jp L_AED4		;b52e
L_B531:
	ld hl,0e343h		;b531   ; 0xE343 baja; al llegar a 0, el letrero A
	dec (hl)			;b534
	ret nz			;b535
	ld (ix+018h),a		;b536   ; IX+18 = A
	ret			;b539
L_B53A:
	call 04456h		;b53a   ; paso 6: sus otros graficos (p00:4456), sus disparos e IX+19 = 0
	call L_B607		;b53d   ; sus disparos (p03:B607)
	ld (ix+019h),000h		;b540   ; IX+19 = 0
	jp L_AED4		;b544
L_B547:
	call L_B5E3		;b547   ; paso 7: se mueve, dispara y su punto en (y + 0x18 con la forma 2, + 8 con las otras; x)
	call L_B5A9		;b54a   ; sus piezas (p03:B5A9)
	ld de,00018h		;b54d
	ld a,(ix+015h)		;b550
	cp 002h		;b553
	jr z,L_B55A		;b555
	ld de,00008h		;b557   ; DE = 8 con las formas 0 y 1
L_B55A:
	ld c,000h		;b55a
	call L_AF19		;b55c
	jp L_B12F		;b55f   ; al caer, el paso siguiente
L_B562:
	ld a,005h		;b562   ; paso 0x0A: al acabar 0xE343, el letrero 5 y el paso siguiente
	call L_B531		;b564
	ret nz			;b567
	jp L_B4E8		;b568   ; al acabar, p03:B4E8
L_B56B:
	xor a			;b56b   ; paso 0x0B: al acabar 0xE343, sin letrero, sin piezas y 0xE3B9 = 1 (la fase otra vez, p01:689E)
	call L_B531		;b56c
	ret nz			;b56f
	call L_B510		;b570   ; sin piezas
	ld a,001h		;b573
	ld (0e3b9h),a		;b575
	ret			;b578
L_B579:
	ld hl,0e343h		;b579   ; paso 8: al acabar 0xE343 cae (p03:AE21), sus 4 objetos, sin piezas y el paso siguiente
	dec (hl)			;b57c
	ret nz			;b57d
	call L_AE21		;b57e   ; cae (p03:AE21)
	call L_AF52		;b581   ; sus 4 objetos (p03:AF52)
	call L_B510		;b584   ; sin piezas y el paso siguiente
	jp L_AED4		;b587
L_B58A:
	ld hl,0b5a4h		;b58a   ; el resultado: sin pieza (0xE3B8 = 0), 1; con ella, el byte 0xB5A4 + 3 - pieza + forma
	ld a,(0e3b8h)		;b58d   ; la pieza que lleva el jugador
	and a			;b590
	jr z,L_B5A2		;b591
	sub 003h		;b593   ; HL + 3 - pieza
	neg		;b595
	call 04085h		;b597   ; hl_mas_a: HL = HL + A
	ld a,(ix+015h)		;b59a   ; HL + forma
	call 04085h		;b59d   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;b5a0
	ret			;b5a1
L_B5A2:
	inc a			;b5a2   ; sin pieza: 1
	ret			;b5a3

; ----------------------------------------------------------------------
; DATOS resto_B5A4: lo apuntan con el banco puesto p03:B58A (0xB5A4); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B58A (5 bytes)
;   0xb5a4..0xb5a9  (5 bytes)
DATA_resto_B5A4:
	defb 002h,001h,000h,002h,001h	; b5a4

; ======================================================================
; CODIGO 0xb5a9..0xb5d3  (42 bytes)
; ======================================================================


L_B5A9:
	ld a,(ix+007h)		;b5a9   ; las piezas 2 y 3 de la tabla 0xB5D3 + 4 x (el dibujo de la pieza 1 - 0x0C)
	sub 00ch		;b5ac   ; menos 0x0C, x 4
	ld hl,0b5d3h		;b5ae
	add a,a			;b5b1
	add a,a			;b5b2
	call 04085h		;b5b3   ; hl_mas_a: HL = HL + A
	ld b,h			;b5b6   ; BC = la fila de la tabla
	ld c,l			;b5b7
	call L_AFA0		;b5b8
	ld a,(0e203h)		;b5bb   ; cada 4 cuadros, la pieza 3 con el dibujo siguiente de 0xB5DF (0x10, 0x11, 0x12, 0x11)
	and 003h		;b5be
	ret nz			;b5c0
	inc (ix+017h)		;b5c1   ; IX+17 + 1
	ld a,(ix+017h)		;b5c4
	and 003h		;b5c7
	ld hl,0b5dfh		;b5c9
	call 044fch		;b5cc   ; byte_de_hl: A = el byte HL + A
	ld (ix+009h),a		;b5cf   ; guarda el dibujo de la pieza 3
	ret			;b5d2

; ----------------------------------------------------------------------
; DATOS resto_B5D3: lo apuntan con el banco puesto p03:B5AE (0xB5D3), p03:B5C9
;   (0xB5DF); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p03:B5AE, p03:B5C9 (16 bytes)
;   0xb5d3..0xb5e3  (16 bytes)
DATA_resto_B5D3:
	defb 000h,010h,028h,050h,000h,010h,040h,068h,010h,020h,040h,068h,010h,011h,012h,011h	; b5d3  ..(P..@h. @h....

; ======================================================================
; CODIGO 0xb5e3..0xb65a  (119 bytes)
; ======================================================================


L_B5E3:
	call L_B660		;b5e3   ; se mueve; IX+01 = 1: p03:B5F8
	ld a,(ix+001h)		;b5e6   ; su paso IX+01
	dec a			;b5e9
	jr z,L_B5F8		;b5ea
	dec (ix+01ch)		;b5ec   ; IX+01 = 0: IX+1C baja; si no llega a 0, IX+01 = 1
	ret z			;b5ef
	inc (ix+001h)		;b5f0   ; IX+01 = 1
L_B5F3:
	ld (ix+01ch),014h		;b5f3   ; IX+1C = 0x14
	ret			;b5f7
L_B5F8:
	call 06f02h		;b5f8   ; con el efecto 3, quieto; si no, cada 0x14 cuadros un disparo (p03:B618)
	ret c			;b5fb
	dec (ix+01ch)		;b5fc   ; IX+1C baja
	ret nz			;b5ff
	call L_B5F3		;b600
	call L_B618		;b603   ; un disparo; al acabar los 8, p03:B607
	ret nz			;b606
L_B607:
	ld (ix+01bh),008h		;b607   ; IX+1B = 8 disparos, IX+1C = la espera de p03:BCD7 (de 0x35) e IX+01 = 0
	ld c,035h		;b60b   ; C = 0x35
	call L_BCD7		;b60d
	ld (ix+01ch),a		;b610
	xor a			;b613   ; IX+01 = 0
	ld (ix+001h),a		;b614
	ret			;b617
L_B618:
	ld a,(ix+015h)		;b618   ; DE = la palabra 0xB65A + 2 x forma: E la y del primero, D cuantos
	ld hl,0b65ah		;b61b
	call 044f3h		;b61e   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld a,(ix+019h)		;b621   ; IX+19 = el siguiente (de 0 a D - 1); la y + E + 0x10 x IX+19
	inc a			;b624
	cp d			;b625
	jr c,L_B629		;b626
	xor a			;b628
L_B629:
	ld (ix+019h),a		;b629   ; x 0x10
	add a,a			;b62c
	add a,a			;b62d
	add a,a			;b62e
	add a,a			;b62f
	add a,e			;b630
	ld l,(ix+003h)		;b631   ; lee la y del jefe (16 bits; pieza 1)
	ld h,(ix+004h)		;b634
	call 04085h		;b637   ; la y (16 bits) + A
	ld a,h			;b63a   ; dentro de la pantalla (por encima de 0xB0):
	and a			;b63b
	jr nz,L_B656		;b63c
	ld a,l			;b63e   ; por encima de 0xB0
	cp 0b0h		;b63f
	jr nc,L_B656		;b641
	ld e,a			;b643   ; una ficha del tipo 7 de 0xE900 (p01:62E2) en (esa y, x - 8) y el sonido 0x0F
	ld a,(ix+005h)		;b644   ; lee la x del jefe (16 bits; pieza 1)
	sub 008h		;b647   ; D = la x - 8
	ld d,a			;b649
	ld a,007h		;b64a   ; el tipo 7
	push ix		;b64c
	call 062e2h		;b64e
	call 0426ah		;b651   ; sonido_0F: pide el sonido 0x0F
	pop ix		;b654
L_B656:
	dec (ix+01bh)		;b656   ; un disparo menos
	ret			;b659

; ----------------------------------------------------------------------
; DATOS resto_B65A: lo apuntan con el banco puesto p03:B61B (0xB65A); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B61B (6 bytes)
;   0xb65a..0xb660  (6 bytes)
DATA_resto_B65A:
	defb 008h,003h,008h,002h,018h,003h	; b65a

; ======================================================================
; CODIGO 0xb660..0xb756  (246 bytes)
; ======================================================================


L_B660:
	call L_B6E4		;b660   ; al acabar el movimiento (p03:B6E4), otro
	ret nc			;b663
L_B664:
	ld a,(ix+01fh)		;b664   ; tras ir hacia la izquierda (IX+1F = 3), hacia la derecha
	cp 003h		;b667
	jr nz,L_B673		;b669
	call L_B6D9		;b66b   ; hacia la derecha (p03:B6D9)
	ld a,(ix+01ah)		;b66e
	jr L_B6CC		;b671
L_B673:
	ld a,(ix+005h)		;b673   ; C = el borde en el que esta: 3 por la izquierda (x < 0x38), 4 por la derecha (x >= 0x90)
	cp 038h		;b676
	ld c,003h		;b678
	jr c,L_B698		;b67a
	ld a,(ix+005h)		;b67c   ; lee la x del jefe (16 bits; pieza 1)
	cp 090h		;b67f
	ld c,004h		;b681
	jr nc,L_B698		;b683
	ld a,(ix+003h)		;b685   ; 1 arriba (y = 0), 2 abajo (y >= 0x78), 0 en medio
	and a			;b688
	ld c,001h		;b689
	jr z,L_B698		;b68b
	ld a,(ix+003h)		;b68d   ; lee la y del jefe (16 bits; pieza 1)
	cp 078h		;b690
	ld c,002h		;b692
	jr nc,L_B698		;b694
	ld c,000h		;b696
L_B698:
	ld a,(ix+001h)		;b698   ; B = el sentido al azar: 1 a 2 con IX+01 = 1, 1 a 4 si no
	ld b,001h		;b69b
	dec a			;b69d
	jr z,L_B6A2		;b69e
	ld b,003h		;b6a0
L_B6A2:
	call 04540h		;b6a2   ; el azar
	and b			;b6a5   ; B = (azar & B) + 1
	inc a			;b6a6
	ld b,a			;b6a7
	ld a,c			;b6a8   ; si es hacia el borde en el que esta, el contrario
	and a			;b6a9
	jr z,L_B6B4		;b6aa
	cp b			;b6ac   ; C igual a B: el contrario
	jr nz,L_B6B4		;b6ad
	dec a			;b6af
	xor 001h		;b6b0
	inc a			;b6b2
	ld b,a			;b6b3
L_B6B4:
	ld (ix+01fh),b		;b6b4   ; IX+1F = el sentido (1 sube, 2 baja, 3 izquierda, 4 derecha) e IX+02 = 0xFF
	ld (ix+002h),0ffh		;b6b7   ; IX+02 = 0xFF
	cp 003h		;b6bb   ; IX+1D = cuantos pasos de 8: 8 a 0x0B; 0x0A a 0x0D si esta en un lado (C = 3 o 4)
	ld c,008h		;b6bd
	jr c,L_B6C3		;b6bf
	ld c,00ah		;b6c1
L_B6C3:
	ld a,r		;b6c3   ; + (R & 3)
	and 003h		;b6c5
	add a,c			;b6c7
	ld b,a			;b6c8
	ld (ix+01dh),b		;b6c9
L_B6CC:
	ld (ix+01ah),b		;b6cc   ; IX+1A = B
L_B6CF:
	ld a,(0e268h)		;b6cf   ; IX+1E = 0x40 + 2 x dificultad (su rapidez)
	add a,a			;b6d2
	add a,040h		;b6d3
	ld (ix+01eh),a		;b6d5
	ret			;b6d8
L_B6D9:
	ld b,004h		;b6d9   ; IX+1F = 4 (a la derecha), IX+02 = 0xFF y su rapidez
	ld (ix+01fh),b		;b6db
	ld (ix+002h),0ffh		;b6de
	jr L_B6CF		;b6e2
L_B6E4:
	ld a,(ix+01eh)		;b6e4   ; IX+02 + rapidez; al pasar de 0xFF, un paso de 8; acarreo al acabar los pasos
	add a,(ix+002h)		;b6e7   ; IX+02 + IX+1E
	ld (ix+002h),a		;b6ea
	ret nc			;b6ed
	dec (ix+01dh)		;b6ee   ; IX+1D - 1; a 0, acarreo
	jr z,L_B74A		;b6f1
	ld (ix+002h),a		;b6f3   ; IX+02 otra vez
	ld a,(ix+01fh)		;b6f6   ; segun el sentido:
	and a			;b6f9
	ret z			;b6fa
	dec a			;b6fb
	jr z,L_B734		;b6fc
	dec a			;b6fe
	jr z,L_B71E		;b6ff
	dec a			;b701
	jr z,L_B712		;b702
	ld a,(ix+005h)		;b704   ; 4: la x + 8; al llegar a 0x90, acarreo
	add a,008h		;b707   ; x + 8
	cp 090h		;b709
	jr nc,L_B74A		;b70b
L_B70D:
	ld (ix+005h),a		;b70d   ; guarda la x del jefe (16 bits; pieza 1)
	and a			;b710
	ret			;b711
L_B712:
	ld b,038h		;b712   ; 3: la x - 8; por debajo de 0x38, acarreo
	ld a,(ix+005h)		;b714   ; lee la x del jefe (16 bits; pieza 1)
	sub 008h		;b717   ; x - 8
	cp b			;b719
	jr c,L_B74A		;b71a
	jr L_B70D		;b71c
L_B71E:
	ld hl,(0e983h)		;b71e   ; 2: la y + 8 (16 bits); al llegar a 0x78, el sentido al reves
	ld de,00008h		;b721   ; y + 8
	add hl,de			;b724
	ld a,h			;b725
	and a			;b726
	jr nz,L_B72F		;b727
	ld de,00078h		;b729
	rst 20h			;b72c   ; hasta 0x78
	jr nc,L_B741		;b72d
L_B72F:
	ld (0e983h),hl		;b72f   ; la y (16 bits)
	and a			;b732
	ret			;b733
L_B734:
	ld hl,(0e983h)		;b734   ; 1: la y - 8; al llegar a 0, el sentido al reves
	ld de,0fff8h		;b737   ; y - 8
	add hl,de			;b73a
	ld (0e983h),hl		;b73b
	ld a,l			;b73e   ; al llegar a 0
	and a			;b73f
	ret nz			;b740
L_B741:
	ld a,(ix+01fh)		;b741   ; IX+1F xor 3: de 1 a 2 y de 2 a 1
	xor 003h		;b744   ; xor 3: sube <-> baja
	ld (ix+01fh),a		;b746
	ret			;b749
L_B74A:
	scf			;b74a   ; acarreo
	ret			;b74b
L_B74C:
	ld ix,0e980h		;b74c   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;b750   ; el jefe 4: su paso en 0xE341
	call 0408fh		;b753   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B756: 6 destinos del despachador p00:408F (call en p03:B753, el
;   indice en A): B762, B77E, B78A, B79C, B7AD, B7BE; lo leen p03:B753 (12
;   bytes)
;   0xb756..0xb762  (12 bytes)
DATA_tabla_B756:
	defw 0b762h,0b77eh,0b78ah,0b79ch,0b7adh,0b7beh	; b756

; ======================================================================
; CODIGO 0xb762..0xb774  (18 bytes)
; ======================================================================


L_B762:
	call L_AE70		;b762   ; paso 0: espera a que no haya enemigos y 0xE343 llegue a 0
	ret nz			;b765
	ld a,023h		;b766   ; sus graficos y su ficha de 0xB774 (y = -0x80, x = 0x78) con 0x23 golpes; sus piezas
	ld hl,0b774h		;b768
	call L_B0A7		;b76b
	call L_B8FA		;b76e
	jp L_AED4		;b771

; ----------------------------------------------------------------------
; DATOS resto_B774: lo apuntan con el banco puesto p03:B768 (0xB774); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B768 (10 bytes)
;   0xb774..0xb77e  (10 bytes)
DATA_resto_B774:
	defb 004h,000h,008h,080h,0ffh,078h,000h,013h,014h,02fh	; b774  .....x.../

; ======================================================================
; CODIGO 0xb77e..0xb850  (210 bytes)
; ======================================================================


L_B77E:
	ld de,00000h		;b77e   ; paso 1: baja 8 cada 8 cuadros hasta y = 0
	call L_AE80		;b781
	call z,L_AED4		;b784
	jp L_B8FA		;b787
L_B78A:
	ld (ix+002h),002h		;b78a   ; paso 2: IX+02 = 2, IX+1C = 0x18 e IX+19 = 0 (hacia abajo)
	ld (ix+01ch),018h		;b78e
	ld (ix+019h),000h		;b792
	call L_B8FA		;b796
	jp L_AED4		;b799
L_B79C:
	call L_B7F6		;b79c   ; paso 3: se mueve y dispara; su punto en su sitio (p03:AF19 lo pasa al otro)
	call L_B8FA		;b79f
	ld de,00000h		;b7a2
	ld c,000h		;b7a5
	call L_AF19		;b7a7
	jp L_B12F		;b7aa
L_B7AD:
	xor a			;b7ad   ; paso 4: IX+01 = 0, la pieza 2 con el dibujo 0x15, su espera y el sonido 0x2D
	ld (ix+001h),a		;b7ae
	ld (ix+008h),015h		;b7b1   ; el dibujo de la pieza 2 = 0x15
	call L_B7E5		;b7b5
	call 04300h		;b7b8   ; sonido_2D: pide el sonido 0x2D
	jp L_AED4		;b7bb
L_B7BE:
	call L_B7D6		;b7be   ; paso 5: cae cada vez mas deprisa; en y = 0xB0 sin columna, en y = 0xB8 se acaba
	call L_B8FA		;b7c1
	ld a,(ix+003h)		;b7c4   ; lee la y del jefe (16 bits; pieza 1)
	cp 0b0h		;b7c7
	jr z,L_B7D1		;b7c9
	cp 0b8h		;b7cb
	ret nz			;b7cd
	jp L_AEEE		;b7ce
L_B7D1:
	ld (ix+018h),000h		;b7d1
	ret			;b7d5
L_B7D6:
	dec (ix+002h)		;b7d6   ; al acabar IX+02, la y + 8 e IX+01 + 1
	ret nz			;b7d9
	ld a,(ix+003h)		;b7da   ; lee la y del jefe (16 bits; pieza 1)
	add a,008h		;b7dd
	ld (ix+003h),a		;b7df   ; guarda la y del jefe (16 bits; pieza 1)
	inc (ix+001h)		;b7e2
L_B7E5:
	ld a,(ix+001h)		;b7e5   ; IX+02 = 0x0D - IX+01 (como poco 1)
	cp 00ch		;b7e8
	jr c,L_B7EE		;b7ea
	ld a,00ch		;b7ec
L_B7EE:
	sub 00dh		;b7ee
	neg		;b7f0
	ld (ix+002h),a		;b7f2
	ret			;b7f5
L_B7F6:
	call L_B824		;b7f6   ; sube y baja (p03:B824); si le dan en el otro punto (IX+17), la pieza 2 con el dibujo 0x16
	call L_B8B0		;b7f9
	ld a,(ix+001h)		;b7fc
	dec a			;b7ff
	jr z,L_B819		;b800
L_B802:
	call 06f02h		;b802   ; con el efecto 3, quieto; si no, cada 0x20 cuadros dispara
	ret c			;b805
	dec (ix+01ch)		;b806   ; IX+1C baja
	ret nz			;b809
	call L_B8C6		;b80a   ; sus disparos, la pieza 2 con el dibujo 0x15 y 8 cuadros asi
	ld (ix+008h),015h		;b80d   ; el dibujo de la pieza 2 = 0x15
	call L_B8BD		;b811   ; IX+01 = 1, 8 cuadros
	ld (ix+01ch),020h		;b814   ; IX+1C = 0x20
	ret			;b818
L_B819:
	dec (ix+01ah)		;b819   ; IX+01 = 1: a los 8 cuadros, la pieza 2 con el dibujo 0x14
	jr nz,L_B802		;b81c   ; mientras, p03:B802
	ld (ix+008h),014h		;b81e   ; el dibujo de la pieza 2 = 0x14
	jr L_B802		;b822
L_B824:
	ld a,002h		;b824   ; cada 2 cuadros 8 en el sentido de IX+19, entre 0 y 0x40 en y
L_B826:
	ld hl,00040h		;b826
L_B829:
	ld (0f001h),hl		;b829   ; F001 = el tope en y, F003 el de la x; cada A cuadros (IX+02), un paso
	ld (0f003h),de		;b82c   ; 0xF003 = DE
	dec (ix+002h)		;b830   ; cada A cuadros (IX+02)
	ret nz			;b833
	ld (ix+002h),a		;b834
	ld a,(0e340h)		;b837   ; en el jefe 7, IX+1E = IX+19 + 1
	cp 007h		;b83a   ; en el jefe 7
	jr nz,L_B845		;b83c
	ld a,(ix+019h)		;b83e
	inc a			;b841
	ld (ix+01eh),a		;b842
L_B845:
	ld a,001h		;b845   ; 0xF005 = 1 y el paso segun IX+19 (tabla de detras)
	ld (0f005h),a		;b847   ; 0xF005 = 1
	ld a,(ix+019h)		;b84a
	call 0408fh		;b84d   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B850: 4 destinos del despachador p00:408F (call en p03:B84D, el
;   indice en A): B858, B861, B88C, B883; lo leen p03:B84D (8 bytes)
;   0xb850..0xb858  (8 bytes)
DATA_tabla_B850:
	defw 0b858h,0b861h,0b88ch,0b883h	; b850  -> L_B858 L_B861 L_B88C L_B883

; ======================================================================
; CODIGO 0xb858..0xb92e  (214 bytes)
; ======================================================================


L_B858:
	ld de,00008h		;b858   ; 0: la y + 8 hasta el tope (0xF001)
	ld bc,(0f001h)		;b85b   ; BC = el tope 0xF001
	jr L_B867		;b85f
L_B861:
	ld de,0fff8h		;b861   ; 1: la y - 8 hasta 0
	ld bc,00000h		;b864   ; BC = 0
L_B867:
	ld l,(ix+003h)		;b867   ; al llegar, el sentido al reves (IX+19 xor 1)
	ld h,(ix+004h)		;b86a
	add hl,de			;b86d   ; la y (16 bits) + DE
	ld (ix+003h),l		;b86e   ; guarda la y del jefe (16 bits; pieza 1)
	ld (ix+004h),h		;b871
	ld e,c			;b874   ; al llegar a BC (rst 20h)
	ld d,b			;b875
	rst 20h			;b876
	jr nz,L_B881		;b877
L_B879:
	ld a,(ix+019h)		;b879   ; IX+19 xor 1
	xor 001h		;b87c
	ld (ix+019h),a		;b87e
L_B881:
	xor a			;b881   ; A = 0
	ret			;b882
L_B883:
	ld de,00008h		;b883   ; 3: la x + 8 hasta el tope (0xF003)
	ld bc,(0f003h)		;b886   ; BC = el tope 0xF003
	jr L_B89C		;b88a
L_B88C:
	ld de,0fff8h		;b88c   ; 2: la x - 8 hasta 0 (0x40 en el jefe 7)
	ld a,(0e340h)		;b88f   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 007h		;b892
	ld bc,00040h		;b894   ; BC = 0x40 en el jefe 7
	jr z,L_B89C		;b897
	ld bc,00000h		;b899
L_B89C:
	ld l,(ix+005h)		;b89c   ; la x (16 bits) y, al llegar, el sentido al reves
	ld h,(ix+006h)		;b89f
	add hl,de			;b8a2   ; la x (16 bits) + DE
	ld (ix+005h),l		;b8a3   ; guarda la x del jefe (16 bits; pieza 1)
	ld (ix+006h),h		;b8a6
	ld e,c			;b8a9   ; al llegar a BC
	ld d,b			;b8aa
	rst 20h			;b8ab
	jr nz,L_B881		;b8ac
	jr L_B879		;b8ae
L_B8B0:
	ld a,(ix+017h)		;b8b0   ; con IX+17 (le han dado en el otro punto, p03:ADEF), la pieza 2 con el dibujo 0x16
	and a			;b8b3
	ret z			;b8b4
	ld (ix+017h),000h		;b8b5   ; IX+17 = 0
	ld (ix+008h),016h		;b8b9   ; el dibujo de la pieza 2 = 0x16
L_B8BD:
	ld (ix+001h),001h		;b8bd   ; IX+01 = 1 e IX+1A = 8 cuadros
	ld (ix+01ah),008h		;b8c1
	ret			;b8c5
L_B8C6:
	ld a,(0e268h)		;b8c6   ; B = 1 + (dificultad / 4 & 3) disparos
	rra			;b8c9   ; dificultad / 4 & 3
	rra			;b8ca
	and 003h		;b8cb
	ld b,a			;b8cd
	inc b			;b8ce
L_B8CF:
	push bc			;b8cf   ; cada uno, una ficha del tipo 0x14 en (y + 0x18 x B + 8 x (azar & 3), x + 8)
	ld a,b			;b8d0   ; C = 0x18 x B
	add a,a			;b8d1
	add a,a			;b8d2
	add a,a			;b8d3
	ld c,a			;b8d4
	add a,a			;b8d5
	add a,c			;b8d6
	ld c,a			;b8d7
	ld l,(ix+003h)		;b8d8   ; lee la y del jefe (16 bits; pieza 1)
	call 04540h		;b8db   ; y + C + 8 x (azar & 3)
	and 003h		;b8de
	add a,a			;b8e0
	add a,a			;b8e1
	add a,a			;b8e2
	add a,c			;b8e3
	add a,l			;b8e4
	ld e,a			;b8e5
	ld a,(ix+005h)		;b8e6   ; lee la x del jefe (16 bits; pieza 1)
	add a,008h		;b8e9   ; x + 8
	ld d,a			;b8eb
	ld bc,00000h		;b8ec   ; BC = 0, el tipo 0x14 (p02:8B20)
	ld a,014h		;b8ef
	call 08b20h		;b8f1
	pop bc			;b8f4
	djnz L_B8CF		;b8f5   ; los B
	jp 04274h		;b8f7   ; y el sonido 0x11
L_B8FA:
	ld bc,0b92eh		;b8fa   ; sus piezas (tabla 0xB92E)
	call L_AFA0		;b8fd   ; sus piezas (p03:AFA0)
	ld a,(ix+012h)		;b900   ; la pieza 3 con el dibujo 0x2D + golpes / 12 (0x2D, 0x2E o 0x2F)
	ld c,02ch		;b903
L_B905:
	inc c			;b905   ; C + 1 por cada 12 golpes
	sub 00ch		;b906
	jp m,L_B90D		;b908
	jr nc,L_B905		;b90b
L_B90D:
	ld (ix+009h),c		;b90d   ; guarda el dibujo de la pieza 3
	ld a,c			;b910   ; IX+1F = 0 a 2: el caracter de la columna (0x6201 + IX+1F, p01:61A6)
	sub 02dh		;b911
	ld (ix+01fh),a		;b913   ; IX+1F = C - 0x2D
	ld a,(0e345h)		;b916   ; sin caer, la columna (IX+18 = 0xE998) de y / 8 caracteres; 0 por encima de la pantalla
	and a			;b919
	ret nz			;b91a
	ld a,(ix+004h)		;b91b   ; por encima de la pantalla (y alta = 0xFF), 0
	inc a			;b91e
	jr z,L_B92A		;b91f
	ld a,(ix+003h)		;b921   ; lee la y del jefe (16 bits; pieza 1)
	srl a		;b924   ; y / 8
	srl a		;b926
	srl a		;b928
L_B92A:
	ld (ix+018h),a		;b92a   ; IX+18 = 0xE998
	ret			;b92d

; ----------------------------------------------------------------------
; DATOS resto_B92E: lo apuntan con el banco puesto p03:B8FA (0xB92E); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:B8FA (4 bytes)
;   0xb92e..0xb932  (4 bytes)
DATA_resto_B92E:
	defb 010h,000h,018h,028h	; b92e

; ======================================================================
; CODIGO 0xb932..0xb938  (6 bytes)
; ======================================================================


L_B932:
	ld a,(0e341h)		;b932   ; el jefe 5, dos fichas (0xE980 a la izquierda y 0xE9A0 a la derecha): su paso en 0xE341
	call 0408fh		;b935   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_B938: 4 destinos del despachador p00:408F (call en p03:B935, el
;   indice en A): B940, B97D, B997, B9B4; lo leen p03:B935 (8 bytes)
;   0xb938..0xb940  (8 bytes)
DATA_tabla_B938:
	defw 0b940h,0b97dh,0b997h,0b9b4h	; b938  -> L_B940 L_B97D L_B997 L_B9B4

; ======================================================================
; CODIGO 0xb940..0xb969  (41 bytes)
; ======================================================================


L_B940:
	call L_AE70		;b940   ; paso 0: espera a que no haya enemigos y 0xE343 llegue a 0
	ret nz			;b943
	call L_AED4		;b944   ; la ficha 1 de 0xB969 (y = -0x80, x = 8) con 0x20 golpes
	ld ix,0e980h		;b947   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld hl,0b969h		;b94b
	ld a,020h		;b94e
	call L_B0A7		;b950
	call L_B962		;b953
	ld ix,0e9a0h		;b956   ; la ficha 2 de 0xB973 (y = -0x80, x = 0xB8; bits 7 y 6 de IX+00) con 0x20 golpes
	ld hl,0b973h		;b95a
	ld a,020h		;b95d
	call L_B0B3		;b95f
L_B962:
	ld (ix+01eh),000h		;b962   ; IX+1E = 0 y sus piezas
	jp L_BB5A		;b966

; ----------------------------------------------------------------------
; DATOS resto_B969: lo apuntan con el banco puesto p03:B94B (0xB969), p03:B95A
;   (0xB973); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p03:B94B, p03:B95A (20 bytes)
;   0xb969..0xb97d  (20 bytes)
DATA_resto_B969:
	defb 005h,000h,008h,080h,0ffh,008h,000h,018h,020h,000h,0c5h,000h,008h,080h,0ffh,0b8h	; b969  ........ .......
	defb 000h,017h,01bh,000h	; b979

; ======================================================================
; CODIGO 0xb97d..0xba22  (165 bytes)
; ======================================================================


L_B97D:
	ld ix,0e980h		;b97d   ; paso 1: bajan las dos; al llegar la 2 a y = 0x20, el paso siguiente
	call L_AE80		;b981
	call L_BB5A		;b984
	ld ix,0e9a0h		;b987   ; apunta a la otra ficha del jefe 5
	ld de,00020h		;b98b
	call L_AE80		;b98e
	jp z,L_AED4		;b991
	jp L_BB5A		;b994
L_B997:
	call L_AED4		;b997   ; paso 2: sus disparos, sus pasos en y (en sentidos contrarios) y su espera
	ld ix,0e980h		;b99a   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,001h		;b99e
	call L_B9A8		;b9a0
	ld ix,0e9a0h		;b9a3   ; apunta a la otra ficha del jefe 5
	xor a			;b9a7
L_B9A8:
	ld (ix+019h),a		;b9a8   ; IX+19 = A, sus disparos, sus pasos en y y su espera
	call L_BB9E		;b9ab
	call L_BB38		;b9ae
	jp L_BA47		;b9b1
L_B9B4:
	ld ix,0e980h		;b9b4   ; paso 3: cada ficha
	call L_B9BF		;b9b8
	ld ix,0e9a0h		;b9bb   ; apunta a la otra ficha del jefe 5
L_B9BF:
	ld a,(ix+000h)		;b9bf   ; acabada (IX+00 = 0), al caer p03:AED9; si no, su movimiento (IX+01)
	and a			;b9c2
	jr z,L_BA10		;b9c3
	call L_BA19		;b9c5
	ld de,00038h		;b9c8   ; su punto en (y + 0x38, x + 0x30 en la 1, x en la 2)
	bit 7,(ix+000h)		;b9cb
	ld c,000h		;b9cf
	jr nz,L_B9D5		;b9d1
	ld c,030h		;b9d3
L_B9D5:
	call L_AF19		;b9d5
	call L_BB5A		;b9d8   ; sus piezas; con la pieza 1 en el dibujo 0x19 o 0x1A, no se le puede dar
	ld a,(ix+007h)		;b9db   ; lee el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	sub 019h		;b9de
	cp 002h		;b9e0
	jr nc,L_B9E8		;b9e2
	ld (ix+013h),0e0h		;b9e4   ; la y del punto donde se le da = 0xE0
L_B9E8:
	ld a,(ix+01eh)		;b9e8   ; sin golpes (IX+1E, p03:AE15) cae (p03:BB40)
	and a			;b9eb
	ret z			;b9ec
	ld a,(ix+000h)		;b9ed
	push af			;b9f0
	call L_BB40		;b9f1
	pop af			;b9f4
	bit 7,a		;b9f5   ; si cae la de la derecha y queda la otra, esa pasa al movimiento 5 (0xE981) y 0xE343 = 0x1E
	ret z			;b9f7
	ld hl,0e980h		;b9f8   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e9a0h)		;b9fb   ; lee la otra ficha del jefe 5
	or (hl)			;b9fe
	ret z			;b9ff
	ld a,008h		;ba00   ; la ficha 1: IX+02 = 8
	ld (0e982h),a		;ba02
	ld a,005h		;ba05   ; y el movimiento 5
	ld (0e981h),a		;ba07
L_BA0A:
	ld a,01eh		;ba0a
	ld (0e343h),a		;ba0c   ; 0xE343 = 0x1E
	ret			;ba0f
L_BA10:
	ld a,(ix+001h)		;ba10   ; IX+01 = 7: sus objetos (p03:AED9)
	cp 007h		;ba13   ; con IX+01 = 7
	ret nz			;ba15
	jp L_AED9		;ba16
L_BA19:
	call L_BB8E		;ba19   ; dispara y su movimiento (tabla de detras)
	ld a,(ix+001h)		;ba1c   ; su movimiento (IX+01)
	call 0408fh		;ba1f   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_BA22: 7 destinos del despachador p00:408F (call en p03:BA1F, el
;   indice en A): BA30, BA5D, BAA0, BAAF, BACF, BAFB, BB10; lo leen p03:BA1F
;   (14 bytes)
;   0xba22..0xba30  (14 bytes)
DATA_tabla_BA22:
	defw 0ba30h,0ba5dh,0baa0h,0baafh,0bacfh,0bafbh,0bb10h	; ba22

; ======================================================================
; CODIGO 0xba30..0xbb60  (304 bytes)
; ======================================================================


L_BA30:
	call L_BB2E		;ba30   ; 0: sube y baja; al acabar IX+16, los dibujos 0x1A y 0x1E (0x19 y 0x1C en la 2) y el 1
	dec (ix+016h)		;ba33   ; IX+16 baja
	ret nz			;ba36
	call L_BA47		;ba37   ; su espera otra vez
	bit 7,(ix+000h)		;ba3a   ; la de la izquierda: p03:BB00
	jp z,L_BB00		;ba3e
	ld hl,01c19h		;ba41   ; la de la derecha: los dibujos 0x19 y 0x1C
	jp L_BB03		;ba44
L_BA47:
	call L_BB7F		;ba47   ; IX+16 = 0x45 - 2 x dificultad (sola, 0x28 + (azar & 0x1C) - 2 x dificultad)
	ld c,045h		;ba4a   ; sin la otra, C = 0x28 + (azar & 0x1C)
	jr nz,L_BA56		;ba4c
	call 04544h		;ba4e
	and 01ch		;ba51
	add a,028h		;ba53
	ld c,a			;ba55
L_BA56:
	call L_B26C		;ba56   ; menos 2 x dificultad (p03:B26C)
	ld (ix+016h),a		;ba59
	ret			;ba5c
L_BA5D:
	bit 5,(ix+000h)		;ba5d   ; 1: sube y baja hasta que la 2 este a la altura de la 1 (bit 5 de 0xE9A0)
	jr nz,L_BA94		;ba61
	ld a,008h		;ba63   ; cada 8 cuadros un paso (p03:B826)
	call L_B826		;ba65
	call L_BB7F		;ba68   ; sin la otra ficha, p03:BA99
	jr z,L_BA99		;ba6b
	ld hl,0e983h		;ba6d   ; la 2 se acerca 8 a la y de la 1; con mas de 8 de diferencia, espera
	ld a,(0e9a3h)		;ba70   ; la y de la 2 menos la de la 1
	sub (hl)			;ba73
	jr z,L_BA94		;ba74
	ld b,0f8h		;ba76   ; B = -8 (la 2 mas abajo) o +8
	jr nc,L_BA7E		;ba78
	ld b,008h		;ba7a
	neg		;ba7c
L_BA7E:
	cp 009h		;ba7e   ; a mas de 8, espera
	ret nc			;ba80
	ld a,(0e9a3h)		;ba81   ; la y de la 2 + B
	add a,b			;ba84
	ld (0e9a3h),a		;ba85
	and a			;ba88   ; y su sentido: hacia abajo en y = 0, hacia arriba de 0x40 en adelante
	jr z,L_BA91		;ba89
	cp 040h		;ba8b
	jr c,L_BA94		;ba8d
	ld a,001h		;ba8f
L_BA91:
	ld (0e9b9h),a		;ba91   ; su sentido (0xE9B9)
L_BA94:
	ld hl,0e9a0h		;ba94   ; apunta a la otra ficha del jefe 5
	set 5,(hl)		;ba97   ; bit 5 de 0xE9A0: a la misma altura
L_BA99:
	ld (ix+002h),01eh		;ba99   ; IX+02 = 0x1E y el 2
	jp L_BB0C		;ba9d
L_BAA0:
	dec (ix+002h)		;baa0   ; 2: al acabar IX+02, sin el bit 5 y el 3
	ret nz			;baa3
	res 5,(ix+000h)		;baa4   ; sin el bit 5
	ld (ix+002h),001h		;baa8
	jp L_BB0C		;baac
L_BAAF:
	call L_BB64		;baaf   ; 3: se lanzan, 8 cada cuadro: la 1 hasta x = 0x40, la 2 hasta 0x80 (sola, hasta 8)
	ld c,040h		;bab2   ; la 1: hasta x = 0x40, a la derecha (E = 1)
	ld e,001h		;bab4
	bit 7,(ix+000h)		;bab6
	jr z,L_BAC6		;baba
	call L_BB7F		;babc   ; la 2: hasta 0x80 con la otra, hasta 8 sola
	ld c,008h		;babf
	jr z,L_BAC5		;bac1
	ld c,080h		;bac3
L_BAC5:
	dec e			;bac5   ; E = 0: a la izquierda
L_BAC6:
	call L_AEAC		;bac6   ; al llegar, el sonido 0x16 y el 4
	ret nz			;bac9
	call 0428dh		;baca   ; sonido_16: pide el sonido 0x16
	jr L_BB0C		;bacd
L_BACF:
	call L_BB64		;bacf   ; 4: vuelven: la 1 hasta x = 8, la 2 hasta 0xB8
	ld c,008h		;bad2   ; la 1: hasta x = 8, a la izquierda
	ld e,000h		;bad4
	bit 7,(ix+000h)		;bad6
	jr z,L_BADF		;bada
	ld c,0b8h		;badc   ; la 2: hasta 0xB8, a la derecha
	inc e			;bade
L_BADF:
	call L_AEAC		;badf
	ret nz			;bae2
	ld (ix+002h),008h		;bae3   ; al llegar, IX+02 = 8, los dibujos de 0x18 y 0x20 (0x17 y 0x1B en la 2) y el 0
	ld hl,02018h		;bae7   ; los dibujos 0x18 y 0x20
	bit 7,(ix+000h)		;baea
	jr z,L_BAF3		;baee
	ld hl,01b17h		;baf0   ; en la 2, 0x17 y 0x1B
L_BAF3:
	ld (ix+007h),l		;baf3   ; guarda el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	ld (ix+008h),h		;baf6   ; guarda el dibujo de la pieza 2
	jr L_BB29		;baf9
L_BAFB:
	ld hl,0e343h		;bafb   ; 5: al acabar 0xE343, los dibujos 0x1A y 0x1E y el 6
	dec (hl)			;bafe   ; 0xE343 baja
	ret nz			;baff
L_BB00:
	ld hl,01e1ah		;bb00   ; los dibujos 0x1A y 0x1E
L_BB03:
	ld (ix+007h),l		;bb03   ; guarda el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	ld (ix+008h),h		;bb06   ; guarda el dibujo de la pieza 2
	call L_BB70		;bb09   ; IX+17 y el movimiento siguiente
L_BB0C:
	inc (ix+001h)		;bb0c   ; el movimiento siguiente (IX+01)
	ret			;bb0f
L_BB10:
	call L_BB64		;bb10   ; 6: hasta x = 0xB8, 8 cada 4 cuadros; al llegar, los dibujos 0x17 y 0x1B
	ld c,0b8h		;bb13   ; hasta x = 0xB8, a la derecha, cada 4 cuadros
	ld e,001h		;bb15
	ld a,004h		;bb17
	call L_AEAE		;bb19
	ret nz			;bb1c
	ld (ix+007h),017h		;bb1d   ; el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta) = 0x17
	ld (ix+008h),01bh		;bb21   ; el dibujo de la pieza 2 = 0x1B
	set 7,(ix+000h)		;bb25   ; se queda como la de la derecha (bit 7) y el 0
L_BB29:
	ld (ix+001h),000h		;bb29   ; IX+01 = 0
	ret			;bb2d
L_BB2E:
	ld a,008h		;bb2e   ; cada 8 cuadros un paso de 8 en y; al acabar IX+1F, otros
	call L_B826		;bb30   ; cada 8 cuadros un paso (p03:B826)
	ret nz			;bb33
	dec (ix+01fh)		;bb34   ; IX+1F - 1
	ret nz			;bb37
L_BB38:
	ld de,00040h		;bb38   ; IX+1F = 5 a 0x0C pasos; IX+19 hacia abajo en y = 0, hacia arriba en 0x40, si no al reves
	ld c,005h		;bb3b   ; DE = 0x40 (el tope), C = 5
	jp L_BF2E		;bb3d
L_BB40:
	call L_BB7F		;bb40   ; cae: si la otra ya no esta, el jefe cae (0xE345 = 1, 0xE34F = 1)
	jr nz,L_BB4D		;bb43   ; con la otra ficha, solo esta
	ld a,001h		;bb45
	ld (0e345h),a		;bb47   ; guarda 1 cuando el jefe ha caido
	ld (0e34fh),a		;bb4a   ; 0xE34F = 1
L_BB4D:
	ld de,00030h		;bb4d   ; 0x30 puntos, IX+01 = 7 y sus objetos (p03:AF52)
	call 05053h		;bb50   ; 0x30 puntos (p00:5053)
	ld (ix+001h),007h		;bb53   ; IX+01 = 7
	jp L_AF52		;bb57
L_BB5A:
	ld bc,0bb60h		;bb5a   ; sus piezas (tabla 0xBB60)
	jp L_AFA0		;bb5d

; ----------------------------------------------------------------------
; DATOS resto_BB60: lo apuntan con el banco puesto p03:BB5A (0xBB60); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BB5A (4 bytes)
;   0xbb60..0xbb64  (4 bytes)
DATA_resto_BB60:
	defb 068h,000h,000h,000h	; bb60

; ======================================================================
; CODIGO 0xbb64..0xbbf1  (141 bytes)
; ======================================================================


L_BB64:
	dec (ix+017h)		;bb64   ; cada IX+17 cuadros, el dibujo de la pieza 2 xor 1
	ret nz			;bb67   ; al acabar
	ld a,(ix+008h)		;bb68   ; lee el dibujo de la pieza 2
	xor 001h		;bb6b
	ld (ix+008h),a		;bb6d   ; guarda el dibujo de la pieza 2
L_BB70:
	ld a,(ix+001h)		;bb70   ; IX+17 = 2 (4 en el movimiento 6)
	cp 006h		;bb73   ; en el movimiento 6, 4
	ld a,002h		;bb75
	jr nz,L_BB7B		;bb77
	ld a,004h		;bb79
L_BB7B:
	ld (ix+017h),a		;bb7b   ; IX+17 = A
	ret			;bb7e
L_BB7F:
	ld hl,0e980h		;bb7f   ; A = la otra ficha (0xE980 con el bit 6, 0xE9A0 sin el): Z si no esta
	bit 6,(ix+000h)		;bb82   ; con el bit 6 de IX+00 (la de la derecha), la otra es 0xE980
	jr nz,L_BB8B		;bb86
	ld hl,0e9a0h		;bb88   ; apunta a la otra ficha del jefe 5
L_BB8B:
	ld a,(hl)			;bb8b   ; A = su IX+00; Z si esta libre
	and a			;bb8c
	ret			;bb8d
L_BB8E:
	call 06f02h		;bb8e   ; con el efecto 3, quieta; si no, cada 8 cuadros un disparo
	ret c			;bb91
	dec (ix+01ch)		;bb92   ; IX+1C baja
	ret nz			;bb95
	ld (ix+01ch),008h		;bb96   ; IX+1C = 8
	call L_BBB6		;bb9a   ; un disparo (p03:BBB6); acabados, p03:BB9E
	ret nz			;bb9d
L_BB9E:
	call L_BB7F		;bb9e   ; acabados, IX+1B = 3 disparos (6 sola) e IX+1C = 0x40 - 2 x dificultad
	ld a,003h		;bba1   ; con la otra, 3
	jr nz,L_BBA7		;bba3
	ld a,006h		;bba5
L_BBA7:
	ld (ix+01bh),a		;bba7   ; IX+1B = A disparos
	ld a,(0e268h)		;bbaa   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;bbad
	neg		;bbae
	add a,040h		;bbb0
	ld (ix+01ch),a		;bbb2   ; IX+1C = 0x40 - 2 x dificultad
	ret			;bbb5
L_BBB6:
	ld d,020h		;bbb6   ; una ficha del tipo 0x10 en (y + 0x10 + 0x10 x (azar & 3), x + 0x20) y el sonido 0x12
	call 04540h		;bbb8   ; E = 0x10 + 0x10 x (azar & 3)
	and 003h		;bbbb
	add a,a			;bbbd
	add a,a			;bbbe
	add a,a			;bbbf
	add a,a			;bbc0
	add a,010h		;bbc1
	ld e,a			;bbc3
	ld l,(ix+003h)		;bbc4   ; lee la y del jefe (16 bits; pieza 1)
	ld h,(ix+004h)		;bbc7
	ld a,e			;bbca   ; HL = la y (16 bits) + E
	call 04085h		;bbcb   ; hl_mas_a: HL = HL + A
	ld a,h			;bbce   ; dentro de la pantalla
	and a			;bbcf
	jr nz,L_BBE3		;bbd0
	ld e,l			;bbd2   ; E = esa y
	ld a,(ix+005h)		;bbd3   ; lee la x del jefe (16 bits; pieza 1)
	add a,d			;bbd6   ; D = la x + 0x20
	ld d,a			;bbd7
	ld bc,00000h		;bbd8   ; BC = 0 y el tipo 0x10 (p02:8B20)
	ld a,010h		;bbdb
	call 08b20h		;bbdd
	call 04279h		;bbe0   ; sonido_12: pide el sonido 0x12
L_BBE3:
	dec (ix+01bh)		;bbe3   ; un disparo menos
	ret			;bbe6
L_BBE7:
	ld ix,0e980h		;bbe7   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;bbeb   ; el jefe 6: su paso en 0xE341
	call 0408fh		;bbee   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_BBF1: 6 destinos del despachador p00:408F (call en p03:BBEE, el
;   indice en A): BBFD, BC19, BC25, BC3A, AEC7, AED9; lo leen p03:BBEE (12
;   bytes)
;   0xbbf1..0xbbfd  (12 bytes)
DATA_tabla_BBF1:
	defw 0bbfdh,0bc19h,0bc25h,0bc3ah,0aec7h,0aed9h	; bbf1

; ======================================================================
; CODIGO 0xbbfd..0xbc0f  (18 bytes)
; ======================================================================


L_BBFD:
	call L_AE70		;bbfd   ; paso 0: espera a que no haya enemigos y 0xE343 llegue a 0
	ret nz			;bc00
	ld a,030h		;bc01   ; sus graficos y su ficha de 0xBC0F (y = -0x80, x = 0xA0) con 0x30 golpes; sus piezas
	ld hl,0bc0fh		;bc03
	call L_B0A7		;bc06   ; sus graficos y su ficha (p03:B0A7)
	call L_BE0C		;bc09   ; sus piezas
	jp L_AED4		;bc0c

; ----------------------------------------------------------------------
; DATOS resto_BC0F: lo apuntan con el banco puesto p03:BC03 (0xBC0F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BC03 (10 bytes)
;   0xbc0f..0xbc19  (10 bytes)
DATA_resto_BC0F:
	defb 006h,000h,008h,080h,0ffh,0a0h,000h,021h,022h,025h	; bc0f  .......!"%

; ======================================================================
; CODIGO 0xbc19..0xbe12  (505 bytes)
; ======================================================================


L_BC19:
	ld de,00000h		;bc19   ; paso 1: baja 8 cada 8 cuadros hasta y = 0
	call L_AE80		;bc1c   ; la y 8 mas cada 8 cuadros (p03:AE80)
	call z,L_AED4		;bc1f
	jp L_BE0C		;bc22   ; sus piezas
L_BC25:
	ld (ix+002h),00ah		;bc25   ; paso 2: IX+02 = 0x0A, IX+15 = 0 (su cuenta), IX+18 = 0x0C golpes y su espera
	ld (ix+015h),000h		;bc29   ; IX+15 = 0
	ld (ix+018h),00ch		;bc2d   ; IX+18 = 0x0C
	call L_BCCE		;bc31   ; su espera (p03:BCCE)
	call L_BE0C		;bc34
	jp L_AED4		;bc37
L_BC3A:
	call L_BC56		;bc3a   ; paso 3: se mueve y dispara; su punto en (y + 0x18, x)
	call L_BE0C		;bc3d   ; sus piezas
	ld de,00018h		;bc40   ; DE = 0x18, C = 0
	ld c,000h		;bc43
	call L_AF19		;bc45
	ld a,(ix+009h)		;bc48   ; solo con la pieza 3 en el dibujo 0x25 se le puede dar
	cp 025h		;bc4b
	jr z,L_BC53		;bc4d
	ld (ix+013h),0e0h		;bc4f   ; la y del punto donde se le da = 0xE0
L_BC53:
	jp L_B12F		;bc53   ; al caer, el paso siguiente (p03:B12F)
L_BC56:
	call L_BDD0		;bc56   ; cada 0x0C golpes, p03:BDD0; y segun IX+01:
	ld a,(ix+001h)		;bc59   ; su movimiento (IX+01)
	dec a			;bc5c
	jr z,L_BC78		;bc5d
	dec a			;bc5f
	jr z,L_BCB6		;bc60
	dec a			;bc62
	jr z,L_BCB9		;bc63
	call L_BCEF		;bc65   ; 0: se mueve y espera IX+1C
L_BC68:
	dec (ix+01ch)		;bc68   ; IX+1C baja
	ret nz			;bc6b
	ld (ix+01bh),004h		;bc6c   ; al acabar, 4 disparos (IX+1B) y el 1
	call L_BB0C		;bc70   ; el movimiento siguiente
L_BC73:
	ld (ix+01ch),006h		;bc73   ; IX+1C = 6
	ret			;bc77
L_BC78:
	call L_BCEF		;bc78   ; 1: se mueve; con el efecto 3, quieto; cada 6 cuadros la pieza 3 entre los dibujos 0x24 y 0x25
	call 06f02h		;bc7b   ; con el efecto 3, quieto
	ret c			;bc7e
	dec (ix+01ch)		;bc7f   ; IX+1C baja; a 0, otra vez 6
	ret nz			;bc82
	call L_BC73		;bc83
	ld a,(ix+009h)		;bc86   ; lee el dibujo de la pieza 3
	xor 001h		;bc89
	ld (ix+009h),a		;bc8b   ; guarda el dibujo de la pieza 3
	cp 025h		;bc8e   ; con el 0x25, una ficha del tipo 6 de 0xE900 (p01:62E2) en la pieza 3 (x - 8) y el sonido 0x1F
	ret nz			;bc90
	ld e,(ix+00eh)		;bc91   ; lee la y de la pieza 3
	ld a,(ix+010h)		;bc94   ; lee la x de la pieza 3
	sub 008h		;bc97   ; x - 8 (si no se sale)
	jr c,L_BCA8		;bc99
	ld d,a			;bc9b
	ld a,006h		;bc9c   ; el tipo 6
	push ix		;bc9e
	call 062e2h		;bca0
	call 042bah		;bca3   ; sonido_1F: pide el sonido 0x1F
	pop ix		;bca6
L_BCA8:
	dec (ix+01bh)		;bca8   ; un disparo menos; acabados, su espera, IX+1A = 0x1E y el 2
	ret nz			;bcab
	call L_BCCE		;bcac   ; su espera
	ld (ix+01ah),01eh		;bcaf   ; IX+1A = 0x1E
	jp L_BB0C		;bcb3
L_BCB6:
	call L_BCEF		;bcb6   ; 2: se mueve
L_BCB9:
	dec (ix+01ah)		;bcb9   ; 3 (quieto) y 2: al acabar IX+1A, IX+02 = 0x0A, los dibujos 0x22 y 0x25 y el 0
	ret nz			;bcbc
	ld (ix+002h),00ah		;bcbd   ; IX+02 = 0x0A
	ld (ix+008h),022h		;bcc1   ; el dibujo de la pieza 2 = 0x22
	ld (ix+009h),025h		;bcc5   ; el dibujo de la pieza 3 = 0x25
	call L_BB29		;bcc9   ; IX+01 = 0
	jr L_BC68		;bccc
L_BCCE:
	ld c,036h		;bcce   ; IX+1C = la espera de p03:BCD7 (de 0x36)
	call L_BCD7		;bcd0   ; la espera (p03:BCD7)
	ld (ix+01ch),a		;bcd3   ; IX+1C = A
	ret			;bcd6
L_BCD7:
	ld a,(0e268h)		;bcd7   ; A = C - 5 x (dificultad / 2 & 7) - 4 x 0xE24A (como mucho 3)
	rra			;bcda   ; dificultad / 2 & 7
	and 007h		;bcdb
	ld b,a			;bcdd
	ld a,(0e24ah)		;bcde   ; 0xE24A (sube con cada fase 6 acabada), como mucho 3
	cp 003h		;bce1
	jr c,L_BCE7		;bce3
	ld a,003h		;bce5
L_BCE7:
	add a,b			;bce7   ; A = 4 x (0xE24A + B) + B
	add a,a			;bce8
	add a,a			;bce9
	add a,b			;bcea
	neg		;bceb
	add a,c			;bced
	ret			;bcee
L_BCEF:
	call L_BD06		;bcef   ; un paso de 8 cada 0x0A - (dificultad / 4 & 3) cuadros, entre 0 y 0x80 en y y 0 y 0xB8 en x
	ld a,(0e268h)		;bcf2   ; A = 0x0A - (dificultad / 4 & 3)
	rra			;bcf5
	rra			;bcf6
	and 003h		;bcf7
	neg		;bcf9
	add a,00ah		;bcfb
	ld hl,00080h		;bcfd   ; HL = 0x80 (el tope en y), DE = 0xB8 (el tope en x)
	ld de,000b8h		;bd00
	jp L_B829		;bd03
L_BD06:
	inc (ix+015h)		;bd06   ; IX+15 + 1: de cada 0x40 cuadros, de 0x10 a 0x3F a por el jugador; en el 0x0F, un sentido al azar
	ld a,(ix+015h)		;bd09   ; de 0x10 a 0x3F de cada 0x40, p03:BD57
	and 030h		;bd0c
	jr nz,L_BD57		;bd0e
	ld a,(ix+015h)		;bd10   ; el sentido al azar (azar / 16 & 3)
	inc a			;bd13   ; en el 0x0F (0x4F, 0x8F...)
	and 00fh		;bd14
	ret nz			;bd16
	call 04540h		;bd17
	rra			;bd1a
	rra			;bd1b
	rra			;bd1c
	rra			;bd1d
	and 003h		;bd1e
L_BD20:
	ld (ix+019h),a		;bd20   ; IX+19 = A; si va hacia el borde en el que esta, al reves
	call L_BD3B		;bd23   ; la y contra los bordes (p03:BD3B)
	ld hl,(0e985h)		;bd26   ; en x = 0 no va a la izquierda (2), en x = 0xB8 no va a la derecha (3)
	ld de,00000h		;bd29   ; en x = 0, C = 2
	rst 20h			;bd2c
	ld c,002h		;bd2d
	jr z,L_BD4B		;bd2f
	ld de,000b8h		;bd31   ; en x = 0xB8, C = 3
	inc c			;bd34
	or a			;bd35
	sbc hl,de		;bd36
	jr z,L_BD4B		;bd38
	ret			;bd3a   ; en medio, nada
L_BD3B:
	ld hl,(0e983h)		;bd3b   ; en y = 0 no sube (1), en y = 0x80 no baja (0)
	ld a,l			;bd3e   ; en y = 0, C = 1
	or h			;bd3f
	ld c,001h		;bd40
	jr z,L_BD4B		;bd42
	ld de,00080h		;bd44   ; en y = 0x80, C = 0
	dec c			;bd47
	sbc hl,de		;bd48
	ret nz			;bd4a
L_BD4B:
	ld a,(ix+019h)		;bd4b   ; IX+19 = C, xor 1 si es el del borde
	cp c			;bd4e   ; A = IX+19; si es C, xor 1
	jr nz,L_BD53		;bd4f
	xor 001h		;bd51
L_BD53:
	ld (ix+019h),a		;bd53   ; IX+19 = A
	ret			;bd56
L_BD57:
	ld hl,(0e983h)		;bd57   ; a por el jugador: en los bordes, p03:BD9D y p03:BDB3
	ld a,l			;bd5a   ; arriba (y = 0): A = 0, p03:BD9D
	or h			;bd5b
	jr z,L_BD9D		;bd5c
	ld de,00080h		;bd5e   ; abajo (y = 0x80): A = 1, p03:BD9D
	rst 20h			;bd61
	ld a,001h		;bd62
	jr z,L_BD9D		;bd64
	ld hl,(0e985h)		;bd66   ; a la izquierda (x = 0x18): A = 3, p03:BDB3
	ld de,00018h		;bd69
	rst 20h			;bd6c
	ld a,003h		;bd6d
	jr z,L_BDB3		;bd6f
	ld de,000b8h		;bd71   ; a la derecha (x = 0xB8): A = 2, p03:BDB3
	rst 20h			;bd74
	ld a,002h		;bd75
	jr z,L_BDB3		;bd77
	ld a,(0e404h)		;bd79   ; en medio: sube si el jugador esta mas arriba; baja si esta 0x30 o mas por debajo
	sub (ix+003h)		;bd7c   ; la y del jugador menos la suya
	ccf			;bd7f
	jr nc,L_BD89		;bd80
	cp 030h		;bd82
	jr c,L_BD8D		;bd84
L_BD86:
	xor a			;bd86   ; 0: baja
	jr L_BD20		;bd87
L_BD89:
	ld a,001h		;bd89   ; 1: sube
	jr L_BD20		;bd8b
L_BD8D:
	ld a,(0e406h)		;bd8d   ; si no, hacia su x: a la derecha si esta a la derecha, a la izquierda si no
	cp (ix+005h)		;bd90   ; compara con la x del jefe (16 bits; pieza 1)
	jr nc,L_BD99		;bd93
	ld a,002h		;bd95   ; 2: a la izquierda
	jr L_BD20		;bd97
L_BD99:
	ld a,003h		;bd99   ; 3: a la derecha
	jr L_BD20		;bd9b
L_BD9D:
	ld c,a			;bd9d   ; arriba o abajo: se aparta del borde, salvo con el jugador a menos de 0x30 por debajo: entonces hacia su x
	ld a,(0e404h)		;bd9e   ; lee la y del jugador
	sub (ix+003h)		;bda1   ; B = la y del jugador menos la suya
	ld b,a			;bda4
	ccf			;bda5
	ld a,c			;bda6
	jp nc,L_BD20		;bda7   ; el jugador mas arriba: A
	ld a,b			;bdaa
	cp 030h		;bdab   ; a 0x30 o mas: A
	ld a,c			;bdad
	jp nc,L_BD20		;bdae
	jr L_BD8D		;bdb1   ; si no, hacia su x
L_BDB3:
	ld c,a			;bdb3   ; a un lado: se aparta, salvo con el jugador a menos de 0x30 a su derecha: entonces hacia su y
	ld a,(0e406h)		;bdb4   ; lee la x del jugador
	sub (ix+005h)		;bdb7   ; B = la x del jugador menos la suya
	ld b,a			;bdba
	ld a,c			;bdbb
	jp c,L_BD20		;bdbc   ; el jugador a la izquierda: A
	ld a,b			;bdbf
	cp 030h		;bdc0   ; a 0x30 o mas: A
	ld a,c			;bdc2
	jp nc,L_BD20		;bdc3
	ld a,(0e404h)		;bdc6   ; si no, hacia su y: baja si esta mas abajo, sube si no
	cp (ix+003h)		;bdc9   ; compara con la y del jefe (16 bits; pieza 1)
	jr nc,L_BD86		;bdcc
	jr L_BD89		;bdce
L_BDD0:
	ld a,(ix+017h)		;bdd0   ; cada golpe (IX+17, p03:AE2F) cuenta; a los 0x0C:
	and a			;bdd3
	ret z			;bdd4
	ld (ix+017h),000h		;bdd5   ; IX+17 = 0
	dec (ix+018h)		;bdd9   ; IX+18 - 1
	ret nz			;bddc
	ld (ix+018h),00ch		;bddd   ; los dibujos 0x23 y 0x24, su disparo, IX+01 = 3 e IX+1A = 0x24 cuadros quieto
	ld (ix+008h),023h		;bde1   ; el dibujo de la pieza 2 = 0x23
	ld (ix+009h),024h		;bde5   ; el dibujo de la pieza 3 = 0x24
	call L_BDF5		;bde9   ; su disparo (p03:BDF5)
	ld (ix+001h),003h		;bdec   ; IX+01 = 3 e IX+1A = 0x24
	ld (ix+01ah),024h		;bdf0
	ret			;bdf4
L_BDF5:
	ld a,(ix+003h)		;bdf5   ; una ficha del tipo 0x1D en (y + 0x28, x + 0x10) y el sonido 0x47
	add a,028h		;bdf8
	ld e,a			;bdfa   ; E = la y + 0x28
	ld a,(ix+005h)		;bdfb   ; lee la x del jefe (16 bits; pieza 1)
	add a,010h		;bdfe
	ld d,a			;be00   ; D = la x + 0x10
	ld a,01dh		;be01   ; el tipo 0x1D (p02:8B20)
	ld bc,00000h		;be03
	call 08b20h		;be06
	jp 0436eh		;be09   ; sonido_47: pide el sonido 0x47
L_BE0C:
	ld bc,0be12h		;be0c   ; sus piezas (tabla 0xBE12)
	jp L_AFA0		;be0f

; ----------------------------------------------------------------------
; DATOS resto_BE12: lo apuntan con el banco puesto p03:BE0C (0xBE12); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BE0C (4 bytes)
;   0xbe12..0xbe16  (4 bytes)
DATA_resto_BE12:
	defb 048h,020h,010h,000h	; be12

; ======================================================================
; CODIGO 0xbe16..0xbe20  (10 bytes)
; ======================================================================


L_BE16:
	ld ix,0e980h		;be16   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	ld a,(0e341h)		;be1a   ; el jefe 7: su paso en 0xE341
	call 0408fh		;be1d   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_BE20: 6 destinos del despachador p00:408F (call en p03:BE1D, el
;   indice en A): BE2C, BE4B, BE58, BE70, AEC7, AED9; lo leen p03:BE1D (12
;   bytes)
;   0xbe20..0xbe2c  (12 bytes)
DATA_tabla_BE20:
	defw 0be2ch,0be4bh,0be58h,0be70h,0aec7h,0aed9h	; be20

; ======================================================================
; CODIGO 0xbe2c..0xbe41  (21 bytes)
; ======================================================================


L_BE2C:
	call L_AE70		;be2c   ; paso 0: espera a que no haya enemigos y 0xE343 llegue a 0
	ret nz			;be2f
	ld a,040h		;be30   ; sus graficos y su ficha de 0xBE41 (y = 0x20, x = 0xF8) con 0x40 golpes; sus piezas
	ld hl,0be41h		;be32   ; sus graficos y su ficha (p03:B0A7)
	call L_B0A7		;be35
	call L_BFED		;be38   ; IX+18 = 4
	call L_BFDB		;be3b   ; sus piezas
	jp L_AED4		;be3e

; ----------------------------------------------------------------------
; DATOS resto_BE41: lo apuntan con el banco puesto p03:BE32 (0xBE41); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BE32 (10 bytes)
;   0xbe41..0xbe4b  (10 bytes)
DATA_resto_BE41:
	defb 007h,000h,008h,020h,000h,0f8h,000h,028h,029h,02bh	; be41  ... ...()+

; ======================================================================
; CODIGO 0xbe4b..0xbe89  (62 bytes)
; ======================================================================


L_BE4B:
	ld c,078h		;be4b   ; paso 1: entra hacia la izquierda, 8 cada 8 cuadros, hasta x = 0x78
	ld e,000h		;be4d
	call L_AEA8		;be4f   ; la x 8 menos cada 8 cuadros (p03:AEA8)
	call z,L_AED4		;be52
	jp L_BFDB		;be55
L_BE58:
	xor a			;be58   ; paso 2: hacia abajo (IX+19 = 0), IX+02 = 2, IX+1C = 0x20 y su rafaga
	ld (ix+019h),a		;be59   ; IX+19 = 0
	ld (ix+01eh),a		;be5c   ; IX+1E = 0
	ld (ix+002h),002h		;be5f   ; IX+02 = 2
	ld (ix+01ch),020h		;be63   ; IX+1C = 0x20
	call L_BF6E		;be67   ; su rafaga (p03:BF6E)
	call L_BFDB		;be6a
	jp L_AED4		;be6d
L_BE70:
	call L_BE8F		;be70   ; paso 3: se mueve y dispara; su punto en (y + 8, 0x18 o 0x28 segun hacia donde mira, x)
	call L_BFDB		;be73   ; sus piezas
	ld a,(ix+007h)		;be76   ; lee el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	sub 026h		;be79   ; el dibujo de la pieza 1 - 0x26: hacia donde mira
	ld hl,0be89h		;be7b   ; DE = la palabra 0xBE89 + 2 x A (0x08, 0x18 o 0x28)
	call 044f3h		;be7e   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld c,000h		;be81   ; C = 0
	call L_AF19		;be83
	jp L_B12F		;be86   ; al caer, el paso siguiente

; ----------------------------------------------------------------------
; DATOS resto_BE89: lo apuntan con el banco puesto p03:BE7B (0xBE89); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BE7B (6 bytes)
;   0xbe89..0xbe8f  (6 bytes)
DATA_resto_BE89:
	defb 008h,000h,018h,000h,028h,000h	; be89

; ======================================================================
; CODIGO 0xbe8f..0xbf13  (132 bytes)
; ======================================================================


L_BE8F:
	call L_BF66		;be8f   ; su rafaga; si le dan, p03:BF50; y segun IX+01:
	call L_BF50		;be92
	ld a,(ix+001h)		;be95   ; su movimiento (IX+01)
	dec a			;be98
	jr z,L_BEB8		;be99
	dec a			;be9b
	jr z,L_BEE7		;be9c
	dec a			;be9e
	jr z,L_BEFC		;be9f
	call L_BF19		;bea1   ; 0: sube y baja
L_BEA4:
	call 06f02h		;bea4   ; con el efecto 3, quieto; al acabar IX+1C, mira al jugador, IX+1C = 7 y el 1
	ret c			;bea7
	dec (ix+01ch)		;bea8   ; IX+1C baja
	ret nz			;beab
	ld (ix+001h),001h		;beac   ; IX+01 = 1
	call L_BFB0		;beb0   ; hacia donde mira (p03:BFB0)
	ld (ix+01ch),007h		;beb3   ; IX+1C = 7
	ret			;beb7
L_BEB8:
	dec (ix+01ch)		;beb8   ; 1: a los 7 cuadros, una ficha del tipo 8 de 0xE900 (p01:62E2) segun hacia donde mira
	ret nz			;bebb
	ld hl,0bf13h		;bebc   ; DE = la palabra 0xBF13 + 2 x IX+15
	ld a,(ix+015h)		;bebf
	ld b,a			;bec2
	call 044f3h		;bec3   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld a,(ix+003h)		;bec6   ; en (y + E, x - D) de la tabla 0xBF13 y el sonido 0x20
	add a,e			;bec9   ; E = la y + E
	ld e,a			;beca
	ld a,(ix+005h)		;becb   ; lee la x del jefe (16 bits; pieza 1)
	sub d			;bece   ; D = la x - D
	ld d,a			;becf
	ld a,008h		;bed0   ; el tipo 8
	push ix		;bed2
	call 062e2h		;bed4
	call 042bfh		;bed7   ; sonido_20: pide el sonido 0x20
	pop ix		;beda
	ld (ix+01ch),020h		;bedc   ; IX+1C = 0x20, IX+1A = 0x0F y el 2
	ld (ix+01ah),00fh		;bee0   ; IX+1A = 0x0F
	jp L_BB0C		;bee4
L_BEE7:
	dec (ix+01ah)		;bee7   ; 2: al acabar IX+1A, IX+02 = 2 y la pieza 1 con el dibujo 0x27
	ret nz			;beea
	ld (ix+002h),002h		;beeb   ; IX+02 = 2
	ld (ix+007h),027h		;beef   ; el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta) = 0x27
L_BEF3:
	ld (ix+008h),029h		;bef3   ; la pieza 2 con el dibujo 0x29 y el 0
	call L_BB29		;bef7   ; IX+01 = 0
	jr L_BEA4		;befa
L_BEFC:
	call L_BF19		;befc   ; 3: sube y baja y espera IX+1A con la pieza 2 en el dibujo 0x2A
	call L_BEA4		;beff
	ld a,(ix+001h)		;bf02   ; si ha pasado al 1 (p03:BEA4)
	dec a			;bf05
	jr z,L_BF0E		;bf06
	dec (ix+01ah)		;bf08   ; IX+1A baja; a 0, p03:BEF3
	ret nz			;bf0b
	jr L_BEF3		;bf0c
L_BF0E:
	ld (ix+008h),029h		;bf0e   ; si toca mirar al jugador, la pieza 2 con el dibujo 0x29
	ret			;bf12

; ----------------------------------------------------------------------
; DATOS resto_BF13: lo apuntan con el banco puesto p03:BEBC (0xBF13); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BEBC (6 bytes)
;   0xbf13..0xbf19  (6 bytes)
DATA_resto_BF13:
	defb 000h,010h,020h,008h,038h,000h	; bf13

; ======================================================================
; CODIGO 0xbf19..0xbff2  (217 bytes)
; ======================================================================


L_BF19:
	ld (ix+01eh),000h		;bf19   ; sin rafaga (IX+1B = 0x0B): cada 2 cuadros 8 en y, entre 0 y 0x88
	ld a,(ix+01bh)		;bf1d   ; con la rafaga en marcha, quieto
	cp 00bh		;bf20
	ret nz			;bf22
	ld a,002h		;bf23   ; cada 2 cuadros, entre 0 y 0x88
	ld hl,00088h		;bf25
	ld de,00088h		;bf28
	jp L_B829		;bf2b
L_BF2E:
	call 04540h		;bf2e   ; IX+1F = C + (azar & 7) pasos
	and 007h		;bf31   ; azar & 7
	add a,c			;bf33
	ld (ix+01fh),a		;bf34
	ld l,(ix+003h)		;bf37   ; IX+19: hacia abajo en y = 0, hacia arriba en y = DE, si no al reves
	ld h,(ix+004h)		;bf3a
	ld a,l			;bf3d   ; en y = 0, IX+19 = 0
	or h			;bf3e
	jr z,L_BF4C		;bf3f
	sbc hl,de		;bf41   ; en y = DE, IX+19 = 1
	ld a,001h		;bf43
	jr z,L_BF4C		;bf45
	ld a,(ix+019h)		;bf47   ; si no, al reves
	xor 001h		;bf4a
L_BF4C:
	ld (ix+019h),a		;bf4c
	ret			;bf4f
L_BF50:
	ld a,(ix+017h)		;bf50   ; cada golpe (IX+17, p03:AE2F): la pieza 2 con el dibujo 0x2A, IX+01 = 3 e IX+1A = 8
	and a			;bf53
	ret z			;bf54
	ld (ix+017h),000h		;bf55   ; IX+17 = 0
	ld (ix+008h),02ah		;bf59   ; el dibujo de la pieza 2 = 0x2A
	ld (ix+001h),003h		;bf5d   ; IX+01 = 3
	ld (ix+01ah),008h		;bf61   ; IX+1A = 8
	ret			;bf65
L_BF66:
	call 06f02h		;bf66   ; con el efecto 3, quieto; si no, la rafaga
	ret c			;bf69
	call L_BF7D		;bf6a   ; la rafaga (p03:BF7D); al acabar, otra
	ret nz			;bf6d
L_BF6E:
	ld (ix+01bh),00bh		;bf6e   ; IX+1B = 0x0B disparos e IX+16 = 0x38 - dificultad cuadros de espera
	ld a,(0e268h)		;bf72   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	neg		;bf75   ; 0x38 - dificultad
	add a,038h		;bf77
	ld (ix+016h),a		;bf79
	ret			;bf7c
L_BF7D:
	dec (ix+016h)		;bf7d   ; al acabar IX+16, cada 7 cuadros una ficha del tipo 0x29 en (y + 0x18, x + 0x20)
	ret nz			;bf80
	ld (ix+016h),007h		;bf81   ; IX+16 = 7
	ld d,020h		;bf85   ; D = 0x20, E = 0x18
	ld e,018h		;bf87
	ld l,(ix+003h)		;bf89   ; lee la y del jefe (16 bits; pieza 1)
	ld h,(ix+004h)		;bf8c
	ld a,e			;bf8f
	call 04085h		;bf90   ; hl_mas_a: HL = HL + A
	ld a,h			;bf93   ; fuera de la pantalla, nada
	and a			;bf94
	jr nz,L_BFAC		;bf95
	ld e,l			;bf97   ; E = la y + 0x18
	ld a,(ix+005h)		;bf98   ; lee la x del jefe (16 bits; pieza 1)
	add a,d			;bf9b
	ld d,a			;bf9c   ; D = la x + 0x20
	ld c,000h		;bf9d
	ld a,(ix+01bh)		;bf9f   ; con B = 0x0B - IX+1B (de 0 a 0x0A)
	sub 00bh		;bfa2
	neg		;bfa4
	ld b,a			;bfa6
	ld a,029h		;bfa7   ; el tipo 0x29 (p02:8B20)
	call 08b20h		;bfa9
L_BFAC:
	dec (ix+01bh)		;bfac   ; un disparo menos
	ret			;bfaf
L_BFB0:
	xor a			;bfb0   ; hacia donde mira (IX+15): 0 si el jugador esta 0x10 o mas por encima de y + 0x10
	ld (0f000h),a		;bfb1   ; 0xF000 = 0
	ld a,(ix+003h)		;bfb4   ; lee la y del jefe (16 bits; pieza 1)
	add a,010h		;bfb7   ; B = la y + 0x10
	ld b,a			;bfb9
	ld a,(0e404h)		;bfba   ; lee la y del jugador
	sub b			;bfbd   ; la del jugador menos B
	jr nc,L_BFC6		;bfbe
	ld hl,0f000h		;bfc0   ; mas arriba: 0xF000 = 1 y la diferencia en positivo
	inc (hl)			;bfc3
	neg		;bfc4
L_BFC6:
	cp 010h		;bfc6   ; 1 a menos de 0x10, 2 por debajo; la pieza 1 con el dibujo 0x26 + IX+15
	ld a,001h		;bfc8
	jr c,L_BFD2		;bfca
	dec a			;bfcc   ; 0 si estaba mas arriba, 2 si no
	dec (hl)			;bfcd
	jr z,L_BFD2		;bfce
	ld a,002h		;bfd0
L_BFD2:
	ld (ix+015h),a		;bfd2   ; IX+15 = A
	add a,026h		;bfd5
	ld (ix+007h),a		;bfd7   ; guarda el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)
	ret			;bfda
L_BFDB:
	ld bc,0bff2h		;bfdb   ; sus piezas (tabla 0xBFF2); cada 4 cuadros, la pieza 3 entre los dibujos 0x2B y 0x2C
	call L_AFA0		;bfde   ; sus piezas (p03:AFA0)
	dec (ix+018h)		;bfe1   ; IX+18 baja
	ret nz			;bfe4
	ld a,(ix+009h)		;bfe5   ; lee el dibujo de la pieza 3
	xor 007h		;bfe8
	ld (ix+009h),a		;bfea   ; guarda el dibujo de la pieza 3
L_BFED:
	ld (ix+018h),004h		;bfed   ; IX+18 = 4
	ret			;bff1

; ----------------------------------------------------------------------
; DATOS resto_BFF2: lo apuntan con el banco puesto p03:BFDB (0xBFF2); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p03:BFDB (14 bytes)
;   0xbff2..0xc000  (14 bytes)
DATA_resto_BFF2:
	defb 000h,020h,020h,038h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff2  .  8..........
