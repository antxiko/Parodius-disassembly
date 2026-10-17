; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 07 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6053  (83 bytes)
; ======================================================================


L_6000:
	jp L_6027		;6000   ; la secuencia de 0xE222 = 1: empieza (p00:4B48)
L_6003:
	jp L_6048		;6003   ; y cada cuadro (p00:4B53)
L_6006:
	jp L_619C		;6006   ; antes de los graficos del jefe 3 (p00:447A)
L_6009:
	jp L_7C37		;6009   ; la secuencia de 0xE222 = 2: empieza (p00:4DA0)
L_600C:
	jp L_7C53		;600c   ; y cada cuadro (p00:4DAC)
L_600F:
	jp 0815eh		;600f   ; empieza_lista3: 0xE3F4 = HL (la lista de 3 bytes), 0xE3F1 = 0, 0xE3F0 = 2
L_6012:
	jp 0816bh		;6012   ; p08:816B
L_6015:
	jp 09bd3h		;6015   ; al poner la pausa (p01:6829): p08:9BD3
L_6018:
	jp 09be8h		;6018   ; en la pausa, las palabras (p08:9BE8)
L_601B:
	jp 09d08h		;601b   ; el viaje al sitio secreto (p08:9D08)
L_601E:
	jp 09d77h		;601e   ; los sitios secretos (p08:9D77)
L_6021:
	jp L_61B0		;6021   ; p07:61B0
L_6024:
	jp L_61C4		;6024   ; p07:61C4
L_6027:
	call 04f0dh		;6027   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call 04314h		;602a   ; sonido_31: pide el sonido 0x31
	xor a			;602d   ; 0xE22A = 0
	ld (0e22ah),a		;602e
	ld a,001h		;6031   ; 0xE222 = 1
	ld (0e222h),a		;6033
	ld hl,00000h		;6036   ; la escena (0xE223) y el subpaso (0xE224) a 0
	ld (0e223h),hl		;6039
	ld hl,00000h		;603c
	ld (0e216h),hl		;603f   ; guarda la cuenta de interrupciones (16 bits)
	ld a,099h		;6042   ; el reloj a 0x99 (p07:606C)
	call L_606C		;6044
	ret			;6047
L_6048:
	call L_607C		;6048   ; las esperas en segundos (p07:607C)
	ld bc,(0e223h)		;604b   ; C = la escena, B = el subpaso
	ld a,c			;604f
	call 0408fh		;6050   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	ld hl,0e223h		;605f   ; la escena siguiente y el subpaso a 0
	inc (hl)			;6062
	inc hl			;6063
	ld (hl),000h		;6064
	ret			;6066
L_6067:
	ld hl,0e224h		;6067   ; el subpaso siguiente
	inc (hl)			;606a
	ret			;606b
L_606C:
	ld hl,0e21fh		;606c   ; apunta a la cuenta de 0x3C cuadros del reloj
	ld (hl),03ch		;606f   ; 0xE21F = 0x3C
	inc hl			;6071
	ld (hl),a			;6072   ; 0xE220 = A
	ret			;6073
L_6074:
	ld hl,0e380h		;6074   ; una espera de A segundos: 0xE380 = 0x3C, 0xE381 = A
	ld (hl),03ch		;6077
	inc hl			;6079
	ld (hl),a			;607a
	ret			;607b
L_607C:
	ld hl,0e380h		;607c   ; cada 0x3C cuadros (0xE380), 0xE381 baja hasta 0: una espera en segundos
	dec (hl)			;607f
	ret nz			;6080
	ld (hl),03ch		;6081   ; 0xE380 = 0x3C otra vez
	inc hl			;6083
	ld a,(hl)			;6084   ; 0xE381 (los segundos), si no es 0, uno menos
	and a			;6085
	ret z			;6086
	dec a			;6087
	ld (hl),a			;6088
	ret			;6089
L_608A:
	ld a,b			;608a   ; la escena 0, segun el subpaso
	call 0408fh		;608b   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 056f9h		;6096   ; 0: los caracteres de 0xA000 (p00:56F9)
	ld de,07526h		;6099   ; las rachas de 0x7526 en 0x2128 (los colores)
	ld hl,02128h		;609c
	call 04f4eh		;609f   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld hl,00128h		;60a2   ; 0x488 bytes desde 0x0128 a 0xF0 (p00:4F3D)
	ld bc,00488h		;60a5
	ld a,0f0h		;60a8
	call 04f3dh		;60aa
	call L_61D8		;60ad   ; los caracteres a 0 (p07:61D8)
	ld de,06fb5h		;60b0   ; las rachas de 0x6FB5 a la tabla de nombres
	ld hl,03800h		;60b3
	call 04f7fh		;60b6   ; rachas: descomprime las rachas de DE en la VRAM HL
	jr $-82		;60b9   ; el subpaso siguiente
L_60BB:
	call L_6201		;60bb   ; 1: la cortinilla aparece (p07:6201)
	ret nz			;60be
	jr $-88		;60bf   ; al acabar, el siguiente
L_60C1:
	call L_6182		;60c1   ; 2: al llegar al tiempo (p07:6182)
	ret c			;60c4
	call L_61F7		;60c5   ; desaparece (p07:61F7)
	jr $-97		;60c8   ; y el siguiente
L_60CA:
	call L_622B		;60ca   ; 3: al acabar (p07:622B), la escena siguiente
	ret nz			;60cd
	jr $-111		;60ce
L_60D0:
	call L_614F		;60d0   ; la escena 1: p07:614F
	ret			;60d3
L_60D4:
	call L_614F		;60d4   ; la 2: p07:614F
	ret			;60d7
L_60D8:
	call L_614F		;60d8   ; la 3: p07:614F
	ret			;60db
L_60DC:
	ld a,b			;60dc   ; la escena 4, segun el subpaso (el 0 como las de 1 a 3, p07:615B)
	call 0408fh		;60dd   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call L_620F		;60e6   ; 1: al aparecer (p07:620F), la pantalla de los 5 (p08:9A5B)
	ret nz			;60e9
	call 09a5bh		;60ea
	jp L_6067		;60ed
L_60F0:
	call 09aeeh		;60f0   ; 2: p08:9AEE; al llegar al tiempo, la escena siguiente
	call L_6182		;60f3
	ret c			;60f6
	jp L_605F		;60f7
L_60FA:
	ld a,b			;60fa   ; la escena 5, segun el subpaso
	call 0408fh		;60fb   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;6102   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call 05478h		;6105   ; p00:5478
	call 056f9h		;6108   ; los caracteres de 0xA000 (p00:56F9)
	ld hl,00008h		;610b   ; 0x120 bytes desde 0x0008 a 0xF0
	ld bc,00120h		;610e
	ld a,0f0h		;6111
	call 00056h		;6113   ; BIOS FILVRM - Fills VRAM with value
	ld de,07526h		;6116   ; las rachas de 0x7526 en 0x3128
	ld hl,03128h		;6119
	call 04f7fh		;611c   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld hl,01128h		;611f   ; 0x488 bytes desde 0x1128 a 0xF0
	ld bc,00488h		;6122
	ld a,0f0h		;6125
	call 00056h		;6127   ; BIOS FILVRM - Fills VRAM with value
	call 054c4h		;612a   ; p00:54C4
	ld de,07c15h		;612d   ; la lista de 0x7C15 a la VRAM
	call 04f5eh		;6130   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	ld a,007h		;6133   ; el letrero 7
	call L_7C9F		;6135
	ld a,008h		;6138   ; 8 segundos de espera
	call L_6074		;613a
	jp L_6067		;613d
L_6140:
	call L_62B1		;6140   ; el letrero (p07:62B1) y p00:45F5; al llegar al tiempo (p07:6182), 0xE222 = 0 y se acaba
	call 045f5h		;6143   ; p00:45F5
	call L_6182		;6146
	ret c			;6149
	xor a			;614a
	ld (0e222h),a		;614b
	ret			;614e
L_614F:
	ld a,b			;614f   ; segun el subpaso (escenas 1 a 3)
	call 0408fh		;6150   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;615b   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_6256		;615e   ; 0: sus graficos (p07:6256)
	call L_61E4		;6161   ; los caracteres de 0x1008 a 0 (p07:61E4)
	call L_6298		;6164   ; y sus rachas (p07:6298)
	jp L_6067		;6167
L_616A:
	call L_620F		;616a   ; 1: la cortinilla aparece
	ret nz			;616d
	jp L_6067		;616e
L_6171:
	call L_6182		;6171   ; 2: al llegar al tiempo, desaparece
	ret c			;6174
	call L_61F7		;6175
	jp L_6067		;6178
L_617B:
	call L_6239		;617b   ; 3: al acabar, la escena siguiente
	ret nz			;617e
	jp L_605F		;617f
L_6182:
	ld a,(0e223h)		;6182   ; acarreo hasta que 0xE216 llegue a la palabra 0x6190 + 2 x escena
	ld de,06190h		;6185
	call 044ech		;6188   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,(0e216h)		;618b   ; lee la cuenta de interrupciones (16 bits)
	rst 20h			;618e
	ret			;618f

; ----------------------------------------------------------------------
; DATOS tiempos_6190: 6 palabras, una por 0xE223 (de 0 a 5; p07:6185: 0x6190 +
;   2 x 0xE223): el tiempo con el que se compara el contador 0xE216 (rst 20h);
;   lo leen p07:6185 (12 bytes)
;   0x6190..0x619c  (12 bytes)
DATA_tiempos_6190:
	defw 002d0h,005dch,007f8h,00a14h,01608h,01770h	; 6190

; ======================================================================
; CODIGO 0x619c..0x62a7  (267 bytes)
; ======================================================================


L_619C:
	ld de,07526h		;619c   ; las rachas de 0x7526 en 0x2130
	ld hl,02130h		;619f
	call 04f7fh		;61a2   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld hl,00130h		;61a5   ; 0x488 bytes desde 0x0130 a 0xF0
	ld bc,00488h		;61a8
	ld a,0f0h		;61ab
	jp 00056h		;61ad   ; BIOS FILVRM - Fills VRAM with value
L_61B0:
	ld de,07526h		;61b0   ; las rachas de 0x7526 en 0x2128 (los tres tercios)
	ld hl,02128h		;61b3
	call 04f4eh		;61b6   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld hl,00008h		;61b9   ; 0x700 bytes desde 0x0008 a 0xF0 (los tres tercios)
	ld bc,00700h		;61bc
	ld a,0f0h		;61bf
	jp 04f3dh		;61c1
L_61C4:
	ld de,07526h		;61c4   ; las rachas de 0x7526 en 0x2928
	ld hl,02928h		;61c7
	call 04f7fh		;61ca   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld hl,00808h		;61cd   ; 0x700 bytes desde 0x0808 a 0xF0
	ld bc,00700h		;61d0
	ld a,0f0h		;61d3
	jp 00056h		;61d5   ; BIOS FILVRM - Fills VRAM with value
L_61D8:
	ld hl,00008h		;61d8   ; 0x7F8 bytes desde 0x0008 a 0 (los tres tercios)
	ld bc,007f8h		;61db
	xor a			;61de
	call 04f3dh		;61df
	jr L_61EE		;61e2
L_61E4:
	ld hl,01008h		;61e4   ; 0x7F8 bytes desde 0x1008 a 0
	ld bc,007f8h		;61e7
	xor a			;61ea
	call 00056h		;61eb   ; BIOS FILVRM - Fills VRAM with value
L_61EE:
	xor a			;61ee
	ld (0e300h),a		;61ef   ; la cortinilla desde la linea 0 (0xE300) y 0xE301 = 1: aparece
	inc a			;61f2
	ld (0e301h),a		;61f3
	ret			;61f6
