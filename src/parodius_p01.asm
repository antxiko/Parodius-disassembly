; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 01 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6079  (121 bytes)
; ======================================================================


L_6000:
	sub 010h		;6000   ; A - 0x10: por debajo de 0x60 no hace nada
	cp 060h		;6002
	ret c			;6004
	jr L_600C		;6005
L_6007:
	sub 090h		;6007   ; A - 0x90: por debajo de 0x60 no hace nada
	cp 060h		;6009
	ret c			;600b
L_600C:
	ld a,(ix+00eh)		;600c   ; solo con IX+0E a 0
	and a			;600f
	ret nz			;6010
	ld hl,0e380h		;6011   ; con 0xE380 distinto de 0, IX+0E = 1 y nada mas
	ld a,(hl)			;6014
	and a			;6015
	jr z,L_601D		;6016
	ld (ix+00eh),001h		;6018
	ret			;601c
L_601D:
	call 08ec1h		;601d   ; p02:8EC1
L_6020:
	ld hl,06079h		;6020   ; IX+0E = la cuenta de la tabla 0x6079 + 0xE268 (en la fase 1, como mucho la 2)
	ld a,(0e241h)		;6023   ; lee la fase (de 1 a 9)
	dec a			;6026
	ld a,(0e268h)		;6027   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	jr nz,L_6032		;602a
	cp 002h		;602c
	jr c,L_6032		;602e
	ld a,002h		;6030
L_6032:
	call 04085h		;6032   ; hl_mas_a: HL = HL + A
	ld c,(hl)			;6035
	inc (ix+028h)		;6036   ; IX+28 cuenta: una vez de cada cuatro, el doble
	ld a,(ix+028h)		;6039
	and 003h		;603c
	jr nz,L_6042		;603e
	sla c		;6040
L_6042:
	ld a,(0e400h)		;6042   ; con 0xE400 = 2, 4 menos
	cp 002h		;6045
	ld a,c			;6047
	jr nz,L_604C		;6048
	sub 004h		;604a
L_604C:
	ld c,a			;604c
	ld a,(0e241h)		;604d   ; menos fase / 4, sin bajar de 0
	srl a		;6050
	srl a		;6052
	ld b,a			;6054
	ld a,c			;6055
	sub b			;6056
	jr nc,L_605A		;6057
	xor a			;6059
L_605A:
	cp 00ch		;605a   ; y como poco 0x0C
	jr nc,L_6060		;605c
	ld a,00ch		;605e
L_6060:
	ld c,a			;6060
	ld a,(0e241h)		;6061   ; en las fases 0 y 7: 8 menos, como poco 4
	and a			;6064
	jr z,L_606B		;6065
	cp 007h		;6067
	jr nz,L_6075		;6069
L_606B:
	ld a,c			;606b
	sub 008h		;606c
	cp 004h		;606e
	jr nc,L_6074		;6070
	ld a,004h		;6072
L_6074:
	ld c,a			;6074
L_6075:
	ld (ix+00eh),c		;6075   ; IX+0E = la cuenta
	ret			;6078