L_61F7:
	ld a,002h		;61f7   ; 0xE301 = 2: desaparece
	ld (0e301h),a		;61f9
	xor a			;61fc
	ld (0e300h),a		;61fd   ; desde la linea 0 (0xE300)
	ret			;6200
L_6201:
	ld c,0f0h		;6201   ; aparece: C = 0xF0 en los tercios 0x0808, 0x0008 y 0x1008
	ld hl,00808h		;6203
	call L_623D		;6206
	ld hl,00008h		;6209
	call L_623D		;620c
L_620F:
	ld c,0f0h		;620f   ; C = 0xF0
L_6211:
	ld hl,01008h		;6211   ; en 0x1008
	call L_623D		;6214
	ld a,(0e203h)		;6217   ; cada 4 cuadros
	and 003h		;621a
	ret nz			;621c
	ld hl,0e300h		;621d   ; la linea siguiente (0xE300); a las 8, 0xE301 = 0
	ld a,(hl)			;6220
	inc a			;6221
	ld (hl),a			;6222
	cp 008h		;6223
	ret nz			;6225
	xor a			;6226   ; 0xE301 = 0: acabada
	ld (0e301h),a		;6227
	ret			;622a
L_622B:
	ld c,000h		;622b   ; desaparece: C = 0 en 0x0808, 0x0008 y 0x1008
	ld hl,00808h		;622d
	call L_623D		;6230
	ld hl,00008h		;6233
	call L_623D		;6236
L_6239:
	ld c,000h		;6239   ; C = 0
	jr L_6211		;623b
L_623D:
	ld a,(0e300h)		;623d   ; la linea 0xE300 de los caracteres: cada 4 cuadros, C en 0xD3 de ellos (de 8 en 8 bytes)
	call 04085h		;6240   ; hl_mas_a: HL = HL + A
	ld a,(0e203h)		;6243   ; lee la cuenta de cuadros del juego
	and 003h		;6246
	ret nz			;6248
	ld a,c			;6249   ; A = C
	ld b,0d3h		;624a   ; B = 0xD3 caracteres
	ld de,00008h		;624c
L_624F:
	call 0004dh		;624f   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;6252   ; 8 bytes mas alla
	djnz L_624F		;6253
	ret			;6255
L_6256:
	ld a,(0e222h)		;6256   ; los graficos de la escena: 0x6311 (0x632F con 0xE222 = 2)
	cp 002h		;6259
	ld hl,06311h		;625b
	jr nz,L_6263		;625e
	ld hl,0632fh		;6260
L_6263:
	ld a,(0e223h)		;6263   ; + 6 x escena
	add a,a			;6266
	ld b,a			;6267
	add a,a			;6268
	add a,b			;6269
	call 04085h		;626a   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;626d   ; la lista de caracteres
	inc hl			;626e
	ld d,(hl)			;626f
	inc hl			;6270
	push de			;6271
	pop ix		;6272
	push hl			;6274
	call 048feh		;6275   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	pop hl			;6278
	xor a			;6279   ; 0xF000 = 0: en horizontal
	ld (0f000h),a		;627a
	ld e,(hl)			;627d   ; la primera lista de copias
	inc hl			;627e
	ld d,(hl)			;627f
	inc hl			;6280
	push de			;6281
	pop ix		;6282
	push hl			;6284
	call 048b7h		;6285   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	pop hl			;6288
	ld a,001h		;6289   ; 0xF000 = 1: en vertical
	ld (0f000h),a		;628b
	ld e,(hl)			;628e   ; la segunda
	inc hl			;628f
	ld d,(hl)			;6290
	push de			;6291
	pop ix		;6292
	call 048b7h		;6294   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	ret			;6297
L_6298:
	ld a,(0e223h)		;6298   ; las rachas de la escena (0x62A7 + 2 x escena)
	ld de,062a7h		;629b
	call 044ech		;629e   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,03800h		;62a1   ; a la tabla de nombres (0x3800)
	jp 04f7fh		;62a4   ; rachas: descomprime las rachas de DE en la VRAM HL

; ----------------------------------------------------------------------
; DATOS tabla_62A7: 5 punteros, uno por 0xE223 (de 0 a 4; p07:629B: 0x62A7 + 2
;   x 0xE223): rachas a 0x3800; lo leen p07:629E (10 bytes)
;   0x62a7..0x62b1  (10 bytes)
DATA_tabla_62A7:
	defw 06fb5h,07032h,070dah,071dch,07329h	; 62a7

; ======================================================================
; CODIGO 0x62b1..0x62bf  (14 bytes)
; ======================================================================


L_62B1:
	ld c,007h		;62b1   ; el letrero, una letra cada 7 cuadros (0xE308)
L_62B3:
	ld hl,0e308h		;62b3   ; la espera de 0xE308
	dec (hl)			;62b6
	ret nz			;62b7
	ld (hl),c			;62b8   ; 0xE308 = C
	ld a,(0e300h)		;62b9   ; segun 0xE300: 0 nada, 1 empieza el letrero 0xE301, 2 escribe
	call 0408fh		;62bc   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	ld a,(0e301h)		;62c6   ; los 4 bytes de 0x7A9D + 4 x 0xE301: 0xE302 el texto y 0xE304 donde va (tabla de nombres)
	ld hl,07a9dh		;62c9   ; la tabla 0x7A9D
	add a,a			;62cc   ; x 4
	add a,a			;62cd
	call 04085h		;62ce   ; hl_mas_a: HL = HL + A
	ld de,0e302h		;62d1   ; 4 bytes a 0xE302-0xE305
	ld bc,00004h		;62d4
	ldir		;62d7
	ld hl,(0e304h)		;62d9   ; 0xE306 = el principio de la linea
	ld (0e306h),hl		;62dc
	ld hl,0e300h		;62df   ; 0xE300 = 2: a escribir
	inc (hl)			;62e2
	ret			;62e3
L_62E4:
	ld hl,(0e302h)		;62e4   ; la letra siguiente de 0xE302: 0xFF acaba, 0xFE otra linea
	ld a,(hl)			;62e7   ; la letra
	inc hl			;62e8
	ld (0e302h),hl		;62e9   ; 0xE302 + 1
	cp 0ffh		;62ec   ; 0xFF acaba
	jr z,L_62FF		;62ee
	cp 0feh		;62f0   ; 0xFE: otra linea
	jr z,L_6304		;62f2
	ld hl,(0e304h)		;62f4   ; a la VRAM en 0xE304 y la siguiente
	call 0004dh		;62f7   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;62fa   ; 0xE304 + 1
	ld (0e304h),hl		;62fb
	ret			;62fe
L_62FF:
	xor a			;62ff
	ld (0e300h),a		;6300   ; acabado: 0xE300 = 0
	ret			;6303
L_6304:
	ld hl,(0e306h)		;6304   ; otra linea: 0x40 mas abajo (dos filas) y una espera de 0x20 cuadros
	ld de,00040h		;6307   ; + 0x40
	add hl,de			;630a
	ld (0e306h),hl		;630b
	ld (0e304h),hl		;630e
	ld a,020h		;6311   ; 0xE308 = 0x20
	ld (0e308h),a		;6313
	ret			;6316

; ----------------------------------------------------------------------
; DATOS trio_6317: tres punteros de 0xE223 = 1 (p07:6263: 0x6311 + 6 x
;   0xE223): lista de caracteres y dos de copias; lo leen p07:626A (6 bytes)
;   0x6317..0x631d  (6 bytes)
DATA_trio_6317:
	defw 06353h,06380h,06393h	; 6317  -> DATA_caracteres_6353 DATA_copias_6380 DATA_copias_6393

; ----------------------------------------------------------------------
; DATOS trio_631D: tres punteros de 0xE223 = 2 (p07:6263: 0x6311 + 6 x
;   0xE223): lista de caracteres y dos de copias; lo leen p07:626A (6 bytes)
;   0x631d..0x6323  (6 bytes)
DATA_trio_631D:
	defw 0636ch,06389h,06398h	; 631d  -> DATA_caracteres_636C DATA_copias_6389 DATA_copias_6398

; ----------------------------------------------------------------------
; DATOS trio_6323: tres punteros de 0xE223 = 3 (p07:6263: 0x6311 + 6 x
;   0xE223): lista de caracteres y dos de copias; lo leen p07:626A (6 bytes)
;   0x6323..0x6329  (6 bytes)
DATA_trio_6323:
	defw 06379h,06392h,0639dh	; 6323  -> DATA_caracteres_6379 DATA_copias_6392 DATA_copias_639D

; ----------------------------------------------------------------------
; DATOS trio_6329: tres punteros de 0xE223 = 4 (p07:6263: 0x6311 + 6 x
;   0xE223): lista de caracteres y dos de copias; lo leen p07:626A (6 bytes)
;   0x6329..0x632f  (6 bytes)
DATA_trio_6329:
	defw 06353h,06380h,06393h	; 6329  -> DATA_caracteres_6353 DATA_copias_6380 DATA_copias_6393

; ----------------------------------------------------------------------
; DATOS trio_632F: tres punteros de 0xE223 = 0 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x632f..0x6335  (6 bytes)
DATA_trio_632F:
	defw 0639eh,063beh,063cch	; 632f  -> DATA_caracteres_639E DATA_copias_63BE DATA_copias_63CC

; ----------------------------------------------------------------------
; DATOS trio_6335: tres punteros de 0xE223 = 1 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x6335..0x633b  (6 bytes)
DATA_trio_6335:
	defw 063bdh,063cbh,063d1h	; 6335  -> DATA_caracteres_63BD DATA_copias_63CB DATA_copias_63D1

; ----------------------------------------------------------------------
; DATOS trio_633B: tres punteros de 0xE223 = 2 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x633b..0x6341  (6 bytes)
DATA_trio_633B:
	defw 0639eh,063beh,063cch	; 633b  -> DATA_caracteres_639E DATA_copias_63BE DATA_copias_63CC

; ----------------------------------------------------------------------
; DATOS trio_6341: tres punteros de 0xE223 = 3 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x6341..0x6347  (6 bytes)
DATA_trio_6341:
	defw 0639eh,063beh,063cch	; 6341  -> DATA_caracteres_639E DATA_copias_63BE DATA_copias_63CC

; ----------------------------------------------------------------------
; DATOS trio_6347: tres punteros de 0xE223 = 4 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x6347..0x634d  (6 bytes)
DATA_trio_6347:
	defw 0639eh,063beh,063cch	; 6347  -> DATA_caracteres_639E DATA_copias_63BE DATA_copias_63CC

; ----------------------------------------------------------------------
; DATOS trio_634D: tres punteros de 0xE223 = 5 (p07:6263: 0x632F + 6 x 0xE223,
;   con 0xE222 = 2): lista de caracteres y dos de copias; lo leen p07:626A (6
;   bytes)
;   0x634d..0x6353  (6 bytes)
DATA_trio_634D:
	defw 063bdh,063cbh,063d1h	; 634d  -> DATA_caracteres_63BD DATA_copias_63CB DATA_copias_63D1

; ----------------------------------------------------------------------
; DATOS caracteres_6353: lista de caracteres (p07:6275 -> p00:48FE) del trio
;   0x6317; lo leen p07:6275 (25 bytes)
;   0x6353..0x636c  (25 bytes)
DATA_caracteres_6353:
	defb 006h,0d2h,063h,001h,00dh,065h,006h,0f3h,063h,00bh,01ch,065h,006h,008h,064h,011h	; 6353  ..c..e..c..e..d.
	defb 026h,065h,006h,06ch,065h,035h,074h,066h,000h	; 6363  &e.le5tf.

; ----------------------------------------------------------------------
; DATOS caracteres_636C: lista de caracteres (p07:6275 -> p00:48FE) del trio
;   0x631D; lo leen p07:6275 (13 bytes)
;   0x636c..0x6379  (13 bytes)
DATA_caracteres_636C:
	defb 006h,030h,067h,001h,0cfh,069h,006h,0bdh,069h,06bh,0aeh,06ah,000h	; 636c  .0g..i..ik.j.

; ----------------------------------------------------------------------
; DATOS caracteres_6379: lista de caracteres (p07:6275 -> p00:48FE) del trio
;   0x6323; lo leen p07:6275 (7 bytes)
;   0x6379..0x6380  (7 bytes)
DATA_caracteres_6379:
	defb 006h,0b1h,06ah,06fh,046h,06dh,000h	; 6379

; ----------------------------------------------------------------------
; DATOS copias_6380: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6317; lo leen p07:6285 (9 bytes)
;   0x6380..0x6389  (9 bytes)
DATA_copias_6380:
	defb 00bh,00eh,036h,003h,052h,05dh,036h,00bh,000h	; 6380  ..6.R]6..

; ----------------------------------------------------------------------
; DATOS copias_6389: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x631D; lo leen p07:6285 (9 bytes)
;   0x6389..0x6392  (9 bytes)
DATA_copias_6389:
	defb 061h,066h,036h,005h,06bh,06dh,036h,002h,000h	; 6389  af6.km6..

; ----------------------------------------------------------------------
; DATOS copias_6392: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6323; lo leen p07:6285 (1 bytes)
;   0x6392..0x6393  (1 bytes)
DATA_copias_6392:
	defb 000h	; 6392

; ----------------------------------------------------------------------
; DATOS copias_6393: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6317; lo leen p07:6285 (5 bytes)
;   0x6393..0x6398  (5 bytes)
DATA_copias_6393:
	defb 001h,006h,036h,005h,000h	; 6393

; ----------------------------------------------------------------------
; DATOS copias_6398: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x631D; lo leen p07:6285 (5 bytes)
;   0x6398..0x639d  (5 bytes)
DATA_copias_6398:
	defb 06bh,06dh,036h,002h,000h	; 6398

; ----------------------------------------------------------------------
; DATOS copias_639D: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6323; lo leen p07:6285 (1 bytes)
;   0x639d..0x639e  (1 bytes)
DATA_copias_639D:
	defb 000h	; 639d

; ----------------------------------------------------------------------
; DATOS caracteres_639E: lista de caracteres (p07:6275 -> p00:48FE) del trio
;   0x632F; lo leen p07:6275 (31 bytes)
;   0x639e..0x63bd  (31 bytes)
DATA_caracteres_639E:
	defb 006h,0d2h,063h,001h,00dh,065h,006h,0f3h,063h,00bh,01ch,065h,006h,008h,064h,011h	; 639e  ..c..e..c..e..d.
	defb 026h,065h,006h,06ch,065h,035h,074h,066h,006h,09bh,06eh,068h,077h,06fh,000h	; 63ae  &e.le5tf..nhwo.

; ----------------------------------------------------------------------
; DATOS caracteres_63BD: lista de caracteres (p07:6275 -> p00:48FE) del trio
;   0x6335; lo leen p07:6275 (1 bytes)
;   0x63bd..0x63be  (1 bytes)
DATA_caracteres_63BD:
	defb 000h	; 63bd

; ----------------------------------------------------------------------
; DATOS copias_63BE: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x632F; lo leen p07:6285 (13 bytes)
;   0x63be..0x63cb  (13 bytes)
DATA_copias_63BE:
	defb 00bh,00eh,036h,003h,052h,05dh,036h,00bh,07dh,087h,036h,001h,000h	; 63be  ..6.R]6.}.6..

; ----------------------------------------------------------------------
; DATOS copias_63CB: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6335; lo leen p07:6285 (1 bytes)
;   0x63cb..0x63cc  (1 bytes)
DATA_copias_63CB:
	defb 000h	; 63cb

; ----------------------------------------------------------------------
; DATOS copias_63CC: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x632F; lo leen p07:6285 (5 bytes)
;   0x63cc..0x63d1  (5 bytes)
DATA_copias_63CC:
	defb 001h,006h,036h,005h,000h	; 63cc

; ----------------------------------------------------------------------
; DATOS copias_63D1: lista de copias (p07:6285/6294 -> p00:48B7) del trio
;   0x6335; lo leen p07:6285 (1 bytes)
;   0x63d1..0x63d2  (1 bytes)
DATA_copias_63D1:
	defb 000h	; 63d1

; ----------------------------------------------------------------------
; DATOS rachas_63D2: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (33 bytes)
;   0x63d2..0x63f3  (33 bytes)
DATA_rachas_63D2:
	defb 002h,000h,086h,080h,081h,041h,041h,021h,021h,003h,0c0h,005h,080h,002h,013h,085h	; 63d2  .....AA!!.......
	defb 08bh,04bh,02fh,01fh,01fh,005h,0ffh,084h,020h,040h,080h,0d0h,003h,080h,005h,040h	; 63e2  .K/..... @.....@
	defb 000h	; 63f2

; ----------------------------------------------------------------------
; DATOS rachas_63F3: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 11, ficha 1 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (21 bytes)
;   0x63f3..0x6408  (21 bytes)
DATA_rachas_63F3:
	defb 002h,0ffh,085h,0e0h,09fh,0e0h,0f0h,00fh,006h,0ffh,083h,0fch,0f8h,0f8h,004h,0ffh	; 63f3  ................
	defb 081h,0fbh,003h,0f1h,000h	; 6403