; ----------------------------------------------------------------------
; DATOS resto_6079: lo apuntan con el banco puesto p01:6020 (0x6079), p00:5FDC
;   (0x6089); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p01:6020, p00:5FDC (20 bytes)
;   0x6079..0x608d  (20 bytes)
DATA_resto_6079:
	defb 050h,040h,030h,028h,024h,022h,020h,01eh,01ch,01ah,018h,016h,014h,012h,010h,00ch	; 6079  P@0($" .........
	defb 00ah,004h,00dh,007h	; 6089

; ======================================================================
; CODIGO 0x608d..0x6095  (8 bytes)
; ======================================================================


L_608D:
	ld a,(0e340h)		;608d   ; segun 0xE340 (de 1 en adelante), la entrada de la tabla de detras
	dec a			;6090
	ret m			;6091
	call 0408fh		;6092   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_6095: 7 destinos del despachador p00:408F (call en p01:6092, el
;   indice en A): B077, B274, B3FE, B74C, B932, BBE7, BE16; lo leen p01:6092
;   (14 bytes)
;   0x6095..0x60a3  (14 bytes)
DATA_tabla_6095:
	defw 0b077h,0b274h,0b3feh,0b74ch,0b932h,0bbe7h,0be16h	; 6095

; ======================================================================
; CODIGO 0x60a3..0x61eb  (328 bytes)
; ======================================================================


L_60A3:
	call L_61CE		;60a3   ; con 0xE340 y 0xE980 distintos de 0 (o con 0xE340 = 5)
	ret z			;60a6
	ld a,(0e340h)		;60a7   ; con 0xE340 = 4, p01:61A6
	cp 004h		;60aa
	call z,L_61A6		;60ac
	ld c,001h		;60af   ; C = 1: pinta
L_60B1:
	ld hl,061fbh		;60b1   ; las piezas de 0xE980 por la lista de 0x61FB, con sus bytes en 0xE987
	ld de,0e987h		;60b4
	ld a,(0e980h)		;60b7   ; lee el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	and a			;60ba
	call nz,L_60CF		;60bb
	ld a,(0e340h)		;60be   ; con 0xE340 = 5, tambien las de 0xE9A0 por la lista de 0x61FE
	cp 005h		;60c1
	ret nz			;60c3
	ld a,(0e9a0h)		;60c4   ; lee la otra ficha del jefe 5
	and a			;60c7
	ret z			;60c8
	ld hl,061feh		;60c9
	ld de,0e9a7h		;60cc
L_60CF:
	push hl			;60cf   ; B = cuantas piezas: el byte 0x6203 + (A & 0x0F)
	and 00fh		;60d0
	ld hl,06203h		;60d2
	call 04085h		;60d5   ; hl_mas_a: HL = HL + A
	ld b,(hl)			;60d8
	pop hl			;60d9
L_60DA:
	push bc			;60da   ; cada pieza: A = su byte en DE; HL = 0xE980 + el desplazamiento de la lista
	ld a,(de)			;60db
	push de			;60dc
	ld e,(hl)			;60dd
	inc hl			;60de
	ld d,000h		;60df
	push hl			;60e1
	ld hl,0e980h		;60e2   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	add hl,de			;60e5
	call 04136h		;60e6   ; con el 9 en 0xA000
	bit 0,c		;60e9   ; C con el bit 0 pinta (p01:60FD); sin el, borra (p01:6136)
	push af			;60eb
	call nz,L_60FD		;60ec
	pop af			;60ef
	call z,L_6136		;60f0
	call 04110h		;60f3   ; y vuelve a 1-2-3
	pop hl			;60f6
	pop de			;60f7
	inc de			;60f8
	pop bc			;60f9
	djnz L_60DA		;60fa
	ret			;60fc
L_60FD:
	and a			;60fd   ; con el bit 7 nada; la ficha A de 0xB362, p01:66C3 si cabe
	ret m			;60fe
	call L_6106		;60ff
	ret c			;6102
	jp L_66C3		;6103
L_6106:
	push hl			;6106   ; DE = la ficha A de 0xB362: C, B = sus dos primeros bytes
	ld de,0b362h		;6107
	call 044ech		;610a   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;610d
	ld c,(hl)			;610e
	inc hl			;610f
	ld b,(hl)			;6110
	inc hl			;6111
	ex de,hl			;6112
	pop hl			;6113
	jr L_613F		;6114
L_6116:
	call L_61CE		;6116   ; con 0xE340 y 0xE980, y 0xE340 distinto de 2
	ret z			;6119   ; sin piezas, nada
	call L_61C8		;611a   ; con 0xE340 = 2, nada
	ret z			;611d
	ld a,(0e340h)		;611e   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 004h		;6121
	call z,L_61B2		;6123   ; con 0xE340 = 4 p01:61B2; con 3 p01:6198
	ld a,(0e340h)		;6126   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 003h		;6129
	call z,L_6198		;612b
	ld c,000h		;612e   ; y borra las piezas (C = 0) y p00:52FE
	call L_60B1		;6130   ; p01:60B1 con C = 0
	jp 052feh		;6133   ; y p00:52FE
L_6136:
	and a			;6136   ; con el bit 7 nada; la ficha A de 0xB362, p01:66A8 si cabe
	ret m			;6137   ; con el bit 7, nada
	call L_6106		;6138
	ret c			;613b   ; no cabe, nada
	jp L_66A8		;613c   ; la borra (p01:66A8)
L_613F:
	ld a,(hl)			;613f   ; (HL) distinto de 0: acarreo, no cabe
	and a			;6140
	scf			;6141
	ret nz			;6142
	dec l			;6143   ; el byte de dos mas atras: 0 va a p01:616F; negativo, no cabe
	dec l			;6144
	ld a,(hl)			;6145
	dec l			;6146
	and a			;6147   ; 0: entera (p01:616F)
	jr z,L_616F		;6148
	scf			;614a
	ret p			;614b   ; positivo: no cabe
	ld a,(hl)			;614c   ; ese byte / 8 con 0xE0 (un negativo): lo que se le resta al ancho C
	rra			;614d
	rra			;614e
	rra			;614f
	or 0e0h		;6150   ; negativo
	ld (0f000h),a		;6152
	add a,c			;6155   ; C = el ancho que queda; si no queda nada, acarreo
	ld c,a			;6156
	scf			;6157   ; sin ancho, acarreo
	ret z			;6158
	ret m			;6159
	ld a,(0f000h)		;615a   ; A = cuantas columnas se quitan
L_615D:
	ex af,af'			;615d   ; DE avanza B por cada unidad que se resto
	ld a,b			;615e
	add a,e			;615f
	ld e,a			;6160
	jr nc,L_6164		;6161
	inc d			;6163
L_6164:
	ex af,af'			;6164   ; una mas
	inc a			;6165
	jr nz,L_615D		;6166
	inc l			;6168   ; HL = la direccion de la pieza en la VRAM (alto en (HL+2))
	inc l			;6169
	ld h,(hl)			;616a   ; H = (HL + 2), L = 0
	ld l,000h		;616b
	xor a			;616d
	ret			;616e
L_616F:
	ld a,(hl)			;616f   ; HL = la direccion entera
	inc l			;6170
	inc l			;6171
	ld h,(hl)			;6172
	ld l,a			;6173
	xor a			;6174   ; sin acarreo
	ret			;6175
L_6176:
	ld a,(0e998h)		;6176   ; con 0xE998: el dibujo 0xAFF7 (12 x 4) en 0x1810
	and a			;6179
	ret z			;617a
	push af			;617b
	ld bc,00c04h		;617c   ; 12 x 4
	ld hl,01810h		;617f
	ld de,0aff7h		;6182   ; el recuadro de 0xAFF7
	call L_66C3		;6185
	pop af			;6188
	ld hl,061e9h		;6189   ; y el de la tabla 0x61E9 + 2 x A (10 x 1) en 0x2018
	call 044f3h		;618c   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld bc,00a01h		;618f   ; 10 x 1
	ld hl,02018h		;6192
	jp L_66C3		;6195
L_6198:
	ld a,(0e998h)		;6198   ; con 0xE998, borra los 12 x 4 de 0x1810
	and a			;619b
	ret z			;619c
	ld bc,00c04h		;619d   ; 12 x 4
	ld hl,01810h		;61a0
	jp L_66A8		;61a3   ; a 0 (p01:66A8)
L_61A6:
	ld a,(ix+01fh)		;61a6   ; C = el byte 0x6201 + IX+1F
	ld hl,06201h		;61a9
	call 04085h		;61ac   ; hl_mas_a: HL = HL + A
	ld c,(hl)			;61af
	jr L_61B4		;61b0
L_61B2:
	ld c,000h		;61b2   ; C = 0
L_61B4:
	ld hl,0a000h		;61b4   ; una columna de 0xE998 caracteres C en el escenario (desde 0xA000)
	call 05168h		;61b7   ; la columna de arriba en el escenario (p00:5168)
	ld a,(0e998h)		;61ba   ; B = 0xE998 caracteres; sin nada, nada
	and a			;61bd
	ret z			;61be
	ld b,a			;61bf
L_61C0:
	ld (hl),c			;61c0   ; C hacia abajo, de fila en fila
	ld de,00020h		;61c1
	add hl,de			;61c4
	djnz L_61C0		;61c5
	ret			;61c7
L_61C8:
	ld a,(0e340h)		;61c8   ; Z si 0xE340 = 2
	cp 002h		;61cb
	ret			;61cd
L_61CE:
	ld a,(0e340h)		;61ce   ; Z si no hay piezas (0xE340 = 0 o 0xE980 = 0); con 0xE340 = 5, NZ
	and a			;61d1
	ret z			;61d2
	cp 005h		;61d3   ; con el jefe 5, NZ
	jr z,L_61DC		;61d5
	ld a,(0e980h)		;61d7   ; lee el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	and a			;61da   ; si no, Z sin el jefe en 0xE980
	ret			;61db
L_61DC:
	or a			;61dc
	ret			;61dd
L_61DE:
	call L_61CE		;61de   ; con piezas y 0xE340 = 3, p01:6176
	ret z			;61e1
	ld a,(0e340h)		;61e2   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 003h		;61e5
	call z,L_6176		;61e7   ; p01:6176
	ret			;61ea

; ----------------------------------------------------------------------
; DATOS resto_61EB: lo apuntan con el banco puesto p01:60B1 (0x61FB), p01:60C9
;   (0x61FE), p01:61A9 (0x6201), p01:60D2 (0x6203); el tamano es lo que hay
;   hasta lo siguiente, no sale de recorrerlo; lo leen p01:60B1, p01:60C9,
;   p01:61A9, p01:60D2 (32 bytes)
;   0x61eb..0x620b  (32 bytes)
DATA_resto_61EB:
	defb 027h,0b0h,031h,0b0h,03bh,0b0h,045h,0b0h,04fh,0b0h,059h,0b0h,063h,0b0h,06dh,0b0h	; 61eb  '.1...E.O.Y.c.m.
	defb 006h,00dh,011h,026h,02dh,031h,0c4h,0c2h,0c3h,003h,003h,003h,003h,002h,003h,003h	; 61fb  ...&-1..........

; ======================================================================
; CODIGO 0x620b..0x6219  (14 bytes)
; ======================================================================


L_620B:
	ld a,(0e241h)		;620b   ; de la fase 7 en adelante, DE = la palabra 0x6219 + 2 x (fase - 7); antes, acarreo
	sub 007h		;620e   ; antes de la fase 7, acarreo
	ret c			;6210
	ld de,06219h		;6211
	call 044ech		;6214   ; palabra_de_de: DE = la palabra DE + 2 x A
	or a			;6217   ; sin acarreo
	ret			;6218

; ----------------------------------------------------------------------
; DATOS resto_6219: lo apuntan con el banco puesto p01:6211 (0x6219); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6211 (6 bytes)
;   0x6219..0x621f  (6 bytes)
DATA_resto_6219:
	defb 0deh,0a5h,0b6h,0a6h,0eeh,0a7h	; 6219

; ======================================================================
; CODIGO 0x621f..0x6332  (275 bytes)
; ======================================================================


L_621F:
	call L_620B		;621f   ; todas las fichas de esa lista que ya tocan por el scroll
	ret c			;6222   ; sin lista, nada
	ld (0f010h),de		;6223   ; 0xF010 = la lista
	call L_624B		;6227   ; la que toca (p01:624B); creada, la siguiente
	jr z,L_621F		;622a
	ret c			;622c   ; aun no llega: para
	ld hl,0e337h		;622d   ; pasada: la salta (0xE337 + 1)
	inc (hl)			;6230
	jr L_621F		;6231
L_6233:
	call L_620B		;6233   ; con 0xE320, lo mismo con 0xF004 = 0xF8
	ret c			;6236   ; sin lista, nada
	ld (0f010h),de		;6237   ; 0xF010 = la lista
	ld a,(0e320h)		;623b   ; lee 1 si el scroll avanzo este cuadro
	and a			;623e
	ret z			;623f
	ld a,0f8h		;6240   ; 0xF004 = 0xF8 (la x)
	ld (0f004h),a		;6242
L_6245:
	call L_624B		;6245   ; cada una que ya toca
	jr z,L_6245		;6248
	ret			;624a
L_624B:
	call L_6271		;624b   ; la ficha 0xE337: si ya toca, la crea
	ret nz			;624e   ; si no toca justo ahora, nada (acarreo si aun no llega)
	ld hl,0e337h		;624f   ; 0xE337 + 1
	inc (hl)			;6252
	ld a,b			;6253   ; E = la y (los bits 3-7 de B), D = 0xF004
	and 0f8h		;6254
	ld e,a			;6256
	ld a,(0f004h)		;6257
	ld d,a			;625a
	bit 3,c		;625b   ; con el bit 3 de C: el tipo 0x20 + (C & 7); sin el, el 0x26
	jp z,L_626C		;625d
	ld a,c			;6260   ; C & 7
	and 007h		;6261
	add a,020h		;6263
	ld c,000h		;6265   ; C = 0
L_6267:
	call 08b28h		;6267   ; p02:8B28 crea la ficha
	xor a			;626a   ; Z
	ret			;626b
L_626C:
	ld a,026h		;626c   ; el tipo 0x26
	jp L_6267		;626e
L_6271:
	call 04136h		;6271   ; con el 9 en 0xA000, la ficha 0xE337 (3 bytes) de la lista de 0xF010
	ld a,(0e337h)		;6274   ; la ficha 0xE337
	ld l,a			;6277
	ld h,000h		;6278
	ld e,l			;627a   ; x 3
	ld d,h			;627b
	add hl,hl			;627c
	add hl,de			;627d
	ld de,(0f010h)		;627e   ; + la lista (0xF010)
	add hl,de			;6282
	ld c,(hl)			;6283   ; C, y DE = su posicion (los 3 bits bajos de B son la parte alta)
	inc hl			;6284
	ld e,(hl)			;6285
	inc hl			;6286
	ld b,(hl)			;6287
	ld a,b			;6288   ; D = los 3 bits bajos de B
	and 007h		;6289
	ld d,a			;628b
	call 04110h		;628c   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld hl,(0e243h)		;628f   ; y la compara con el scroll
	or a			;6292   ; el scroll menos su posicion
	sbc hl,de		;6293
	ret			;6295
L_6296:
	call L_62B2		;6296   ; todas las fichas de la lista de p01:634E (0xE350) que ya tocan
	jr z,L_6296		;6299   ; creada: la siguiente
	ret c			;629b   ; aun no llega: para
	ld hl,0e350h		;629c   ; pasada: la salta (0xE350 + 1)
	inc (hl)			;629f
	jr L_6296		;62a0
L_62A2:
	ld a,(0e320h)		;62a2   ; con 0xE320, lo mismo con 0xF004 = 0xF8
	and a			;62a5
	ret z			;62a6   ; sin scroll, nada
	ld a,0f8h		;62a7   ; 0xF004 = 0xF8 (la x)
	ld (0f004h),a		;62a9
L_62AC:
	call L_62B2		;62ac   ; cada una que ya toca
	jr z,L_62AC		;62af
	ret			;62b1
L_62B2:
	call L_634E		;62b2   ; la ficha 0xE350: si ya toca, 0xE350 + 1 y p01:62BF
	ret nz			;62b5   ; si no toca justo ahora, nada
	ld hl,0e350h		;62b6
	inc (hl)			;62b9
	call L_62BF		;62ba   ; la crea (p01:62BF)
	xor a			;62bd   ; Z
	ret			;62be
L_62BF:
	bit 7,c		;62bf   ; con el bit 7 de C, solo si 0xE24A
	jr z,L_62C8		;62c1
	ld a,(0e24ah)		;62c3   ; lee sube cada vez que se acaba la fase 6
	or a			;62c6
	ret z			;62c7   ; sin 0xE24A, nada
L_62C8:
	ld a,b			;62c8   ; E = la y (bits 3-7 de B), D = 0xF004, B = los bits 6-7 de C y A = sus 5 bits bajos
	and 0f8h		;62c9
	ld e,a			;62cb
	ld a,(0f004h)		;62cc   ; D = 0xF004
	ld d,a			;62cf
	ld a,c			;62d0   ; B = los dos bits altos de C
	rlca			;62d1
	rlca			;62d2
	rlca			;62d3
	and 003h		;62d4
	ld b,a			;62d6
	ld a,c			;62d7   ; A = sus 5 bits bajos: el tipo
	and 01fh		;62d8
L_62DA:
	push ix		;62da   ; p01:62E2 guardando IX
	call L_62E2		;62dc
	pop ix		;62df
	ret			;62e1
L_62E2:
	ld (0f010h),a		;62e2   ; 0xF010 = A, 0xF011 = B, 0xF012 = la posicion
	ld a,b			;62e5
	ld (0f011h),a		;62e6
	ld (0f012h),de		;62e9   ; 0xF012 = E (y), 0xF013 = D (x)
	ld hl,0e900h		;62ed   ; busca una ficha vacia en 0xE900 (8 x 0x10)
	ld de,00010h		;62f0
	xor a			;62f3
	ld b,008h		;62f4   ; B = 8
L_62F6:
	cp (hl)			;62f6   ; tipo 0: libre
	jr z,L_62FE		;62f7
	add hl,de			;62f9   ; la siguiente (0x10 bytes)
	djnz L_62F6		;62fa
	xor a			;62fc   ; no hay: Z
	ret			;62fd
L_62FE:
	push hl			;62fe   ; la ficha vacia: IX = HL; su tipo = 0xF010
	pop ix		;62ff
	ld a,(0f010h)		;6301
	ld (hl),a			;6304
	push af			;6305
	inc l			;6306   ; IX+01 = 0
	ld (hl),000h		;6307
	ld de,(0f012h)		;6309   ; IX+02 = 0, o 0xFF si la x no es 0xF8
	inc l			;630d
	ld a,d			;630e
	cp 0f8h		;630f
	ld a,000h		;6311
	jr z,L_6316		;6313
	dec a			;6315
L_6316:
	ld (hl),a			;6316
	inc l			;6317   ; IX+03 = 0, IX+04 = la y, IX+05 = 0, IX+06 = la x
	xor a			;6318
	ld (hl),a			;6319
	inc l			;631a
	ld (hl),e			;631b
	inc l			;631c
	ld (hl),a			;631d
	inc l			;631e
	ld (hl),d			;631f
	ld a,l			;6320   ; IX+0B = 0xF011
	add a,005h		;6321
	ld l,a			;6323
	ld a,(0f011h)		;6324
	ld (hl),a			;6327
	pop af			;6328   ; y la rutina de su tipo (tabla de detras); acarreo: creada
	call L_632E		;6329
	scf			;632c
	ret			;632d
L_632E:
	dec a			;632e   ; la entrada tipo - 1 de la tabla de detras
	call 0408fh		;632f   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_6332: 14 destinos del despachador p00:408F (call en p01:632F, el
;   indice en A): 71A6, 7224, 7391, 74B4, 4402, 7618, 766F, 76A6, 77C3, 7835,
;   79A4, 79EC, 5D2B, 5DE5; lo leen p01:632F (28 bytes)
;   0x6332..0x634e  (28 bytes)
DATA_tabla_6332:
	defw 071a6h,07224h,07391h,074b4h,04402h,07618h,0766fh,076a6h	; 6332
	defw 077c3h,07835h,079a4h,079ech,05d2bh,05de5h	; 6342

; ======================================================================
; CODIGO 0x634e..0x639f  (81 bytes)
; ======================================================================


L_634E:
	call 0412ch		;634e   ; con 14-15, la ficha 0xE350 (3 bytes) de la lista de la fase (0xBA4D + 2 x fase)
	ld a,(0e241h)		;6351   ; lee la fase (de 1 a 9)
	ld de,0ba4dh		;6354
	call 044ech		;6357   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld a,(0e350h)		;635a
	ld b,a			;635d
	add a,a			;635e
	add a,b			;635f
	call 0408ah		;6360   ; de_mas_a: DE = DE + A
	ex de,hl			;6363
	ld e,(hl)			;6364   ; E y los 3 bits bajos de B: la posicion; C: el dato
	inc hl			;6365
	ld a,(hl)			;6366
	ld b,a			;6367
	and 007h		;6368
	ld d,a			;636a
	inc hl			;636b
	ld c,(hl)			;636c
	call 04110h		;636d   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld hl,(0e243h)		;6370   ; y la compara con el scroll
	rst 20h			;6373
	ret			;6374
L_6375:
	call 04f0dh		;6375   ; la eleccion de personaje: borra la pantalla y los caracteres de p00:5677
	call 05677h		;6378
	xor a			;637b   ; 0xE21C y el cursor (0xE21E) a 0
	ld (0e21ch),a		;637c   ; guarda 1 cuando se ha elegido personaje (p01:64DC)
	ld (0e21eh),a		;637f   ; guarda el personaje que marca el cursor de la eleccion (0 a 4)
	call L_63FA		;6382   ; los graficos (p01:63FA) y la lista de 0x6476
	ld de,06476h		;6385
	call 04f5eh		;6388   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	ld hl,03894h		;638b   ; el letrero de 0x639F en 0x3894 (el de 0x63A3 si elige el segundo jugador)
	ld de,0639fh		;638e
	ld a,(0e21dh)		;6391   ; lee 1 si elige el segundo jugador
	and a			;6394
	jr z,L_639A		;6395
	ld de,063a3h		;6397
L_639A:
	ld c,0ffh		;639a
	jp 04f66h		;639c   ; lista_a_vram_aqui: la lista de DE en la VRAM HL (sin destino delante)

; ----------------------------------------------------------------------
; DATOS resto_639F: lo apuntan con el banco puesto p01:638E (0x639F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:638E (4 bytes)
;   0x639f..0x63a3  (4 bytes)
DATA_resto_639F:
	defb 002h,092h,053h,0ffh	; 639f

; ----------------------------------------------------------------------
; DATOS lista_s_63A3: lista a la VRAM sin destino delante (p00:4F66; 0xFE otro
;   destino; 0xFF acaba); lo leen p01:639C (4 bytes)
;   0x63a3..0x63a7  (4 bytes)
DATA_lista_s_63A3:
	defb 003h,092h,053h,0ffh	; 63a3

; ======================================================================
; CODIGO 0x63a7..0x63d2  (43 bytes)
; ======================================================================


L_63A7:
	ld hl,03b00h		;63a7   ; los 10 sprites de 0x63D2 a 0x3B00: [y][x][dibujo][color]
	call 04f1ah		;63aa   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	ld hl,063d2h		;63ad
	ld b,00ah		;63b0
L_63B2:
	ld a,(hl)			;63b2   ; [y][x] tal cual
	exx			;63b3
	out (c),a		;63b4
	exx			;63b6
	inc hl			;63b7
	ld a,(hl)			;63b8
	exx			;63b9
	out (c),a		;63ba
	exx			;63bc
	inc hl			;63bd
	ld a,(0e203h)		;63be   ; el dibujo + 8 cada 8 cuadros: dos dibujos que se alternan
	and 008h		;63c1
	add a,(hl)			;63c3
	exx			;63c4
	out (c),a		;63c5
	exx			;63c7
	inc hl			;63c8   ; y el color
	ld a,(hl)			;63c9
	exx			;63ca
	out (c),a		;63cb
	exx			;63cd
	inc hl			;63ce
	djnz L_63B2		;63cf
	ret			;63d1

; ----------------------------------------------------------------------
; DATOS resto_63D2: lo apuntan con el banco puesto p01:63AD (0x63D2); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:63AD (40 bytes)
;   0x63d2..0x63fa  (40 bytes)
DATA_resto_63D2:
	defb 038h,050h,000h,009h,038h,050h,004h,00fh,050h,050h,018h,004h,050h,050h,01ch,00fh	; 63d2  8P..8P..PP..PP..
	defb 068h,050h,030h,006h,068h,050h,034h,00bh,080h,050h,048h,007h,080h,050h,04ch,00fh	; 63e2  hP0.hP4..PH..PL.
	defb 098h,050h,060h,005h,098h,050h,064h,00fh	; 63f2  .P`..Pd.

; ======================================================================
; CODIGO 0x63fa..0x642b  (49 bytes)
; ======================================================================


L_63FA:
	ld de,0642bh		;63fa   ; las rachas de 0x642B en los tres tercios desde 0x2300 y las de 0x6451 desde 0x0300
	ld hl,02300h		;63fd
	call 04f4eh		;6400   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld de,06451h		;6403
	ld hl,00300h		;6406
	call 04f4eh		;6409   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	call 0414dh		;640c   ; con 12-13, las 5 rachas de la lista de 0x6462 ([rachas][destino])
	ld b,005h		;640f
	ld hl,06462h		;6411
L_6414:
	push bc			;6414
	ld e,(hl)			;6415
	inc hl			;6416
	ld d,(hl)			;6417
	inc hl			;6418
	ld c,(hl)			;6419
	inc hl			;641a
	ld b,(hl)			;641b
	inc hl			;641c
	push hl			;641d
	ld l,c			;641e
	ld h,b			;641f
	call 04f7fh		;6420   ; rachas: descomprime las rachas de DE en la VRAM HL
	pop hl			;6423
	pop bc			;6424
	djnz L_6414		;6425
	call 04110h		;6427   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ret			;642a

; ----------------------------------------------------------------------
; DATOS rachas3_642B: rachas a la VRAM en los tres tercios (p00:4F4E ->
;   p00:4F7F); lo leen p01:6400 (38 bytes)
;   0x642b..0x6451  (38 bytes)
DATA_rachas3_642B:
	defb 08dh,004h,00fh,017h,061h,08ah,0e0h,0f9h,0fdh,000h,000h,0c0h,0c0h,040h,003h,0c0h	; 642b  ....a........@..
	defb 006h,0fdh,092h,03dh,00ch,0c0h,0c0h,0d0h,0c8h,0c8h,090h,010h,00dh,003h,05fh,044h	; 643b  ...=.........._D
	defb 05eh,044h,04ch,056h,02ch,000h	; 644b

; ----------------------------------------------------------------------
; DATOS rachas3_6451: rachas a la VRAM en los tres tercios (p00:4F4E ->
;   p00:4F7F); lo leen p01:6409 (17 bytes)
;   0x6451..0x6462  (17 bytes)
DATA_rachas3_6451:
	defb 004h,0f0h,083h,075h,0f5h,0f5h,005h,0f0h,004h,0e0h,008h,0f0h,008h,0e0h,008h,0f0h	; 6451  ...u............
	defb 000h	; 6461

; ----------------------------------------------------------------------
; DATOS resto_6462: lo apuntan con el banco puesto p01:6411 (0x6462); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6411 (20 bytes)
;   0x6462..0x6476  (20 bytes)
DATA_resto_6462:
	defb 077h,0b9h,000h,018h,021h,0bah,0c0h,018h,0c3h,0bah,080h,019h,077h,0bbh,040h,01ah	; 6462  w...!.......w.@.
	defb 032h,0bch,000h,01bh	; 6472

; ----------------------------------------------------------------------
; DATOS lista_6476: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p01:6388 (50 bytes)
;   0x6476..0x64a8  (50 bytes)
DATA_lista_6476:
	defb 088h,038h,067h,05bh,05eh,000h,035h,058h,06bh,050h,03eh,037h,028h,0feh,0eeh,038h	; 6476  .8g[^.5XkP>7(..8
	defb 074h,075h,0feh,04eh,039h,07ah,073h,0b7h,073h,0feh,0aeh,039h,0d0h,0d1h,0d2h,073h	; 6486  tu.N9zs.s..9...s
	defb 0feh,00eh,03ah,0d3h,0d3h,070h,073h,0feh,06eh,03ah,0c9h,076h,06eh,0cah,07dh,0cbh	; 6496  ..:..ps.n:.vn.}.
	defb 02ch,0ffh	; 64a6

; ======================================================================
; CODIGO 0x64a8..0x6538  (144 bytes)
; ======================================================================


L_64A8:
	call L_63A7		;64a8   ; cada cuadro de la eleccion: sprites, mandos y cursor; NZ al elegir
	call L_64B6		;64ab
	call L_6517		;64ae
	ld a,(0e21ch)		;64b1   ; lee 1 cuando se ha elegido personaje (p01:64DC)
	and a			;64b4
	ret			;64b5
L_64B6:
	ld a,(0e208h)		;64b6   ; los recien pulsados: bits 4-5 (los botones) eligen, bit 0 (arriba) y bit 1 (abajo) mueven el cursor
	ld c,a			;64b9
	and 030h		;64ba
	jr nz,L_64C7		;64bc
	ld a,c			;64be   ; bit 0: p01:64E3
	rra			;64bf
	jr c,L_64E3		;64c0
	rra			;64c2   ; bit 1: p01:64F4
	jr c,L_64F4		;64c3
	xor a			;64c5   ; nada: A = 0
	ret			;64c6
L_64C7:
	ld a,(0e21eh)		;64c7   ; elige: el cursor a 0xE225 (0xE226 si es el segundo jugador)
	ld hl,0e225h		;64ca   ; apunta a el personaje del primer jugador
	ld a,(0e21dh)		;64cd   ; lee 1 si elige el segundo jugador
	and a			;64d0
	jr z,L_64D6		;64d1
	ld hl,0e226h		;64d3   ; apunta a el personaje del segundo jugador
L_64D6:
	ld a,(0e21eh)		;64d6   ; lee el personaje que marca el cursor de la eleccion (0 a 4)
	ld (hl),a			;64d9
	ld a,001h		;64da   ; 0xE21C = 1 y el sonido 0x50
	ld (0e21ch),a		;64dc   ; guarda 1 cuando se ha elegido personaje (p01:64DC)
	call 0438ch		;64df   ; sonido_50: pide el sonido 0x50
	ret			;64e2
L_64E3:
	call L_6505		;64e3   ; arriba: borra el cursor y 0xE21E - 1 (del 0 al 4)
	ld hl,0e21eh		;64e6   ; apunta a el personaje que marca el cursor de la eleccion (0 a 4)
	ld a,(hl)			;64e9
	dec a			;64ea
	jp p,L_64F0		;64eb
	ld a,004h		;64ee
L_64F0:
	ld (hl),a			;64f0
	jp 042e7h		;64f1   ; y el sonido 0x28
L_64F4:
	call L_6505		;64f4   ; abajo: 0xE21E + 1 (del 4 al 0)
	ld hl,0e21eh		;64f7   ; apunta a el personaje que marca el cursor de la eleccion (0 a 4)
	ld a,(hl)			;64fa
	inc a			;64fb
	cp 005h		;64fc
	jr c,L_6501		;64fe
	xor a			;6500
L_6501:
	ld (hl),a			;6501
	jp 042e7h		;6502   ; sonido_28: pide el sonido 0x28
L_6505:
	call L_652D		;6505   ; borra el cursor: 2 x 2 caracteres a 0
	call L_650F		;6508
	ld de,0001fh		;650b
	add hl,de			;650e
L_650F:
	xor a			;650f
	call 0004dh		;6510   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;6513
	jp 0004dh		;6514   ; BIOS WRTVRM - Writes data in VRAM
L_6517:
	call L_652D		;6517   ; lo pinta: los caracteres 0x60 a 0x63
	ld a,060h		;651a
	call L_6523		;651c
	ld de,0001fh		;651f
	add hl,de			;6522
L_6523:
	call 0004dh		;6523   ; BIOS WRTVRM - Writes data in VRAM
	inc a			;6526
	inc hl			;6527
	call 0004dh		;6528   ; BIOS WRTVRM - Writes data in VRAM
	inc a			;652b
	ret			;652c
L_652D:
	ld a,(0e21eh)		;652d   ; HL = el sitio del cursor (palabra 0x6538 + 2 x 0xE21E)
	ld de,06538h		;6530
	call 044ech		;6533   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;6536
	ret			;6537

; ----------------------------------------------------------------------
; DATOS resto_6538: lo apuntan con el banco puesto p01:6530 (0x6538); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6530 (10 bytes)
;   0x6538..0x6542  (10 bytes)
DATA_resto_6538:
	defb 0e8h,038h,048h,039h,0a8h,039h,008h,03ah,068h,03ah	; 6538  .8H9.9.:h:

; ======================================================================
; CODIGO 0x6542..0x68c8  (902 bytes)
; ======================================================================


L_6542:
	ld hl,011e0h		;6542   ; 0x40 bytes de 0x11E0 a 0xA0 y la barra
	ld bc,00040h		;6545
	ld a,0a0h		;6548
	call 00056h		;654a   ; BIOS FILVRM - Fills VRAM with value
	jr L_6586		;654d
L_654F:
	ld hl,011e0h		;654f   ; a 0xF4 y la barra
	ld bc,00040h		;6552
	ld a,0f4h		;6555
	call 00056h		;6557   ; BIOS FILVRM - Fills VRAM with value
	jr L_6586		;655a
L_655C:
	ld hl,011e0h		;655c   ; a 0xA4 y los caracteres 0x3C a 0x43 en 0x3AD4
	ld bc,00040h		;655f
	ld a,0a4h		;6562
	call 00056h		;6564   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03ad4h		;6567
	call 04f1ah		;656a   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	ld b,008h		;656d
	ld a,03ch		;656f
L_6571:
	exx			;6571
	out (c),a		;6572
	inc a			;6574
	exx			;6575
	djnz L_6571		;6576
L_6578:
	ld hl,03ac1h		;6578   ; la barra de 7 casillas en 0x3AC1
	call 04f1ah		;657b   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	call L_65C9		;657e   ; las casillas (p01:65C9); con 0xE436, nada mas
	ld a,(0e436h)		;6581   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	or a			;6584
	ret nz			;6585
L_6586:
	ld a,(0e436h)		;6586   ; el letrero: con 0xE436, el 0xE436 + 7
	and a			;6589
	jr z,L_6590		;658a
	add a,007h		;658c
	jr L_65A7		;658e
L_6590:
	ld de,0e24dh		;6590   ; sin el, el de la casilla encendida (0xE24D), o el 0 si no la hay o ya no se puede
	ld a,(de)			;6593
	ld b,a			;6594
	or a			;6595
	jr z,L_65A6		;6596
	ld de,0e24fh		;6598   ; C = la casilla 0xE24F + A (0xE250 la primera)
	add a,e			;659b
	ld e,a			;659c
	ld a,(de)			;659d
	ld c,a			;659e
	cp 0ffh		;659f   ; con 0xFF el sprite 0
	jr z,L_65A6		;65a1
	ld a,b			;65a3
	jr L_65A7		;65a4
L_65A6:
	xor a			;65a6
L_65A7:
	ld hl,031e0h		;65a7   ; con el 9 en 0xA000, el letrero A de 0xAF42 (8 caracteres, 64 bytes) en los dibujos 0x31E0 (0x3C-0x43)
	push af			;65aa
	call 04136h		;65ab   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 04f1ah		;65ae   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;65b1
	pop af			;65b2
	ld de,0af42h		;65b3
	call 044ech		;65b6   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;65b9
	ld d,008h		;65ba
L_65BC:
	ld b,008h		;65bc   ; 8 x 8 bytes con outi
L_65BE:
	outi		;65be
	jp nz,L_65BE		;65c0
	dec d			;65c3
	jr nz,L_65BC		;65c4
	jp 04110h		;65c6   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_65C9:
	ld hl,0e250h		;65c9   ; cada casilla, dos caracteres: 0x26 normal, 0x28 encendida
	ld bc,00701h		;65cc
L_65CF:
	ld a,(hl)			;65cf
	inc a			;65d0
	jr nz,L_65E0		;65d1
	ld a,(0e24dh)		;65d3   ; si ya no se puede pedir (0xFF): 0x2A, o 0x2C encendida
	cp c			;65d6
	ld a,02ah		;65d7
	jr nz,L_65EA		;65d9
	ld a,02ch		;65db
	jp L_65EA		;65dd
L_65E0:
	ld a,(0e24dh)		;65e0   ; lee la casilla encendida de la barra de 7 (0 ninguna)
	cp c			;65e3
	ld a,026h		;65e4
	jr nz,L_65EA		;65e6
	ld a,028h		;65e8
L_65EA:
	exx			;65ea   ; el caracter y el siguiente
	out (c),a		;65eb
	exx			;65ed
	inc a			;65ee
	exx			;65ef
	out (c),a		;65f0
	exx			;65f2
	inc c			;65f3   ; la casilla siguiente
	inc hl			;65f4
	djnz L_65CF		;65f5
	ret			;65f7
L_65F8:
	ld a,(0e274h)		;65f8   ; con 0xE274, el sonido 0x42
	or a			;65fb
	ret z			;65fc
	call 04355h		;65fd   ; sonido_42: pide el sonido 0x42
L_6600:
	ld hl,0e24dh		;6600   ; la casilla encendida pasa a la siguiente (de la 7 a la 1)
	ld a,(hl)			;6603
	inc a			;6604   ; + 1
	cp 008h		;6605
	jr c,L_660B		;6607
	ld a,001h		;6609
L_660B:
	ld (hl),a			;660b
	jp L_6578		;660c   ; y se repinta la barra
L_660F:
	ld hl,03b00h		;660f   ; los atributos de sprite de la RAM (0xEB00) a la VRAM (0x3B00)
	call 04f1ah		;6612   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;6615
	ld a,(0e400h)		;6616   ; con 0xE400 = 0xFF, los 0x80 bytes tal cual
	inc a			;6619
	jr z,L_663F		;661a   ; con 0xFF, p01:663F
	ld hl,0e21ah		;661c   ; si no, cada cuadro empieza por otro: 0xE21A + 0x1C (de 4 en 4)
	ld a,(hl)			;661f
	add a,01ch		;6620   ; + 0x1C
	and 07ch		;6622
	ld (hl),a			;6624
	ld e,a			;6625   ; E = el primero; D = 32 sprites
	ld d,020h		;6626
L_6628:
	ld a,e			;6628   ; los 32 sprites, saltando 0x0C bytes (3 sprites) cada vez
	ld hl,0eb00h		;6629   ; apunta a los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)
	add a,l			;662c
	ld l,a			;662d
	ld b,004h		;662e   ; B = 4
L_6630:
	outi		;6630   ; 4 bytes de cada sprite
	jp nz,L_6630		;6632
	ld a,e			;6635   ; el siguiente: 3 sprites mas alla (0x0C)
	add a,00ch		;6636
	and 07ch		;6638
	ld e,a			;663a
	dec d			;663b
	jr nz,L_6628		;663c   ; los 32
	ret			;663e
L_663F:
	ld hl,0eb00h		;663f   ; apunta a los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)
	ld b,080h		;6642   ; 0x80 bytes
L_6644:
	outi		;6644
	jp nz,L_6644		;6646
	ret			;6649
L_664A:
	ld a,(0e241h)		;664a   ; en la fase 4, con el scroll de 0x130 a 0x16F
	cp 004h		;664d
	jr nz,L_668A		;664f
	ld hl,(0e243h)		;6651   ; lee la posicion del scroll (16 bits)
	ld de,00130h		;6654   ; DE = 0x130
	rst 20h			;6657
	jr c,L_668A		;6658
	ld e,070h		;665a   ; y por debajo de 0x170 (E = 0x70)
	rst 20h			;665c
	jr nc,L_668A		;665d
	ld a,(0e203h)		;665f   ; y cada 32 cuadros (bit 5 de la cuenta):
	bit 5,a		;6662
	jr z,L_668A		;6664
	ld hl,03800h		;6666   ; el escenario a la VRAM con los caracteres 0x53-0x95 a 0
	call 04f1ah		;6669   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;666c
	ld hl,0ed00h		;666d   ; apunta a el escenario en la RAM: 0x16 filas de 0x20 caracteres
	ld b,000h		;6670   ; B = 0: 0x100 bytes
	call L_667A		;6672   ; la primera parte
	call L_667A		;6675   ; la segunda
	ld b,0c0h		;6678   ; y 0xC0 mas
L_667A:
	ld a,(hl)			;667a   ; cada byte: de 0x53 a 0x95 sale como 0
	inc hl			;667b
	cp 053h		;667c   ; de 0x53
	jr c,L_6685		;667e
	cp 096h		;6680   ; a 0x95
	jr nc,L_6685		;6682
	xor a			;6684
L_6685:
	out (c),a		;6685
	djnz L_667A		;6687
	ret			;6689
L_668A:
	ld hl,03800h		;668a   ; si no, el escenario de 0xED00 a 0x3800 tal cual: 0x2C0 bytes
	call 04f1ah		;668d   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;6690
	ld hl,0ed00h		;6691   ; apunta a el escenario en la RAM: 0x16 filas de 0x20 caracteres
	ld b,000h		;6694   ; 0x100 + 0x100 + 0xC0
L_6696:
	outi		;6696
	jp nz,L_6696		;6698
L_669B:
	outi		;669b
	jp nz,L_669B		;669d
	ld b,0c0h		;66a0
L_66A2:
	outi		;66a2
	jp nz,L_66A2		;66a4
	ret			;66a7
L_66A8:
	call L_66F3		;66a8   ; borra un rectangulo de B x C del escenario en la posicion HL
	ld e,b			;66ab   ; E = el ancho que cabe
L_66AC:
	ld a,h			;66ac   ; fuera de la pantalla (fila 0xF0 o mas) para
	cp 0f0h		;66ad
	ret nc			;66af
	ld b,e			;66b0   ; B = el ancho
	xor a			;66b1
	ld d,l			;66b2
L_66B3:
	ld (hl),a			;66b3   ; una fila de B ceros y la siguiente
	inc l			;66b4
	djnz L_66B3		;66b5
	ld l,d			;66b7   ; la fila siguiente (+ 0x20)
	ld a,020h		;66b8
	add a,l			;66ba
	ld l,a			;66bb
	jr nc,L_66BF		;66bc
	inc h			;66be
L_66BF:
	dec c			;66bf   ; C filas
	jr nz,L_66AC		;66c0
	ret			;66c2
L_66C3:
	push bc			;66c3   ; copia el dibujo DE (B x C) al escenario en HL, recortado por la derecha
	call L_66F3		;66c4
	pop af			;66c7   ; C' = lo que se salta del dibujo por fila; D' = 0x20 - ancho
	sub b			;66c8
	exx			;66c9
	ld c,a			;66ca
	exx			;66cb
	ld a,020h		;66cc   ; 0x20 - el ancho
	sub b			;66ce
	exx			;66cf
	ld d,a			;66d0
	exx			;66d1
	ld a,c			;66d2   ; B = filas, C = ancho
	ld c,b			;66d3
	ld b,a			;66d4
	ex de,hl			;66d5
L_66D6:
	ld a,d			;66d6   ; cada fila: los caracteres que caben y el resto del dibujo se salta
	cp 0f0h		;66d7
	ret nc			;66d9
	push bc			;66da
	ld b,000h		;66db
	ldir		;66dd   ; el ancho del dibujo
	pop bc			;66df
	exx			;66e0   ; el dibujo salta lo que no cabe
	ld a,c			;66e1
	exx			;66e2
	add a,l			;66e3
	ld l,a			;66e4
	jr nc,L_66E8		;66e5
	inc h			;66e7
L_66E8:
	exx			;66e8   ; y el escenario pasa a la fila siguiente
	ld a,d			;66e9
	exx			;66ea
	add a,e			;66eb
	ld e,a			;66ec
	jr nc,L_66F0		;66ed
	inc d			;66ef
L_66F0:
	djnz L_66D6		;66f0
	ret			;66f2
L_66F3:
	call 05168h		;66f3   ; HL = el sitio en el escenario; B = lo que cabe hasta la columna 0x20
	ld a,l			;66f6   ; la columna + el ancho
	and 01fh		;66f7
	add a,b			;66f9
	sub 020h		;66fa   ; - 0x20: cabe entero (acarreo), nada
	ret c			;66fc
	neg		;66fd   ; si no, B = lo que cabe
	add a,b			;66ff
	ld b,a			;6700
	ret			;6701
L_6702:
	ld a,(0e332h)		;6702   ; el cuadro de la partida: con 0xE332, la entrada p07:601B y nada mas
	and a			;6705
	jp nz,04414h		;6706   ; en_p07_601b: con 7-8-9 llama a la entrada p07:601B y vuelve a 1-2-3
	ld a,(0e3b9h)		;6709   ; con 0xE3B9 = 1, p01:689E
	dec a			;670c
	jp z,L_689E		;670d
	xor a			;6710   ; 0xE380 y 0xE385 a 0 y los sprites a la VRAM
	ld (0e380h),a		;6711
	ld (0e385h),a		;6714
	call L_660F		;6717   ; los sprites a la VRAM (p01:660F)
	call L_67EC		;671a   ; con la pausa (p01:67EC) se queda en p00:550C
	jp nz,0550ch		;671d   ; en pausa, p00:550C (las palabras)
	call 08768h		;6720   ; p02:8768; con 0xE21B, el final de la fase (p01:683A)
	ld a,(0e21bh)		;6723
	and a			;6726
	jp nz,L_683A		;6727   ; la fase acabada (p01:683A)
	call 0416dh		;672a   ; todo lo de cada cuadro, una rutina tras otra
	call 051d9h		;672d   ; p00:51D9
	call L_69D9		;6730   ; el reloj del efecto en pantalla (p01:69D9)
	call 04a72h		;6733   ; p00:4A72
	call L_65F8		;6736   ; con 0xE274, el sonido 0x42 (p01:65F8)
	call 05361h		;6739   ; p00:5361
	call 084eah		;673c   ; el jugador se mueve (p02:84EA)
	call L_7B3E		;673f   ; p01:7B3E
	call L_7AEF		;6742   ; los 9 disparos del jugador (p01:7AEF)
	call L_6A54		;6745   ; el objeto de 0xE9E0 se mueve (p01:6A54)
	call 08340h		;6748   ; las piezas de la fase 2 aparecen (p02:8340)
	call 0837eh		;674b   ; y se mueven (p02:837E)
	call 08e4ah		;674e   ; los disparos de los enemigos se mueven (p02:8E4A)
	call 0894dh		;6751   ; los 12 enemigos (p02:894D)
	call L_6AEF		;6754   ; lo que aparece con el scroll (p01:6AEF)
	call L_6233		;6757   ; las listas de las fases 7 a 9 (p01:6233)
	call L_6EDC		;675a   ; las 8 fichas de 0xE900 (p01:6EDC)
	call L_62A2		;675d   ; la lista de 0xE350 (p01:62A2)
	call L_6FB8		;6760   ; los 4 objetos de 0xEB80 (p01:6FB8)
	call 043e7h		;6763   ; en_p09_bc00: con el 9 en 0xA000 llama a p09:BC00 y vuelve a 1-2-3
	call 09169h		;6766   ; lo de 0xE346 (p02:9169)
	call L_608D		;6769   ; el jefe (p01:608D)
	call L_60A3		;676c   ; sus piezas (p01:60A3)
	call 08174h		;676f   ; los disparos del tipo 4 contra el escenario (p02:8174)
	call 04426h		;6772   ; en_p07_601e: con 7-8-9 llama a la entrada p07:601E y vuelve a 1-2-3
	call 0a682h		;6775   ; los choques: los disparos contra los enemigos (p03:A682)
	call 0a7c7h		;6778   ; contra las fichas de 0xE900 (p03:A7C7)
	call 0ad34h		;677b   ; contra el jefe (p03:AD34)
	call 0ab77h		;677e   ; contra el objeto (p03:AB77)
	call 0a9a9h		;6781   ; la barrera contra los disparos enemigos (p03:A9A9)
	call 0a9f2h		;6784   ; la barrera contra los enemigos (p03:A9F2)
	call 083bfh		;6787   ; el jugador coge una pieza (p02:83BF)
	call 0ac32h		;678a   ; el jugador coge el objeto (p03:AC32)
	call 0a95ah		;678d   ; los disparos enemigos contra el jugador (p03:A95A)
	call 0aa38h		;6790   ; el jugador contra los enemigos (p03:AA38)
	call 043f0h		;6793   ; en_p09_bdb7: con el 9 en 0xA000 llama a p09:BDB7 y vuelve a 1-2-3
	call 05b63h		;6796   ; p00:5B63
	call 082ebh		;6799   ; el jugador contra el escenario (p02:82EB)
	call 08e77h		;679c   ; los disparos enemigos contra el escenario (p02:8E77)
	call 08190h		;679f   ; los del jugador contra el escenario (p02:8190)
	call L_61DE		;67a2   ; el letrero del jefe 3 (p01:61DE)
	call 08049h		;67a5   ; guarda el fondo: los disparos (p02:8049)
	call L_6FF1		;67a8   ; los objetos (p01:6FF1)
	call 08dc2h		;67ab   ; los enemigos (p02:8DC2)
	call L_67D4		;67ae   ; los sprites (p01:67D4)
	call L_664A		;67b1   ; el escenario a la VRAM (p01:664A)
	call 08401h		;67b4   ; borra las piezas (p02:8401)
	call 080aeh		;67b7   ; devuelve el fondo: los disparos (p02:80AE)
	call L_7031		;67ba   ; los objetos (p01:7031)
	call 08e06h		;67bd   ; los enemigos (p02:8E06)
	call 05ae0h		;67c0   ; p00:5AE0
	call 043f9h		;67c3   ; en_p09_bddb: con el 9 en 0xA000 llama a p09:BDDB y vuelve a 1-2-3
	call L_6116		;67c6   ; borra las piezas del jefe (p01:6116)
	ld a,(0e346h)		;67c9   ; con 0xE346, p00:52FE
	or a			;67cc
	call nz,052feh		;67cd
	call 05a49h		;67d0   ; la animacion de caracteres (p00:5A49)
	ret			;67d3
L_67D4:
	call L_706A		;67d4   ; lo que va al final: sprites de 0xE500 y 0xE800, y el resto
	call 05e9eh		;67d7   ; p00:5E9E
	call 05e63h		;67da   ; los disparos enemigos a los sprites (p00:5E63)
	call L_7FFF		;67dd   ; p01:7FFF
	call 08113h		;67e0   ; los disparos en el escenario (p02:8113)
	call L_6AC1		;67e3   ; el sprite del objeto (p01:6AC1)
	call 08431h		;67e6   ; las piezas en el escenario (p02:8431)
	jp 052d3h		;67e9   ; p00:52D3
L_67EC:
	ld a,(0e202h)		;67ec   ; con el bit 6 de 0xE202 (partida en marcha):
	and 040h		;67ef   ; fuera de partida, nada
	ret z			;67f1
	ld a,(0e227h)		;67f2   ; las filas 6 y 7 recien pulsadas con valor 1 (0xE227 y 0xE228)
	dec a			;67f5
	jr nz,L_6832		;67f6   ; si no, p01:6832
	ld a,(0e228h)		;67f8
	dec a			;67fb
	jr nz,L_6832		;67fc
	ld hl,0e22ah		;67fe   ; 0xE22A cambia entre 0 y 1: la pausa
	ld a,(hl)			;6801   ; 0xE22A + 1, & 1
	inc a			;6802
	and 001h		;6803
	ld (hl),a			;6805
	jr nz,L_6823		;6806   ; 1: la pone (p01:6823)
	ld a,(0e305h)		;6808   ; al quitarla, borra el letrero (0x3AE0) y repinta
	and a			;680b
	jr z,L_681E		;680c   ; sin 0xE305, nada mas
	ld hl,03ae0h		;680e
	ld bc,00020h		;6811   ; 0x20 bytes a 0
	xor a			;6814
	call 00056h		;6815   ; BIOS FILVRM - Fills VRAM with value
	call 056a4h		;6818   ; p00:56A4
	call 050eah		;681b   ; el marcador (p00:50EA)
L_681E:
	call 04337h		;681e   ; la orden 0x87 al motor (devuelve el sonido); Z
	xor a			;6821   ; Z
	ret			;6822
L_6823:
	ld hl,03c00h		;6823   ; al ponerla: 0xE305/0xE306 = 0x3C00, la entrada p07:6015 y la orden 0x88
	ld (0e305h),hl		;6826   ; 0xE305 = 0x3C00
	call 0442fh		;6829   ; en_p07_6015: con 7-8-9 llama a la entrada p07:6015 y vuelve a 1-2-3
	call 0433ch		;682c   ; orden_88: la orden 0x88 al motor: guarda los canales 3-4 y calla el SCC (p04:6206)
	or 0ffh		;682f   ; NZ: en pausa
	ret			;6831
L_6832:
	ld a,(0e22ah)		;6832   ; NZ mientras 0xE22A siga a 1
	and a			;6835
	ret z			;6836
	or 0ffh		;6837
	ret			;6839
L_683A:
	ld a,(0e22ch)		;683a   ; la fase acabada: 0xE267 sube 0x100 (0x80 con 0xE22C), hasta 0x0F00
	and a			;683d
	ld de,00100h		;683e
	jr z,L_6846		;6841
	ld de,00080h		;6843
L_6846:
	ld hl,(0e267h)		;6846   ; lee la dificultad (16 bits; el byte alto en 0xE268): sube con cada fase y con algunas casillas, hasta 0x0F00
	add hl,de			;6849
	ld a,h			;684a
	cp 010h		;684b
	jr c,L_6852		;684d
	ld hl,00f00h		;684f
L_6852:
	ld (0e267h),hl		;6852   ; guarda la dificultad (16 bits; el byte alto en 0xE268): sube con cada fase y con algunas casillas, hasta 0x0F00
	ld hl,00000h		;6855   ; el scroll a 0 y 0xE21B = 0
	ld (0e243h),hl		;6858   ; guarda la posicion del scroll (16 bits)
	xor a			;685b
	ld (0e21bh),a		;685c
	ld a,(0e241h)		;685f   ; fases 1 a 5: la siguiente
	cp 006h		;6862
	jr c,L_6894		;6864
	jr nz,L_687B		;6866   ; fase 6: 0xE24A + 1, 0xE215 = 1 y 0xE270-0xE272 a 0
	ld hl,0e24ah		;6868   ; apunta a sube cada vez que se acaba la fase 6
	inc (hl)			;686b
	ld a,001h		;686c
	ld (0e215h),a		;686e
	ld hl,0e270h		;6871
	xor a			;6874
	ld (hl),a			;6875
	inc hl			;6876
	ld (hl),a			;6877
	inc hl			;6878
	ld (hl),a			;6879
	ret			;687a
L_687B:
	ld b,001h		;687b   ; fases 7, 8 y 9: siguen en la 2, la 5 y la 6
	sub 007h		;687d
	jr z,L_6887		;687f
	ld b,004h		;6881
	dec a			;6883
	jr z,L_6887		;6884
	inc b			;6886
L_6887:
	ld a,b			;6887
	ld (0e241h),a		;6888   ; guarda la fase (de 1 a 9)
	ld hl,0e436h		;688b   ; con 0xE436 = 8, a 0
	ld a,(hl)			;688e
	sub 008h		;688f
	jr nz,L_6894		;6891
	ld (hl),a			;6893
L_6894:
	call L_68B1		;6894   ; la fase + 1 y p00:5828
	ld hl,0e241h		;6897   ; apunta a la fase (de 1 a 9)
	inc (hl)			;689a
	jp 05828h		;689b
L_689E:
	call L_68B1		;689e   ; con 0xE3B9 = 1: la misma fase otra vez desde el principio (0xE340 = 0)
	ld hl,00000h		;68a1
	ld (0e243h),hl		;68a4   ; guarda la posicion del scroll (16 bits)
	ld a,l			;68a7
	ld (0e3b9h),a		;68a8
	ld (0e340h),a		;68ab   ; guarda el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	jp 05828h		;68ae
L_68B1:
	ld hl,0eb28h		;68b1   ; los sprites 10 a 31 fuera (0xE0) y 0x2C0 bytes de la tabla de nombres a 0
	ld b,058h		;68b4
L_68B6:
	ld (hl),0e0h		;68b6
	inc hl			;68b8
	djnz L_68B6		;68b9
	call L_660F		;68bb
	xor a			;68be
	ld hl,03800h		;68bf
	ld bc,002c0h		;68c2
	jp 00056h		;68c5   ; BIOS FILVRM - Fills VRAM with value

; ----------------------------------------------------------------------
; DATOS sin_lector_68C8: 14 bytes que acaban en 0xFF, con forma de texto en
;   los codigos de caracter del juego (0x21-0x3A): no los lee ninguna
;   instruccion (ni direccion cargada ni tabla que apunte): SIN LECTOR a la
;   vista; lo leen nadie (14 bytes)
;   0x68c8..0x68d6  (14 bytes)
DATA_sin_lector_68C8:
	defb 00ch,03ah,02ch,02fh,021h,024h,000h,026h,021h,029h,02ch,025h,024h,0ffh	; 68c8  .:,/!$.&!),%$.

; ----------------------------------------------------------------------
; DATOS lista_68D6: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:4C31 (70 bytes)
;   0x68d6..0x691c  (70 bytes)
DATA_lista_68D6:
	defb 088h,038h,01dh,00fh,00dh,01ch,00fh,01eh,000h,010h,01fh,018h,00dh,01eh,013h,019h	; 68d6  .8..............
	defb 018h,0feh,0ech,038h,016h,01ah,017h,00ch,018h,014h,0feh,02ch,039h,00eh,021h,020h	; 68e6  ...8.......,9.!
	defb 00dh,017h,01bh,0feh,06ch,039h,021h,00ch,018h,01ch,005h,00ch,021h,015h,0feh,0ach	; 68f6  ....l9!.....!...
	defb 039h,01eh,00fh,020h,01dh,0feh,0ech,039h,006h,014h,01dh,011h,024h,0feh,02ch,03ah	; 6906  9.. ...9....$.,:
	defb 01bh,011h,024h,011h,019h,0ffh	; 6916

; ----------------------------------------------------------------------
; DATOS lista_691C: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:50ED (19 bytes)
;   0x691c..0x692f  (19 bytes)
DATA_lista_691C:
	defb 0f3h,03ah,030h,031h,0feh,0e1h,03ah,02eh,0feh,0f0h,03ah,032h,032h,0feh,0fdh,03ah	; 691c  .:01..:...:22..:
	defb 032h,032h,0ffh	; 692c

; ----------------------------------------------------------------------
; DATOS resto_692F: lo apuntan con el banco puesto p00:50F3 (0x692F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:50F3 (5 bytes)
;   0x692f..0x6934  (5 bytes)
DATA_resto_692F:
	defb 0e6h,03ah,033h,02fh,0ffh	; 692f

; ----------------------------------------------------------------------
; DATOS lista_6934: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:50FC (5 bytes)
;   0x6934..0x6939  (5 bytes)
DATA_lista_6934:
	defb 0e6h,03ah,034h,02fh,0ffh	; 6934

; ----------------------------------------------------------------------
; DATOS lista_6939: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:54B8 (61 bytes)
;   0x6939..0x6976  (61 bytes)
DATA_lista_6939:
	defb 06ah,038h,093h,015h,019h,018h,00bh,017h,013h,000h,002h,00ah,009h,009h,0feh,06ah	; 6939  j8.............j
	defb 039h,0a0h,000h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,000h,0a0h,0feh,0cbh,039h	; 6949  9..............9
	defb 069h,05bh,068h,000h,032h,040h,06bh,050h,063h,037h,028h,0feh,00ah,03ah,002h,092h	; 6959  i[h.2@kPc7(..:..
	defb 068h,000h,058h,039h,03dh,062h,034h,0cbh,074h,02ch,073h,027h,0ffh	; 6969  h.X9=b4.t,s'.

; ----------------------------------------------------------------------
; DATOS sin_lector_6976: 50 bytes en tres trozos que acaban en 0xFF, con la
;   misma cabecera (xx 3A 0n 92 68 00): no los lee ninguna instruccion (ni
;   direccion cargada ni tabla que apunte): SIN LECTOR a la vista; lo leen
;   nadie (50 bytes)
;   0x6976..0x69a8  (50 bytes)
DATA_sin_lector_6976:
	defb 04ah,03ah,002h,092h,068h,000h,066h,089h,039h,05eh,0aah,05ah,027h,0ffh,08ah,03ah	; 6976  J:..h.f.9^.Z'..:
	defb 003h,092h,068h,000h,058h,039h,03dh,062h,034h,0cbh,074h,02ch,073h,027h,0ffh,0cah	; 6986  ..h.X9=b4.t,s'..
	defb 03ah,003h,092h,068h,000h,0aeh,05dh,0c8h,000h,03dh,05fh,03ah,05fh,047h,046h,05ah	; 6996  :..h..]..=_:_GFZ
	defb 027h,0ffh	; 69a6

; ----------------------------------------------------------------------
; DATOS lista_s_69A8: lista a la VRAM sin destino delante (p00:4F66; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:5509 (3 bytes)
;   0x69a8..0x69ab  (3 bytes)
DATA_lista_s_69A8:
	defb 0d5h,0d6h,0ffh	; 69a8

; ----------------------------------------------------------------------
; DATOS resto_69AB: lo apuntan con el banco puesto p00:4E35 (0x69AB); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4E35 (6 bytes)
;   0x69ab..0x69b1  (6 bytes)
DATA_resto_69AB:
	defb 00fh,039h,002h,092h,053h,0ffh	; 69ab

; ----------------------------------------------------------------------
; DATOS lista_69B1: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); lo leen p00:4E3F (6 bytes)
;   0x69b1..0x69b7  (6 bytes)
DATA_lista_69B1:
	defb 00fh,039h,003h,092h,053h,0ffh	; 69b1

; ----------------------------------------------------------------------
; DATOS lista_69B7: lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro
;   destino; 0xFF acaba); se solapan 2 bloques: (lista_69C3 69C3-69D9); lo
;   leen p00:4D70, p00:4D8F (34 bytes)
;   0x69b7..0x69d9  (34 bytes)
DATA_lista_69B7:
	defb 04dh,039h,03bh,059h,0c8h,047h,000h,043h,0d4h,03ah,05ah,0feh,00ah,039h,032h,05fh	; 69b7  M9.Y.G.C.:Z..92_
	defb 03ch,05fh,000h,054h,034h,08ah,05fh,068h,050h,063h,03fh,027h,0feh,04ah,039h,010h	; 69c7  <_.T4._hPc?'.J9.
	defb 006h,0ffh	; 69d7

; ======================================================================
; CODIGO 0x69d9..0x6a3d  (100 bytes)
; ======================================================================


L_69D9:
	ld a,(0e436h)		;69d9   ; con 0xE436 distinto de 0: el reloj 0xE220 en pantalla
	and a			;69dc
	ret z			;69dd
	ld a,(0e220h)		;69de   ; cuando cambia (copia en 0xE307) y queda por debajo de 5, el sonido 0x26
	ld hl,0e307h		;69e1
	cp (hl)			;69e4
	ld (hl),a			;69e5
	jr z,L_69EE		;69e6
	dec a			;69e8
	cp 004h		;69e9
	call c,042ddh		;69eb   ; sonido_26: pide el sonido 0x26
L_69EE:
	ld hl,03addh		;69ee   ; la cifra en 0x3ADD; a 0, p01:69FB
	ld b,001h		;69f1
	ld de,0e220h		;69f3   ; apunta a el reloj (BCD), que baja cada 0x3C cuadros
	ld a,(de)			;69f6
	and a			;69f7
	jp nz,05141h		;69f8
L_69FB:
	ld hl,0e436h		;69fb   ; 0xE436 = 0; si era 5, p00:4511 y p02:84B7
	ld a,(hl)			;69fe
	ld (hl),000h		;69ff
	cp 005h		;6a01
	jr nz,L_6A0B		;6a03
	call 04511h		;6a05
	call 084b7h		;6a08
L_6A0B:
	xor a			;6a0b   ; borra la cifra (2 bytes de 0x3ADD) y la barra (p01:654F)
	ld bc,00002h		;6a0c
	ld hl,03addh		;6a0f
	call 00056h		;6a12   ; BIOS FILVRM - Fills VRAM with value
	jp L_654F		;6a15
L_6A18:
	ld a,(0e9e0h)		;6a18   ; si 0xE9E0 esta libre, los 15 bytes de 0x6A3D en 0xE9E0
	or a			;6a1b
	ret nz			;6a1c
	push de			;6a1d
	ld hl,06a3dh		;6a1e
	ld de,0e9e0h		;6a21   ; apunta a el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	ld bc,0000fh		;6a24
	ldir		;6a27
	pop de			;6a29
	ld a,e			;6a2a   ; y su posicion: 0xE9E2 = E, 0xE9E4 = D
	ld (0e9e2h),a		;6a2b
	ld a,d			;6a2e
	ld (0e9e4h),a		;6a2f
	ld a,(0e26eh)		;6a32   ; con 0xE26E distinto de 0, 0xE9E0 = 0xE26E y p03:AC27
	and a			;6a35
	ret z			;6a36
	ld (0e9e0h),a		;6a37   ; guarda el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	jp 0ac27h		;6a3a

; ----------------------------------------------------------------------
; DATOS resto_6A3D: lo apuntan con el banco puesto p01:6A1E (0x6A3D), p03:AC27
;   (0x6A4B); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p01:6A1E, p03:AC27 (23 bytes)
;   0x6a3d..0x6a54  (23 bytes)
DATA_resto_6A3D:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,024h,00ah,000h,000h,000h,00ah	; 6a3d  ..........$.....
	defb 00fh,002h,007h,00dh,004h,00ch,008h	; 6a4d

; ======================================================================
; CODIGO 0x6a54..0x6b57  (259 bytes)
; ======================================================================


L_6A54:
	ld a,(0e9e0h)		;6a54   ; cada cuadro, si 0xE9E0 esta en marcha: p01:6A8C
	or a			;6a57   ; sin el objeto, nada
	ret z			;6a58
	call L_6A8C		;6a59
	ld hl,(0e9e1h)		;6a5c   ; 0xE9E1/E9E2 + 0xE9E6; con la parte alta en 0xA5 o mas se acaba
	ld de,(0e9e6h)		;6a5f
	add hl,de			;6a63   ; + su velocidad en y
	ld (0e9e1h),hl		;6a64
	ld a,h			;6a67
	cp 0a5h		;6a68
	jr nc,L_6A87		;6a6a
	ld hl,(0e9e3h)		;6a6c   ; 0xE9E3-0xE9E5 (24 bits) + 0xE9E8 con su signo; al pasar a negativo, se acaba
	ld a,(0e9e5h)		;6a6f
	ld de,(0e9e8h)		;6a72
	ld c,000h		;6a76   ; C = el signo de la velocidad en x
	bit 7,d		;6a78
	jr z,L_6A7D		;6a7a
	dec c			;6a7c
L_6A7D:
	add hl,de			;6a7d   ; 24 bits con signo
	adc a,c			;6a7e
	ld (0e9e5h),a		;6a7f   ; 0xE9E5 = el byte alto
	ld (0e9e3h),hl		;6a82
	and a			;6a85   ; sale si sigue positivo
	ret p			;6a86
L_6A87:
	xor a			;6a87   ; 0xE9E0 = 0: libre
	ld (0e9e0h),a		;6a88   ; guarda el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	ret			;6a8b
L_6A8C:
	ld hl,(0e9e6h)		;6a8c   ; 0xE9E6 se acerca a 0 de 8 en 8
	ld a,l			;6a8f   ; a 0, nada
	or h			;6a90
	jr z,L_6AA9		;6a91
	ld de,00008h		;6a93
	bit 7,h		;6a96   ; negativa: + 8; positiva: - 8
	jr nz,L_6A9D		;6a98
	ld de,0fff8h		;6a9a
L_6A9D:
	ld a,h			;6a9d
	add hl,de			;6a9e
	xor h			;6a9f   ; al cambiar de signo, 0
	jp p,L_6AA6		;6aa0
	ld hl,00000h		;6aa3
L_6AA6:
	ld (0e9e6h),hl		;6aa6
L_6AA9:
	ld hl,(0e9e8h)		;6aa9   ; 0xE9E8 baja 0x20 cada cuadro, sin bajar de -0x300
	ld de,0ffe0h		;6aac   ; - 0x20
	add hl,de			;6aaf
	bit 7,h		;6ab0
	jr z,L_6ABD		;6ab2
	ld de,0fd00h		;6ab4   ; como poco -0x300
	rst 20h			;6ab7
	jr nc,L_6ABD		;6ab8
	ld hl,0fd00h		;6aba
L_6ABD:
	ld (0e9e8h),hl		;6abd
	ret			;6ac0
L_6AC1:
	ld a,(0e9e0h)		;6ac1   ; su sprite (el de 0xEB7C): 0xE9E2, 0xE9E4 y 0xE9EA
	or a			;6ac4   ; sin el objeto, fuera
	jr z,L_6AE9		;6ac5
	ld a,(0e9e5h)		;6ac7
	and a			;6aca   ; con 0xE9E5, fuera
	jr nz,L_6AE9		;6acb
	ld hl,0e9e2h		;6acd
	ld de,0eb7ch		;6ad0
	ldi		;6ad3   ; su y (0xE9E2)
	inc l			;6ad5
	ldi		;6ad6   ; su x (0xE9E4)
	ld bc,00005h		;6ad8
	add hl,bc			;6adb   ; 5 mas alla: 0xE9EA, el dibujo
	ldi		;6adc
	ld a,(0e203h)		;6ade   ; el color de 0xE9EB, o 0 con el bit 2 de la cuenta (4 cuadros de cada 8): parpadea
	and 004h		;6ae1
	ld a,(hl)			;6ae3
	jr z,L_6AE7		;6ae4
	xor a			;6ae6
L_6AE7:
	ld (de),a			;6ae7
	ret			;6ae8
L_6AE9:
	ld a,0e0h		;6ae9   ; sin 0xE9E0 (o con 0xE9E5): el sprite fuera
	ld (0eb7ch),a		;6aeb
	ret			;6aee
L_6AEF:
	ld a,(0e436h)		;6aef   ; cada cuadro, salvo con 0xE436 = 3: apariciones por scroll y lo de detras
	cp 003h		;6af2
	ret z			;6af4
	call 05f4bh		;6af5   ; p00:5F4B
	call L_6DF9		;6af8   ; los de la fase 5 (p01:6DF9)
	call L_6CD6		;6afb   ; la lista de la fase (p01:6CD6)
	call L_6B16		;6afe   ; mientras 0xE8C6 cuente, nada mas
	ret nz			;6b01
	call L_6B8C		;6b02   ; p01:6B8C
	ld a,(0e8c8h)		;6b05   ; sin 0xE8C8, y con 0xE8C5 si p01:6B66 lo deja: p01:6B28
	and a			;6b08
	ret nz			;6b09   ; con una tanda en marcha, nada
	ld a,(0e8c5h)		;6b0a
	and a			;6b0d
	jr z,L_6B28		;6b0e   ; sin 0xE8C5, p01:6B28
	call L_6B66		;6b10
	ret nc			;6b13   ; no deja, nada
	jr L_6B28		;6b14
L_6B16:
	ld hl,0e8c6h		;6b16   ; 0xE8C6 cuenta hacia atras: NZ mientras no llegue a 0
	ld a,(hl)			;6b19
	and a			;6b1a
	jr z,L_6B21		;6b1b
	dec (hl)			;6b1d   ; 0xE8C6 - 1
	or 0ffh		;6b1e
	ret			;6b20
L_6B21:
	ld a,(0e340h)		;6b21   ; llegado a 0: Z si 0xE340 es 0
	and a			;6b24
	ret nz			;6b25
	xor a			;6b26   ; Z
	ret			;6b27
L_6B28:
	ld a,(0e3e0h)		;6b28   ; sin 0xE3E0: el byte del tramo de scroll de la tabla de 0xBB86 (con 14-15)
	and a			;6b2b
	ret nz			;6b2c   ; con 0xE3E0, nada
	call 0412ch		;6b2d   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	ld hl,0bb86h		;6b30   ; la tabla 0xBB86
	call L_6B72		;6b33
	call 04110h		;6b36   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	push af			;6b39   ; la cifra alta: la entrada de la tabla de detras (p01:6B52)
	rra			;6b3a   ; / 16
	rra			;6b3b
	rra			;6b3c
	rra			;6b3d
	and 00fh		;6b3e
	call L_6B52		;6b40
	pop bc			;6b43
	ld a,(0e22ch)		;6b44   ; y la baja, solo sin 0xE22C y con 0xE268 de 0x0C en adelante
	and a			;6b47
	ret nz			;6b48
	ld a,(0e268h)		;6b49   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 00ch		;6b4c
	ret c			;6b4e   ; con dificultad por debajo de 0x0C, nada
	ld a,b			;6b4f   ; la cifra baja
	and 00fh		;6b50
L_6B52:
	dec a			;6b52   ; 0: nada; 1 en adelante, la entrada A - 1 de la tabla de detras
	ret m			;6b53
	call 0408fh		;6b54   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_6B57: 7 destinos del despachador p00:408F (call en p01:6B54, el
;   indice en A): 6D4D, 6D44, 6B65, 6D8D, 6B65, 6DCC, 6EB4; lo leen p01:6B54
;   (14 bytes)
;   0x6b57..0x6b65  (14 bytes)
DATA_tabla_6B57:
	defw 06d4dh,06d44h,06b65h,06d8dh,06b65h,06dcch,06eb4h	; 6b57

; ======================================================================
; CODIGO 0x6b65..0x6cac  (327 bytes)
; ======================================================================


L_6B65:
	ret			;6b65
L_6B66:
	ld hl,0e8c7h		;6b66   ; acarreo si 0x0B - 0xE8C7 es menor que 0xE8CA
	ld a,00bh		;6b69   ; 0x0B - 0xE8C7 (las que hay en uso)
	sub (hl)			;6b6b
	ld hl,0e8cah		;6b6c
	cp (hl)			;6b6f   ; menos de 0xE8CA: acarreo
	ccf			;6b70
	ret			;6b71
L_6B72:
	ld a,(0e241h)		;6b72   ; A = el byte de la tabla de la fase (palabra HL + 2 x fase) que toca al scroll: (scroll / 32) & 31
	call 044f3h		;6b75   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld hl,(0e243h)		;6b78   ; lee la posicion del scroll (16 bits)
	ld a,l			;6b7b   ; el scroll / 32 (16 bits)
	rr h		;6b7c
	rra			;6b7e
	rr h		;6b7f
	rra			;6b81
	rra			;6b82
	rra			;6b83
	rra			;6b84
	and 01fh		;6b85   ; & 31
	call 0408ah		;6b87   ; de_mas_a: DE = DE + A
	ld a,(de)			;6b8a   ; A = el byte
	ret			;6b8b
L_6B8C:
	ld hl,0e8c8h		;6b8c   ; 0xE8C8: 0 p01:6BE0; 1 p01:6BD8; otro, cuenta 0xE8C9
	ld a,(hl)			;6b8f
	and a			;6b90
	jr z,L_6BE0		;6b91
	dec a			;6b93   ; 1: p01:6BD8
	jr z,L_6BD8		;6b94
	inc l			;6b96   ; 0xE8C9 baja
	dec (hl)			;6b97
	ret nz			;6b98
	ld a,(0e8cbh)		;6b99   ; 0xE8C9 = 8 cuadros entre una y otra (4 con el tipo 1 sin 0xE22C)
	ld a,(0e8cbh)		;6b9c
	cp 001h		;6b9f   ; el tipo 1
	ld c,008h		;6ba1
	jr nz,L_6BAD		;6ba3
	ld a,(0e22ch)		;6ba5
	and a			;6ba8
	jr nz,L_6BAD		;6ba9
	ld c,004h		;6bab
L_6BAD:
	ld (hl),c			;6bad   ; 0xE8C9 = C
	inc l			;6bae   ; 0xE8CA cuenta cuantas quedan; al acabar, 0xE8C8 = 0
	dec (hl)			;6baf   ; 0xE8CA - 1; a 0, 0xE8C8 = 0
	jr nz,L_6BB6		;6bb0
	dec l			;6bb2
	dec l			;6bb3
	ld (hl),000h		;6bb4
L_6BB6:
	ld a,(0e8cdh)		;6bb6   ; crea una del tipo 0xE8CB en la y de 0xE8CD (x 0xF8, o 0xF0 con el tipo 1)
	ld e,a			;6bb9   ; E = la y
	ld a,(0e8cbh)		;6bba
	cp 001h		;6bbd
	ld d,0f8h		;6bbf   ; D = 0xF8 (0xF0 el tipo 1)
	jr nz,L_6BC5		;6bc1
	ld d,0f0h		;6bc3
L_6BC5:
	ld c,000h		;6bc5   ; p02:8B28 la crea
	call 08b28h		;6bc7   ; la crea (p02:8B28)
	ld a,(0e8c5h)		;6bca   ; sin 0xE8C5, 0xE8CA + 1 y 0xE8C8 = 1
	and a			;6bcd
	ret nz			;6bce   ; con 0xE8C5, nada mas
	ld hl,0e8cah		;6bcf   ; 0xE8CA + 1 y 0xE8C8 = 1
	inc (hl)			;6bd2   ; 0xE8CA + 1
	dec l			;6bd3
	dec l			;6bd4
	ld (hl),001h		;6bd5   ; 0xE8C8 = 1
	ret			;6bd7
L_6BD8:
	ld a,(0e8c7h)		;6bd8   ; 0xE8C7 + 1, hasta 7
	cp 007h		;6bdb   ; hasta 7
	ret nc			;6bdd
	inc (hl)			;6bde   ; 0xE8C8 + 1
	ret			;6bdf
L_6BE0:
	ld a,(0e3e6h)		;6be0   ; con 0xE3E6, una vez cada 64 cuadros; si no, solo con 0xE320
	and a			;6be3
	jr nz,L_6BED		;6be4   ; con 0xE3E6, p01:6BED
	ld a,(0e320h)		;6be6   ; lee 1 si el scroll avanzo este cuadro
	and a			;6be9
	ret z			;6bea
	jr L_6BF5		;6beb   ; con el scroll, p01:6BF5
L_6BED:
	ld hl,0e8fah		;6bed
	ld a,(hl)			;6bf0
	inc (hl)			;6bf1   ; 0xE8FA + 1
	and 03fh		;6bf2   ; cada 64
	ret nz			;6bf4
L_6BF5:
	call 0412ch		;6bf5   ; con 14-15, el byte de 0xBD18 del tramo de scroll (0: nada)
	ld hl,0bd18h		;6bf8   ; la tabla 0xBD18
	call L_6B72		;6bfb
	and a			;6bfe   ; 0: nada
	jp z,04110h		;6bff   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	cp 004h		;6c02   ; cada cuantos pasos de scroll: 0x0F con el tipo 4; 7 antes de 0x80
	ld b,00fh		;6c04   ; B = 0x0F con el tipo 4
	jr z,L_6C24		;6c06
	exx			;6c08
	ld hl,(0e243h)		;6c09   ; lee la posicion del scroll (16 bits)
	ld de,00080h		;6c0c   ; antes de 0x80, B = 7
	rst 20h			;6c0f
	exx			;6c10
	ld b,007h		;6c11
	jr c,L_6C24		;6c13
	ld a,(0e268h)		;6c15   ; si no, segun la dificultad: 0x0F de 0x0A en adelante, 0x1F por debajo de 4
	cp 00ah		;6c18
	jr nc,L_6C24		;6c1a   ; de 0x0A en adelante, 0x0F
	cp 004h		;6c1c   ; por debajo de 4, 0x1F; si no, 0x0F
	ld b,01fh		;6c1e
	jr c,L_6C24		;6c20
	ld b,00fh		;6c22
L_6C24:
	ld a,(0e243h)		;6c24   ; solo cuando el scroll + 1 cae justo en ese paso
	inc a			;6c27   ; scroll + 1 & B
	and b			;6c28
	jp nz,04110h		;6c29   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld hl,00101h		;6c2c   ; 0xE8C8/0xE8C9 = 1 y 0xE8CE + 1 (sin pasar por 0)
	ld (0e8c8h),hl		;6c2f   ; 0xE8C8 = 1, 0xE8C9 = 1
	ld hl,0e8ceh		;6c32
	ld a,(hl)			;6c35   ; 0xE8CE + 1
	inc a			;6c36
	jr nz,L_6C3A		;6c37
	inc a			;6c39   ; sin pasar por 0
L_6C3A:
	ld (hl),a			;6c3a
	ld a,(de)			;6c3b   ; 0xE8CB = el tipo del byte
	ld (0e8cbh),a		;6c3c   ; 0xE8CB = el tipo
	call 04110h		;6c3f   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	call L_6C74		;6c42   ; la y (p01:6C74) en 0xE8CD
	ld (0e8cdh),a		;6c45   ; 0xE8CD = la y
	ld a,(0e8cbh)		;6c48   ; cuantas: 6 del tipo 1, 3 del tipo 4, 2 de los demas
	cp 001h		;6c4b   ; el tipo 1: 6
	ld b,006h		;6c4d
	jr z,L_6C59		;6c4f
	ld b,003h		;6c51
	cp 004h		;6c53   ; el tipo 4: 3
	jr z,L_6C59		;6c55
	ld b,002h		;6c57   ; los demas: 2
L_6C59:
	ld a,b			;6c59
	ld (0e8cah),a		;6c5a   ; 0xE8CA = cuantas
	xor a			;6c5d   ; un hueco en 0xE390 (fichas de 3); si no lo hay, nada
	call L_6CBC		;6c5e
	jr nc,L_6C68		;6c61
	xor a			;6c63   ; sin hueco: 0xE8C8 = 0
	ld (0e8c8h),a		;6c64
	ret			;6c67
L_6C68:
	ld a,(0e8ceh)		;6c68   ; [0xE8CE][cuantas][cuantas] en el hueco
	ld (hl),a			;6c6b   ; [0xE8CE]
	inc l			;6c6c
	ld a,(0e8cah)		;6c6d
	ld (hl),a			;6c70   ; [cuantas][cuantas]
	inc l			;6c71
	ld (hl),a			;6c72
	ret			;6c73
L_6C74:
	ld hl,0e8dbh		;6c74   ; la y segun el tipo: 0x98 el 4; 0x30/0x70 el 7; 0x18/0x88 los demas (alternando)
	inc (hl)			;6c77   ; 0xE8DB + 1
	ld a,(0e8cbh)		;6c78
	cp 004h		;6c7b   ; el tipo 4: p01:6C8C
	jr z,L_6C8C		;6c7d
	cp 007h		;6c7f   ; el 7: p01:6C8F
	jr z,L_6C8F		;6c81
	ld a,(hl)			;6c83   ; alterna con el bit 0 de 0xE8DB
	and 001h		;6c84
	ld a,018h		;6c86   ; 0x18 con el par
	ret z			;6c88
	ld a,088h		;6c89   ; 0x88 una de cada dos
	ret			;6c8b
L_6C8C:
	ld a,098h		;6c8c   ; 0x98
	ret			;6c8e
L_6C8F:
	ld a,(hl)			;6c8f   ; el tipo 7: 0x30 o 0x70
	and 001h		;6c90
	ld a,030h		;6c92   ; 0x30 con el par, 0x70 con el impar
	ret z			;6c94
	ld a,070h		;6c95
	ret			;6c97
L_6C98:
	exx			;6c98   ; C = el byte 0x6CAC + (0xE8CF & 0x0F), y 0xE8CF + 1
	ld hl,06cach		;6c99
	exx			;6c9c
	ld hl,0e8cfh		;6c9d
	ld a,(hl)			;6ca0
	and 00fh		;6ca1
	inc (hl)			;6ca3
	exx			;6ca4
	call 04085h		;6ca5   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;6ca8   ; C = ese byte
	exx			;6ca9
	ld c,a			;6caa
	ret			;6cab

; ----------------------------------------------------------------------
; DATOS resto_6CAC: lo apuntan con el banco puesto p01:6C99 (0x6CAC); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6C99 (16 bytes)
;   0x6cac..0x6cbc  (16 bytes)
DATA_resto_6CAC:
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,002h	; 6cac  ................

; ======================================================================
; CODIGO 0x6cbc..0x6d85  (201 bytes)
; ======================================================================


L_6CBC:
	ld hl,0e390h		;6cbc   ; busca A en las 4 fichas de 3 bytes de 0xE390; acarreo si no esta
	ld b,004h		;6cbf
L_6CC1:
	cp (hl)			;6cc1   ; A en el byte de la ficha: Z si esta
	ret z			;6cc2
	inc l			;6cc3   ; la siguiente, 3 bytes mas alla
	inc l			;6cc4
	inc l			;6cc5
	djnz L_6CC1		;6cc6
	scf			;6cc8   ; no esta: acarreo
	ret			;6cc9
L_6CCA:
	call L_6CE6		;6cca   ; todas las fichas de la lista de p01:6CE6 (0xE8E5) que ya tocan
	jr z,L_6CCA		;6ccd   ; creada: la siguiente
	ret c			;6ccf   ; aun no llega: para
	ld hl,0e8e5h		;6cd0   ; pasada: la salta (0xE8E5 + 1)
	inc (hl)			;6cd3
	jr L_6CCA		;6cd4
L_6CD6:
	ld a,(0e320h)		;6cd6   ; con 0xE320, lo mismo con 0xF004 = 0xF8
	and a			;6cd9   ; sin scroll, nada
	ret z			;6cda
	ld a,0f8h		;6cdb   ; 0xF004 = 0xF8 (la x)
	ld (0f004h),a		;6cdd
L_6CE0:
	call L_6CE6		;6ce0   ; cada una que ya toca
	jr z,L_6CE0		;6ce3
	ret			;6ce5
L_6CE6:
	call 0412ch		;6ce6   ; con 14-15, la ficha 0xE8E5 de 0xBC00 + 2 x (fase - 1)
	ld a,(0e8e5h)		;6ce9   ; la ficha 0xE8E5 de la lista
	ld de,0bc00h		;6cec   ; 0xBC00 (con 14-15)
	call L_6D19		;6cef
	call 04110h		;6cf2   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ret nz			;6cf5
	ld hl,0e8e5h		;6cf6   ; llega: 0xE8E5 + 1 y, si p01:6B66 lo deja, la crea
	inc (hl)			;6cf9
	ex af,af'			;6cfa
	call L_6B66		;6cfb
	ret nc			;6cfe
	ex af,af'			;6cff
	ld e,b			;6d00   ; la y = B, D = 0xF004, C = los bits 6-7 del tipo y A = sus 6 bits bajos
	srl a		;6d01
	srl a		;6d03
	ld b,a			;6d05
	ld a,(0f004h)		;6d06   ; D = 0xF004 (la x)
	ld d,a			;6d09
	ld a,c			;6d0a
	ld l,a			;6d0b
	rlca			;6d0c
	rlca			;6d0d
	and 003h		;6d0e
	ld c,a			;6d10
	ld a,l			;6d11
	and 03fh		;6d12
	call 08b28h		;6d14   ; la crea (p02:8B28)
	xor a			;6d17   ; sin acarreo
	ret			;6d18
L_6D19:
	push af			;6d19   ; la ficha A (4 bytes) de la lista; 0xFF 0xFF acaba (acarreo)
	ld a,(0e241h)		;6d1a   ; lee la fase (de 1 a 9)
	dec a			;6d1d
	call 044ech		;6d1e   ; palabra_de_de: DE = la palabra DE + 2 x A
	pop af			;6d21
	add a,a			;6d22   ; A x 4
	add a,a			;6d23
	call 0408ah		;6d24   ; de_mas_a: DE = DE + A
	ex de,hl			;6d27   ; HL = la ficha A
	ld e,(hl)			;6d28
	inc hl			;6d29
	ld a,(hl)			;6d2a
	cp e			;6d2b   ; 0xFF 0xFF: acarreo
	jr nz,L_6D35		;6d2c
	cp 0ffh		;6d2e
	jr nz,L_6D35		;6d30
	or a			;6d32
	scf			;6d33
	ret			;6d34
L_6D35:
	and 003h		;6d35   ; DE = la posicion (dos bits altos en el segundo byte), C y B los otros dos
	ld d,a			;6d37
	ld a,(hl)			;6d38
	inc hl			;6d39
	ld c,(hl)			;6d3a
	inc hl			;6d3b
	ld b,(hl)			;6d3c
	ld hl,(0e243h)		;6d3d   ; y la compara con el scroll
	and a			;6d40
	sbc hl,de		;6d41   ; el scroll menos su posicion
	ret			;6d43
L_6D44:
	ld a,008h		;6d44   ; cada 0x68 - 4 x dificultad cuadros, una del tipo 8 (0xE8F8)
	ld b,068h		;6d46   ; B = 0x68
	ld hl,0e8f8h		;6d48   ; su cuenta en 0xE8F8
	jr L_6D54		;6d4b
L_6D4D:
	ld a,003h		;6d4d   ; cada 0x70 - 4 x dificultad, una del tipo 3 (0xE8E2)
	ld b,070h		;6d4f   ; B = 0x70
	ld hl,0e8e2h		;6d51   ; su cuenta en 0xE8E2
L_6D54:
	ld (0f000h),a		;6d54   ; 0xF000 = el tipo
	ld a,(hl)			;6d57   ; sin cuenta, la pone en marcha: 8 veces, empezando enseguida
	and a			;6d58
	jr z,L_6D7F		;6d59
	inc l			;6d5b
	dec (hl)			;6d5c   ; la espera (el byte siguiente) baja
	ret nz			;6d5d
	ld a,(0e268h)		;6d5e   ; la espera: 4 x dificultad - B, en negativo
	add a,a			;6d61
	add a,a			;6d62
	sub b			;6d63
	neg		;6d64
	ld (hl),a			;6d66   ; la espera
	dec l			;6d67
	dec (hl)			;6d68   ; y la y del byte 0x6D85 + (vez & 7)
	ld a,(hl)			;6d69
	and 007h		;6d6a
	ld b,a			;6d6c   ; B = la vez & 7
	ld hl,06d85h		;6d6d
	call 04085h		;6d70   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;6d73
	ld d,000h		;6d74   ; D = 0
	call L_6C98		;6d76   ; C (p01:6C98)
	ld a,(0f000h)		;6d79   ; A = el tipo
	jp 08b28h		;6d7c   ; la crea (p02:8B28)
L_6D7F:
	ld (hl),008h		;6d7f   ; 8 veces y 1 cuadro de espera
	inc l			;6d81
	ld (hl),001h		;6d82   ; 1 cuadro
	ret			;6d84

; ----------------------------------------------------------------------
; DATOS resto_6D85: lo apuntan con el banco puesto p01:6D6D (0x6D85); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6D6D (8 bytes)
;   0x6d85..0x6d8d  (8 bytes)
DATA_resto_6D85:
	defb 008h,090h,008h,008h,090h,008h,090h,090h	; 6d85  ........

; ======================================================================
; CODIGO 0x6d8d..0x6dc4  (55 bytes)
; ======================================================================


L_6D8D:
	ld hl,0e8eah		;6d8d   ; cada 0x70 - 4 x dificultad cuadros, una del tipo 0x0A
	ld a,(hl)			;6d90
	and a			;6d91
	jr z,L_6D96		;6d92
	dec (hl)			;6d94   ; la espera; al acabar, otra
	ret nz			;6d95
L_6D96:
	ld a,(0e268h)		;6d96   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;6d99
	add a,a			;6d9a
	sub 070h		;6d9b
	neg		;6d9d
	ld (hl),a			;6d9f   ; la espera
	inc l			;6da0
	inc (hl)			;6da1   ; la vez + 1
	ld a,(hl)			;6da2   ; la y de 0x6DC4 + (vez & 7); con el bit 4 y dificultad de 8 en adelante, x = 0
	and 007h		;6da3
	ld hl,06dc4h		;6da5
	call 04085h		;6da8   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;6dab   ; E = la y
	ld a,e			;6dac
	and 010h		;6dad   ; con el bit 4
	ld d,0f8h		;6daf   ; D = 0xF8 (la x)
	jr z,L_6DBC		;6db1
	ld a,(0e268h)		;6db3   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;6db6
	jr c,L_6DBC		;6db8
	ld d,000h		;6dba   ; D = 0
L_6DBC:
	call L_6C98		;6dbc   ; C (p01:6C98)
	ld a,00ah		;6dbf   ; el tipo 0x0A (p02:8B28)
	jp 08b28h		;6dc1

; ----------------------------------------------------------------------
; DATOS resto_6DC4: lo apuntan con el banco puesto p01:6DA5 (0x6DC4), p01:6ECC
;   (0x6DC4); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p01:6DA5, p01:6ECC (8 bytes)
;   0x6dc4..0x6dcc  (8 bytes)
DATA_resto_6DC4:
	defb 040h,090h,030h,080h,060h,020h,070h,050h	; 6dc4  @.0.` pP

; ======================================================================
; CODIGO 0x6dcc..0x6df5  (41 bytes)
; ======================================================================


L_6DCC:
	ld hl,0e8eeh		;6dcc   ; cada 0x4C - 4 x dificultad cuadros, una del tipo 0x18 (y de 0x6DF5)
	ld a,(hl)			;6dcf
	and a			;6dd0
	jr z,L_6DD5		;6dd1
	dec (hl)			;6dd3   ; la espera; al acabar, otra
	ret nz			;6dd4
L_6DD5:
	ld a,(0e268h)		;6dd5   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;6dd8
	add a,a			;6dd9
	sub 04ch		;6dda
	neg		;6ddc
	ld (hl),a			;6dde   ; la espera
	inc l			;6ddf
	ld a,(hl)			;6de0
	inc (hl)			;6de1   ; la vez + 1
	and 003h		;6de2   ; de 4 en 4
	ld hl,06df5h		;6de4
	call 044fch		;6de7   ; byte_de_hl: A = el byte HL + A
	ld e,a			;6dea   ; E = la y
	ld d,0f8h		;6deb   ; D = 0xF8 (la x)
	call L_6C98		;6ded   ; C (p01:6C98)
	ld a,018h		;6df0   ; el tipo 0x18 (p02:8B28)
	jp 08b28h		;6df2

; ----------------------------------------------------------------------
; DATOS resto_6DF5: lo apuntan con el banco puesto p01:6DE4 (0x6DF5); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6DE4 (4 bytes)
;   0x6df5..0x6df9  (4 bytes)
DATA_resto_6DF5:
	defb 048h,028h,088h,068h	; 6df5

; ======================================================================
; CODIGO 0x6df9..0x6eaa  (177 bytes)
; ======================================================================


L_6DF9:
	ld a,(0e241h)		;6df9   ; solo en la fase 5 y con 0xE244 distinto de 0; C = 0xE243
	cp 005h		;6dfc   ; solo en la fase 5
	ret nz			;6dfe
	ld hl,0e244h		;6dff
	ld a,(hl)			;6e02   ; con el scroll alto a 0, nada
	and a			;6e03
	ret z			;6e04
	dec hl			;6e05
	ld c,(hl)			;6e06   ; C = el scroll bajo (0xE243)
	ld hl,0e8f0h		;6e07   ; 0xE8F0 cuenta la espera
	ld a,(hl)			;6e0a
	and a			;6e0b
	jr z,L_6E10		;6e0c
	dec (hl)			;6e0e   ; mientras, nada
	ret			;6e0f
L_6E10:
	ld hl,0e8f4h		;6e10   ; 0xE8F4-0xE8F7 a 0 y mira los 10 bytes de 0x6EAA
	xor a			;6e13
	ld (hl),a			;6e14
	inc l			;6e15
	ld (hl),a			;6e16
	inc l			;6e17
	ld (hl),a			;6e18
	inc l			;6e19
	ld (hl),a			;6e1a
	ld hl,06eaah		;6e1b   ; HL = los 10 bytes de 0x6EAA
	ld b,00ah		;6e1e
	ld d,000h		;6e20   ; D = cuantos se apuntan
L_6E22:
	ld a,(hl)			;6e22   ; los que quedan cerca (a menos de 0x1C) se apuntan en 0xE8F4 (D cuantos)
	and 0feh		;6e23   ; su columna (par) menos el scroll + 2, en negativo
	sub c			;6e25
	add a,002h		;6e26
	neg		;6e28
	cp 01ch		;6e2a   ; a menos de 0x1C: se apunta (p01:6EA0)
	push hl			;6e2c
	push bc			;6e2d
	call c,L_6EA0		;6e2e
	pop bc			;6e31
	pop hl			;6e32
	inc hl			;6e33   ; el siguiente
	djnz L_6E22		;6e34
	ld a,d			;6e36   ; sin ninguno, nada
	and a			;6e37
	ret z			;6e38
	ld hl,0e8f0h		;6e39   ; la espera: 0x2E - 2 x dificultad (el doble si solo hay uno)
	ld a,(0e268h)		;6e3c   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;6e3f
	sub 02eh		;6e40   ; 0x2E - 2 x dificultad
	neg		;6e42
	ld b,a			;6e44
	ld a,d			;6e45   ; con 2 o mas, igual; con uno, el doble
	cp 002h		;6e46
	jr nc,L_6E4C		;6e48
	sla b		;6e4a
L_6E4C:
	ld (hl),b			;6e4c   ; la espera en 0xE8F0
	inc hl			;6e4d
	inc (hl)			;6e4e   ; 0xE8F1 + 1
	ld hl,0e8e6h		;6e4f   ; 0xE8E6 elige uno de ellos por turno
	inc (hl)			;6e52   ; + 1, de 0 a D - 1
	ld a,(hl)			;6e53
	cp d			;6e54
	jr c,L_6E58		;6e55
	xor a			;6e57
L_6E58:
	ld (hl),a			;6e58   ; 0xE8E6 = el elegido
	ld hl,0e8f4h		;6e59   ; el apuntado 0xE8F4 + elegido
	add a,l			;6e5c
	ld l,a			;6e5d
	ld a,(hl)			;6e5e   ; su posicion respecto al scroll, x 8: la x (D)
	and 0feh		;6e5f
	sub c			;6e61
	neg		;6e62
	sub 020h		;6e64   ; respecto a 0x20 columnas
	neg		;6e66
	add a,a			;6e68   ; x 8
	add a,a			;6e69
	add a,a			;6e6a
	ld d,a			;6e6b
	ld a,(hl)			;6e6c   ; el bit 0 elige la y (E = 0x28 arriba u 0x88 abajo) y B
	rra			;6e6d
	ld e,028h		;6e6e   ; E = 0x28 y B = 2 con el bit 0; E = 0x88 y B = 0 sin el
	ld b,002h		;6e70
	jr c,L_6E78		;6e72
	ld e,088h		;6e74
	ld b,000h		;6e76
L_6E78:
	ld a,(0e406h)		;6e78   ; por debajo de 0xE406, B + 1
	cp d			;6e7b   ; con el jugador en D o a su derecha, B + 1
	jr c,L_6E7F		;6e7c
	inc b			;6e7e
L_6E7F:
	call L_6C98		;6e7f   ; C (p01:6C98)
	ld a,019h		;6e82   ; dos del tipo 0x19
	push de			;6e84
	push bc			;6e85
	call 08b28h		;6e86   ; el primero del tipo 0x19 (p02:8B28)
	pop bc			;6e89
	pop de			;6e8a
	bit 1,b		;6e8b   ; la segunda, con B = 4 o 5
	ld b,004h		;6e8d   ; B = 4 (5 con el bit 1 de B)
	jr z,L_6E92		;6e8f
	inc b			;6e91
L_6E92:
	ld a,(0e8f1h)		;6e92   ; C = 0 con 0xE8F1 impar, 1 si no
	rra			;6e95
	ld c,000h		;6e96
	jr c,L_6E9B		;6e98
	inc c			;6e9a
L_6E9B:
	ld a,019h		;6e9b   ; el segundo del tipo 0x19
	jp 08b28h		;6e9d
L_6EA0:
	ld e,(hl)			;6ea0   ; apunta E en 0xE8F4 + D
	ld hl,0e8f4h		;6ea1   ; en 0xE8F4 + D
	ld a,d			;6ea4
	add a,l			;6ea5
	ld l,a			;6ea6
	ld (hl),e			;6ea7
	inc d			;6ea8   ; D + 1
	ret			;6ea9

; ----------------------------------------------------------------------
; DATOS resto_6EAA: lo apuntan con el banco puesto p01:6E1B (0x6EAA); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6E1B (10 bytes)
;   0x6eaa..0x6eb4  (10 bytes)
DATA_resto_6EAA:
	defb 00ch,025h,02ch,038h,041h,070h,080h,089h,090h,099h	; 6eaa  .%,8Ap....

; ======================================================================
; CODIGO 0x6eb4..0x6f9c  (232 bytes)
; ======================================================================


L_6EB4:
	ld hl,0e8f2h		;6eb4   ; cada 0x28 - 2 x dificultad cuadros, una del tipo 0x1B (y de 0x6DC4)
	ld a,(hl)			;6eb7
	and a			;6eb8   ; la espera; al acabar, otra
	jr z,L_6EBD		;6eb9
	dec (hl)			;6ebb
	ret nz			;6ebc
L_6EBD:
	ld a,(0e268h)		;6ebd   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;6ec0
	sub 028h		;6ec1
	neg		;6ec3
	ld (hl),a			;6ec5   ; la espera
	inc l			;6ec6
	ld a,(hl)			;6ec7   ; la vez y + 1
	inc (hl)			;6ec8
	ld b,a			;6ec9
	and 007h		;6eca   ; & 7: la y de 0x6DC4
	ld hl,06dc4h		;6ecc
	call 04085h		;6ecf   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;6ed2
	ld d,0f8h		;6ed3   ; D = 0xF8 (la x), C = 0
	ld c,000h		;6ed5
	ld a,01bh		;6ed7   ; el tipo 0x1B (p02:8B28)
	jp 08b28h		;6ed9
L_6EDC:
	ld a,(0e241h)		;6edc   ; en la fase 6, antes p01:6F6C
	cp 006h		;6edf
	call z,L_6F6C		;6ee1
	ld ix,0e900h		;6ee4   ; las 8 fichas de 0xE900 con algo dentro
	ld b,008h		;6ee8   ; B = 8
L_6EEA:
	ld a,(ix+000h)		;6eea   ; lee el tipo de la ficha (0: libre)
	or a			;6eed
	jr z,L_6EFA		;6eee   ; libre: la siguiente
	call L_6F02		;6ef0   ; p01:6F02; sin acarreo, p01:6F0D
	jr c,L_6EFA		;6ef3   ; con acarreo (el efecto 3), quieta
	push bc			;6ef5
	call L_6F0D		;6ef6   ; su rutina de cada cuadro (p01:6F0D)
	pop bc			;6ef9
L_6EFA:
	ld de,00010h		;6efa   ; la siguiente (0x10 bytes)
	add ix,de		;6efd
	djnz L_6EEA		;6eff
	ret			;6f01
L_6F02:
	ld a,(0e436h)		;6f02   ; acarreo con 0xE436 = 3
	cp 003h		;6f05
	jr nz,L_6F0B		;6f07   ; sin acarreo si no
	scf			;6f09
	ret			;6f0a
L_6F0B:
	xor a			;6f0b
	ret			;6f0c
L_6F0D:
	call L_6F95		;6f0d   ; la rutina de su tipo y la de p01:6F4C
	call L_6F4C		;6f10   ; p01:6F4C
	ld a,(ix+000h)		;6f13   ; los tipos 2, 6 y de 0x0D en adelante no se mueven con el scroll
	cp 00dh		;6f16
	ret nc			;6f18
	cp 002h		;6f19
	ret z			;6f1b
	cp 006h		;6f1c
	ret z			;6f1e
	ld a,(0e320h)		;6f1f   ; los demas, cuando avanza el scroll (0xE320):
	and a			;6f22
	ret z			;6f23   ; sin scroll, nada
L_6F24:
	ld a,(ix+006h)		;6f24   ; la x 8 menos
	sub 008h		;6f27   ; x - 8; al salirse, p01:6F2F
	jr c,L_6F2F		;6f29
	ld (ix+006h),a		;6f2b   ; guarda la x de la ficha
	ret			;6f2e
L_6F2F:
	ld a,(ix+000h)		;6f2f   ; salen por la izquierda: la ficha se libera (el tipo 4 resta 1 a 0xE3E8)
	cp 00ah		;6f32
	jr z,L_6F43		;6f34
	cp 004h		;6f36   ; el tipo 4
	jr nz,L_6F3E		;6f38
	ld hl,0e3e8h		;6f3a
	dec (hl)			;6f3d   ; 0xE3E8 - 1
L_6F3E:
	ld (ix+000h),000h		;6f3e   ; el tipo de la ficha (0: libre) = 0x00
	ret			;6f42
L_6F43:
	ld (ix+001h),0ffh		;6f43   ; el tipo 0x0A: IX+01 = 0xFF e IX+02 = 0x1E
	ld (ix+002h),01eh		;6f47   ; IX+02 = 0x1E
	ret			;6f4b
L_6F4C:
	ld a,(ix+000h)		;6f4c   ; tipos 1, 3 y 0x0A: IX+0D = 0xFF con la x de 0xE0 en adelante, 0 si no
	cp 00dh		;6f4f
	ret nc			;6f51   ; de 0x0D en adelante, nada
	dec a			;6f52
	jr z,L_6F5E		;6f53
	cp 002h		;6f55
	jr z,L_6F5E		;6f57
	cp 009h		;6f59
	jr z,L_6F5E		;6f5b
	ret			;6f5d
L_6F5E:
	ld a,(ix+006h)		;6f5e   ; lee la x de la ficha
	cp 0e0h		;6f61   ; de 0xE0 en adelante, 0xFF
	ld a,0ffh		;6f63
	jr nc,L_6F68		;6f65
	xor a			;6f67   ; 0
L_6F68:
	ld (ix+00dh),a		;6f68   ; IX+0D = A
	ret			;6f6b
L_6F6C:
	ld a,(0e203h)		;6f6c   ; en la fase 6, cada 4 cuadros: las rachas de 0x7A9F (o 0x7AA1 cada 8) en 0x2220 y 0x0220
	and 003h		;6f6f
	ret nz			;6f71
	ld a,(0e203h)		;6f72   ; lee la cuenta de cuadros del juego
	bit 2,a		;6f75   ; con el bit 2 de la cuenta, la segunda
	ld a,000h		;6f77
	jr z,L_6F7D		;6f79
	ld a,002h		;6f7b
L_6F7D:
	ld de,07a9fh		;6f7d
	call 044ech		;6f80   ; palabra_de_de: DE = la palabra DE + 2 x A
	push hl			;6f83
	ld hl,02220h		;6f84   ; la primera a 0x2220 (los colores, p00:4F4E)
	call 04f4eh		;6f87   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;6f8a
	inc hl			;6f8b   ; la segunda a 0x0220 (los dibujos)
	ld e,(hl)			;6f8c
	inc hl			;6f8d
	ld d,(hl)			;6f8e
	ld hl,00220h		;6f8f
	jp 04f4eh		;6f92   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
L_6F95:
	ld a,(ix+000h)		;6f95   ; la rutina del tipo IX+00 (tabla de detras)
	dec a			;6f98
	call 0408fh		;6f99   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_6F9C: 14 destinos del despachador p00:408F (call en p01:6F99, el
;   indice en A): 71C8, 7244, 73B3, 74E5, 440B, 7636, 7688, 76D3, 77DB, 787C,
;   79B9, 7A19, 5D3A, 5DFD; lo leen p01:6F99 (28 bytes)
;   0x6f9c..0x6fb8  (28 bytes)
DATA_tabla_6F9C:
	defw 071c8h,07244h,073b3h,074e5h,0440bh,07636h,07688h,076d3h	; 6f9c
	defw 077dbh,0787ch,079b9h,07a19h,05d3ah,05dfdh	; 6fac

; ======================================================================
; CODIGO 0x6fb8..0x70a2  (234 bytes)
; ======================================================================


L_6FB8:
	ld ix,0eb80h		;6fb8   ; los 4 objetos de 0xEB80 (8 bytes cada uno) con algo dentro
	ld de,00008h		;6fbc   ; 8 bytes cada uno
	ld b,004h		;6fbf
L_6FC1:
	ld a,(ix+000h)		;6fc1   ; cada objeto con algo dentro
	or a			;6fc4
	call nz,L_6FCD		;6fc5   ; con algo dentro, p01:6FCD
	add ix,de		;6fc8   ; el siguiente (8 bytes)
	djnz L_6FC1		;6fca
	ret			;6fcc
L_6FCD:
	call L_6FE0		;6fcd   ; p01:6FE0 y, al avanzar el scroll, IX+03 8 menos; al salirse, se libera
	ld a,(0e320h)		;6fd0   ; lee 1 si el scroll avanzo este cuadro
	and a			;6fd3
	ret z			;6fd4
	ld a,(ix+003h)		;6fd5   ; IX+03 - 8
	sub 008h		;6fd8
	jr c,L_6FEC		;6fda
	ld (ix+003h),a		;6fdc   ; la x
	ret			;6fdf
L_6FE0:
	dec (ix+001h)		;6fe0   ; cada 4 cuadros (IX+01), IX+06 - 1; al bajar de 0, se libera
	ret nz			;6fe3
	ld (ix+001h),004h		;6fe4   ; IX+01 = 4
	dec (ix+006h)		;6fe8   ; IX+06 - 1; positivo, nada
	ret p			;6feb
L_6FEC:
	ld (ix+000h),000h		;6fec   ; se libera
	ret			;6ff0
L_6FF1:
	ld ix,0eb80h		;6ff1   ; guarda lo que hay debajo de cada objeto (4 x 4 del escenario) en 0xECC0 + 0x10 x k
	ld iy,0ecc0h		;6ff5   ; IY = 0xECC0
	ld b,004h		;6ff9   ; B = 4
L_6FFB:
	push bc			;6ffb   ; cada objeto, con su copia de 0x10 bytes en IY
	call L_700C		;6ffc   ; p01:700C
	ld bc,00008h		;6fff   ; el siguiente: 8 bytes en IX y 0x10 en IY
	add ix,bc		;7002
	ld c,010h		;7004   ; 0x10 bytes de copia
	add iy,bc		;7006
	pop bc			;7008
	djnz L_6FFB		;7009
	ret			;700b
L_700C:
	ld a,(ix+000h)		;700c   ; sin nada dentro, nada
	or a			;700f
	ret z			;7010
	ld l,(ix+002h)		;7011   ; IX+04/05 = su sitio en el escenario
	ld h,(ix+003h)		;7014   ; L = IX+02 (y), H = IX+03 (x)
	call 05168h		;7017   ; su sitio (p00:5168)
	ld (ix+004h),l		;701a
	ld (ix+005h),h		;701d
	push iy		;7020   ; DE = la copia (IY): 4 filas de 4
	pop de			;7022
	ld a,004h		;7023   ; 4 filas
L_7025:
	ld bc,00004h		;7025   ; 4 filas de 4 caracteres
	ldir		;7028   ; 4 bytes
	ld c,01ch		;702a   ; 0x1C: la fila siguiente
	add hl,bc			;702c
	dec a			;702d
	jr nz,L_7025		;702e
	ret			;7030
L_7031:
	ld ix,0eb80h		;7031   ; lo devuelve al escenario
	ld iy,0ecc0h		;7035   ; IY = 0xECC0
	ld b,004h		;7039   ; B = 4
L_703B:
	push bc			;703b   ; cada objeto y su copia
	call L_704C		;703c   ; p01:704C
	ld bc,00008h		;703f   ; el siguiente
	add ix,bc		;7042
	ld c,010h		;7044   ; 0x10 bytes de copia
	add iy,bc		;7046
	pop bc			;7048
	djnz L_703B		;7049
	ret			;704b
L_704C:
	ld a,(ix+000h)		;704c   ; sin nada dentro, nada
	or a			;704f
	ret z			;7050
	ld e,(ix+004h)		;7051   ; DE = su sitio en el escenario, HL = la copia
	ld d,(ix+005h)		;7054
	push iy		;7057   ; HL = la copia
	pop hl			;7059
	ld a,004h		;705a   ; 4 filas
L_705C:
	ld bc,00004h		;705c   ; 4 caracteres de la copia al escenario
	ldir		;705f
	ld c,01ch		;7061   ; y la fila siguiente (0x20 - 4)
	ex de,hl			;7063
	add hl,bc			;7064
	ex de,hl			;7065
	dec a			;7066   ; las 4
	jr nz,L_705C		;7067
	ret			;7069
L_706A:
	ld ix,0eb80h		;706a   ; los pinta: el dibujo de 4 x 4 de 0x70A2 + 2 x IX+06 en su sitio
	ld b,004h		;706e   ; B = 4
L_7070:
	push bc			;7070   ; cada uno de los 4 objetos
	call L_707D		;7071   ; p01:707D
	ld bc,00008h		;7074   ; el siguiente (8 bytes)
	add ix,bc		;7077
	pop bc			;7079
	djnz L_7070		;707a
	ret			;707c
L_707D:
	ld a,(ix+000h)		;707d   ; sin nada dentro, nada
	or a			;7080
	ret z			;7081
	ld a,(ix+006h)		;7082   ; el dibujo IX+06
	ld hl,070a2h		;7085
	call 044f3h		;7088   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ex de,hl			;708b
	ld e,(ix+004h)		;708c   ; DE = su sitio en el escenario
	ld d,(ix+005h)		;708f
	ld a,004h		;7092   ; 4 filas
L_7094:
	ld bc,00004h		;7094   ; 4 caracteres del dibujo al escenario
	ldir		;7097
	ld c,01ch		;7099   ; y la fila siguiente
	ex de,hl			;709b
	add hl,bc			;709c
	ex de,hl			;709d
	dec a			;709e   ; las 4
	jr nz,L_7094		;709f
	ret			;70a1

; ----------------------------------------------------------------------
; DATOS resto_70A2: lo apuntan con el banco puesto p01:7085 (0x70A2); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:7085 (54 bytes)
;   0x70a2..0x70d8  (54 bytes)
DATA_resto_70A2:
	defb 0a8h,070h,0b8h,070h,0c8h,070h,000h,000h,000h,000h,000h,008h,004h,000h,000h,013h	; 70a2  .p.p.p..........
	defb 010h,000h,000h,000h,000h,000h,000h,001h,005h,000h,009h,006h,00ch,000h,002h,016h	; 70b2  ................
	defb 00eh,000h,003h,00fh,000h,000h,007h,00ah,00ch,00bh,012h,014h,006h,00dh,011h,015h	; 70c2  ................
	defb 016h,010h,002h,013h,00fh,000h	; 70d2

; ======================================================================
; CODIGO 0x70d8..0x70f7  (31 bytes)
; ======================================================================


L_70D8:
	ld hl,0e3e8h		;70d8   ; 0xE3E8 = 8 y 8 fichas del tipo 4 con las posiciones de 0x70F5
	ld (hl),008h		;70db   ; 0xE3E8 = 8
	ld b,008h		;70dd   ; 8 fichas
L_70DF:
	push bc			;70df
	ld a,b			;70e0   ; la posicion B de 0x70F5
	ld hl,070f5h		;70e1
	call 044f3h		;70e4   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld b,000h		;70e7   ; B = 1 si la posicion no lleva el bit 3 de D
	bit 3,d		;70e9
	jr nz,L_70EE		;70eb
	inc b			;70ed
L_70EE:
	ld a,004h		;70ee   ; el tipo 4 en 0xE900 (p01:62E2)
	call L_62E2		;70f0
	pop bc			;70f3
	djnz L_70DF		;70f4   ; las 8
	ret			;70f6

; ----------------------------------------------------------------------
; DATOS tabla_70F7: 8 palabras, una por B de 8 a 1 (p01:70E1: 0x70F5 + 2 x B,
;   el bucle de p01:70DD); lo leen p01:70E4 (16 bytes)
;   0x70f7..0x7107  (16 bytes)
DATA_tabla_70F7:
	defw 0b810h,0b838h,0b860h,0b888h,0e010h,0e038h,0e060h,0e088h	; 70f7

; ======================================================================
; CODIGO 0x7107..0x7155  (78 bytes)
; ======================================================================


L_7107:
	call L_6F02		;7107   ; salvo con 0xE436 = 3
	ret c			;710a
	ld a,(0e3e6h)		;710b   ; con 0xE3E6, cada dos cuadros 0xE3E7 cuenta; al acabar, 0xE3E6 = 0
	or a			;710e
	jr z,L_7121		;710f
	ld a,(0e203h)		;7111   ; lee la cuenta de cuadros del juego
	rra			;7114
	jr nc,L_7121		;7115
	ld hl,0e3e7h		;7117
	dec (hl)			;711a
	jr nz,L_7121		;711b
	dec l			;711d
	ld (hl),000h		;711e
	ret			;7120
L_7121:
	ld a,(0e8e9h)		;7121   ; con menos de 8 en 0xE8E9:
	cp 008h		;7124
	ret nc			;7126
	ld b,00fh		;7127   ; cada 16 cuadros (cada 32 con la dificultad por debajo de 9)
	ld a,(0e268h)		;7129   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 009h		;712c
	jr nc,L_7132		;712e
	ld b,01fh		;7130
L_7132:
	ld a,(0e203h)		;7132   ; lee la cuenta de cuadros del juego
	and b			;7135
	ret nz			;7136
	call 04540h		;7137   ; una entrada al azar de 0 a 3 de la tabla de detras
	and 003h		;713a
	ld b,a			;713c
	ld a,(0e3e6h)		;713d   ; sin 0xE3E6 y con el scroll por debajo de 0x80, el bit 0 puesto
	or a			;7140
	jr nz,L_714E		;7141
	set 0,b		;7143
	ld a,(0e243h)		;7145   ; lee la posicion del scroll (16 bits)
	cp 080h		;7148
	jr c,L_714E		;714a
	res 0,b		;714c
L_714E:
	ld a,b			;714e
	ld (0f000h),a		;714f
	call 0408fh		;7152   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7155: 4 destinos del despachador p00:408F (call en p01:7152, el
;   indice en A): 715D, 716D, 717D, 7181; lo leen p01:7152 (8 bytes)
;   0x7155..0x715d  (8 bytes)
DATA_tabla_7155:
	defw 0715dh,0716dh,0717dh,07181h	; 7155  -> L_715D L_716D L_717D L_7181

; ======================================================================
; CODIGO 0x715d..0x719e  (65 bytes)
; ======================================================================


L_715D:
	ld e,0a8h		;715d   ; y = 0xA8 y una x al azar (de 8 en 8, la 0xF0-0xF8 pasa a 0x80)
L_715F:
	call 04540h		;715f
	and 0f8h		;7162
	cp 0f0h		;7164
	jr c,L_716A		;7166
	ld a,080h		;7168
L_716A:
	ld d,a			;716a
	jr L_7185		;716b
L_716D:
	ld d,0f8h		;716d   ; x = 0xF8 y una y al azar de la tabla de 0x719E
L_716F:
	call 04540h		;716f
	and 007h		;7172
	ld hl,0719eh		;7174
	call 04085h		;7177   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;717a
	jr L_7185		;717b
L_717D:
	ld e,000h		;717d   ; y = 0 y una x al azar
	jr L_715F		;717f
L_7181:
	ld d,000h		;7181   ; x = 0 y una y al azar
	jr L_716F		;7183
L_7185:
	ld a,(0f000h)		;7185   ; solo si el caracter del escenario en ese sitio no pasa de 0xE330
	ld b,a			;7188
	ld h,d			;7189
	ld l,e			;718a
	call 05168h		;718b
	ld a,(0e330h)		;718e   ; lee el primer caracter del escenario que choca (el byte 0x58DF + fase)
	cp (hl)			;7191
	ret c			;7192
	ld a,002h		;7193   ; una ficha del tipo 2 en 0xE900; 0xE8E9 + 1
	call L_62E2		;7195
	ret nc			;7198
	ld hl,0e8e9h		;7199
	inc (hl)			;719c
	ret			;719d

; ----------------------------------------------------------------------
; DATOS resto_719E: lo apuntan con el banco puesto p01:7174 (0x719E); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:7174 (8 bytes)
;   0x719e..0x71a6  (8 bytes)
DATA_resto_719E:
	defb 010h,020h,030h,040h,060h,070h,080h,090h	; 719e  . 0@`p..

; ======================================================================
; CODIGO 0x71a6..0x729a  (244 bytes)
; ======================================================================


L_71A6:
	ld (ix+008h),00ch		;71a6   ; al crearla: IX+08 = 0x0C, IX+02 = 0x30, 4 x 3 caracteres, la cuenta IX+0E = 0x30
	ld (ix+002h),030h		;71aa
	ld (ix+009h),004h		;71ae   ; el ancho de la ficha en caracteres = 0x04
	ld (ix+00ah),003h		;71b2   ; el alto de la ficha en caracteres = 0x03
	ld (ix+00eh),030h		;71b6   ; una cuenta de cuadros de la ficha = 0x30
	ld (ix+007h),000h		;71ba   ; el dibujo 0 (2 con IX+0B)
	ld a,(ix+00bh)		;71be   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;71c1
	ret z			;71c2
	ld (ix+007h),002h		;71c3   ; el dibujo de la ficha (p00:5BB0) = 0x02
	ret			;71c7
L_71C8:
	ld a,(ix+006h)		;71c8   ; a partir de x = 0x20: cada 0x30 cuadros cambia de dibujo
	cp 020h		;71cb
	ret c			;71cd
	ld a,(ix+001h)		;71ce   ; lee el paso de la ficha
	dec a			;71d1
	jr z,L_71EB		;71d2
	dec (ix+00eh)		;71d4   ; baja una cuenta de cuadros de la ficha
	ret nz			;71d7
	ld (ix+00eh),030h		;71d8   ; una cuenta de cuadros de la ficha = 0x30
	inc (ix+007h)		;71dc   ; sube el dibujo de la ficha (p00:5BB0)
	call 04292h		;71df   ; el sonido 0x18
L_71E2:
	ld a,(ix+001h)		;71e2   ; IX+01 cambia entre 0 y 1
	xor 001h		;71e5
	ld (ix+001h),a		;71e7   ; guarda el paso de la ficha
	ret			;71ea
L_71EB:
	dec (ix+00eh)		;71eb   ; con IX+01 = 1 vuelve al dibujo de antes
	jr nz,L_71F9		;71ee
	ld (ix+00eh),030h		;71f0   ; una cuenta de cuadros de la ficha = 0x30
	dec (ix+007h)		;71f4   ; baja el dibujo de la ficha (p00:5BB0)
	jr L_71E2		;71f7
L_71F9:
	ld a,(ix+00eh)		;71f9   ; a partir de 0x17 de cuenta, cada 8 cuadros, si p01:6B66 lo deja:
	cp 017h		;71fc
	ret c			;71fe
	and 007h		;71ff
	ret nz			;7201
	call L_6B66		;7202
	ret nc			;7205
	ld a,(ix+006h)		;7206   ; una del tipo 6 en x + 8 e y + 0x14 (o y - 4 con IX+0B)
	add a,008h		;7209
	ld d,a			;720b
	ld a,(ix+00bh)		;720c   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;720f
	ld a,014h		;7210
	ld b,000h		;7212
	jr z,L_7219		;7214
	inc b			;7216
	ld a,0fch		;7217
L_7219:
	add a,(ix+004h)		;7219   ; le suma la y de la ficha
	ld e,a			;721c
	ld a,006h		;721d
	ld c,000h		;721f
	jp 08b20h		;7221
L_7224:
	ld (ix+00dh),0ffh		;7224   ; al crearla: IX+0D = 0xFF, IX+0E/0F/09/0A = 1
	ld a,001h		;7228
	ld (ix+00eh),a		;722a   ; guarda una cuenta de cuadros de la ficha
	ld (ix+00fh),a		;722d   ; guarda otra cuenta de la ficha
	ld (ix+009h),a		;7230   ; guarda el ancho de la ficha en caracteres
	ld (ix+00ah),a		;7233   ; guarda el alto de la ficha en caracteres
	ld a,(ix+00bh)		;7236   ; el dibujo 0xF6 (0xF8 con el bit 0 de IX+0B)
	rra			;7239
	ld b,0f6h		;723a
	jr nc,L_7240		;723c
	inc b			;723e
	inc b			;723f
L_7240:
	ld (ix+007h),b		;7240   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;7243
L_7244:
	call L_724F		;7244   ; p01:724F y, si sigue viva, p01:7315
	ld a,(ix+000h)		;7247   ; lee el tipo de la ficha (0: libre)
	or a			;724a
	ret z			;724b
	jp L_7315		;724c
L_724F:
	ld a,(ix+001h)		;724f   ; segun IX+01: 0 crece, 1 espera y 2 encoge
	dec a			;7252
	jr z,$+113		;7253
	dec a			;7255
	jp z,L_72D2		;7256
	ld a,(ix+00eh)		;7259   ; IX+0E crece IX+0F cada cuadro
	add a,(ix+00fh)		;725c   ; le suma otra cuenta de la ficha
	ld (ix+00eh),a		;725f   ; guarda una cuenta de cuadros de la ficha
	call L_728B		;7262
	ld a,(ix+00bh)		;7265   ; con el bit 0 de IX+0B, hasta 0x20; sin el, hasta 0x16; a 2 empieza la espera
	rra			;7268
	ld a,(ix+00eh)		;7269   ; lee una cuenta de cuadros de la ficha
	jr nc,L_727A		;726c
	cp 002h		;726e
	jr z,L_7283		;7270
	cp 020h		;7272
	ret nz			;7274
L_7275:
	ld (ix+001h),002h		;7275   ; el paso de la ficha = 0x02
	ret			;7279
L_727A:
	cp 002h		;727a
	jr z,L_7283		;727c
	cp 016h		;727e
	ret nz			;7280
	jr L_7275		;7281
L_7283:
	inc (ix+001h)		;7283   ; IX+01 + 1 y la cuenta IX+0F = 0x10
	ld (ix+00fh),010h		;7286   ; otra cuenta de la ficha = 0x10
	ret			;728a
L_728B:
	ld a,(ix+00fh)		;728b   ; B = 8 x (IX+0F & 3); el lado por el que crece segun IX+0B (tabla de detras)
	rla			;728e
	rla			;728f
	rla			;7290
	and 018h		;7291
	ld b,a			;7293
	ld a,(ix+00bh)		;7294   ; lee la variante de la ficha (0xF011 al crearla)
	call 0408fh		;7297   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_729A: 4 destinos del despachador p00:408F (call en p01:7297, el
;   indice en A): 72A2, 72B3, 72A9, 72BA; lo leen p01:7297 (8 bytes)
;   0x729a..0x72a2  (8 bytes)
DATA_tabla_729A:
	defw 072a2h,072b3h,072a9h,072bah	; 729a  -> L_72A2 L_72B3 L_72A9 L_72BA

; ======================================================================
; CODIGO 0x72a2..0x72e2  (64 bytes)
; ======================================================================


L_72A2:
	ld a,(ix+004h)		;72a2   ; hacia arriba: la y B menos
	sub b			;72a5
	ld (ix+004h),a		;72a6   ; guarda la y de la ficha
L_72A9:
	ld a,(ix+00ah)		;72a9   ; y el alto IX+0A crece
	add a,(ix+00fh)		;72ac   ; le suma otra cuenta de la ficha
	ld (ix+00ah),a		;72af   ; guarda el alto de la ficha en caracteres
	ret			;72b2
L_72B3:
	ld a,(ix+006h)		;72b3   ; hacia la izquierda: la x B menos
	sub b			;72b6
	ld (ix+006h),a		;72b7   ; guarda la x de la ficha
L_72BA:
	ld a,(ix+009h)		;72ba   ; y el ancho IX+09 crece
	add a,(ix+00fh)		;72bd   ; le suma otra cuenta de la ficha
	ld (ix+009h),a		;72c0   ; guarda el ancho de la ficha en caracteres
	ret			;72c3
L_72C4:
	dec (ix+00fh)		;72c4   ; la espera: cada 2 cuadros, IX+01 - 1 y el sonido 0x10
	ret nz			;72c7
	ld (ix+00fh),002h		;72c8   ; otra cuenta de la ficha = 0x02
	dec (ix+001h)		;72cc   ; baja el paso de la ficha
	jp 0426fh		;72cf   ; sonido_10: pide el sonido 0x10
L_72D2:
	ld a,(ix+00eh)		;72d2   ; encoge: IX+0E - 2; a 0, se acaba
	sub 002h		;72d5
	ld (ix+00eh),a		;72d7   ; guarda una cuenta de cuadros de la ficha
	jr z,$+50		;72da
	ld a,(ix+00bh)		;72dc   ; lee la variante de la ficha (0xF011 al crearla)
	call 0408fh		;72df   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_72E2: 4 destinos del despachador p00:408F (call en p01:72DF, el
;   indice en A): 72F2, 7303, 72EA, 72FB; lo leen p01:72DF (8 bytes)
;   0x72e2..0x72ea  (8 bytes)
DATA_tabla_72E2:
	defw 072f2h,07303h,072eah,072fbh	; 72e2  -> L_72F2 L_7303 L_72EA L_72FB

; ======================================================================
; CODIGO 0x72ea..0x731f  (53 bytes)
; ======================================================================


L_72EA:
	ld a,(ix+004h)		;72ea   ; hacia abajo: la y 16 mas
	add a,010h		;72ed
	ld (ix+004h),a		;72ef   ; guarda la y de la ficha
L_72F2:
	ld a,(ix+00ah)		;72f2   ; y el alto 2 menos
	sub 002h		;72f5
	ld (ix+00ah),a		;72f7   ; guarda el alto de la ficha en caracteres
	ret			;72fa
L_72FB:
	ld a,(ix+006h)		;72fb   ; hacia la derecha: la x 16 mas
	add a,010h		;72fe
	ld (ix+006h),a		;7300   ; guarda la x de la ficha
L_7303:
	ld a,(ix+009h)		;7303   ; y el ancho 2 menos
	sub 002h		;7306
	ld (ix+009h),a		;7308   ; guarda el ancho de la ficha en caracteres
	ret			;730b
L_730C:
	ld (ix+000h),000h		;730c   ; la ficha se libera y 0xE8E9 - 1
	ld hl,0e8e9h		;7310
	dec (hl)			;7313
	ret			;7314
L_7315:
	call L_7366		;7315   ; si toca algo del escenario (p01:7366) se acaba; si no, mira por el lado de IX+0B
	ret c			;7318
	ld a,(ix+00bh)		;7319   ; lee la variante de la ficha (0xF011 al crearla)
	call 0408fh		;731c   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_731F: 4 destinos del despachador p00:408F (call en p01:731C, el
;   indice en A): 7327, 7327, 733B, 734D; lo leen p01:731C (8 bytes)
;   0x731f..0x7327  (8 bytes)
DATA_tabla_731F:
	defw 07327h,07327h,0733bh,0734dh	; 731f  -> L_7327 L_7327 L_733B L_734D

; ======================================================================
; CODIGO 0x7327..0x74f8  (465 bytes)
; ======================================================================


L_7327:
	ld l,(ix+004h)		;7327   ; el caracter del escenario en su posicion
	ld h,(ix+006h)		;732a   ; lee la x de la ficha
L_732D:
	call 05168h		;732d   ; con uno por encima de 0xE330 - 1, la ficha se libera (acarreo)
	ld a,(0e330h)		;7330   ; lee el primer caracter del escenario que choca (el byte 0x58DF + fase)
	dec a			;7333
	cp (hl)			;7334
	ret nc			;7335
	call L_730C		;7336
	scf			;7339
	ret			;733a
L_733B:
	ld a,(ix+004h)		;733b   ; el de debajo: y + 8 x alto - 8
	ld h,(ix+006h)		;733e   ; lee la x de la ficha
	ld b,(ix+00ah)		;7341   ; lee el alto de la ficha en caracteres
L_7344:
	add a,008h		;7344
	djnz L_7344		;7346
	sub 008h		;7348
	ld l,a			;734a
	jr L_732D		;734b
L_734D:
	ld l,(ix+004h)		;734d   ; los dos de la derecha: x + 8 x ancho y x + 8 x ancho - 8
	ld a,(ix+006h)		;7350   ; lee la x de la ficha
	ld b,(ix+009h)		;7353   ; lee el ancho de la ficha en caracteres
L_7356:
	add a,008h		;7356   ; la x de la columna de la derecha
	djnz L_7356		;7358
	ld h,a			;735a
	push hl			;735b
	sub 008h		;735c   ; y la de al lado
	ld h,a			;735e
	call L_732D		;735f
	pop hl			;7362
	ret c			;7363
	jr L_732D		;7364
L_7366:
	ld a,(ix+00bh)		;7366   ; IX+0B = 1: mira en x = 0xF8
	dec a			;7369
	jr z,L_738A		;736a
	rra			;736c   ; con el bit 0: la columna de la derecha, fila a fila
	ret nc			;736d
	ld l,(ix+004h)		;736e   ; lee la y de la ficha
	ld b,(ix+00ah)		;7371   ; lee el alto de la ficha en caracteres
	ld a,(ix+006h)		;7374   ; lee la x de la ficha
	add a,008h		;7377
	ld h,a			;7379
L_737A:
	push bc			;737a   ; cada fila de la columna
	push hl			;737b
	call L_732D		;737c
	pop hl			;737f
	pop bc			;7380
	ret c			;7381
	ld a,l			;7382   ; la y 8 mas
	add a,008h		;7383
	ld l,a			;7385
	djnz L_737A		;7386
	xor a			;7388   ; no toca nada
	ret			;7389
L_738A:
	ld l,(ix+004h)		;738a   ; lee la y de la ficha
	ld h,0f8h		;738d
	jr L_732D		;738f
L_7391:
	ld (ix+00eh),004h		;7391   ; al crearla: cuenta 4, IX+08 = 0x20, 8 x 1 caracteres, dibujo 0x0C (0x0E con IX+0B)
	ld (ix+008h),020h		;7395
	ld (ix+00dh),0ffh		;7399
	ld (ix+009h),008h		;739d   ; el ancho de la ficha en caracteres = 0x08
	ld (ix+00ah),001h		;73a1   ; el alto de la ficha en caracteres = 0x01
	ld (ix+007h),00ch		;73a5   ; el dibujo de la ficha (p00:5BB0) = 0x0C
	ld a,(ix+00bh)		;73a9   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;73ac
	ret z			;73ad
	ld (ix+007h),00eh		;73ae   ; el dibujo de la ficha (p00:5BB0) = 0x0E
	ret			;73b2
L_73B3:
	ld a,(ix+006h)		;73b3   ; en x = 0xC8, el sonido 0x14; mas a la derecha, nada
	cp 0c8h		;73b6
	jp z,04283h		;73b8   ; sonido_14: pide el sonido 0x14
	ret nc			;73bb
	ld a,(ix+001h)		;73bc   ; segun IX+01: 0 crece, 1 espera y dispara, 2 encoge
	dec a			;73bf
	jr z,L_7407		;73c0
	dec a			;73c2
	jp z,L_7462		;73c3
	ld a,(ix+00bh)		;73c6   ; con IX+0B, crece hacia arriba: cada 4 cuadros la y 8 menos y el alto + 1, hasta 6
	or a			;73c9
	jr z,L_73F1		;73ca
	dec (ix+00eh)		;73cc   ; baja una cuenta de cuadros de la ficha
	ret nz			;73cf
	ld (ix+00eh),004h		;73d0   ; una cuenta de cuadros de la ficha = 0x04
	ld a,(ix+004h)		;73d4   ; lee la y de la ficha
	sub 008h		;73d7
	ld (ix+004h),a		;73d9   ; guarda la y de la ficha
	inc (ix+00ah)		;73dc   ; sube el alto de la ficha en caracteres
	ld a,(ix+00ah)		;73df   ; lee el alto de la ficha en caracteres
	cp 006h		;73e2
	ret nz			;73e4
L_73E5:
	ld (ix+00dh),000h		;73e5   ; crecida: IX+0D = 0, la espera (0x11) y el paso siguiente
	inc (ix+001h)		;73e9   ; sube el paso de la ficha
	ld (ix+00eh),011h		;73ec   ; una cuenta de cuadros de la ficha = 0x11
	ret			;73f0
L_73F1:
	dec (ix+00eh)		;73f1   ; sin IX+0B, crece hacia abajo: el dibujo - 1 y el alto + 1
	ret nz			;73f4
	ld (ix+00eh),004h		;73f5   ; una cuenta de cuadros de la ficha = 0x04
	dec (ix+007h)		;73f9   ; baja el dibujo de la ficha (p00:5BB0)
	inc (ix+00ah)		;73fc   ; sube el alto de la ficha en caracteres
	ld a,(ix+00ah)		;73ff   ; lee el alto de la ficha en caracteres
	cp 006h		;7402
	ret nz			;7404
	jr L_73E5		;7405
L_7407:
	ld a,(ix+006h)		;7407   ; espera mientras la x sea 0x10 o mas; parpadea (p01:749C)
	sub 010h		;740a
	ret c			;740c
	call L_749C		;740d
	dec (ix+00eh)		;7410   ; baja una cuenta de cuadros de la ficha
	ld a,(ix+00eh)		;7413   ; lee una cuenta de cuadros de la ficha
	or a			;7416
	jr z,L_7449		;7417
	and 007h		;7419   ; cada 8 cuadros, si p01:6B66 lo deja y el jugador (0xE406) queda a la izquierda:
	ret nz			;741b
	call L_6B66		;741c
	ret nc			;741f
	ld a,(0e406h)		;7420   ; lee la x del jugador
	cp (ix+006h)		;7423   ; compara con la x de la ficha
	ret nc			;7426
	ld a,(ix+006h)		;7427   ; una del tipo 5 desde su punta (x - 8)
	sub 008h		;742a
	ld d,a			;742c
	ld a,(ix+00bh)		;742d   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;7430
	ld a,000h		;7431
	jr nz,L_743E		;7433
	ld a,0f8h		;7435
	ld b,(ix+00ah)		;7437   ; lee el alto de la ficha en caracteres
L_743A:
	add a,008h		;743a
	djnz L_743A		;743c
L_743E:
	add a,(ix+004h)		;743e   ; le suma la y de la ficha
	ld e,a			;7441
	ld a,005h		;7442
	ld c,000h		;7444
	jp 08b20h		;7446
L_7449:
	ld (ix+00dh),0ffh		;7449   ; la espera acabada: IX+0D = 0xFF, el dibujo 7 (0x0E con IX+0B) y a encoger
	ld (ix+00eh),004h		;744d   ; una cuenta de cuadros de la ficha = 0x04
	inc (ix+001h)		;7451   ; sube el paso de la ficha
	ld (ix+007h),007h		;7454   ; el dibujo de la ficha (p00:5BB0) = 0x07
	ld a,(ix+00bh)		;7458   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;745b
	ret z			;745c
	ld (ix+007h),00eh		;745d   ; el dibujo de la ficha (p00:5BB0) = 0x0E
	ret			;7461
L_7462:
	ld a,(ix+00bh)		;7462   ; con IX+0B encoge hacia abajo: cada 4 cuadros la y 8 mas y el alto - 1
	or a			;7465
	jr z,L_7487		;7466
	dec (ix+00eh)		;7468   ; baja una cuenta de cuadros de la ficha
	ret nz			;746b
	ld (ix+00eh),004h		;746c   ; una cuenta de cuadros de la ficha = 0x04
	ld a,(ix+004h)		;7470   ; lee la y de la ficha
	add a,008h		;7473
	ld (ix+004h),a		;7475   ; guarda la y de la ficha
	dec (ix+00ah)		;7478   ; baja el alto de la ficha en caracteres
	ld a,(ix+00ah)		;747b   ; lee el alto de la ficha en caracteres
	dec a			;747e
	ret nz			;747f
L_7480:
	ld (ix+001h),000h		;7480   ; encogida: IX+01 = 0 y el sonido 0x14
	jp 04283h		;7484   ; sonido_14: pide el sonido 0x14
L_7487:
	dec (ix+00eh)		;7487   ; sin IX+0B: el dibujo + 1 y el alto - 1
	ret nz			;748a
	ld (ix+00eh),004h		;748b   ; una cuenta de cuadros de la ficha = 0x04
	inc (ix+007h)		;748f   ; sube el dibujo de la ficha (p00:5BB0)
	dec (ix+00ah)		;7492   ; baja el alto de la ficha en caracteres
	ld a,(ix+00ah)		;7495   ; lee el alto de la ficha en caracteres
	dec a			;7498
	ret nz			;7499
	jr L_7480		;749a
L_749C:
	ld a,(0e203h)		;749c   ; cada 8 cuadros el dibujo cambia (xor 1, o xor 3 con IX+0B)
	and 007h		;749f
	ret nz			;74a1
	ld a,(ix+00bh)		;74a2   ; lee la variante de la ficha (0xF011 al crearla)
	or a			;74a5
	ld b,001h		;74a6
	jr z,L_74AC		;74a8
	ld b,003h		;74aa
L_74AC:
	ld a,(ix+007h)		;74ac   ; lee el dibujo de la ficha (p00:5BB0)
	xor b			;74af
	ld (ix+007h),a		;74b0   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;74b3
L_74B4:
	call L_74D0		;74b4   ; al crearla: 3 x 3 caracteres, dibujo 0x0F, IX+08 = 0x20 y la cuenta 0x20
	ld (ix+008h),020h		;74b7
	ld (ix+009h),003h		;74bb   ; el ancho de la ficha en caracteres = 0x03
	ld (ix+00ah),003h		;74bf   ; el alto de la ficha en caracteres = 0x03
	ld (ix+007h),00fh		;74c3   ; el dibujo de la ficha (p00:5BB0) = 0x0F
	ld (ix+00dh),0ffh		;74c7
	ld (ix+00eh),020h		;74cb   ; una cuenta de cuadros de la ficha = 0x20
	ret			;74cf
L_74D0:
	ld c,01fh		;74d0   ; IX+0C = una espera al azar de 4 a 0x23 (hasta 0x43 con la dificultad por debajo de 7)
	ld a,(0e268h)		;74d2   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 007h		;74d5
	jr nc,L_74DB		;74d7
	ld c,03fh		;74d9
L_74DB:
	call 04544h		;74db
	and c			;74de
	add a,004h		;74df
	ld (ix+00ch),a		;74e1
	ret			;74e4
L_74E5:
	call L_74FE		;74e5   ; la rutina de su paso y IX+0D = el byte 0x74F8 + (dibujo - 0x0F)
	ld a,(ix+007h)		;74e8   ; lee el dibujo de la ficha (p00:5BB0)
	sub 00fh		;74eb
	ld hl,074f8h		;74ed
	call 04085h		;74f0   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;74f3
	ld (ix+00dh),a		;74f4
	ret			;74f7

; ----------------------------------------------------------------------
; DATOS resto_74F8: lo apuntan con el banco puesto p01:74ED (0x74F8); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:74ED (6 bytes)
;   0x74f8..0x74fe  (6 bytes)
DATA_resto_74F8:
	defb 0ffh,001h,001h,002h,002h,0ffh	; 74f8

; ======================================================================
; CODIGO 0x74fe..0x7504  (6 bytes)
; ======================================================================


L_74FE:
	ld a,(ix+001h)		;74fe   ; la entrada IX+01 de la tabla de detras
	call 0408fh		;7501   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7504: 10 destinos del despachador p00:408F (call en p01:7501, el
;   indice en A): 7518, 7538, 7555, 756A, 7593, 75A9, 75B1, 756A, 75BE, 75CD;
;   lo leen p01:7501 (20 bytes)
;   0x7504..0x7518  (20 bytes)
DATA_tabla_7504:
	defw 07518h,07538h,07555h,0756ah,07593h,075a9h,075b1h,0756ah	; 7504
	defw 075beh,075cdh	; 7514  -> L_75BE L_75CD

; ======================================================================
; CODIGO 0x7518..0x76d0  (440 bytes)
; ======================================================================


L_7518:
	dec (ix+00eh)		;7518   ; paso 0: la cuenta; el dibujo alterna entre 0x0F y 0x14 cada 4 cuadros
	jr z,L_752C		;751b
	ld a,(0e203h)		;751d   ; lee la cuenta de cuadros del juego
	rra			;7520
	rra			;7521
	ld a,00fh		;7522
	jr c,L_7528		;7524
	ld a,014h		;7526
L_7528:
	ld (ix+007h),a		;7528   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;752b
L_752C:
	ld (ix+00eh),008h		;752c   ; al acabar: cuenta 8, dibujo 0x0F y el paso siguiente
	ld (ix+007h),00fh		;7530   ; el dibujo de la ficha (p00:5BB0) = 0x0F
	inc (ix+001h)		;7534   ; sube el paso de la ficha
	ret			;7537
L_7538:
	dec (ix+00eh)		;7538   ; paso 1: cada 8 cuadros el dibujo + 1, hasta 0x13
	ret nz			;753b
	ld (ix+00eh),008h		;753c   ; una cuenta de cuadros de la ficha = 0x08
	inc (ix+007h)		;7540   ; sube el dibujo de la ficha (p00:5BB0)
	ld a,(ix+007h)		;7543   ; lee el dibujo de la ficha (p00:5BB0)
	cp 013h		;7546
	ret nz			;7548
	inc (ix+001h)		;7549   ; y el paso siguiente con IX+0E = 0x10 e IX+0F = 0x40
	ld (ix+00eh),010h		;754c   ; una cuenta de cuadros de la ficha = 0x10
	ld (ix+00fh),040h		;7550   ; otra cuenta de la ficha = 0x40
	ret			;7554
L_7555:
	call L_7607		;7555   ; p01:7607, p01:75DF y el parpadeo
L_7558:
	call L_75DF		;7558
L_755B:
	ld a,(0e203h)		;755b   ; cada 4 cuadros el dibujo xor 1
	and 003h		;755e
	ret nz			;7560
	ld a,(ix+007h)		;7561   ; lee el dibujo de la ficha (p00:5BB0)
	xor 001h		;7564
	ld (ix+007h),a		;7566   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;7569
L_756A:
	call L_755B		;756a   ; cada 2 cuadros la x 8 menos hasta 0
	ld bc,0f800h		;756d
L_7570:
	dec (ix+00fh)		;7570   ; baja otra cuenta de la ficha
	ret nz			;7573
	ld (ix+00fh),002h		;7574   ; otra cuenta de la ficha = 0x02
	ld a,(ix+006h)		;7578   ; lee la x de la ficha
	add a,b			;757b
	ld (ix+006h),a		;757c   ; guarda la x de la ficha
	cp c			;757f
	ret nz			;7580
	inc (ix+001h)		;7581   ; el paso siguiente; en los pasos 6 y 8, IX+0F = 0x20
	ld a,(ix+001h)		;7584   ; lee el paso de la ficha
	cp 006h		;7587
	jr z,L_758E		;7589
	cp 008h		;758b
	ret nz			;758d
L_758E:
	ld (ix+00fh),020h		;758e   ; otra cuenta de la ficha = 0x20
	ret			;7592
L_7593:
	call L_755B		;7593   ; espera a que las 4 primeras fichas de 0xE900 esten libres
	call L_75DF		;7596
	ld b,004h		;7599
	ld hl,0e900h		;759b   ; apunta a las 8 fichas de 0x10 bytes que se pintan en el escenario
L_759E:
	ld a,(hl)			;759e   ; las 4 primeras fichas: si alguna esta ocupada, espera
	or a			;759f
	ret nz			;75a0
	ld de,00010h		;75a1
	add hl,de			;75a4
	djnz L_759E		;75a5
	jr L_7610		;75a7   ; todas libres: el paso siguiente
L_75A9:
	call L_755B		;75a9   ; cada 2 cuadros la x 8 mas hasta 0xE0
	ld bc,008e0h		;75ac
	jr L_7570		;75af
L_75B1:
	dec (ix+00fh)		;75b1   ; la cuenta IX+0F y el paso siguiente (6 cuadros)
	jr nz,L_7558		;75b4
	inc (ix+001h)		;75b6   ; sube el paso de la ficha
	ld (ix+00fh),006h		;75b9   ; otra cuenta de la ficha = 0x06
	ret			;75bd
L_75BE:
	call L_7558		;75be
	dec (ix+00fh)		;75c1   ; baja otra cuenta de la ficha
	ret nz			;75c4
	ld (ix+00fh),006h		;75c5   ; otra cuenta de la ficha = 0x06
	inc (ix+001h)		;75c9   ; sube el paso de la ficha
	ret			;75cc
L_75CD:
	call L_75A9		;75cd   ; en el paso 0x0A vuelve al 6
	ld a,(ix+001h)		;75d0   ; lee el paso de la ficha
	cp 00ah		;75d3
	ret nz			;75d5
	ld (ix+001h),006h		;75d6   ; el paso de la ficha = 0x06
	ld (ix+00fh),020h		;75da   ; otra cuenta de la ficha = 0x20
	ret			;75de
L_75DF:
	dec (ix+00ch)		;75df   ; cuando IX+0C llega a 0: otra espera y una del tipo 0x1F desde su centro (+4, +4)
	ret nz			;75e2
	call L_74D0		;75e3
	ld a,(ix+004h)		;75e6   ; lee la y de la ficha
	add a,004h		;75e9
	ld e,a			;75eb
	ld a,(ix+006h)		;75ec   ; lee la x de la ficha
	add a,004h		;75ef
	ld d,a			;75f1
	ld c,000h		;75f2
	ld b,001h		;75f4
	ld a,(ix+001h)		;75f6   ; B = 1 en los pasos 6 y 8
	cp 006h		;75f9
	jr z,L_7602		;75fb
	cp 008h		;75fd
	jr z,L_7602		;75ff
	dec b			;7601
L_7602:
	ld a,01fh		;7602
	jp z,08b20h		;7604
L_7607:
	ld a,(ix+00bh)		;7607   ; sin IX+0B: la cuenta IX+0F y el paso siguiente
	or a			;760a
	ret nz			;760b
	dec (ix+00fh)		;760c   ; baja otra cuenta de la ficha
	ret nz			;760f
L_7610:
	inc (ix+001h)		;7610   ; sube el paso de la ficha
	ld (ix+00fh),004h		;7613   ; otra cuenta de la ficha = 0x04
	ret			;7617
L_7618:
	ld (ix+00dh),0ffh		;7618   ; al crearla: IX+0D = 0xFF, 1 x 2 caracteres
	ld (ix+00ah),002h		;761c   ; el alto de la ficha en caracteres = 0x02
	ld (ix+009h),001h		;7620   ; el ancho de la ficha en caracteres = 0x01
	call L_7660		;7624
L_7627:
	ld a,(0e268h)		;7627   ; IX+0E = 0x0A - (dificultad / 4 & 3)
	rra			;762a
	rra			;762b
	and 003h		;762c
	neg		;762e
	add a,00ah		;7630
	ld (ix+00eh),a		;7632   ; guarda una cuenta de cuadros de la ficha
	ret			;7635
L_7636:
	call L_7643		;7636   ; cada IX+02 cuadros se mueve con el scroll (p01:6F24)
	dec (ix+002h)		;7639
	ret nz			;763c
	call L_7660		;763d
	jp L_6F24		;7640
L_7643:
	dec (ix+00eh)		;7643   ; cada IX+0E cuadros la y 8 menos (sin bajar de 0) y el alto + 2
	ret nz			;7646
	call L_7627		;7647
	ld a,(ix+004h)		;764a   ; lee la y de la ficha
	sub 008h		;764d
	ld b,002h		;764f
	jr nc,L_7655		;7651
	dec b			;7653
	xor a			;7654
L_7655:
	ld (ix+004h),a		;7655   ; guarda la y de la ficha
	ld a,(ix+00ah)		;7658   ; lee el alto de la ficha en caracteres
	add a,b			;765b
	ld (ix+00ah),a		;765c   ; guarda el alto de la ficha en caracteres
	ret			;765f
L_7660:
	ld a,(0e268h)		;7660   ; IX+02 = 4 - (dificultad / 4 & 1)
	rra			;7663
	rra			;7664
	and 001h		;7665
	neg		;7667
	add a,004h		;7669
	ld (ix+002h),a		;766b
	ret			;766e
L_766F:
	ld (ix+00dh),0ffh		;766f   ; al crearla: dibujo 4, 4 x 2 caracteres y cuenta 6
	ld (ix+007h),004h		;7673   ; el dibujo de la ficha (p00:5BB0) = 0x04
	ld (ix+00ah),002h		;7677   ; el alto de la ficha en caracteres = 0x02
	ld (ix+009h),004h		;767b   ; el ancho de la ficha en caracteres = 0x04
	ld (ix+002h),004h		;767f
L_7683:
	ld (ix+00eh),006h		;7683   ; una cuenta de cuadros de la ficha = 0x06
	ret			;7687
L_7688:
	call L_7696		;7688   ; el parpadeo y cada 4 cuadros con el scroll
	dec (ix+002h)		;768b
	ret nz			;768e
	ld (ix+002h),004h		;768f
	jp L_6F24		;7693
L_7696:
	dec (ix+00eh)		;7696   ; cada 6 cuadros el dibujo xor 1
	ret nz			;7699
	call L_7683		;769a
	ld a,(ix+007h)		;769d   ; lee el dibujo de la ficha (p00:5BB0)
	xor 001h		;76a0
	ld (ix+007h),a		;76a2   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;76a5
L_76A6:
	ld (ix+00dh),0ffh		;76a6   ; al crearla: 0xE99E = 0, 1 de alto, el dibujo del byte 0x76D0 + IX+0B
	xor a			;76aa
	ld (ix+00fh),a		;76ab   ; guarda otra cuenta de la ficha
	ld (0e99eh),a		;76ae
	dec a			;76b1
	ld (ix+008h),a		;76b2
	ld (ix+00ah),001h		;76b5   ; el alto de la ficha en caracteres = 0x01
	ld a,(ix+00bh)		;76b9   ; lee la variante de la ficha (0xF011 al crearla)
	ld hl,076d0h		;76bc
	call 044fch		;76bf   ; byte_de_hl: A = el byte HL + A
	ld (ix+007h),a		;76c2   ; guarda el dibujo de la ficha (p00:5BB0)
	ld a,(ix+004h)		;76c5   ; IX+0E = la y
	ld (ix+00eh),a		;76c8   ; guarda una cuenta de cuadros de la ficha
L_76CB:
	ld (ix+002h),002h		;76cb
	ret			;76cf

; ----------------------------------------------------------------------
; DATOS resto_76D0: lo apuntan con el banco puesto p01:76BC (0x76D0); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:76BC (3 bytes)
;   0x76d0..0x76d3  (3 bytes)
DATA_resto_76D0:
	defb 0f2h,0efh,0f6h	; 76d0

; ======================================================================
; CODIGO 0x76d3..0x7762  (143 bytes)
; ======================================================================


L_76D3:
	call L_77A5		;76d3   ; p01:77A5, p01:7752 y cada 2 cuadros el paso
	call L_7752		;76d6
	dec (ix+002h)		;76d9
	ret nz			;76dc
	call L_76CB		;76dd
	xor a			;76e0
	ld (0e99eh),a		;76e1
	ld a,(ix+001h)		;76e4   ; segun IX+01 e IX+0B: 1 p01:773D; IX+0B 1 p01:76FD, 2 p01:772B
	dec a			;76e7
	jr z,L_773D		;76e8
	ld a,(ix+00bh)		;76ea   ; lee la variante de la ficha (0xF011 al crearla)
	dec a			;76ed
	jr z,L_76FD		;76ee
	dec a			;76f0
	jr z,L_772B		;76f1
L_76F3:
	ld a,(ix+004h)		;76f3   ; la y 8 menos (si se pasa de 0, p01:7739)
	sub 008h		;76f6
	jr c,L_7739		;76f8
	ld (ix+00eh),a		;76fa   ; guarda una cuenta de cuadros de la ficha
L_76FD:
	ld a,(0e99eh)		;76fd   ; 0xE99E - 1: con 0, 1, 4 o 6 no se mueve
	dec a			;7700
	cp 002h		;7701
	jr c,L_7720		;7703
	cp 005h		;7705
	jr z,L_7720		;7707
	cp 007h		;7709
	jr z,L_7720		;770b
	ld a,(ix+006h)		;770d   ; la x 8 menos (si se pasa de 0, p01:7739)
	sub 008h		;7710
	jr c,L_7739		;7712
	ld (ix+006h),a		;7714   ; guarda la x de la ficha
	ld a,(0e99eh)		;7717   ; sin 0xE99E, el alto + 1
	and a			;771a
	jr nz,L_7720		;771b
	inc (ix+00ah)		;771d   ; sube el alto de la ficha en caracteres
L_7720:
	ld a,(ix+00eh)		;7720   ; la y vuelve a IX+0E y 0xE99E = 0
	ld (ix+004h),a		;7723   ; guarda la y de la ficha
	xor a			;7726
	ld (0e99eh),a		;7727
	ret			;772a
L_772B:
	ld a,(ix+00ah)		;772b   ; la variante 2: solo mientras su parte de abajo quede por encima de 0xB8
	inc a			;772e
	add a,a			;772f
	add a,a			;7730
	add a,a			;7731
	add a,(ix+004h)		;7732   ; le suma la y de la ficha
	cp 0b8h		;7735
	jr c,L_76FD		;7737
L_7739:
	inc (ix+001h)		;7739   ; el paso siguiente
	ret			;773c
L_773D:
	dec (ix+00ah)		;773d   ; el alto - 1; a 0, se libera
	jp z,L_6F2F		;7740
	ld a,(ix+00bh)		;7743   ; la variante 2 baja 8
	cp 002h		;7746
	ret nz			;7748
	ld a,(ix+004h)		;7749   ; lee la y de la ficha
	add a,008h		;774c
	ld (ix+004h),a		;774e   ; guarda la y de la ficha
	ret			;7751
L_7752:
	ld a,(ix+001h)		;7752   ; en el paso 0, segun 0xE99E (que pone el escenario), la entrada de la tabla de detras
	and a			;7755
	jp nz,L_7798		;7756
	ld a,(0e99eh)		;7759
	and a			;775c
	ret z			;775d
	dec a			;775e
	call 0408fh		;775f   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7762: 8 destinos del despachador p00:408F (call en p01:775F, el
;   indice en A): 7772, 76F3, 76FD, 778F, 7772, 778A, 76F3, 7784; lo leen
;   p01:775F (16 bytes)
;   0x7762..0x7772  (16 bytes)
DATA_tabla_7762:
	defw 07772h,076f3h,076fdh,0778fh,07772h,0778ah,076f3h,07784h	; 7762

; ======================================================================
; CODIGO 0x7772..0x77bd  (75 bytes)
; ======================================================================


L_7772:
	ld a,(ix+004h)		;7772   ; IX+0E = la y + 8; la variante 2 sigue en p01:76FD
	add a,008h		;7775
	ld (ix+00eh),a		;7777   ; guarda una cuenta de cuadros de la ficha
	ld a,(ix+00bh)		;777a   ; lee la variante de la ficha (0xF011 al crearla)
	cp 002h		;777d
	jp nz,L_76FD		;777f
	jr $-87		;7782
L_7784:
	call L_778F		;7784   ; la x 8 mas y p01:76F3
	jp L_76F3		;7787
L_778A:
	call L_778F		;778a   ; la x 8 mas y p01:7772
	jr L_7772		;778d
L_778F:
	ld a,(ix+006h)		;778f   ; la x 8 mas
	add a,008h		;7792
	ld (ix+006h),a		;7794   ; guarda la x de la ficha
	ret			;7797
L_7798:
	ld a,(0e99eh)		;7798   ; en el paso 1, con 0xE99E par y distinto de 0, p01:773D
	and a			;779b
	ret z			;779c
	dec a			;779d
	ret z			;779e
	bit 0,a		;779f
	ret nz			;77a1
	jp L_773D		;77a2
L_77A5:
	ld hl,077bdh		;77a5   ; el dibujo: dos de la tabla 0x77BD + 2 x variante, alternando cada 4 cuadros
	ld a,(ix+00bh)		;77a8   ; lee la variante de la ficha (0xF011 al crearla)
	call 044f3h		;77ab   ; palabra_de_hl: DE = la palabra HL + 2 x A
	inc (ix+00fh)		;77ae   ; sube otra cuenta de la ficha
	ld a,(ix+00fh)		;77b1   ; lee otra cuenta de la ficha
	and 004h		;77b4
	jr z,L_77B9		;77b6
	ld d,e			;77b8
L_77B9:
	ld (ix+007h),d		;77b9   ; guarda el dibujo de la ficha (p00:5BB0)
	ret			;77bc

; ----------------------------------------------------------------------
; DATOS resto_77BD: lo apuntan con el banco puesto p01:77A5 (0x77BD); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:77A5 (6 bytes)
;   0x77bd..0x77c3  (6 bytes)
DATA_resto_77BD:
	defb 0f4h,0f2h,0f0h,0efh,0f8h,0f6h	; 77bd

; ======================================================================
; CODIGO 0x77c3..0x7a15  (594 bytes)
; ======================================================================


L_77C3:
	ld (ix+00dh),0ffh		;77c3   ; al crearla: IX+0D = 0xFF
L_77C7:
	ld a,(0e24ah)		;77c7   ; la espera IX+02: 0x40 (0x30 con 0xE24A) + un azar de 0 a 0x1F
	or a			;77ca
	ld c,040h		;77cb
	jr z,L_77D1		;77cd
	ld c,030h		;77cf
L_77D1:
	call 04544h		;77d1
	and 01fh		;77d4
	add a,c			;77d6
	ld (ix+002h),a		;77d7
	ret			;77da
L_77DB:
	ld a,(ix+006h)		;77db   ; por debajo de x = 0x20 se libera
	cp 020h		;77de
	jp c,L_6F2F		;77e0
	ld a,(ix+001h)		;77e3   ; paso 0: al acabar la espera, IX+0C = 1 (2 con la dificultad de 0x0A en adelante)
	or a			;77e6
	jr nz,L_7808		;77e7
	dec (ix+002h)		;77e9
	ret nz			;77ec
	ld a,(0e268h)		;77ed   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 00ah		;77f0
	ld a,001h		;77f2
	jr c,L_77F7		;77f4
	inc a			;77f6
L_77F7:
	ld (ix+00ch),a		;77f7
	inc (ix+001h)		;77fa   ; sube el paso de la ficha
L_77FD:
	call 04544h		;77fd   ; la espera: 4 + un azar de 0 a 7
	and 007h		;7800
	add a,004h		;7802
	ld (ix+002h),a		;7804
	ret			;7807
L_7808:
	dec (ix+002h)		;7808   ; paso 1: cada espera, un disparo (p01:781B); al acabar IX+0C, vuelve al paso 0
	ret nz			;780b
	call L_77FD		;780c
	call L_781B		;780f
	dec (ix+00ch)		;7812
	ret nz			;7815
	dec (ix+001h)		;7816   ; baja el paso de la ficha
	jr L_77C7		;7819
L_781B:
	bit 0,(ix+00bh)		;781b   ; el disparo hacia y = 0x10 (0x9A con el bit 0 de la variante) desde su x
	ld e,010h		;781f
	jr z,L_7825		;7821
	ld e,09ah		;7823
L_7825:
	ld d,(ix+006h)		;7825   ; 0xE385 = 1 mientras p02:8EE0 lo crea
	ld a,001h		;7828
	ld (0e385h),a		;782a
	call 08ee0h		;782d
	xor a			;7830
	ld (0e385h),a		;7831
	ret			;7834
L_7835:
	xor a			;7835   ; al crearla: la variante 0, IX+0D = 0xFF, dibujo 0x19, IX+08 = 0x63
	ld (ix+00fh),a		;7836   ; guarda otra cuenta de la ficha
	ld (ix+00bh),a		;7839   ; guarda la variante de la ficha (0xF011 al crearla)
	dec a			;783c
	ld (ix+00dh),a		;783d
	ld (ix+007h),019h		;7840   ; el dibujo de la ficha (p00:5BB0) = 0x19
	ld (ix+008h),063h		;7844
	ld (ix+009h),00ah		;7848   ; 10 x 13 caracteres y el paso 0x80
	ld (ix+00ah),00dh		;784c   ; el alto de la ficha en caracteres = 0x0D
	ld (ix+001h),080h		;7850   ; el paso de la ficha = 0x80
	ld de,0e3ebh		;7854   ; las 4 piezas de 0xE3EB: 0, 2, 4 y 6 con un azar en la cifra alta
	ld b,004h		;7857
L_7859:
	ld a,b			;7859   ; la pieza k: la cuenta 8 - 2k
	add a,a			;785a
	sub 008h		;785b
	neg		;785d
	ld (de),a			;785f
	ex de,hl			;7860
	call L_7952		;7861   ; y un azar en la cifra alta
	ex de,hl			;7864
	inc de			;7865
	djnz L_7859		;7866
	call L_799D		;7868   ; p01:799D y la espera de p01:790B
	call L_790B		;786b
L_786E:
	ld c,000h		;786e   ; IX+02 = IX+08 / 0x14 + 1
	ld a,(ix+008h)		;7870
L_7873:
	sub 014h		;7873
	inc c			;7875
	jr nc,L_7873		;7876
	ld (ix+002h),c		;7878
	ret			;787b
L_787C:
	ld a,(ix+001h)		;787c   ; con el paso 0xFF, p01:78A7
	inc a			;787f
	jr z,L_78A7		;7880
	call L_793F		;7882   ; las piezas cuentan (p01:793F); sin 0xE327 no hace mas
	ld a,(0e327h)		;7885   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	and a			;7888
	ret z			;7889
	ld (ix+00dh),003h		;788a   ; IX+0D = 3, los disparos (p01:795F) y el movimiento (p01:7916)
	call L_795F		;788e
	call L_7916		;7891
	ld a,(ix+001h)		;7894   ; segun la cifra baja del paso: 1 p01:78B3, 2 p01:78C5; 0 cuenta IX+0C
	and 00fh		;7897
	dec a			;7899
	jr z,L_78B3		;789a
	dec a			;789c
	jr z,L_78C5		;789d
	dec (ix+00ch)		;789f
	ret nz			;78a2
	inc (ix+001h)		;78a3   ; sube el paso de la ficha
	ret			;78a6
L_78A7:
	dec (ix+002h)		;78a7   ; paso 0xFF: al acabar IX+02 se libera (y 0xE3EA = 0)
	ret nz			;78aa
	xor a			;78ab
	ld (ix+000h),a		;78ac   ; guarda el tipo de la ficha (0: libre)
	ld (0e3eah),a		;78af
	ret			;78b2
L_78B3:
	ld a,(ix+00bh)		;78b3   ; la cifra alta de la variante = 3 y la cuenta 0x10
	and 00fh		;78b6
	or 030h		;78b8
	ld (ix+00bh),a		;78ba   ; guarda la variante de la ficha (0xF011 al crearla)
	ld (ix+00ch),010h		;78bd
	inc (ix+001h)		;78c1   ; sube el paso de la ficha
	ret			;78c4
L_78C5:
	dec (ix+00ch)		;78c5   ; cada 0x10 cuadros, dos del tipo 0x0E en y + 0x18 e y + 0x38
	ret nz			;78c8
	ld (ix+00ch),010h		;78c9
	ld b,002h		;78cd
L_78CF:
	push bc			;78cf   ; las dos: la de arriba en y + 0x18 y la de abajo en y + 0x38
	ld a,b			;78d0
	ld e,018h		;78d1
	dec a			;78d3
	jr z,L_78D8		;78d4
	ld e,038h		;78d6
L_78D8:
	ld a,(ix+004h)		;78d8   ; lee la y de la ficha
	add a,e			;78db
	ld e,a			;78dc
	ld d,(ix+006h)		;78dd   ; lee la x de la ficha
	ld bc,00000h		;78e0
	ld hl,0e3bah		;78e3   ; 0xE3BA cuenta: una de cada 16, B = 1
	inc (hl)			;78e6
	ld a,(hl)			;78e7
	and 00fh		;78e8
	jr nz,L_78ED		;78ea
	inc b			;78ec
L_78ED:
	ld a,00eh		;78ed
	call 08b20h		;78ef
	pop bc			;78f2
	djnz L_78CF		;78f3
	call 04373h		;78f5   ; el sonido 0x4B
	ld a,(ix+00bh)		;78f8   ; la variante 0x10 menos; al llegar la cifra alta a 0, la cifra baja del paso
	sub 010h		;78fb
	ld (ix+00bh),a		;78fd   ; guarda la variante de la ficha (0xF011 al crearla)
	and 0f0h		;7900
	ret nz			;7902
	ld a,(ix+001h)		;7903   ; lee el paso de la ficha
	and 0f0h		;7906
	ld (ix+001h),a		;7908   ; guarda el paso de la ficha
L_790B:
	ld a,(0e268h)		;790b   ; IX+0C = 0x12 - dificultad
	neg		;790e
	add a,012h		;7910
	ld (ix+00ch),a		;7912
	ret			;7915
L_7916:
	dec (ix+002h)		;7916   ; cada IX+02 cuadros se mueve 8 arriba o abajo segun el bit 0 de la variante
	ret nz			;7919
	call L_786E		;791a
	bit 0,(ix+00bh)		;791d   ; mira el bit 0 de la variante de la ficha (0xF011 al crearla)
	ld a,(ix+004h)		;7921   ; lee la y de la ficha
	jr nz,L_792C		;7924
	sub 008h		;7926
	jr c,L_7936		;7928
	jr L_7932		;792a
L_792C:
	add a,008h		;792c   ; hacia abajo hasta 0x48
	cp 049h		;792e
	jr nc,L_7936		;7930
L_7932:
	ld (ix+004h),a		;7932   ; guarda la y de la ficha
	ret			;7935
L_7936:
	ld a,(ix+00bh)		;7936   ; en el borde cambia de sentido
	xor 001h		;7939
	ld (ix+00bh),a		;793b   ; guarda la variante de la ficha (0xF011 al crearla)
	ret			;793e
L_793F:
	ld hl,0e3ebh		;793f   ; las 4 piezas de 0xE3EB cuentan 0x10 cada una
	ld b,004h		;7942
L_7944:
	call L_794B		;7944
	inc hl			;7947
	djnz L_7944		;7948
	ret			;794a
L_794B:
	ld a,(hl)			;794b   ; al acabar la cuenta, otra al azar (R) en la cifra alta y la baja xor 1
	sub 010h		;794c
	ld (hl),a			;794e
	and 0f0h		;794f
	ret nz			;7951
L_7952:
	ld a,r		;7952   ; la cifra alta de (HL) al azar (R) y la baja xor 1
	and 070h		;7954
	ld c,a			;7956
	ld a,(hl)			;7957
	and 00fh		;7958
	or c			;795a
	xor 001h		;795b
	ld (hl),a			;795d
	ret			;795e
L_795F:
	ld a,(0e22ch)		;795f   ; con 0xE22C, solo con la dificultad de 8 en adelante
	and a			;7962
	jr z,L_796B		;7963
	ld a,(0e268h)		;7965   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;7968
	ret c			;796a
L_796B:
	dec (ix+00eh)		;796b   ; cada 8 cuadros (IX+0E), un disparo desde x - 8 y una y al azar
	ret nz			;796e
	ld (ix+00eh),008h		;796f   ; una cuenta de cuadros de la ficha = 0x08
	ld a,(ix+006h)		;7973   ; lee la x de la ficha
	sub 008h		;7976
	ld d,a			;7978
	call 04544h		;7979
	adc a,c			;797c
	and 01ch		;797d
	add a,010h		;797f
	add a,(ix+004h)		;7981   ; le suma la y de la ficha
	ld e,a			;7984
	call 08edch		;7985
	ld a,(ix+001h)		;7988   ; el paso 0x10 menos; al llegar a 0, el bit 7
	sub 010h		;798b
	ld (ix+001h),a		;798d   ; guarda el paso de la ficha
	and 0f0h		;7990
	ret nz			;7992
	ld a,(ix+001h)		;7993   ; lee el paso de la ficha
	and 00fh		;7996
	or 080h		;7998
	ld (ix+001h),a		;799a   ; guarda el paso de la ficha
L_799D:
	call 08c4ah		;799d   ; IX+0E = lo que da p02:8C4A
	ld (ix+00eh),a		;79a0   ; guarda una cuenta de cuadros de la ficha
	ret			;79a3
L_79A4:
	ld (ix+00dh),0ffh		;79a4   ; al crearla: 4 x 2 caracteres, dibujo 0x1D y cuenta 2
	ld (ix+009h),004h		;79a8   ; el ancho de la ficha en caracteres = 0x04
	ld (ix+00ah),002h		;79ac   ; el alto de la ficha en caracteres = 0x02
	ld (ix+002h),002h		;79b0
	ld (ix+007h),01dh		;79b4   ; el dibujo de la ficha (p00:5BB0) = 0x1D
	ret			;79b8
L_79B9:
	ld a,(ix+001h)		;79b9   ; paso 0: espera a que el jugador (0xE406) quede a la derecha
	dec a			;79bc
	jr z,L_79CC		;79bd
	dec a			;79bf
	ret z			;79c0
	ld a,(0e406h)		;79c1   ; lee la x del jugador
	cp (ix+006h)		;79c4   ; compara con la x de la ficha
	ret c			;79c7
L_79C8:
	inc (ix+001h)		;79c8   ; sube el paso de la ficha
	ret			;79cb
L_79CC:
	dec (ix+002h)		;79cc   ; paso 1: cada 2 cuadros baja 8 hasta tocar algo (p01:7A91)
	ret nz			;79cf
	ld (ix+002h),002h		;79d0
	ld a,(ix+004h)		;79d4   ; lee la y de la ficha
	add a,008h		;79d7
	ld (ix+004h),a		;79d9   ; guarda la y de la ficha
	add a,008h		;79dc
	ld l,a			;79de
	call L_7A91		;79df
	ret nc			;79e2
	dec (ix+00ah)		;79e3   ; al tocar: el alto - 1, el paso siguiente y el sonido 0x4C
	call L_79C8		;79e6
	jp 04378h		;79e9   ; sonido_4C: pide el sonido 0x4C
L_79EC:
	ld (ix+00dh),0ffh		;79ec   ; al crearla: 4 x 4 caracteres, dibujo 0x1E
	ld (ix+009h),004h		;79f0   ; el ancho de la ficha en caracteres = 0x04
	ld (ix+00ah),004h		;79f4   ; el alto de la ficha en caracteres = 0x04
	ld (ix+007h),01eh		;79f8   ; el dibujo de la ficha (p00:5BB0) = 0x1E
	call L_7A5E		;79fc
	ld a,(ix+00bh)		;79ff   ; la cuenta IX+02 = IX+0E = el byte 0x7A15 + variante
	ld hl,07a15h		;7a02
	call 044fch		;7a05   ; byte_de_hl: A = el byte HL + A
	ld (ix+002h),a		;7a08
	ld (ix+00eh),a		;7a0b   ; guarda una cuenta de cuadros de la ficha
	call 04544h		;7a0e   ; una de cada dos empieza bajando
	rra			;7a11
	ret nc			;7a12
	jr $+62		;7a13

; ----------------------------------------------------------------------
; DATOS resto_7A15: lo apuntan con el banco puesto p01:7A02 (0x7A15); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:7A02 (4 bytes)
;   0x7a15..0x7a19  (4 bytes)
DATA_resto_7A15:
	defb 001h,004h,006h,008h	; 7a15

; ======================================================================
; CODIGO 0x7a19..0x7a27  (14 bytes)
; ======================================================================


L_7A19:
	ld a,(ix+006h)		;7a19   ; con la x en 0 o en 0xF0 o mas, nada; si no, su paso (tabla de detras)
	cp 0f0h		;7a1c
	ret nc			;7a1e
	or a			;7a1f
	ret z			;7a20
	ld a,(ix+001h)		;7a21   ; lee el paso de la ficha
	call 0408fh		;7a24   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7A27: 4 destinos del despachador p00:408F (call en p01:7A24, el
;   indice en A): 7A2F, 7A55, 7A6C, 7A85; lo leen p01:7A24 (8 bytes)
;   0x7a27..0x7a2f  (8 bytes)
DATA_tabla_7A27:
	defw 07a2fh,07a55h,07a6ch,07a85h	; 7a27  -> L_7A2F L_7A55 L_7A6C L_7A85

; ======================================================================
; CODIGO 0x7a2f..0x7a9f  (112 bytes)
; ======================================================================


L_7A2F:
	dec (ix+002h)		;7a2f   ; baja: cada IX+0E cuadros, 8 mas mientras no toque nada 0x20 mas abajo
	ret nz			;7a32
	ld a,(ix+00eh)		;7a33   ; lee una cuenta de cuadros de la ficha
	ld (ix+002h),a		;7a36
	ld a,(ix+004h)		;7a39   ; lee la y de la ficha
	add a,020h		;7a3c
	ld l,a			;7a3e
	call L_7A91		;7a3f
	jr c,L_7A4E		;7a42
	ld b,008h		;7a44
L_7A46:
	ld a,(ix+004h)		;7a46   ; lee la y de la ficha
	add a,b			;7a49
	ld (ix+004h),a		;7a4a   ; guarda la y de la ficha
	ret			;7a4d
L_7A4E:
	call 0437dh		;7a4e   ; toca: el sonido 0x4D y el paso siguiente
L_7A51:
	inc (ix+001h)		;7a51   ; sube el paso de la ficha
	ret			;7a54
L_7A55:
	dec (ix+00fh)		;7a55   ; la espera IX+0F y el paso siguiente
	ret nz			;7a58
	call L_7A5E		;7a59
	jr L_7A51		;7a5c
L_7A5E:
	ld a,(ix+00bh)		;7a5e   ; la espera: 0x28 (8 con la variante)
	or a			;7a61
	ld a,008h		;7a62
	jr nz,L_7A68		;7a64
	ld a,028h		;7a66
L_7A68:
	ld (ix+00fh),a		;7a68   ; guarda otra cuenta de la ficha
	ret			;7a6b
L_7A6C:
	dec (ix+002h)		;7a6c   ; sube: cada IX+0E cuadros 8 menos mientras no toque nada 8 por encima
	ret nz			;7a6f
	ld a,(ix+00eh)		;7a70   ; lee una cuenta de cuadros de la ficha
	ld (ix+002h),a		;7a73
	ld a,(ix+004h)		;7a76   ; lee la y de la ficha
	sub 008h		;7a79
	ld l,a			;7a7b
	call L_7A91		;7a7c
	jr c,L_7A4E		;7a7f
	ld b,0f8h		;7a81
	jr L_7A46		;7a83
L_7A85:
	dec (ix+00fh)		;7a85   ; la espera y vuelta al paso 0
	ret nz			;7a88
	call L_7A5E		;7a89
	ld (ix+001h),000h		;7a8c   ; el paso de la ficha = 0x00
	ret			;7a90
L_7A91:
	ld a,(ix+006h)		;7a91   ; el caracter del escenario en x + 8 y la y de L; acarreo si pasa de 0xE330
	add a,008h		;7a94
	ld h,a			;7a96
	call 05168h		;7a97
	ld a,(0e330h)		;7a9a   ; lee el primer caracter del escenario que choca (el byte 0x58DF + fase)
	cp (hl)			;7a9d
	ret			;7a9e

; ----------------------------------------------------------------------
; DATOS resto_7A9F: lo apuntan con el banco puesto p01:6F7D (0x7A9F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6F7D (80 bytes)
;   0x7a9f..0x7aef  (80 bytes)
DATA_resto_7A9F:
	defb 0a7h,07ah,0cbh,07ah,0b9h,07ah,0ddh,07ah,090h,001h,002h,004h,003h,001h,002h,004h	; 7a9f  .z.z.z.z........
	defb 003h,0c0h,020h,0c0h,040h,0c0h,020h,0c0h,040h,000h,090h,004h,003h,001h,002h,004h	; 7aaf  .. .@. .@.......
	defb 003h,001h,002h,0c0h,040h,0c0h,020h,0c0h,040h,0c0h,020h,000h,090h,041h,071h,071h	; 7abf  ....@. .@. ..Aqq
	defb 0f1h,041h,071h,071h,0f1h,051h,051h,041h,041h,051h,051h,041h,041h,000h,090h,071h	; 7acf  .Aqq.QQAAQQAA..q
	defb 0f1h,041h,071h,071h,0f1h,041h,071h,041h,041h,051h,051h,041h,041h,051h,051h,000h	; 7adf  .Aqq.AqAAQQAAQQ.

; ======================================================================
; CODIGO 0x7aef..0x7b13  (36 bytes)
; ======================================================================


L_7AEF:
	ld iy,0e470h		;7aef   ; los 9 disparos de 0xE470 (IY), cada uno con la rutina de su tipo
	ld b,009h		;7af3   ; B = 9
L_7AF5:
	push bc			;7af5   ; cada disparo, con su rutina
	call L_7B02		;7af6
	ld bc,00010h		;7af9   ; el siguiente (0x10)
	add iy,bc		;7afc
	pop bc			;7afe
	djnz L_7AF5		;7aff
	ret			;7b01
L_7B02:
	ld a,(iy+000h)		;7b02   ; IY+00 = el tipo (0 libre); del 4 en adelante vuelven por p01:7B23
	or a			;7b05
	ret z			;7b06   ; libre, nada
	cp 004h		;7b07   ; del tipo 4 en adelante
	jr c,L_7B0F		;7b09
	ld hl,07b23h		;7b0b
	push hl			;7b0e
L_7B0F:
	dec a			;7b0f   ; el tipo - 1
	call 0408fh		;7b10   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7B13: 11 destinos del despachador p00:408F (call en p01:7B10, el
;   indice en A): 7DA1, 7DDE, 7F07, 7E34, 7D07, 7CB3, 7CB3, 7C03, 7EFD, 870A,
;   8787; lo leen p01:7B10 (22 bytes)
;   0x7b13..0x7b29  (22 bytes)
DATA_tabla_7B13:
	defw 07da1h,07ddeh,07f07h,07e34h,07d07h,07cb3h,07cb3h,07c03h	; 7b13
	defw 07efdh,0870ah,08787h	; 7b23  -> L_7EFD 0x870a 0x8787

; ======================================================================
; CODIGO 0x7b29..0x7d97  (622 bytes)
; ======================================================================


L_7B29:
	ld b,a			;7b29   ; IY+0C = A (IY+0D en el tipo 5)
	ld a,(iy+000h)		;7b2a   ; el tipo 5
	cp 005h		;7b2d
	jr z,L_7B35		;7b2f
	ld (iy+00ch),b		;7b31   ; IY+0C = B
	ret			;7b34
L_7B35:
	ld (iy+00dh),b		;7b35   ; IY+0D = B
	ret			;7b38
L_7B39:
	xor a			;7b39   ; 0xE434 = 0
	ld (0e434h),a		;7b3a   ; guarda los cuadros con el boton 1 pulsado (a 0x0F dispara otra vez)
	ret			;7b3d
L_7B3E:
	ld a,(0e400h)		;7b3e   ; sin jugador (0xE400 a 0 o con el bit 7), nada
	dec a			;7b41
	ret m			;7b42
	ld a,(0e208h)		;7b43   ; el boton 1 recien pulsado dispara; mantenido, cada 15 cuadros (0xE434)
	and 010h		;7b46   ; recien pulsado (0xE208): dispara
	jr nz,L_7B59		;7b48
	ld a,(0e209h)		;7b4a   ; lee los mandos (el joystick 1 y las filas 4 y 8 del teclado)
	and 010h		;7b4d   ; sin pulsar: 0xE434 = 0
	jr z,L_7B39		;7b4f
	ld hl,0e434h		;7b51   ; apunta a los cuadros con el boton 1 pulsado (a 0x0F dispara otra vez)
	inc (hl)			;7b54   ; + 1
	ld a,(hl)			;7b55
	cp 00fh		;7b56   ; hasta 0x0F, nada
	ret c			;7b58
L_7B59:
	call L_7B39		;7b59   ; las tres fichas que disparan: 0xE400, 0xE410 y 0xE420
	ld ix,0e400h		;7b5c   ; apunta a el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	exx			;7b60
	ld de,00300h		;7b61   ; E' = 0, 0x20, 0x40: su sitio en la tabla de disparos
L_7B64:
	exx			;7b64   ; cada ficha que dispara, con algo dentro
	ld a,(ix+000h)		;7b65   ; con algo dentro
	or a			;7b68
	call nz,L_7B7A		;7b69   ; p01:7B7A
	ld bc,00010h		;7b6c   ; la siguiente: 0x10 mas alla y su hueco de disparos 0x20 mas alla
	add ix,bc		;7b6f
	exx			;7b71
	ld a,e			;7b72   ; E' + 0x20
	add a,020h		;7b73
	ld e,a			;7b75
	dec d			;7b76   ; las 3
	jr nz,L_7B64		;7b77
	ret			;7b79
L_7B7A:
	ld a,(0e436h)		;7b7a   ; segun 0xE436: 1 p01:7CD6; 4 p01:7C74; los demas, lo normal
	dec a			;7b7d
	jr z,L_7B92		;7b7e   ; el efecto 1: p01:7B92
	cp 003h		;7b80   ; el 4: p01:7B86
	jr z,L_7B86		;7b82
	jr L_7B97		;7b84   ; los demas: p01:7B97
L_7B86:
	call L_7C74		;7b86   ; el del efecto 4 (p01:7C74)
	ld a,(0e430h)		;7b89   ; con 0xE430, p01:7D47
	or a			;7b8c
	call nz,L_7D47		;7b8d
	jr L_7BA5		;7b90
L_7B92:
	call L_7CD6		;7b92   ; el del efecto 1 (p01:7CD6)
	jr L_7BAC		;7b95
L_7B97:
	ld a,(0e430h)		;7b97   ; con 0xE430, p01:7D47; con 0xE431, p01:7DB7
	or a			;7b9a
	call nz,L_7D47		;7b9b
	ld a,(0e431h)		;7b9e   ; con 0xE431
	or a			;7ba1
	call nz,L_7DB7		;7ba2
L_7BA5:
	ld a,(0e432h)		;7ba5   ; con 0xE432, p01:7DF5
	or a			;7ba8
	call nz,L_7DF5		;7ba9
L_7BAC:
	push ix		;7bac   ; el jugador (0xE400) con 0xE436 = 2: p01:7BCC
	pop hl			;7bae
	ld de,0e400h		;7baf   ; apunta a el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	rst 20h			;7bb2   ; solo el jugador
	jr nz,L_7BBC		;7bb3
	ld a,(0e436h)		;7bb5   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 002h		;7bb8
	jr z,L_7BCC		;7bba
L_7BBC:
	ld a,(0e436h)		;7bbc   ; con 0xE436 = 8, o con 0xE433, p01:7EB2
	cp 008h		;7bbf   ; el efecto 8: p01:7EB2
	jp z,L_7EB2		;7bc1
	ld a,(0e433h)		;7bc4   ; con 0xE433, p01:7EB2
	or a			;7bc7
	call nz,L_7EB2		;7bc8
	ret			;7bcb
L_7BCC:
	ld a,(ix+004h)		;7bcc   ; dentro de la pantalla (y < 0xA5, x < 0xE8) y con su hueco de 0xE4D0 libre:
	cp 0a5h		;7bcf
	ret nc			;7bd1
	ld a,(ix+006h)		;7bd2
	cp 0e8h		;7bd5
	ret nc			;7bd7
	ld hl,0e4d0h		;7bd8   ; su hueco de 0xE4D0 (E' / 2)
	exx			;7bdb
	ld a,e			;7bdc
	exx			;7bdd
	sra a		;7bde
	add a,l			;7be0
	ld l,a			;7be1
	ld a,(hl)			;7be2
	or a			;7be3
	ret nz			;7be4
	ld (hl),008h		;7be5   ; tipo 8, en y + 0x0C, dibujo 0x28, color 6, 0x10 y 0x0C x 0x0C
	inc l			;7be7   ; IY+01 = 0
	ld (hl),000h		;7be8
	ld de,00c00h		;7bea   ; DE = 0x0C00: y + 0x0C
	call L_7FE6		;7bed
	inc l			;7bf0   ; el dibujo 0x28, el color 6 y 0x10
	ld (hl),028h		;7bf1
	inc l			;7bf3
	ld (hl),006h		;7bf4
	inc l			;7bf6
	ld (hl),010h		;7bf7
	ld a,l			;7bf9   ; 0x0C x 0x0C
	add a,004h		;7bfa
	ld l,a			;7bfc
	ld (hl),00ch		;7bfd
	inc l			;7bff
	ld (hl),00ch		;7c00
	ret			;7c02
L_7C03:
	ld a,(0e436h)		;7c03   ; sin 0xE436, se acaba
	and a			;7c06
	jp z,L_7E2F		;7c07
	ld a,(iy+001h)		;7c0a   ; con IY+01 distinto de 1: si no toca el escenario 0x10 mas abajo, p01:7C4C
	dec a			;7c0d
	jr z,L_7C1E		;7c0e   ; IY+01 = 1: p01:7C1E
	ld h,(iy+005h)		;7c10   ; H = la x, L = la y + 0x10
	ld a,(iy+003h)		;7c13
	add a,010h		;7c16
	ld l,a			;7c18
	call L_7FB0		;7c19   ; choca? (p01:7FB0)
	jr nc,L_7C4C		;7c1c
L_7C1E:
	ld ix,0e500h		;7c1e   ; mira las 12 fichas de 0xE500 (menos las del tipo 0x26 y sin el bit 1 de IX+10)
	ld b,00ch		;7c22   ; B = 12
L_7C24:
	push bc			;7c24   ; cada ficha de 0xE500
	ld a,(ix+000h)		;7c25   ; lee el tipo de la ficha (0: libre)
	and a			;7c28
	jr z,L_7C42		;7c29
	cp 026h		;7c2b   ; salvo las vacias y las del tipo 0x26
	jr z,L_7C42		;7c2d
	bit 1,(ix+010h)		;7c2f   ; y solo con el bit 1 de IX+10
	jr z,L_7C42		;7c33
	ld a,(ix+004h)		;7c35   ; a menos de 0x10 en y: p03:A706
	sub (iy+003h)		;7c38   ; su y menos la del disparo
	add a,010h		;7c3b
	cp 020h		;7c3d
	call c,0a706h		;7c3f   ; muere (p03:A706)
L_7C42:
	pop bc			;7c42   ; la siguiente (0x40)
	ld de,00040h		;7c43   ; 0x40 bytes
	add ix,de		;7c46
	djnz L_7C24		;7c48
	jr L_7C63		;7c4a   ; y con el scroll
L_7C4C:
	dec (iy+008h)		;7c4c   ; IY+08 cuenta; al acabar, IY+01 = 1
	jr nz,L_7C56		;7c4f
	ld (iy+001h),001h		;7c51   ; IY+01 = 1
	ret			;7c55
L_7C56:
	ld a,(iy+003h)		;7c56   ; baja 2 hasta y = 0xA8 (si no, se acaba)
	add a,002h		;7c59   ; + 2
	cp 0a8h		;7c5b
	jp nc,L_7E2F		;7c5d
	ld (iy+003h),a		;7c60
L_7C63:
	ld a,(0e320h)		;7c63   ; con el scroll, la x 8 menos; al salirse, se acaba
	and a			;7c66
	ret z			;7c67
	ld a,(iy+005h)		;7c68   ; la x - 8
	sub 008h		;7c6b
	jp c,L_7E2F		;7c6d
	ld (iy+005h),a		;7c70
	ret			;7c73
L_7C74:
	ld hl,0e480h		;7c74   ; con 0xE436 = 4: un disparo del tipo 6 en el hueco de 0xE480
	call L_7FD0		;7c77   ; su hueco libre (p01:7FD0)
	ret nz			;7c7a
	ld a,006h		;7c7b   ; IY+00 = 6
	ld (hl),a			;7c7d
	inc l			;7c7e
	ld (hl),004h		;7c7f   ; IY+01 = 4
	ld de,00800h		;7c81   ; en (y + 8, x) alineado a 8, la cifra de la y + 0x20 y 0x10 x 8
	call L_7FE6		;7c84
	and 0f8h		;7c87   ; la x, de 8 en 8
	ld (hl),a			;7c89
	ld d,020h		;7c8a
	call L_7FF5		;7c8c   ; el byte de detras (p01:7FF5)
	ld a,l			;7c8f
	add a,004h		;7c90
	ld l,a			;7c92
	ld (hl),002h		;7c93
	inc l			;7c95
	inc l			;7c96
	ld (hl),010h		;7c97
	inc l			;7c99
	ld (hl),008h		;7c9a
	jp 04242h		;7c9c   ; y el sonido 0x07
L_7C9F:
	push iy		;7c9f   ; la y 6 menos (al pasar de 0, se acaba)
	pop hl			;7ca1
	inc l			;7ca2   ; HL = IY+03 (la y)
	inc l			;7ca3
	inc l			;7ca4
	ld a,(hl)			;7ca5   ; la y 6 menos
	sub 006h		;7ca6
	jp c,L_7E2F		;7ca8   ; al pasar de 0, se acaba
	ld (hl),a			;7cab
	inc l			;7cac
	inc l			;7cad
	ld d,020h		;7cae   ; la cifra alta de la y: el dibujo
	jp L_7FF8		;7cb0   ; en el byte de detras (p01:7FF8)
L_7CB3:
	call L_7C9F		;7cb3   ; cada 4 cuadros la x 8 menos y el largo IY+0A + 1 (o + 2)
	dec (iy+001h)		;7cb6   ; cada 4 cuadros:
	ret nz			;7cb9
	ld (iy+001h),004h		;7cba   ; IY+01 = 4
	ld a,(iy+005h)		;7cbe
	or a			;7cc1
	ld b,001h		;7cc2   ; B = 1 con la x en 0
	jr z,L_7CCC		;7cc4
	inc b			;7cc6   ; la x 8 menos (si no esta en 0) y el largo + 2
	sub 008h		;7cc7
	ld (iy+005h),a		;7cc9
L_7CCC:
	ld a,(iy+00ah)		;7ccc   ; el largo + B
	add a,b			;7ccf
	ld (iy+00ah),a		;7cd0
	jp L_7E6D		;7cd3   ; sin pasar del borde (p01:7E6D)
L_7CD6:
	ld hl,0e470h		;7cd6   ; con 0xE436 = 1: un disparo del tipo 5 en 0xE470 desde (y, x + 0x10)
	call L_7FD0		;7cd9   ; su hueco libre (p01:7FD0)
	ret nz			;7cdc
	ld (hl),005h		;7cdd   ; IY+00 = 5, IY+01 = 4
	inc l			;7cdf
	ld (hl),004h		;7ce0
	ld a,(ix+004h)		;7ce2
	inc l			;7ce5
	inc l			;7ce6
	and 0f8h		;7ce7   ; la y de la ficha, de 8 en 8
	ld (hl),a			;7ce9
	ld a,(ix+006h)		;7cea
	add a,010h		;7ced
	inc l			;7cef
	inc l			;7cf0
	and 0f8h		;7cf1   ; la x + 0x10, de 8 en 8
	ld (hl),a			;7cf3
	inc l			;7cf4
	ld (hl),01fh		;7cf5   ; dibujo 0x1F, 0x10 x 0x10 y el sonido 0x05
	inc l			;7cf7
	inc l			;7cf8
	inc l			;7cf9
	inc l			;7cfa
	ld (hl),002h		;7cfb
	inc l			;7cfd
	inc l			;7cfe
	ld (hl),010h		;7cff
	inc l			;7d01
	ld (hl),010h		;7d02
	jp 04238h		;7d04   ; sonido_05: pide el sonido 0x05
L_7D07:
	ld a,(iy+005h)		;7d07   ; la x 8 mas (al salirse, se acaba); cada 4 cuadros crece IY+0A
	add a,008h		;7d0a
	jp c,L_7E2F		;7d0c   ; al salirse, se acaba
	ld (iy+005h),a		;7d0f
	dec (iy+001h)		;7d12   ; cada 4 cuadros:
	ret nz			;7d15
	ld (iy+001h),004h		;7d16   ; IY+01 = 4
	ld a,(iy+003h)		;7d1a
	or a			;7d1d
	ld b,001h		;7d1e   ; B = 1 con la y en 0
	jr z,L_7D28		;7d20
	inc b			;7d22   ; la y 8 menos (si no esta en 0) y el largo + 2
	sub 008h		;7d23
	ld (iy+003h),a		;7d25
L_7D28:
	ld a,(iy+00ah)		;7d28   ; el largo IY+0A + B
	add a,b			;7d2b
	ld (iy+00ah),a		;7d2c
	ld a,(iy+003h)		;7d2f   ; sin pasar del borde: (y / 8 + largo) no llega a 0x17
	rra			;7d32   ; y / 8
	rra			;7d33
	rra			;7d34
	and 01fh		;7d35
	add a,(iy+00ah)		;7d37
	sub 017h		;7d3a   ; + el largo - 0x17: si no llega, nada
	ret c			;7d3c
	inc a			;7d3d   ; lo que se pase, fuera del largo
	neg		;7d3e
	add a,(iy+00ah)		;7d40
	ld (iy+00ah),a		;7d43
	ret			;7d46
L_7D47:
	dec a			;7d47   ; con 0xE430 = 1 en 0xE470; con mas, en 0xE470 o 0xE480
	jr z,L_7D5B		;7d48   ; 0xE430 = 1: p01:7D5B
	ld hl,0e470h		;7d4a   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	call L_7FD0		;7d4d
	jr z,L_7D77		;7d50   ; libre, ahi
	ld hl,0e480h		;7d52
	call L_7FD0		;7d55
	jr z,L_7D77		;7d58   ; libre, ahi
	ret			;7d5a
L_7D5B:
	ld hl,0e470h		;7d5b   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	call L_7FD0		;7d5e
	jr nz,$+76		;7d61   ; ocupado: 0xE435 = 1 (p01:7DAD)
	ld a,(0e436h)		;7d63   ; con 0xE436 = 4, o si el de 0xE480 esta libre
	cp 004h		;7d66
	jr z,L_7D77		;7d68   ; con el efecto 4, ahi
	push hl			;7d6a
	ld bc,00010h		;7d6b   ; el de 0xE480 (0x10 mas alla)
	add hl,bc			;7d6e
	ld a,(hl)			;7d6f
	or a			;7d70
	pop hl			;7d71
	jr nz,$+59		;7d72   ; ocupado: 0xE435 = 1 (p01:7DAD)
	call L_7DB1		;7d74   ; libre: 0xE435 = 0 (p01:7DB1)
L_7D77:
	ld (hl),001h		;7d77   ; un disparo del tipo 1 en (y + 8, x + 8) y el de su personaje (tabla de detras)
	inc l			;7d79
	ld de,00808h		;7d7a
	call L_7FE6		;7d7d   ; (y + 8, x + 8)
	and 0f8h		;7d80   ; la x, de 8 en 8
	ld (hl),a			;7d82
	ld d,01bh		;7d83
	call L_7FF5		;7d85   ; el byte de detras (p01:7FF5)
	ld a,l			;7d88
	add a,006h		;7d89
	ld l,a			;7d8b
	ld (hl),008h		;7d8c
	inc l			;7d8e
	ld (hl),002h		;7d8f
	ld a,(0e24eh)		;7d91   ; lee el personaje (de 0 a 4; se elige en p01:64C7)
	call 0408fh		;7d94   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_7D97: 5 destinos del despachador p00:408F (call en p01:7D94, el
;   indice en A): 4341, 4346, 434B, 4350, 4229; lo leen p01:7D94 (10 bytes)
;   0x7d97..0x7da1  (10 bytes)
DATA_tabla_7D97:
	defw 04341h,04346h,0434bh,04350h,04229h	; 7d97

; ======================================================================
; CODIGO 0x7da1..0x7fff  (606 bytes)
; ======================================================================


L_7DA1:
	ld a,(iy+005h)		;7da1   ; la x 0x0C mas (al salirse, se acaba)
	add a,00ch		;7da4
	jp c,L_7E2F		;7da6   ; al salirse, se acaba
	ld (iy+005h),a		;7da9
	ret			;7dac
L_7DAD:
	ld a,001h		;7dad   ; 0xE435 = 1
	jr L_7DB3		;7daf
L_7DB1:
	ld a,000h		;7db1   ; 0xE435 = 0
L_7DB3:
	ld (0e435h),a		;7db3
	ret			;7db6
L_7DB7:
	ld a,(0e435h)		;7db7   ; sin 0xE435 y con el hueco de 0xE480: un disparo del tipo 2
	or a			;7dba
	ret nz			;7dbb   ; con 0xE435, nada
	ld hl,0e480h		;7dbc
	call L_7FD0		;7dbf   ; su hueco libre (p01:7FD0)
	ret nz			;7dc2
	ld (hl),002h		;7dc3   ; IY+00 = 2
	inc l			;7dc5
	ld de,00808h		;7dc6
	call L_7FE6		;7dc9   ; (y + 8, x + 8)
	inc l			;7dcc   ; dibujo 0x18, color 5, 8 x 2 y el sonido 0x03
	ld (hl),018h		;7dcd
	inc l			;7dcf
	ld (hl),005h		;7dd0
	ld a,l			;7dd2
	add a,005h		;7dd3
	ld l,a			;7dd5
	ld (hl),008h		;7dd6
	inc l			;7dd8
	ld (hl),002h		;7dd9
	jp 0422eh		;7ddb   ; sonido_03: pide el sonido 0x03
L_7DDE:
	ld a,(iy+003h)		;7dde   ; en diagonal: la y 6 menos y la x 6 mas
	sub 006h		;7de1
	jp c,L_7E2F		;7de3   ; al pasar de 0, se acaba
	ld (iy+003h),a		;7de6
	ld a,(iy+005h)		;7de9
	add a,006h		;7dec
	jp c,L_7E2F		;7dee   ; al salirse, se acaba
	ld (iy+005h),a		;7df1
	ret			;7df4
L_7DF5:
	ld hl,0e470h		;7df5   ; con 0xE432: un disparo del tipo 4 en 0xE470 que se queda con IX (su ficha)
	call L_7FD0		;7df8
	ret nz			;7dfb
	ld (hl),004h		;7dfc   ; IY+00 = 4 e IY+01 = 0
	inc l			;7dfe
	ld (hl),000h		;7dff
	ld de,00810h		;7e01   ; en (y + 8, x + 0x10) alineado a 8
	call L_7FE6		;7e04
	and 0f8h		;7e07   ; la x, de 8 en 8
	ld (hl),a			;7e09
	ld d,020h		;7e0a
	call L_7FF5		;7e0c   ; el byte siguiente (p01:7FF5)
	inc l			;7e0f
	inc l			;7e10
	push ix		;7e11   ; IY+08/09 = la ficha que lo dispara (IX)
	pop bc			;7e13
	ld (hl),c			;7e14
	inc l			;7e15
	ld (hl),b			;7e16
	inc l			;7e17
	ld (hl),000h		;7e18
	inc l			;7e1a
	ld a,(0e432h)		;7e1b   ; dibujo 0x0F (0x1C si 0xE432 no es 1) y el sonido 0x04
	dec a			;7e1e
	ld a,00fh		;7e1f   ; 0xE432 = 1: el 0x0F
	jr z,L_7E25		;7e21
	ld a,01ch		;7e23
L_7E25:
	ld (hl),a			;7e25
	inc l			;7e26
	ld (hl),000h		;7e27   ; IY+0C = 0
	inc l			;7e29
	ld (hl),002h		;7e2a   ; IY+0D = 2
	jp 04233h		;7e2c   ; sonido_04: pide el sonido 0x04
L_7E2F:
	ld (iy+000h),000h		;7e2f   ; el disparo se acaba
	ret			;7e33
L_7E34:
	push iy		;7e34   ; segun IY+01: 0 sigue a su ficha (IY+08/09), 1 p01:7E89, mas p01:7E98
	pop hl			;7e36
	inc l			;7e37   ; HL = IY + 1
	ld a,(hl)			;7e38
	dec a			;7e39
	jr z,L_7E89		;7e3a
	jp p,L_7E98		;7e3c
	ld c,(iy+008h)		;7e3f   ; IX = la ficha que lo disparo (IY+08/09)
	ld b,(iy+009h)		;7e42
	push bc			;7e45
	pop ix		;7e46
	ld de,00810h		;7e48   ; su posicion: (y + 8, x + 0x10); si la x pasa de 0xF8, se acaba
	call L_7FE6		;7e4b
	and 0f8h		;7e4e   ; su x, de 8 en 8
	cp 0f8h		;7e50
	jr nc,L_7E2F		;7e52
	ld (hl),a			;7e54
	ld d,020h		;7e55   ; el byte de detras (p01:7FF5)
	call L_7FF5		;7e57
	ld a,004h		;7e5a   ; HL = IY+0A (el largo)
	add a,l			;7e5c
	ld l,a			;7e5d
	ld b,004h		;7e5e   ; 4 veces: el largo + 1 e IY+0B - 1; al llegar IY+0B a 0, el paso siguiente
L_7E60:
	inc (hl)			;7e60   ; el largo + 1 e IY+0B - 1
	inc l			;7e61
	dec (hl)			;7e62
	jr z,L_7E6A		;7e63   ; a 0, el paso siguiente
	dec l			;7e65   ; hasta 4 veces
	djnz L_7E60		;7e66   ; las 4
	jr L_7E6D		;7e68
L_7E6A:
	inc (iy+001h)		;7e6a
L_7E6D:
	ld a,(iy+00ah)		;7e6d   ; el largo IY+0A no pasa del borde derecho
	add a,a			;7e70   ; x 8
	add a,a			;7e71
	add a,a			;7e72
	neg		;7e73   ; HL = 0 - 8 x largo - x
	sub (iy+005h)		;7e75
	ret nc			;7e78   ; sin pasarse, nada
	neg		;7e79   ; lo que se pasa, en columnas
	rra			;7e7b
	rra			;7e7c
	rra			;7e7d
	and 01fh		;7e7e
	sub (iy+00ah)		;7e80   ; fuera del largo
	neg		;7e83   ; IY+0A = el largo que cabe
	ld (iy+00ah),a		;7e85
	ret			;7e88
L_7E89:
	call L_7EA9		;7e89   ; la x 0x20 mas; con el largo a 0 se acaba
	jr c,L_7E2F		;7e8c   ; fuera de la pantalla, se acaba
	call L_7E6D		;7e8e   ; lo que cabe
	ld a,(iy+00ah)		;7e91   ; sin largo, se acaba
	or a			;7e94
	ret nz			;7e95
	jr L_7E2F		;7e96
L_7E98:
	call L_7EA9		;7e98   ; la x 0x20 mas y el largo 5 menos
	jr c,L_7E2F		;7e9b   ; fuera, se acaba
	ld a,(iy+00ah)		;7e9d   ; el largo - 5; sin largo, se acaba
	sub 005h		;7ea0
	jr c,L_7E2F		;7ea2
	inc a			;7ea4   ; + 1
	ld (iy+00ah),a		;7ea5
	ret			;7ea8
L_7EA9:
	ld a,(iy+005h)		;7ea9   ; la x 0x20 mas
	add a,020h		;7eac   ; la x + 0x20; acarreo al salirse
	ld (iy+005h),a		;7eae
	ret			;7eb1
L_7EB2:
	ld a,(0e436h)		;7eb2   ; con 0xE436 = 8, BC = 0x5005; si no 0x1C0A
	cp 008h		;7eb5
	ld bc,01c0ah		;7eb7   ; BC = 0x1C0A: dibujo 0x1C, color 0x0A
	jr nz,L_7EBF		;7eba
	ld bc,05005h		;7ebc   ; con el efecto 8, dibujo 0x50, color 5
L_7EBF:
	ld a,(0e433h)		;7ebf   ; E = 0 con 0xE433 = 1, 1 si no
	ld e,000h		;7ec2
	dec a			;7ec4
	jr z,L_7EC8		;7ec5
	inc e			;7ec7
L_7EC8:
	ld a,(ix+004h)		;7ec8   ; dentro de la pantalla y con su hueco de 0xE4D0 libre: un disparo del tipo 3
	cp 0a5h		;7ecb   ; por debajo de 0xA5 en y
	ret nc			;7ecd
	ld a,(ix+006h)		;7ece
	cp 0e8h		;7ed1   ; y por debajo de 0xE8 en x
	ret nc			;7ed3
	ld hl,0e4d0h		;7ed4   ; su hueco de 0xE4D0 (E' / 2)
	exx			;7ed7
	ld a,e			;7ed8
	exx			;7ed9
	sra a		;7eda
	add a,l			;7edc
	ld l,a			;7edd
	ld a,(hl)			;7ede   ; su hueco libre
	or a			;7edf
	ret nz			;7ee0
	ld (hl),003h		;7ee1   ; IY+00 = 3 e IY+01 = E
	inc l			;7ee3
	ld (hl),e			;7ee4
	ld de,00808h		;7ee5   ; en (y + 8, x + 8)
	call L_7FE6		;7ee8
	inc l			;7eeb   ; dibujo B, color C; IY+09 = 1 con 0xE436 = 8 (en diagonal, p01:7F07)
	ld (hl),b			;7eec   ; IY+06 = B (el dibujo)
	inc l			;7eed
	ld (hl),c			;7eee   ; IY+07 = C (el color)
	inc l			;7eef
	ld (hl),000h		;7ef0   ; IY+08 = 0
	inc l			;7ef2
	ld a,(0e436h)		;7ef3   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 008h		;7ef6
	ld a,001h		;7ef8
	jr z,L_7EFD		;7efa
	xor a			;7efc
L_7EFD:
	ld (hl),a			;7efd   ; IY+09 = A
	inc l			;7efe
	inc l			;7eff
	inc l			;7f00
	ld (hl),008h		;7f01   ; IY+0C = 8 (el ancho)
	inc l			;7f03
	ld (hl),002h		;7f04   ; IY+0D = 2
	ret			;7f06
L_7F07:
	ld a,(iy+009h)		;7f07   ; con IY+09 distinto de 0, p01:7FB7
	and a			;7f0a
	jp nz,L_7FB7		;7f0b
	push iy		;7f0e   ; mira el escenario debajo, a la derecha y en diagonal (p01:7FB0)
	pop hl			;7f10
	ld h,(iy+005h)		;7f11   ; H = la x, L = la y + 8: debajo
	ld a,(iy+003h)		;7f14
	add a,008h		;7f17
	ld l,a			;7f19
	call L_7FB0		;7f1a   ; choca? (p01:7FB0)
	jr nc,L_7F50		;7f1d
	ld a,(iy+005h)		;7f1f   ; en diagonal: (y + 8, x + 8)
	add a,008h		;7f22
	ld h,a			;7f24
	ld a,(iy+003h)		;7f25
	add a,008h		;7f28
	ld l,a			;7f2a
	call L_7FB0		;7f2b
	jr nc,L_7F4A		;7f2e
	ld a,(iy+005h)		;7f30   ; a la derecha: (y, x + 8)
	add a,008h		;7f33
	ld h,a			;7f35
	ld l,(iy+003h)		;7f36
	call L_7FB0		;7f39
	jp c,L_7E2F		;7f3c   ; choca de frente: se acaba
	ld a,(iy+003h)		;7f3f   ; alineado a 8 y p01:7F85
	and 0f8h		;7f42
	ld (iy+003h),a		;7f44
	jp L_7F85		;7f47
L_7F4A:
	call L_7F62		;7f4a   ; en la diagonal: baja (p01:7F62)
	jp L_7F85		;7f4d
L_7F50:
	ld (iy+006h),01ch		;7f50   ; dibujo 0x1C; DE = 0x100 (0x80 con el bit 0 de IY+01)
	bit 0,(iy+001h)		;7f54   ; con el bit 0 de IY+01, la mitad
	ld de,00100h		;7f58
	jr z,L_7F5F		;7f5b
	ld e,080h		;7f5d
L_7F5F:
	call L_7F9E		;7f5f   ; avanza (p01:7F9E)
L_7F62:
	ld (iy+006h),01ch		;7f62   ; baja: la y + 4 (6 con el bit 0)
	bit 0,(iy+001h)		;7f66   ; con el bit 0 de IY+01, 6
	ld de,00400h		;7f6a
	jr z,L_7F71		;7f6d
	ld d,006h		;7f6f
L_7F71:
	ld a,(iy+002h)		;7f71   ; la y (16 bits) + DE
	add a,e			;7f74
	ld (iy+002h),a		;7f75
	ld a,(iy+003h)		;7f78
	adc a,d			;7f7b
	cp 0a8h		;7f7c   ; hasta y = 0xA8
	jp nc,L_7E2F		;7f7e
	ld (iy+003h),a		;7f81
	ret			;7f84
L_7F85:
	ld a,(0e203h)		;7f85   ; el dibujo 0x1C o 0x20 cada 2 cuadros
	and 002h		;7f88   ; cada 2 cuadros
	ld a,01ch		;7f8a
	jr z,L_7F90		;7f8c
	ld a,020h		;7f8e
L_7F90:
	ld (iy+006h),a		;7f90
	bit 0,(iy+001h)		;7f93   ; con el bit 0 de IY+01, 6
	ld de,00400h		;7f97
	jr z,L_7F9E		;7f9a
	ld d,006h		;7f9c
L_7F9E:
	ld a,(iy+004h)		;7f9e   ; avanza: la x + 4 (6 con el bit 0); al salirse, se acaba
	add a,e			;7fa1   ; la x (16 bits) + DE
	ld (iy+004h),a		;7fa2
	ld a,(iy+005h)		;7fa5
	adc a,d			;7fa8
	jp c,L_7E2F		;7fa9
	ld (iy+005h),a		;7fac
	ret			;7faf
L_7FB0:
	ld a,(0e330h)		;7fb0   ; C = 0xE330 y p02:82C3
	ld c,a			;7fb3
	jp 082c3h		;7fb4
L_7FB7:
	ld a,(iy+003h)		;7fb7   ; en diagonal: la y y la x 6 mas
	add a,006h		;7fba   ; la y + 6, hasta 0xA8
	cp 0a8h		;7fbc
	jp nc,L_7E2F		;7fbe
	ld (iy+003h),a		;7fc1
	ld a,(iy+005h)		;7fc4   ; la x + 6; al salirse, se acaba
	add a,006h		;7fc7
	jp c,L_7E2F		;7fc9
	ld (iy+005h),a		;7fcc
	ret			;7fcf
L_7FD0:
	ld a,(ix+004h)		;7fd0   ; Z si la ficha esta dentro (y < 0xA6, x < 0xD9) y su hueco (HL + E') esta libre
	cp 0a6h		;7fd3   ; de 0xA6 en adelante, NZ
	jr nc,L_7FE4		;7fd5
	ld a,(ix+006h)		;7fd7
	cp 0d9h		;7fda   ; de 0xD9 en adelante, NZ
	jr nc,L_7FE4		;7fdc
	exx			;7fde   ; HL + E': el hueco de esta ficha
	ld a,e			;7fdf
	exx			;7fe0
	add a,l			;7fe1
	ld l,a			;7fe2
	ld a,(hl)			;7fe3
L_7FE4:
	or a			;7fe4   ; Z si esta libre
	ret			;7fe5
L_7FE6:
	ld a,(ix+004h)		;7fe6   ; IY+03 = la y + D y IY+05 = la x + E
	add a,d			;7fe9   ; + D
	inc l			;7fea   ; en IY+03
	inc l			;7feb
	ld (hl),a			;7fec
L_7FED:
	ld a,(ix+006h)		;7fed   ; IY+05 = la x de IX + E
	add a,e			;7ff0   ; + E
	inc l			;7ff1   ; en IY+05
	inc l			;7ff2
	ld (hl),a			;7ff3
	ret			;7ff4
L_7FF5:
	ld a,(ix+004h)		;7ff5   ; el byte de detras: los bits 1-2 de la y + D
L_7FF8:
	rra			;7ff8   ; los bits 1-2 de la y + D, en el byte siguiente
	and 003h		;7ff9
	add a,d			;7ffb   ; + D
	inc l			;7ffc
	ld (hl),a			;7ffd
	ret			;7ffe

; ----------------------------------------------------------------------
; DATOS partida_7FFF: los 1 primeros bytes de una instruccion de 3 (11 10 EB)
;   que sigue en el banco 2: el trazador de un solo banco no puede verla
;   entera (tools/bancos.py); lo leen p01:7FFF (1 bytes)
;   0x7fff..0x8000  (1 bytes)
L_7FFF:
	defb 011h	; 7fff