; ----------------------------------------------------------------------
; DATOS rachas_6408: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 17, ficha 2 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (261 bytes)
;   0x6408..0x650d  (261 bytes)
DATA_rachas_6408:
	defb 008h,0ffh,0a3h,0d5h,0aah,0d5h,0aah,0d5h,0eah,0d5h,0eah,0ffh,080h,040h,080h,040h	; 6408  .............@.@
	defb 0a0h,040h,0a0h,0a8h,054h,0a8h,0d4h,0aah,0d4h,0aah,0d4h,0e8h,0f4h,0e8h,0f4h,0fah	; 6418  .@..T...........
	defb 0f4h,0fah,0f4h,0ffh,0f8h,008h,005h,018h,002h,0ffh,094h,07fh,0bfh,0c7h,0c3h,0e1h	; 6428  ................
	defb 0e1h,0ffh,0ffh,0feh,0fdh,0fbh,0fbh,0f7h,0f7h,0ffh,01fh,0efh,0f7h,0f7h,0f3h,003h	; 6438  ................
	defb 0f1h,081h,0f9h,004h,0f1h,084h,0fbh,0c0h,0cfh,0cfh,004h,08fh,082h,0dfh,003h,005h	; 6448  ................
	defb 0ffh,0a3h,05fh,0fdh,0feh,0d5h,0eah,0d5h,0eah,0d5h,0aah,055h,0aah,040h,0a0h,040h	; 6458  .._........U.@.@
	defb 0a0h,040h,0a0h,040h,080h,0eah,0d5h,0eah,0d5h,0eah,0d5h,0aah,0d5h,0fah,0f5h,0fah	; 6468  .@.@............
	defb 0fdh,0fah,0fdh,0fah,0fdh,008h,020h,003h,00ch,002h,006h,002h,003h,099h,001h,0f0h	; 6478  ...... .........
	defb 0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0efh,0efh,05fh,05fh,03fh,03fh,07fh,07fh,0e1h	; 6488  .........__??...
	defb 0e1h,0e3h,0c3h,0c3h,087h,087h,007h,005h,0ffh,083h,00fh,030h,0c0h,005h,0ffh,085h	; 6498  ...........0....
	defb 00fh,0f3h,0fch,01ch,001h,006h,0ffh,094h,055h,0aah,0d5h,0eah,0f5h,0eah,0f5h,0fah	; 64a8  ........U.......
	defb 000h,080h,040h,0a0h,040h,0a0h,050h,0a0h,001h,01fh,078h,060h,004h,0c0h,090h,0ffh	; 64b8  ..@.@.P...x`....
	defb 080h,0ffh,0dfh,0efh,037h,0d7h,0e3h,0ffh,0ffh,0f8h,0e7h,0dfh,0bfh,07fh,07fh,003h	; 64c8  ....7...........
	defb 00fh,082h,087h,0c3h,003h,0e1h,002h,001h,002h,002h,004h,004h,084h,00fh,003h,081h	; 64d8  ................
	defb 081h,004h,0c0h,0a0h,0f5h,0fah,0f5h,0fah,0f5h,0fah,0f5h,0fah,050h,0a0h,050h,0a0h	; 64e8  ............P.P.
	defb 050h,0a0h,050h,0a0h,0eah,0d5h,0eah,0d5h,0eah,0d5h,0eah,0d4h,0fah,0f4h,0fah,0f4h	; 64f8  P.P.............
	defb 0fah,0f4h,0e8h,0f4h,000h	; 6508

; ----------------------------------------------------------------------
; DATOS rachas_650D: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (15 bytes)
;   0x650d..0x651c  (15 bytes)
DATA_rachas_650D:
	defb 002h,0b0h,006h,0f0h,008h,0b9h,008h,0f0h,004h,090h,004h,0f9h,008h,090h,000h	; 650d  ...............

; ----------------------------------------------------------------------
; DATOS rachas_651C: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 11, ficha 1 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (10 bytes)
;   0x651c..0x6526  (10 bytes)
DATA_rachas_651C:
	defb 002h,090h,003h,098h,082h,086h,096h,011h,090h,000h	; 651c  ..........

; ----------------------------------------------------------------------
; DATOS rachas_6526: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 17, ficha 2 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (70 bytes)
;   0x6526..0x656c  (70 bytes)
DATA_rachas_6526:
	defb 008h,090h,008h,098h,081h,088h,007h,098h,008h,086h,008h,060h,082h,099h,090h,006h	; 6526  ...........`....
	defb 0b9h,01eh,090h,082h,080h,098h,006h,090h,082h,080h,098h,005h,090h,013h,098h,008h	; 6536  ................
	defb 086h,008h,060h,008h,090h,008h,0b9h,01dh,090h,003h,0b9h,008h,090h,002h,0b9h,006h	; 6546  ..`.............
	defb 090h,010h,098h,008h,0b9h,083h,099h,0b9h,099h,015h,090h,008h,0b9h,008h,090h,010h	; 6556  ................
	defb 098h,008h,086h,008h,060h,000h	; 6566

; ----------------------------------------------------------------------
; DATOS rachas_656C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 53, ficha 3 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (264 bytes)
;   0x656c..0x6674  (264 bytes)
DATA_rachas_656C:
	defb 00ch,0ffh,09ch,01fh,0c0h,0ffh,00fh,0ffh,0ffh,0feh,0e7h,03fh,0fch,000h,000h,0ffh	; 656c  ...........?....
	defb 0cfh,007h,0e1h,0fch,07fh,03fh,003h,0ffh,0ffh,0fch,0e1h,01bh,0e6h,018h,0e0h,00bh	; 657c  .....?..........
	defb 0ffh,08ch,079h,0ceh,0e3h,0f0h,0e0h,0ffh,0ffh,0feh,0c7h,03eh,0e0h,007h,005h,0ffh	; 658c  ..y........>....
	defb 081h,01fh,003h,000h,004h,0ffh,083h,0bah,000h,000h,006h,0ffh,002h,0aah,082h,000h	; 659c  ................
	defb 0e0h,007h,0f0h,004h,0ffh,086h,000h,0aah,0aah,0ffh,000h,000h,004h,018h,004h,03ch	; 65ac  ...............<
	defb 086h,018h,081h,0c3h,0e7h,081h,0ffh,005h,000h,08bh,080h,05fh,02fh,050h,0d8h,027h	; 65bc  ..........._/P.'
	defb 003h,007h,09fh,0e7h,0ffh,005h,000h,0c7h,001h,0f8h,0e4h,01bh,0c9h,0c9h,080h,0c0h	; 65cc  ................
	defb 0f3h,0cfh,0ffh,004h,040h,003h,083h,010h,005h,001h,020h,001h,002h,002h,006h,006h	; 65dc  ....@..... .....
	defb 048h,086h,0e2h,020h,002h,040h,000h,024h,070h,020h,008h,00ch,00ch,002h,044h,00eh	; 65ec  H.. .@.$p ....D.
	defb 004h,010h,020h,060h,040h,006h,0cfh,0c6h,040h,080h,080h,036h,01ah,006h,003h,001h	; 65fc  .. `@...@..6....
	defb 001h,018h,09ah,001h,000h,006h,006h,081h,081h,0c2h,0cch,040h,040h,080h,080h,004h	; 660c  ...........@@...
	defb 000h,091h,030h,008h,005h,006h,002h,005h,00fh,00fh,0d0h,0b0h,060h,0e0h,0c0h,0a0h	; 661c  ..0.........`...
	defb 0f0h,0f0h,0e0h,007h,0f0h,081h,0e0h,00eh,0f0h,093h,0ffh,000h,000h,001h,002h,005h	; 662c  ................
	defb 005h,002h,001h,000h,0e0h,0f0h,0a8h,0b4h,0b4h,0a8h,050h,0e0h,0e0h,003h,040h,002h	; 663c  ..........P...@.
	defb 0e0h,081h,0f0h,006h,000h,08ah,0e0h,0f8h,0f8h,007h,007h,07fh,07fh,03fh,01fh,0ffh	; 664c  .............?..
	defb 004h,0f0h,094h,000h,0aah,0aah,0ffh,0f8h,0feh,0f4h,0beh,09ah,04ch,0feh,0feh,03fh	; 665c  ............L..?
	defb 03fh,01fh,00fh,0ffh,0aah,0aah,0ffh,000h	; 666c  ?.......

; ----------------------------------------------------------------------
; DATOS rachas_6674: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 53, ficha 3 de la lista de caracteres 0x6353 (p00:4925); lo leen
;   p07:6275 (188 bytes)
;   0x6674..0x6730  (188 bytes)
DATA_rachas_6674:
	defb 081h,098h,03eh,086h,081h,066h,00fh,086h,081h,099h,005h,010h,083h,0bah,0a9h,0a9h	; 6674  ..>..f..........
	defb 005h,081h,008h,061h,083h,0bah,0a9h,098h,004h,0f8h,002h,0e8h,003h,0f8h,002h,0e8h	; 6684  ...a............
	defb 085h,081h,085h,064h,065h,093h,006h,0b8h,08ah,085h,083h,098h,0c8h,084h,081h,081h	; 6694  ...de...........
	defb 061h,061h,098h,006h,0a8h,08eh,087h,082h,0a8h,087h,085h,081h,081h,061h,061h,091h	; 66a4  aa...........aa.
	defb 0d1h,0f1h,0d1h,0d1h,003h,091h,081h,0f1h,003h,091h,086h,061h,091h,0f1h,061h,061h	; 66b4  ...........a..aa
	defb 0d1h,003h,0f1h,003h,0d1h,084h,0f1h,0d1h,0d1h,061h,003h,0f1h,084h,061h,091h,061h	; 66c4  .........a...a.a
	defb 061h,003h,0d1h,009h,061h,082h,0d1h,0f1h,004h,0d1h,005h,061h,009h,091h,003h,061h	; 66d4  a...a......a...a
	defb 083h,051h,041h,051h,005h,061h,084h,051h,041h,051h,091h,014h,081h,002h,061h,081h	; 66e4  .QAQ.a.QAQ....a.
	defb 091h,003h,051h,096h,0a1h,0b1h,0f1h,0b1h,0a1h,041h,021h,051h,0a1h,0b1h,0f1h,0b1h	; 66f4  ..Q......A!Q....
	defb 0a1h,041h,071h,051h,041h,041h,071h,051h,041h,0d9h,007h,0f8h,082h,0d8h,087h,003h	; 6704  .AqQAAqQA.......
	defb 081h,002h,061h,081h,099h,005h,061h,093h,0bah,0a9h,095h,071h,071h,0f7h,074h,074h	; 6714  ..a...a....qq.tt
	defb 054h,041h,051h,041h,041h,051h,041h,010h,0bah,0a9h,090h,000h	; 6724  TAQAAQA.....

; ----------------------------------------------------------------------
; DATOS rachas_6730: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x636C (p00:4925); lo leen
;   p07:6275 (653 bytes)
;   0x6730..0x69bd  (653 bytes)
DATA_rachas_6730:
	defb 004h,000h,084h,007h,00fh,03fh,07fh,007h,000h,081h,0e0h,006h,000h,082h,001h,00fh	; 6730  .....?..........
	defb 006h,000h,082h,0b7h,087h,006h,000h,082h,0fch,0ffh,003h,000h,085h,080h,0c0h,0e0h	; 6740  ................
	defb 0f0h,0f8h,005h,000h,08ch,001h,003h,007h,000h,000h,0c0h,0f0h,0f8h,0fch,0feh,0feh	; 6750  ................
	defb 01bh,007h,000h,085h,0f8h,0fch,0fch,0feh,0feh,003h,0ffh,002h,00fh,003h,01fh,003h	; 6760  ................
	defb 03fh,002h,0ffh,086h,07fh,03eh,03eh,01ch,000h,000h,003h,03fh,088h,01fh,01eh,00ch	; 6770  ?....>>....?....
	defb 000h,000h,0f0h,0c0h,080h,007h,000h,081h,00fh,003h,0ffh,082h,003h,03fh,016h,0ffh	; 6780  .............?..
	defb 002h,003h,002h,000h,081h,0f0h,003h,0ffh,081h,0f0h,007h,0ffh,082h,0e7h,0c3h,004h	; 6790  ................
	defb 0ffh,002h,00fh,005h,000h,086h,080h,0f8h,0feh,0ffh,080h,0f8h,008h,0ffh,002h,00fh	; 67a0  ................
	defb 081h,001h,004h,000h,087h,0f8h,0feh,0c0h,0f0h,0f8h,0fch,0fch,004h,0feh,08ah,01ch	; 67b0  ................
	defb 07fh,01fh,007h,003h,07fh,001h,003h,003h,03fh,004h,000h,089h,003h,00fh,03fh,0ffh	; 67c0  ........?.....?.
	defb 003h,00fh,01fh,03fh,03fh,003h,07fh,087h,038h,000h,0fch,000h,000h,001h,01fh,007h	; 67d0  ...??...8.......
	defb 0ffh,002h,0f8h,085h,0c0h,000h,000h,0cfh,000h,008h,0ffh,002h,0c0h,006h,000h,081h	; 67e0  ................
	defb 0f0h,007h,0ffh,002h,03fh,004h,000h,081h,0fch,003h,0ffh,08ch,080h,0f0h,0fch,0ffh	; 67f0  ....?...........
	defb 080h,0c0h,0e0h,0c0h,0feh,0f8h,000h,000h,003h,001h,003h,003h,002h,007h,004h,003h	; 6800  ................
	defb 003h,001h,087h,000h,0ffh,07fh,03fh,01fh,007h,001h,004h,000h,081h,080h,003h,0c0h	; 6810  ......?.........
	defb 002h,0e0h,003h,0c0h,002h,080h,003h,000h,082h,00fh,003h,006h,000h,08dh,0feh,0fch	; 6820  ................
	defb 0f8h,0f0h,0e0h,0c0h,080h,000h,00fh,007h,003h,003h,001h,003h,000h,003h,0ffh,082h	; 6830  ................
	defb 0feh,0e0h,003h,000h,082h,007h,001h,00bh,000h,083h,03eh,0ffh,0fch,003h,0f0h,003h	; 6840  ..........>.....
	defb 0e0h,00ah,0c0h,005h,000h,083h,0c0h,0e0h,0f0h,006h,003h,004h,007h,002h,00fh,088h	; 6850  ................
	defb 01fh,03fh,03fh,07fh,000h,0c0h,0f0h,0fch,003h,0ffh,084h,03fh,0fch,03fh,00fh,003h	; 6860  .??........?.?..
	defb 007h,002h,003h,085h,0f0h,0f8h,0f8h,0fch,0fch,003h,0feh,008h,0ffh,088h,000h,060h	; 6870  ...............`
	defb 0f8h,0fch,0feh,0feh,0ffh,0ffh,007h,000h,081h,0c0h,008h,0ffh,004h,000h,004h,0ffh	; 6880  ................
	defb 002h,000h,082h,001h,03fh,009h,0ffh,008h,000h,08bh,01fh,000h,000h,0e0h,01fh,0e0h	; 6890  ....?...........
	defb 0f0h,00eh,0f8h,0f8h,001h,003h,007h,002h,006h,0c4h,002h,000h,000h,03fh,07fh,07fh	; 68a0  .............?..
	defb 041h,041h,063h,03eh,01ch,063h,063h,07fh,063h,063h,036h,01ch,000h,000h,0feh,0feh	; 68b0  AAc>.cc.cc6.....
	defb 00ch,018h,00ch,0feh,0feh,000h,01ch,036h,063h,063h,07fh,063h,003h,080h,0c0h,0f0h	; 68c0  .......6cc.c....
	defb 0f8h,0feh,00fh,03fh,0ffh,003h,007h,00fh,01fh,01fh,03fh,080h,080h,000h,000h,006h	; 68d0  ...?......?.....
	defb 01fh,070h,0f8h,0fch,0feh,000h,003h,007h,00fh,00fh,01fh,01fh,03fh,000h,003h,0e0h	; 68e0  .p..........?...
	defb 094h,060h,040h,040h,000h,0f8h,0fch,0feh,0feh,07fh,03fh,03fh,01fh,0c0h,0c0h,0e0h	; 68f0  .`@@......??....
	defb 0f0h,0f8h,0fch,07fh,01fh,003h,000h,002h,063h,08bh,036h,01ch,000h,07fh,07fh,030h	; 6900  ........c.6....0
	defb 018h,030h,07fh,07fh,00fh,004h,000h,08dh,07fh,077h,063h,000h,000h,03fh,030h,030h	; 6910  .0.......wc..?00
	defb 03eh,030h,0c0h,000h,041h,003h,049h,002h,07fh,002h,0c0h,085h,000h,063h,077h,07fh	; 6920  >0..A.I......cw.
	defb 00bh,003h,003h,004h,000h,084h,001h,00fh,03fh,07fh,004h,000h,082h,0f8h,007h,005h	; 6930  ........?.......
	defb 000h,098h,03eh,0c1h,037h,0cdh,0f2h,0c0h,00fh,03fh,0ffh,080h,0e0h,0fch,0dfh,0fch	; 6940  ..>.7....?......
	defb 0f0h,0c0h,000h,000h,01ch,03eh,0fah,0f8h,0ffh,03fh,005h,000h,082h,0f8h,0e0h,006h	; 6950  .....>...?......
	defb 000h,083h,019h,006h,001h,005h,000h,0a8h,0dfh,0aah,055h,082h,070h,00fh,000h,000h	; 6960  ..........U.p...
	defb 0fch,0ffh,0bfh,0eeh,055h,000h,0ffh,000h,02dh,0c3h,0fch,0ffh,02dh,056h,000h,0ffh	; 6970  ....U...-...-V..
	defb 00fh,05fh,007h,0ffh,0eah,050h,00fh,0f0h,0fah,0eah,0f4h,054h,088h,070h,080h,000h	; 6980  ._...P.....T.p..
	defb 008h,007h,003h,000h,085h,080h,0c0h,0e0h,0f0h,0fch,006h,000h,084h,0c0h,0f0h,000h	; 6990  ................
	defb 0f0h,006h,0ffh,002h,000h,096h,01eh,07fh,0f9h,01fh,00fh,006h,01ch,03eh,063h,041h	; 69a0  .............>cA
	defb 041h,07fh,07fh,000h,067h,06eh,07ch,066h,063h,063h,07eh,000h,000h	; 69b0  A...gn|fcc~..

; ----------------------------------------------------------------------
; DATOS rachas_69BD: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 107, ficha 1 de la lista de caracteres 0x636C (p00:4925); lo leen
;   p07:6275 (18 bytes)
;   0x69bd..0x69cf  (18 bytes)
DATA_rachas_69BD:
	defb 090h,01ch,03eh,063h,041h,041h,07fh,07fh,000h,067h,06eh,07ch,066h,063h,063h,07eh	; 69bd  ..>cAA...gn|fcc~
	defb 000h,000h	; 69cd

; ----------------------------------------------------------------------
; DATOS rachas_69CF: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x636C (p00:4925); lo leen
;   p07:6275 (223 bytes)
;   0x69cf..0x6aae  (223 bytes)
DATA_rachas_69CF:
	defb 076h,0e0h,002h,0feh,005h,0ffh,081h,0eeh,004h,000h,004h,0eeh,008h,0ffh,081h,0feh	; 69cf  v...............
	defb 007h,0e0h,002h,0feh,008h,0f0h,005h,0feh,00ah,0e0h,00bh,0feh,008h,0e0h,00ah,0feh	; 69df  ................
	defb 005h,0e0h,003h,0feh,009h,0e0h,00ah,0feh,081h,0e0h,00ch,0feh,005h,0e0h,00ah,0feh	; 69ef  ................
	defb 005h,0e0h,00bh,0feh,009h,0e0h,008h,0feh,004h,0e0h,056h,090h,031h,096h,002h,090h	; 69ff  ..........V.1...
	defb 007h,096h,020h,060h,020h,080h,005h,098h,003h,080h,08ah,096h,0a9h,096h,096h,0a9h	; 6a0f  .. ` ...........
	defb 096h,096h,0a9h,0e6h,0e6h,006h,0f6h,083h,060h,0a0h,0a0h,01ch,0a6h,081h,0a9h,005h	; 6a1f  ........`.......
	defb 060h,009h,086h,002h,098h,004h,060h,004h,086h,002h,090h,007h,060h,002h,0e6h,005h	; 6a2f  `.....`.....`...
	defb 0f6h,004h,096h,004h,090h,006h,098h,002h,090h,003h,080h,00ch,0a8h,005h,080h,00ah	; 6a3f  ................
	defb 0a8h,002h,080h,004h,0a6h,002h,0a8h,003h,086h,003h,0a6h,004h,0a9h,006h,0f8h,002h	; 6a4f  ................
	defb 0d8h,005h,0f8h,003h,0fdh,004h,0f8h,085h,0fdh,0d0h,0f0h,0d0h,086h,003h,098h,002h	; 6a5f  ................
	defb 0f9h,002h,0d0h,005h,090h,084h,0f0h,0d0h,0d0h,098h,007h,090h,081h,080h,007h,090h	; 6a6f  ................
	defb 00bh,0d0h,005h,070h,082h,0d0h,0ddh,003h,0d0h,003h,070h,003h,0d0h,081h,0ddh,003h	; 6a7f  ...p......p.....
	defb 0d0h,089h,070h,0fdh,0d0h,0d0h,0ddh,0d0h,0d0h,070h,070h,004h,0d0h,004h,070h,008h	; 6a8f  ..p......pp...p.
	defb 090h,008h,060h,010h,080h,004h,0f0h,084h,0f7h,0f0h,0f0h,070h,010h,0a8h,000h	; 6a9f  ..`........p...

; ----------------------------------------------------------------------
; DATOS rachas_6AAE: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 107, ficha 1 de la lista de caracteres 0x636C (p00:4925); lo leen
;   p07:6275 (3 bytes)
;   0x6aae..0x6ab1  (3 bytes)
DATA_rachas_6AAE:
	defb 010h,0a8h,000h	; 6aae

; ----------------------------------------------------------------------
; DATOS rachas_6AB1: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 111, ficha 0 de la lista de caracteres 0x6379 (p00:4925); lo leen
;   p07:6275 (661 bytes)
;   0x6ab1..0x6d46  (661 bytes)
DATA_rachas_6AB1:
	defb 085h,0a8h,0c0h,07ch,01ch,007h,003h,000h,08ah,0f9h,0f1h,0e2h,094h,080h,040h,081h	; 6ab1  ...|..........@.
	defb 000h,0a6h,056h,003h,00ch,083h,038h,0e1h,087h,003h,010h,089h,0a0h,040h,080h,080h	; 6ac1  ..V...8......@..
	defb 000h,010h,010h,0e0h,080h,004h,000h,002h,001h,082h,002h,01ch,003h,000h,08eh,08fh	; 6ad1  ................
	defb 018h,018h,070h,020h,020h,060h,0c0h,000h,013h,0ech,0b9h,0c7h,080h,003h,000h,084h	; 6ae1  ..p  `..........
	defb 080h,040h,040h,080h,004h,000h,084h,090h,082h,044h,038h,004h,000h,0b7h,0cah,0c9h	; 6af1  .@@......D8.....
	defb 081h,089h,031h,0c2h,01ch,0e0h,03ch,0c0h,0c0h,080h,002h,01ch,0e0h,080h,040h,000h	; 6b01  ..1...<.......@.
	defb 024h,080h,000h,024h,000h,002h,0d0h,080h,048h,080h,090h,000h,080h,000h,000h,020h	; 6b11  $..$....H......
	defb 000h,090h,0c0h,0a0h,0c4h,080h,0c8h,040h,0a0h,040h,0a0h,048h,020h,0c0h,000h,002h	; 6b21  .......@.@.H ...
	defb 000h,000h,040h,000h,022h,009h,000h,010h,0ffh,006h,000h,09ah,080h,0e0h,00fh,00fh	; 6b31  ..@."...........
	defb 007h,003h,001h,001h,003h,007h,000h,01ch,032h,022h,039h,032h,00ch,0ffh,0fch,0e0h	; 6b41  ........2"92....
	defb 000h,000h,001h,003h,003h,007h,004h,000h,08ch,001h,003h,003h,007h,007h,00fh,01fh	; 6b51  ................
	defb 01fh,03fh,03fh,07fh,07fh,003h,000h,004h,001h,005h,003h,004h,007h,003h,000h,085h	; 6b61  .??.............
	defb 001h,003h,007h,00fh,01fh,006h,000h,096h,001h,007h,007h,00fh,00fh,01fh,03eh,07fh	; 6b71  ..............>.
	defb 0fah,0ech,007h,00fh,03fh,0e8h,0feh,0a0h,0eah,0b4h,048h,0a0h,000h,0c9h,007h,000h	; 6b81  ....?.....H.....
	defb 081h,0d0h,008h,000h,082h,060h,01eh,004h,000h,0eah,003h,00fh,01fh,01fh,00fh,007h	; 6b91  .....`..........
	defb 01fh,03bh,0feh,0d8h,0fdh,070h,0dbh,0ech,050h,0a4h,059h,020h,080h,001h,01fh,01fh	; 6ba1  .....p..P.Y ....
	defb 0f0h,0f8h,0f8h,078h,018h,000h,000h,004h,090h,040h,0a0h,042h,0a0h,0fch,0ffh,0ffh	; 6bb1  ...x.....@.B....
	defb 09fh,03fh,0ffh,0feh,0feh,0f0h,0c0h,080h,03fh,03eh,03eh,03ch,03ch,038h,018h,0b7h	; 6bc1  .?......?>><<8..
	defb 047h,007h,08fh,000h,000h,0c8h,07fh,07fh,03fh,07fh,0fch,0d2h,0e8h,0d4h,0f0h,0a8h	; 6bd1  G.......?.......
	defb 0dch,0aah,0d0h,0a4h,0d9h,06ah,0b7h,06fh,0eah,0d0h,0c8h,080h,050h,080h,000h,040h	; 6be1  .....j.o....P..@
	defb 0eah,0edh,0d6h,0e8h,0feh,0ach,0feh,0feh,0f4h,0f2h,0a8h,0f0h,0a4h,0c0h,050h,080h	; 6bf1  ..............P.
	defb 0a0h,0c9h,0feh,080h,004h,0c0h,002h,000h,08bh,001h,003h,00fh,03fh,00fh,007h,0f6h	; 6c01  ............?...
	defb 003h,007h,00fh,00fh,003h,01fh,003h,0ffh,093h,0e0h,0f0h,0e8h,0b1h,0d4h,0e8h,042h	; 6c11  ...............B
	defb 090h,040h,000h,000h,040h,000h,0fbh,0dfh,00fh,01fh,03fh,03fh,003h,07fh,08fh,001h	; 6c21  .@..@.....??....
	defb 007h,0feh,0f8h,0e0h,080h,001h,00fh,0f0h,0e4h,091h,044h,0feh,0ffh,0f5h,004h,000h	; 6c31  ..........D.....
	defb 090h,007h,07ch,0f4h,0b0h,080h,07eh,07fh,07dh,0f7h,0feh,0fah,0f5h,0c4h,07eh,00dh	; 6c41  ..|...~.}.....~.
	defb 003h,004h,000h,084h,007h,003h,003h,001h,004h,000h,085h,00fh,07fh,080h,09fh,0f0h	; 6c51  ................
	defb 003h,000h,084h,00fh,0ffh,07fh,0c0h,005h,000h,084h,006h,01ah,034h,028h,008h,000h	; 6c61  ............4(..
	defb 084h,001h,003h,007h,007h,003h,00fh,081h,007h,003h,001h,0a0h,0f0h,087h,01eh,03eh	; 6c71  ...............>
	defb 07ch,060h,0f8h,0d0h,0c4h,0c4h,088h,0fch,0feh,0bch,028h,0e8h,074h,0fah,070h,07eh	; 6c81  |`........(.t.p~
	defb 098h,0c0h,0b0h,03eh,000h,000h,080h,0e0h,0a0h,0d0h,08ch,0c4h,005h,000h,085h,03eh	; 6c91  ...>...........>
	defb 070h,0d8h,000h,001h,004h,003h,09ah,001h,000h,03ch,07eh,016h,003h,07eh,03eh,07eh	; 6ca1  p........<~..~>~
	defb 03ch,0c3h,0e0h,074h,0b8h,0a1h,087h,078h,000h,018h,03ch,072h,0f2h,0e1h,0a3h,04ch	; 6cb1  <..t...x..<r...L
	defb 030h,005h,000h,083h,03eh,070h,0c0h,004h,000h,093h,03ch,072h,0f9h,059h,0f4h,0e0h	; 6cc1  0...>p....<r.Y..
	defb 080h,0fch,0e0h,0f3h,0f8h,0c0h,0f8h,0f4h,0a0h,0d2h,080h,050h,080h,003h,000h,083h	; 6cd1  ...........P....
	defb 010h,038h,010h,003h,000h,086h,004h,002h,009h,026h,014h,008h,003h,000h,092h,071h	; 6ce1  .8.......&.....q
	defb 04ah,049h,048h,048h,070h,000h,0c0h,020h,020h,058h,080h,040h,000h,003h,007h,003h	; 6cf1  JIHHp..  X.@....
	defb 001h,007h,000h,085h,002h,004h,00ch,00eh,006h,005h,000h,088h,07eh,089h,0d0h,00eh	; 6d01  ............~...
	defb 00ch,058h,0a1h,07eh,009h,000h,086h,080h,0c0h,0e0h,020h,040h,080h,005h,000h,081h	; 6d11  .X.~...... @....
	defb 007h,004h,00fh,097h,006h,00dh,007h,0d0h,0e8h,062h,098h,041h,0f6h,08ch,003h,0a0h	; 6d21  .........b.A....
	defb 0f0h,0d0h,0d0h,0b0h,0d0h,090h,0a0h,00ch,01eh,01eh,00ch,006h,000h,086h,007h,00fh	; 6d31  ................
	defb 01fh,03fh,03ch,064h,000h	; 6d41

; ----------------------------------------------------------------------
; DATOS rachas_6D46: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 111, ficha 0 de la lista de caracteres 0x6379 (p00:4925); lo leen
;   p07:6275 (341 bytes)
;   0x6d46..0x6e9b  (341 bytes)
DATA_rachas_6D46:
	defb 083h,086h,098h,098h,056h,061h,003h,081h,002h,061h,086h,081h,061h,051h,041h,041h	; 6d46  ....Va...a..aQAA
	defb 071h,003h,041h,081h,051h,020h,041h,018h,000h,006h,0f1h,002h,0e1h,004h,0f1h,002h	; 6d56  q.A.Q A.........
	defb 091h,08ch,0f1h,091h,081h,091h,0f1h,091h,081h,081h,061h,011h,081h,091h,041h,051h	; 6d66  ..........a...AQ
	defb 084h,054h,051h,054h,051h,003h,041h,019h,071h,002h,051h,002h,041h,004h,051h,082h	; 6d76  .TQTQ.A.q.Q.A.Q.
	defb 054h,051h,008h,054h,002h,0e4h,081h,0f1h,007h,0e1h,006h,041h,003h,0e1h,003h,0f1h	; 6d86  TQ.T.......A....
	defb 081h,0feh,005h,0f5h,086h,0f4h,0f5h,0f4h,0f5h,0f4h,0f4h,004h,041h,004h,054h,083h	; 6d96  ............A.T.
	defb 065h,051h,051h,01ah,054h,082h,051h,054h,003h,051h,00ah,041h,004h,064h,081h,084h	; 6da6  eQQ.T.QT.Q.A.d..
	defb 005h,064h,084h,065h,086h,098h,054h,007h,0f5h,004h,0e5h,002h,051h,002h,041h,081h	; 6db6  .d.e..T.....Q.A.
	defb 051h,009h,041h,007h,064h,002h,086h,087h,061h,081h,081h,091h,051h,051h,075h,003h	; 6dc6  Q.A.d...a...QQu.
	defb 054h,003h,041h,005h,071h,002h,051h,082h,041h,084h,006h,041h,084h,051h,054h,051h	; 6dd6  T.A.q.Q.A..A.QTQ
	defb 051h,005h,071h,003h,051h,005h,071h,002h,065h,002h,098h,004h,091h,083h,086h,081h	; 6de6  Q.q.Q.q.e.......
	defb 098h,006h,091h,083h,0f1h,091h,081h,004h,061h,006h,071h,081h,0e1h,005h,0f1h,002h	; 6df6  ........a.q.....
	defb 091h,002h,061h,006h,0f9h,08dh,098h,091h,086h,098h,098h,086h,081h,081h,061h,086h	; 6e06  ..a...........a.
	defb 0f8h,0f9h,0f9h,004h,098h,081h,086h,005h,091h,083h,081h,061h,061h,006h,0f1h,082h	; 6e16  ...........aa...
	defb 0f6h,098h,004h,0f1h,006h,091h,002h,098h,002h,086h,002h,061h,083h,0f8h,098h,086h	; 6e26  ...........a....
	defb 005h,061h,088h,091h,0f1h,091h,091h,081h,081h,061h,061h,006h,0f1h,082h,0f6h,098h	; 6e36  .a.......aa.....
	defb 005h,0f1h,08dh,091h,081h,061h,086h,098h,098h,086h,086h,061h,081h,081h,041h,051h	; 6e46  .....a.....a..AQ
	defb 008h,041h,082h,0a1h,0f1h,01bh,0a1h,002h,071h,081h,0f1h,006h,0e1h,006h,0f1h,081h	; 6e56  .A......q.......
	defb 071h,006h,0f1h,086h,0f7h,075h,075h,0e4h,0e1h,0e4h,00bh,0e1h,084h,041h,0e1h,041h	; 6e66  q....uu......A.A
	defb 0e1h,007h,071h,084h,051h,071h,0f1h,051h,003h,0f1h,083h,0f5h,054h,0f5h,005h,0e4h	; 6e76  ..q.Qq.Q....T...
	defb 08bh,041h,051h,041h,041h,0e1h,051h,0e1h,041h,0b1h,0b1h,0a1h,008h,091h,002h,0f1h	; 6e86  .AQAA.Q.A.......
	defb 083h,091h,0f8h,0f8h,000h	; 6e96

; ----------------------------------------------------------------------
; DATOS rachas_6E9B: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 104, ficha 4 de la lista de caracteres 0x639E (p00:4925); lo leen
;   p07:6275 (220 bytes)
;   0x6e9b..0x6f77  (220 bytes)
DATA_rachas_6E9B:
	defb 081h,001h,003h,003h,003h,007h,081h,00fh,003h,000h,086h,018h,03ch,03ch,018h,000h	; 6e9b  ............<<..
	defb 030h,003h,070h,008h,0e0h,003h,070h,081h,030h,003h,00fh,004h,01fh,08ah,03fh,002h	; 6eab  0.p...p.0.....?.
	defb 004h,00ch,00ch,01eh,01eh,09eh,073h,080h,003h,0c0h,003h,0e0h,004h,0f0h,004h,0f8h	; 6ebb  ......s.........
	defb 096h,0fch,000h,0c0h,0c0h,03fh,0ffh,004h,0fbh,000h,0c0h,0cch,00ch,0f3h,020h,0dfh	; 6ecb  .....?........ .
	defb 0ffh,0ffh,040h,0bfh,006h,006h,0f9h,009h,0ffh,002h,001h,082h,038h,080h,006h,000h	; 6edb  ..@.........8...
	defb 086h,018h,03ch,07eh,07eh,07fh,07fh,003h,0ffh,006h,0fdh,0b9h,0ddh,0dfh,0ddh,0ddh	; 6eeb  ..<~~...........
	defb 0d9h,098h,088h,088h,0ffh,0f6h,0f5h,0eeh,0f0h,0e6h,0e5h,0f6h,0f5h,0f1h,07fh,0b1h	; 6efb  ................
	defb 015h,0d1h,07fh,0fbh,011h,01dh,0b0h,01ah,050h,01fh,058h,01ah,058h,0ffh,00fh,0afh	; 6f0b  ........P.X.X...
	defb 01fh,0afh,0afh,08fh,0bfh,0ffh,0ffh,0fbh,0fbh,0f7h,0afh,09fh,08fh,0fch,0f8h,0e0h	; 6f1b  ................
	defb 001h,007h,0ffh,000h,0c0h,005h,0ffh,0a7h,0fah,0bfh,07fh,0d5h,0aah,0d5h,0eah,0d5h	; 6f2b  ................
	defb 0eah,0f5h,0eah,0f5h,0fah,0f5h,0eah,0f5h,0eah,0d5h,0eah,040h,0a0h,050h,0a0h,050h	; 6f3b  ...........@.P.P
	defb 0a0h,050h,0a0h,0aah,0d5h,0eah,0d5h,0eah,0d5h,0eah,0d5h,010h,003h,007h,04fh,003h	; 6f4b  .P............O.
	defb 00fh,099h,027h,000h,0c4h,0e0h,0f0h,0f0h,0d0h,0d2h,0a0h,003h,000h,003h,000h,003h	; 6f5b  ..'.............
	defb 000h,003h,001h,0c0h,000h,0c0h,000h,0c0h,000h,0c0h,080h,000h	; 6f6b  ............

; ----------------------------------------------------------------------
; DATOS rachas_6F77: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 104, ficha 4 de la lista de caracteres 0x639E (p00:4925); lo leen
;   p07:6275 (62 bytes)
;   0x6f77..0x6fb5  (62 bytes)
DATA_rachas_6F77:
	defb 081h,0b9h,02eh,0f9h,081h,097h,004h,0f9h,00ch,0e9h,003h,0f9h,002h,098h,082h,0f9h	; 6f77  ................
	defb 098h,004h,0f9h,082h,098h,0f9h,003h,098h,084h,0f9h,098h,0f9h,0f9h,00ah,098h,00bh	; 6f87  ................
	defb 0b9h,003h,0f9h,005h,0fbh,081h,0f7h,00dh,0feh,081h,0e9h,02eh,091h,022h,098h,008h	; 6f97  ............."..
	defb 086h,00ah,0f1h,007h,0e1h,005h,0a1h,083h,091h,0a1h,0e1h,007h,091h,000h	; 6fa7  ..............

; ----------------------------------------------------------------------
; DATOS rachas_6FB5: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p07:60B6, p07:62A4 (125 bytes)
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
; DATOS rachas_7032: rachas (p00:4F7F) a 0x3800 de 0xE223 = 1 (p07:62A4); lo
;   leen p07:62A4 (168 bytes)
;   0x7032..0x70da  (168 bytes)
DATA_rachas_7032:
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
	defb 05fh,04ah,067h,03eh,026h,024h,000h,000h	; 70d2  _Jg>&$..

; ----------------------------------------------------------------------
; DATOS rachas_70DA: rachas (p00:4F7F) a 0x3800 de 0xE223 = 2 (p07:62A4); lo
;   leen p07:62A4 (258 bytes)
;   0x70da..0x71dc  (258 bytes)
DATA_rachas_70DA:
	defb 07fh,000h,009h,000h,086h,001h,00fh,011h,013h,016h,002h,005h,000h,084h,003h,004h	; 70da  ................
	defb 005h,002h,011h,000h,090h,01bh,010h,012h,014h,017h,019h,006h,000h,000h,007h,01ch	; 70ea  ................
	defb 01eh,020h,022h,024h,008h,00fh,000h,091h,030h,03bh,000h,000h,009h,018h,01ah,00ah	; 70fa  . "$....0.......
	defb 000h,000h,00bh,01dh,01fh,021h,023h,015h,025h,00eh,000h,083h,026h,031h,038h,005h	; 710a  .....!#.%...&18.
	defb 000h,085h,00ch,000h,000h,00dh,00eh,013h,000h,084h,061h,032h,039h,062h,00dh,000h	; 711a  ..........a29b..
	defb 083h,04ah,037h,029h,00ch,000h,085h,027h,041h,044h,042h,03ah,00bh,000h,084h,067h	; 712a  .J7)...'ADB:...g
	defb 043h,034h,066h,00dh,000h,086h,028h,036h,033h,045h,047h,063h,006h,000h,087h,068h	; 713a  C4f...(63EGc...h
	defb 049h,04bh,039h,039h,035h,02ah,00eh,000h,093h,02bh,04ch,048h,03ch,03ch,064h,04eh	; 714a  IK995*...+LH<<dN
	defb 050h,03dh,03eh,069h,06bh,06ch,052h,046h,053h,02ch,000h,065h,00ch,000h,091h,06ah	; 715a  P=>iklRFS,.e...j
	defb 000h,02dh,04dh,06dh,06eh,051h,03fh,03fh,040h,04fh,054h,055h,056h,057h,02eh,058h	; 716a  .-MmnQ??@OTUVW.X
	defb 012h,000h,083h,02fh,059h,05ah,005h,000h,087h,05bh,05ch,05dh,05eh,05fh,060h,065h	; 717a  .../YZ...[\]^_`e
	defb 04dh,000h,091h,05dh,044h,04ah,093h,094h,04bh,000h,029h,06dh,06eh,02ah,000h,033h	; 718a  M..]DJ..K.)mn*.3
	defb 034h,049h,05fh,026h,02fh,000h,093h,02ch,095h,03ah,05fh,053h,033h,06fh,070h,06eh	; 719a  4I_&/..,.:_S3opn
	defb 071h,072h,073h,06eh,03dh,044h,03bh,03ch,035h,041h,02dh,000h,091h,05dh,044h,04ah	; 71aa  qrsn=D.<5A-..]DJ
	defb 08bh,05eh,000h,096h,097h,068h,086h,033h,043h,06ch,03dh,057h,05ah,026h,02fh,000h	; 71ba  .^...h.3Cl=WZ&/.
	defb 08eh,04fh,05fh,050h,000h,098h,03ch,05bh,04eh,05fh,055h,063h,042h,060h,027h,02ch	; 71ca  .O_P..<[N_UcB`',
	defb 000h,000h	; 71da

; ----------------------------------------------------------------------
; DATOS rachas_71DC: rachas (p00:4F7F) a 0x3800 de 0xE223 = 3 (p07:62A4); lo
;   leen p07:62A4 (333 bytes)
;   0x71dc..0x7329  (333 bytes)
DATA_rachas_71DC:
	defb 07fh,000h,005h,000h,088h,07bh,07fh,000h,000h,081h,000h,000h,07bh,004h,000h,08bh	; 71dc  .....{......{...
	defb 0adh,084h,0b0h,0b1h,070h,071h,072h,085h,000h,0b7h,077h,009h,000h,084h,080h,082h	; 71ec  ....pqr...w.....
	defb 07bh,083h,006h,000h,08ch,0b8h,000h,000h,0afh,0b2h,07ah,074h,075h,000h,08ch,0a7h	; 71fc  {.........ztu...
	defb 090h,00dh,000h,084h,07bh,080h,000h,0bdh,004h,000h,08ah,0cbh,0b3h,000h,06fh,076h	; 720c  ....{.........ov
	defb 000h,0b8h,08bh,093h,07eh,00ch,000h,095h,081h,000h,000h,081h,07bh,07bh,07fh,000h	; 721c  ....~.......{{..
	defb 0adh,0b5h,0bbh,079h,082h,000h,085h,000h,087h,09ah,094h,096h,083h,00bh,000h,081h	; 722c  ...y............
	defb 0b6h,004h,000h,090h,081h,07bh,07fh,080h,07bh,078h,0adh,000h,082h,000h,000h,088h	; 723c  .....{..{x......
	defb 0a1h,097h,0a2h,095h,00dh,000h,084h,0aeh,0c3h,0c5h,07fh,004h,000h,08ch,0b8h,000h	; 724c  ................
	defb 000h,0b9h,0bah,089h,09dh,098h,09ch,0a4h,09fh,07dh,00ah,000h,096h,080h,000h,0c7h	; 725c  .........}......
	defb 0c8h,0c9h,000h,000h,085h,000h,000h,07fh,000h,0b5h,0bbh,079h,08ah,09bh,099h,0a0h	; 726c  ...........y....
	defb 0a5h,0a8h,07ch,00ch,000h,084h,0c1h,0c4h,0c6h,0adh,004h,000h,08bh,0b9h,080h,000h	; 727c  ..|.............
	defb 078h,000h,0aah,0abh,0ach,086h,08eh,0bch,00ah,000h,083h,082h,000h,0cah,004h,000h	; 728c  x...............
	defb 08eh,082h,000h,0bdh,000h,0b7h,073h,000h,0b8h,000h,000h,0bfh,0c0h,08dh,0a3h,010h	; 729c  ......s.........
	defb 000h,084h,082h,000h,000h,080h,004h,000h,087h,0adh,000h,000h,0beh,092h,0a6h,09eh	; 72ac  ................
	defb 00dh,000h,081h,0bdh,004h,000h,081h,082h,004h,000h,081h,082h,004h,000h,085h,0c2h	; 72bc  ................
	defb 000h,0a9h,08fh,091h,02dh,000h,093h,040h,04ah,06dh,06eh,064h,000h,069h,034h,055h	; 72cc  ....-..@Jmnd.i4U
	defb 058h,099h,09ah,091h,09bh,047h,09ch,09dh,09eh,05eh,02dh,000h,093h,037h,050h,035h	; 72dc  X....G...^-..7P5
	defb 025h,09eh,09fh,092h,04ah,08bh,05eh,034h,06ah,063h,045h,05ah,058h,03dh,033h,026h	; 72ec  %...J.^4jcEZX=3&
	defb 02dh,000h,092h,040h,034h,033h,034h,041h,058h,0a1h,0a2h,04ah,09eh,09fh,092h,04ah	; 72fc  -..@434AX..J...J
	defb 06fh,076h,077h,073h,027h,02eh,000h,092h,032h,05bh,04bh,069h,046h,033h,0a3h,035h	; 730c  ovws'...2[KiF3.5
	defb 044h,054h,06dh,06eh,04ah,0a4h,0c7h,055h,068h,026h,028h,000h,000h	; 731c  DTmnJ..Uh&(..

; ----------------------------------------------------------------------
; DATOS rachas_7329: rachas (p00:4F7F) a 0x3800 de 0xE223 = 4 (p07:62A4); lo
;   leen p07:62A4 (214 bytes)
;   0x7329..0x73ff  (214 bytes)
DATA_rachas_7329:
	defb 07fh,000h,02eh,000h,086h,061h,060h,000h,000h,055h,056h,016h,000h,081h,04bh,003h	; 7329  .....a`..UV...K.
	defb 000h,081h,062h,004h,000h,081h,057h,004h,000h,081h,04bh,010h,000h,090h,04ah,04ch	; 7339  ..b...W...K...JL
	defb 000h,000h,05dh,035h,035h,063h,058h,035h,035h,052h,000h,000h,04ah,04ch,00fh,000h	; 7349  ..]55cX55R..JL..
	defb 092h,048h,049h,04ah,04bh,000h,05fh,03eh,03eh,064h,059h,03eh,03eh,054h,000h,048h	; 7359  .HIJK._>>dY>>T.H
	defb 049h,04ah,04bh,00fh,000h,091h,04dh,04eh,04fh,05eh,03ah,03ah,042h,046h,044h,042h	; 7369  IJK...MNO^::BFDB
	defb 03ah,03ah,053h,000h,04dh,04eh,04fh,00fh,000h,090h,050h,051h,000h,05fh,03eh,03eh	; 7379  ::S.MNO...PQ._>>
	defb 043h,047h,045h,043h,03eh,03eh,054h,000h,050h,051h,010h,000h,090h,066h,05bh,05eh	; 7389  CGEC>>T.PQ...f[^
	defb 03bh,03ch,037h,03dh,039h,036h,039h,037h,038h,039h,053h,066h,05bh,00eh,000h,002h	; 7399  .<7=969789Sf[...
	defb 03fh,083h,05ch,067h,065h,00ah,041h,085h,05ah,05ch,067h,03fh,03fh,06ch,000h,08fh	; 73a9  ?.\ge.A.Z\g??l..
	defb 040h,046h,033h,046h,05dh,03ah,068h,025h,05dh,044h,05eh,04dh,039h,053h,041h,031h	; 73b9  @F3F]:h%]D^M9SA1
	defb 000h,08dh,006h,092h,04ah,079h,07ah,02ch,079h,07bh,07ch,07dh,074h,02ch,064h,033h	; 73c9  ....Jyz,y{|}t,d3
	defb 000h,08dh,09eh,09fh,092h,04ah,08bh,05eh,045h,059h,054h,069h,03eh,041h,053h,033h	; 73d9  .....J.^EYTi>AS3
	defb 000h,091h,099h,09ah,091h,09bh,047h,0a7h,03ah,044h,025h,0a8h,06bh,0a9h,063h,041h	; 73e9  ......G.:D%.k.cA
	defb 05fh,055h,026h,029h,000h,000h	; 73f9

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
	call 04f0dh		;7c37   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call 04319h		;7c3a   ; sonido_32: pide el sonido 0x32
	xor a			;7c3d   ; 0xE22A = 0
	ld (0e22ah),a		;7c3e
	ld a,002h		;7c41   ; 0xE222 = 2
	ld (0e222h),a		;7c43
	ld hl,00000h		;7c46   ; la escena y el subpaso a 0
	ld (0e223h),hl		;7c49
	ld hl,00000h		;7c4c   ; 0xE216 = 0
	ld (0e216h),hl		;7c4f   ; guarda la cuenta de interrupciones (16 bits)
	ret			;7c52
L_7C53:
	call L_607C		;7c53   ; las esperas en segundos (p07:607C)
	ld bc,(0e223h)		;7c56   ; C = la escena, B = el subpaso
	ld a,c			;7c5a
	call 0408fh		;7c5b   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	ld a,b			;7c6a   ; segun el subpaso
	call 0408fh		;7c6b   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7c72   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call 05705h		;7c75   ; los caracteres de 0xA000 en 0x3008 (p00:5705)
	ld de,07526h		;7c78   ; las rachas de 0x7526 en 0x3128
	ld hl,03128h		;7c7b
	call 04f7fh		;7c7e   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld hl,01008h		;7c81   ; 0x5C0 bytes desde 0x1008 a 0xF0
	ld bc,005c0h		;7c84
	ld a,0f0h		;7c87
	call 00056h		;7c89   ; BIOS FILVRM - Fills VRAM with value
	call L_6256		;7c8c   ; sus graficos (p07:6256)
	ld de,07efbh		;7c8f   ; las rachas de 0x7EFB a la tabla de nombres
	ld hl,03800h		;7c92
	call 04f7fh		;7c95   ; rachas: descomprime las rachas de DE en la VRAM HL
	xor a			;7c98   ; el letrero 0
	call L_7C9F		;7c99
	jp L_6067		;7c9c
L_7C9F:
	ld l,001h		;7c9f   ; empieza el letrero A
	ld h,a			;7ca1
	ld (0e300h),hl		;7ca2   ; 0xE300 = 1, 0xE301 = A y 0xE308 = 1
	ld a,001h		;7ca5   ; 0xE308 = 1: la primera letra enseguida
	ld (0e308h),a		;7ca7
	ret			;7caa
L_7CAB:
	call L_62B1		;7cab   ; 1: el letrero
	call L_7E19		;7cae   ; al llegar al tiempo (p07:7E19), la escena siguiente
	ret c			;7cb1
	jp L_605F		;7cb2
L_7CB5:
	ld a,b			;7cb5   ; segun el subpaso
	call 0408fh		;7cb6   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7cbf   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_6256		;7cc2   ; 0: sus graficos (p07:6256)
	call L_7E58		;7cc5   ; la secuencia de 10 (p07:7E58)
	ld de,07f50h		;7cc8   ; las rachas de 0x7F50 a la tabla de nombres
	ld hl,03800h		;7ccb
	call 04f7fh		;7cce   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld a,058h		;7cd1   ; el reloj a 0x58
	call L_606C		;7cd3
	jp L_6067		;7cd6
L_7CD9:
	call L_7E70		;7cd9   ; la secuencia de 0xE310 (p07:7E70); al acabar, el letrero 1 y el subpaso siguiente
	ld a,(0e310h)		;7cdc   ; sin acabar (0xE310), nada mas
	and a			;7cdf
	ret nz			;7ce0
	ld a,001h		;7ce1
	call L_7C9F		;7ce3
	jp L_6067		;7ce6
L_7CE9:
	call L_62B1		;7ce9   ; 2: el letrero
	call L_7E19		;7cec   ; al llegar al tiempo, la escena siguiente
	ret c			;7cef
	jp L_605F		;7cf0
L_7CF3:
	ld a,b			;7cf3   ; segun el subpaso
	call 0408fh		;7cf4   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7cff   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_6256		;7d02   ; 0: sus graficos
	ld de,07f51h		;7d05   ; las rachas de 0x7F51 a la tabla de nombres
	ld hl,03800h		;7d08
	call 04f7fh		;7d0b   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld a,007h		;7d0e   ; el reloj a 7
	call L_606C		;7d10
	ld a,002h		;7d13   ; el letrero 2
	call L_7C9F		;7d15
	jp L_6067		;7d18
L_7D1B:
	call L_62B1		;7d1b   ; 1: el letrero; al acabar el reloj:
	ld a,(0e220h)		;7d1e   ; lee el reloj (BCD), que baja cada 0x3C cuadros
	and a			;7d21
	ret nz			;7d22
	ld a,001h		;7d23   ; el reloj a 1
	call L_606C		;7d25
	call L_7D33		;7d28   ; 4 caracteres en 0x38B6 (p07:7D33)
	ld a,006h		;7d2b   ; el letrero 6
	call L_7C9F		;7d2d
	jp L_6067		;7d30
L_7D33:
	ld hl,038b6h		;7d33   ; 2 x 2 caracteres (0x83 a 0x86) en la tabla de nombres 0x38B6
	ld a,083h		;7d36
	call L_7D40		;7d38
	inc a			;7d3b
	ld de,0001fh		;7d3c
	add hl,de			;7d3f
L_7D40:
	call 0004dh		;7d40   ; BIOS WRTVRM - Writes data in VRAM | A y A + 1 en HL y HL + 1
	inc a			;7d43
	inc hl			;7d44
	jp 0004dh		;7d45   ; BIOS WRTVRM - Writes data in VRAM
L_7D48:
	ld a,(0e220h)		;7d48   ; lee el reloj (BCD), que baja cada 0x3C cuadros
	and a			;7d4b
	ret nz			;7d4c   ; 2: al acabar el reloj, el subpaso siguiente
	jp L_6067		;7d4d
L_7D50:
	call L_62B1		;7d50   ; el letrero; al llegar al tiempo (p07:7E19), el reloj a 0x12 y la escena siguiente
	call L_7E19		;7d53
	ret c			;7d56
	ld a,012h		;7d57
	call L_606C		;7d59
	jp L_605F		;7d5c
L_7D5F:
	ld a,b			;7d5f   ; segun el subpaso
	call 0408fh		;7d60   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7d67   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_6256		;7d6a   ; 0: sus graficos
	ld de,07fa8h		;7d6d   ; las rachas de 0x7FA8 a la tabla de nombres
	ld hl,03800h		;7d70
	call 04f7fh		;7d73   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld a,003h		;7d76   ; el letrero 3
	call L_7C9F		;7d78
	jp L_6067		;7d7b
L_7D7E:
	call L_62B1		;7d7e   ; 1: el letrero; al llegar al tiempo, la escena siguiente
	call L_7E19		;7d81
	ret c			;7d84
	jp L_605F		;7d85
L_7D88:
	ld a,b			;7d88   ; segun el subpaso
	call 0408fh		;7d89   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7d90   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_6256		;7d93   ; 0: sus graficos
	ld de,07ff6h		;7d96   ; las rachas de 0x7FF6 a la tabla de nombres
	ld hl,03800h		;7d99
	call 04f7fh		;7d9c   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld a,004h		;7d9f   ; el letrero 4
	call L_7C9F		;7da1
	jp L_6067		;7da4
L_7DA7:
	call L_62B1		;7da7   ; 1: el letrero; al llegar al tiempo, la escena siguiente
	call L_7E19		;7daa
	ret c			;7dad
	jp L_605F		;7dae
L_7DB1:
	ld a,b			;7db1   ; segun el subpaso
	call 0408fh		;7db2   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	call 04f0dh		;7dbd   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call 056f9h		;7dc0   ; 0: los caracteres de 0xA000 (p00:56F9)
	ld de,07526h		;7dc3   ; las rachas de 0x7526 en 0x2928
	ld hl,02928h		;7dc6
	call 04f7fh		;7dc9   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld hl,00928h		;7dcc   ; 0x488 bytes desde 0x0928 a 0xF0
	ld bc,00488h		;7dcf
	ld a,0f0h		;7dd2
	call 00056h		;7dd4   ; BIOS FILVRM - Fills VRAM with value
	ld hl,00808h		;7dd7   ; 0x120 bytes desde 0x0808 a 0
	ld bc,00120h		;7dda
	xor a			;7ddd
	call 00056h		;7dde   ; BIOS FILVRM - Fills VRAM with value
	ld de,07c0bh		;7de1   ; la lista de 0x7C0B a la VRAM
	call 04f5eh		;7de4   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	ld a,005h		;7de7   ; el letrero 5
	call L_7C9F		;7de9
	jp L_6067		;7dec
L_7DEF:
	ld c,00fh		;7def   ; 1: el letrero, una letra cada 0x0F cuadros
	call L_62B3		;7df1
	ld hl,(0e216h)		;7df4   ; lee la cuenta de interrupciones (16 bits)
	ld de,01a9ah		;7df7   ; hasta 0xE216 = 0x1A9A
	rst 20h			;7dfa
	ret c			;7dfb
	xor a			;7dfc   ; 0xE309 = 0 y el subpaso siguiente
	ld (0e309h),a		;7dfd
	jp L_6067		;7e00
L_7E03:
	call L_7E33		;7e03   ; 2: los colores de 0x7E54 (p07:7E33)
	ret nz			;7e06
	jp L_6067		;7e07
L_7E0A:
	call L_7E19		;7e0a   ; 3: al llegar al tiempo, el scroll a 0
	ret c			;7e0d
	ld hl,00000h		;7e0e
	ld (0e243h),hl		;7e11   ; guarda la posicion del scroll (16 bits)
	xor a			;7e14   ; 0xE222 = 0: se acaba
	ld (0e222h),a		;7e15
	ret			;7e18
L_7E19:
	ld a,(0e223h)		;7e19   ; acarreo hasta que 0xE216 llegue a la palabra 0x7E27 + 2 x escena
	ld de,07e27h		;7e1c
	call 044ech		;7e1f   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,(0e216h)		;7e22   ; lee la cuenta de interrupciones (16 bits)
	rst 20h			;7e25
	ret			;7e26

; ----------------------------------------------------------------------
; DATOS tiempos_7E27: 6 palabras, una por 0xE223 (de 0 a 5; p07:7E1C: 0x7E27 +
;   2 x 0xE223): el tiempo con el que se compara el contador 0xE216 (rst 20h);
;   lo leen p07:7E1C (12 bytes)
;   0x7e27..0x7e33  (12 bytes)
DATA_tiempos_7E27:
	defw 001edh,00e00h,011e8h,014f8h,0195ah,01be4h	; 7e27

; ======================================================================
; CODIGO 0x7e33..0x7e54  (33 bytes)
; ======================================================================


L_7E33:
	ld a,(0e203h)		;7e33   ; lee la cuenta de cuadros del juego
	and 00fh		;7e36   ; cada 16 cuadros
	ret nz			;7e38
	ld hl,0e309h		;7e39   ; 0xE309 + 1; a la cuarta, Z
	ld a,(hl)			;7e3c
	inc (hl)			;7e3d
	cp 004h		;7e3e
	ret z			;7e40
	ld hl,07e54h		;7e41   ; el byte 0x7E54 + 0xE309
	call 04085h		;7e44   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;7e47
	ld hl,00808h		;7e48   ; en 0x120 bytes desde 0x0808
	ld bc,00120h		;7e4b
	call 00056h		;7e4e   ; BIOS FILVRM - Fills VRAM with value
	or 0ffh		;7e51   ; NZ
	ret			;7e53

; ----------------------------------------------------------------------
; DATOS relleno_7E54: 4 bytes, uno por 0xE309 (de 0 a 3; p07:7E41: 0x7E54 +
;   0xE309): el valor con el que FILVRM llena 0x120 bytes desde 0x0808; lo
;   leen p07:7E47 (4 bytes)
;   0x7e54..0x7e58  (4 bytes)
DATA_relleno_7E54:
	defb 040h,050h,070h,0f0h	; 7e54

; ======================================================================
; CODIGO 0x7e58..0x7e76  (30 bytes)
; ======================================================================


L_7E58:
	ld hl,00008h		;7e58   ; los caracteres (0x0008, 0x7F8 bytes, dos tercios) a 0
	ld bc,007f8h		;7e5b
	ld d,002h		;7e5e
	xor a			;7e60
	call 04f3fh		;7e61
	xor a			;7e64   ; 0xE311 y 0xE312 a 0 y la secuencia en marcha (0xE310 = 1)
	ld (0e312h),a		;7e65
	ld (0e311h),a		;7e68
	inc a			;7e6b
	ld (0e310h),a		;7e6c
	ret			;7e6f
L_7E70:
	ld a,(0e311h)		;7e70   ; segun 0xE311 (tabla de detras):
	call 0408fh		;7e73   ; despacha: salta a la entrada A de la tabla que va detras del call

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
	ld hl,08245h		;7e80   ; 0: los graficos de p08:8245 + 6 x 0xE312 (p08:8042), 0x200 bytes de la tabla de nombres a 0 y las rachas de 0x7EE7 + 2 x 0xE312
	ld a,(0e312h)		;7e83   ; x 6
	add a,a			;7e86
	ld c,a			;7e87
	add a,a			;7e88
	add a,c			;7e89
	call 04085h		;7e8a   ; hl_mas_a: HL = HL + A
	call 08042h		;7e8d   ; copia_escena: copia a 0xE3F4 la ficha de 6 bytes de HL y pone 0xE3F0 = 1
	ld hl,03800h		;7e90   ; 0x200 bytes de la tabla de nombres a 0
	ld bc,00200h		;7e93
	xor a			;7e96
	call 00056h		;7e97   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0e312h)		;7e9a   ; las rachas de 0x7EE7 + 2 x 0xE312
	ld de,07ee7h		;7e9d
	call 044ech		;7ea0   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,03800h		;7ea3
	call 04f7fh		;7ea6   ; rachas: descomprime las rachas de DE en la VRAM HL
L_7EA9:
	ld hl,0e311h		;7ea9   ; el paso siguiente (0xE311)
	inc (hl)			;7eac
	ret			;7ead
L_7EAE:
	call 08051h		;7eae   ; 1: p08:8051 hasta que 0xE3F0 sea 0; luego un segundo de espera
	ld a,(0e3f0h)		;7eb1   ; lee el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
	and a			;7eb4
	ret nz			;7eb5
	ld a,001h		;7eb6
	call L_6074		;7eb8
	jr L_7EA9		;7ebb
L_7EBD:
	ld a,(0e381h)		;7ebd   ; 2: al acabar la espera
	and a			;7ec0
	ret nz			;7ec1
	jr L_7EA9		;7ec2
L_7EC4:
	ld hl,0e312h		;7ec4   ; 3: 0xE312 + 1; a la decima se acaba (0xE310 = 0); si no, la lista de 3 bytes de p08:82BC
	inc (hl)			;7ec7
	ld a,(hl)			;7ec8
	cp 00ah		;7ec9
	jr z,L_7EE2		;7ecb
	ld hl,082bch		;7ecd
	call 0815eh		;7ed0   ; empieza_lista3: 0xE3F4 = HL (la lista de 3 bytes), 0xE3F1 = 0, 0xE3F0 = 2
	jr L_7EA9		;7ed3
L_7ED5:
	call 0816bh		;7ed5   ; 4: p08:816B hasta que 0xE3F0 sea 0; y otra vez al 0
	ld a,(0e3f0h)		;7ed8   ; lee el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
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
; DATOS tabla_7EE7: 10 punteros, uno por 0xE312 (p07:7E9D: 0x7EE7 + 2 x
;   0xE312): rachas a 0x3800; lo leen p07:7EA0 (20 bytes)
;   0x7ee7..0x7efb  (20 bytes)
DATA_tabla_7EE7:
	defw 096b8h,09726h,097c1h,09804h,09846h,09889h,0991fh,09949h	; 7ee7
	defw 099dch,09a06h	; 7ef7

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
