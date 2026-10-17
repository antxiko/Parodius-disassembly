; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 02 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_870A:	equ 0x0870a

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l847bh:	equ 0x0847b
l8945h:	equ 0x08945

; ======================================================================
; CODIGO 0x8000..0x8067  (103 bytes)
; ======================================================================


L_8000:
	djnz $-19		;8000
L_8002:
	ld hl,0e470h		;8002   ; los atributos de sprite de los 9 disparos: los de tipo 2, 3 y 8 (4 bytes cada uno)
	exx			;8005
	ld bc,00906h		;8006   ; B' = 9 disparos, C' = 6 huecos
L_8009:
	exx			;8009   ; cada disparo, C' cuenta los huecos que quedan de 6
	push hl			;800a
	call L_8029		;800b   ; el suyo (p02:8029)
	pop hl			;800e
	ld bc,00010h		;800f   ; el siguiente (0x10 bytes)
	add hl,bc			;8012
	exx			;8013
	djnz L_8009		;8014
	ld a,c			;8016   ; los que sobran, fuera de la pantalla (0xE0)
	exx			;8017
	or a			;8018   ; sin huecos de sobra, nada
	ret z			;8019
	ld b,a			;801a
L_801B:
	call L_8021		;801b   ; cada hueco que sobra
	djnz L_801B		;801e
	ret			;8020
L_8021:
	ld a,0e0h		;8021   ; un sprite fuera: 0xE0 y 4 bytes mas alla
	ld (de),a			;8023   ; la y = 0xE0
	inc e			;8024
	inc e			;8025
	inc e			;8026
	inc e			;8027
	ret			;8028
L_8029:
	ld a,(hl)			;8029   ; tipos 2, 3 y 8: [y][x][dibujo][color] desde IX+03
	cp 008h		;802a
	jr z,L_8033		;802c   ; el 8, si
	sub 002h		;802e   ; los 2 y 3, si; los demas, no
	cp 002h		;8030
	ret nc			;8032
L_8033:
	inc l			;8033
L_8034:
	inc l			;8034   ; [y][x] y despues [dibujo][color]
	inc l			;8035
	ldi		;8036
	inc l			;8038
	ldi		;8039
	ldi		;803b
	ldi		;803d
	exx			;803f   ; un hueco menos
	dec c			;8040
	exx			;8041
	ret			;8042
L_8043:
	inc l			;8043   ; con el bit 0, igual; sin el, nada
	bit 0,(hl)		;8044
	jr z,L_8034		;8046
	ret			;8048
L_8049:
	ld ix,0e470h		;8049   ; guarda el fondo de los disparos que van en el escenario en 0xEC00
	ld de,0ec00h		;804d   ; DE = 0xEC00
	ld b,006h		;8050   ; B = 6
L_8052:
	push bc			;8052   ; cada disparo
	call L_805F		;8053   ; su fondo (p02:805F)
	ld bc,00010h		;8056   ; el siguiente
	add ix,bc		;8059
	pop bc			;805b
	djnz L_8052		;805c
	ret			;805e
L_805F:
	ld a,(ix+000h)		;805f   ; la rutina de su tipo (tabla de detras)
	dec a			;8062
	ret m			;8063   ; libre, nada
	call 0408fh		;8064   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_8067: 8 destinos del despachador p00:408F (call en p02:8064, el
;   indice en A): 8077, 808B, 808B, 807D, 808C, 807D, 807D, 808B; lo leen
;   p02:8064 (16 bytes)
;   0x8067..0x8077  (16 bytes)
DATA_tabla_8067:
	defw 08077h,0808bh,0808bh,0807dh,0808ch,0807dh,0807dh,0808bh	; 8067

; ======================================================================
; CODIGO 0x8077..0x80cc  (85 bytes)
; ======================================================================


L_8077:
	call L_809E		;8077   ; un caracter
	ldi		;807a   ; el caracter a 0xEC00
	ret			;807c
L_807D:
	call L_809E		;807d   ; una fila de IX+0A caracteres
	ld a,(ix+00ah)		;8080   ; IX+0A: el largo; sin largo, nada
	or a			;8083
	ret z			;8084
	ld c,a			;8085
	ld b,000h		;8086
	ldir		;8088   ; la fila a 0xEC00
	ret			;808a
L_808B:
	ret			;808b
L_808C:
	call L_809E		;808c   ; una columna de IX+0A caracteres (una fila cada 0x20)
	ld a,(ix+00ah)		;808f   ; IX+0A: el largo; sin largo, nada
	or a			;8092
	ret z			;8093
L_8094:
	ldi		;8094   ; un caracter y la fila siguiente
	ld bc,0001fh		;8096
	add hl,bc			;8099   ; hasta el largo
	dec a			;809a
	jr nz,L_8094		;809b
	ret			;809d
L_809E:
	ld l,(ix+003h)		;809e   ; IX+0E/0F = su sitio en el escenario (la y y la x)
	ld h,(ix+005h)		;80a1   ; L = la y, H = la x
	call 05168h		;80a4   ; su sitio (p00:5168)
	ld (ix+00eh),l		;80a7   ; en IX+0E/0F
	ld (ix+00fh),h		;80aa
	ret			;80ad
L_80AE:
	ld ix,0e470h		;80ae   ; devuelve el fondo guardado en 0xEC00
	ld de,0ec00h		;80b2   ; DE = 0xEC00
	ld b,006h		;80b5   ; B = 6
L_80B7:
	push bc			;80b7   ; cada disparo
	call L_80C4		;80b8   ; p02:80C4
	ld bc,00010h		;80bb   ; el siguiente
	add ix,bc		;80be
	pop bc			;80c0
	djnz L_80B7		;80c1
	ret			;80c3
L_80C4:
	ld a,(ix+000h)		;80c4
	dec a			;80c7
	ret m			;80c8   ; libre, nada
	call 0408fh		;80c9   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_80CC: 8 destinos del despachador p00:408F (call en p02:80C9, el
;   indice en A): 80DC, 808B, 808B, 80E7, 80FA, 80E7, 80E7, 808B; lo leen
;   p02:80C9 (16 bytes)
;   0x80cc..0x80dc  (16 bytes)
DATA_tabla_80CC:
	defw 080dch,0808bh,0808bh,080e7h,080fah,080e7h,080e7h,0808bh	; 80cc

; ======================================================================
; CODIGO 0x80dc..0x812e  (82 bytes)
; ======================================================================


L_80DC:
	ex de,hl			;80dc   ; un caracter
	ld e,(ix+00eh)		;80dd   ; DE = su sitio
	ld d,(ix+00fh)		;80e0
	ldi		;80e3
	ex de,hl			;80e5   ; HL = lo siguiente de 0xEC00
	ret			;80e6
L_80E7:
	ld a,(ix+00ah)		;80e7   ; una fila
	or a			;80ea
	ret z			;80eb
	ld c,a			;80ec   ; BC = el largo
	ld b,000h		;80ed
	ex de,hl			;80ef
	ld e,(ix+00eh)		;80f0   ; DE = su sitio
	ld d,(ix+00fh)		;80f3
	ldir		;80f6   ; la fila guardada al escenario
	ex de,hl			;80f8
	ret			;80f9
L_80FA:
	ld a,(ix+00ah)		;80fa   ; una columna
	or a			;80fd
	ret z			;80fe
	ex de,hl			;80ff   ; DE = su sitio
	ld e,(ix+00eh)		;8100
	ld d,(ix+00fh)		;8103
L_8106:
	ldi		;8106   ; un caracter y la fila siguiente del escenario
	ex de,hl			;8108
	ld bc,0001fh		;8109   ; 0x20 - 1
	add hl,bc			;810c   ; + 0x1F
	ex de,hl			;810d
	dec a			;810e   ; hasta el largo
	jr nz,L_8106		;810f
	ex de,hl			;8111
	ret			;8112
L_8113:
	ld ix,0e470h		;8113   ; los pinta en el escenario
	ld b,009h		;8117   ; B = 9
L_8119:
	push bc			;8119   ; cada disparo
	call L_8126		;811a   ; p02:8126
	ld bc,00010h		;811d   ; el siguiente
	add ix,bc		;8120
	pop bc			;8122
	djnz L_8119		;8123
	ret			;8125
L_8126:
	ld a,(ix+000h)		;8126
	dec a			;8129
	ret m			;812a   ; libre, nada
	call 0408fh		;812b   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_812E: 8 destinos del despachador p00:408F (call en p02:812B, el
;   indice en A): 813E, 808B, 808B, 8149, 815D, 8149, 8149, 808B; lo leen
;   p02:812B (16 bytes)
;   0x812e..0x813e  (16 bytes)
DATA_tabla_812E:
	defw 0813eh,0808bh,0808bh,08149h,0815dh,08149h,08149h,0808bh	; 812e

; ======================================================================
; CODIGO 0x813e..0x81af  (113 bytes)
; ======================================================================


L_813E:
	ld l,(ix+00eh)		;813e   ; un caracter: IX+06
	ld h,(ix+00fh)		;8141   ; HL = su sitio
	ld a,(ix+006h)		;8144
	ld (hl),a			;8147
	ret			;8148
L_8149:
	ld a,(ix+00ah)		;8149   ; una fila de IX+0A veces IX+06
	or a			;814c
	ret z			;814d
	ld b,a			;814e
	ld l,(ix+00eh)		;814f
	ld h,(ix+00fh)		;8152
	ld a,(ix+006h)		;8155
L_8158:
	ld (hl),a			;8158   ; IX+0A veces
	inc l			;8159
	djnz L_8158		;815a
	ret			;815c
L_815D:
	ld a,(ix+00ah)		;815d   ; una columna
	or a			;8160
	ret z			;8161
	ld b,a			;8162
	ld l,(ix+00eh)		;8163
	ld h,(ix+00fh)		;8166
	ld a,(ix+006h)		;8169
	ld de,00020h		;816c   ; + 0x20: la fila siguiente
L_816F:
	ld (hl),a			;816f
	add hl,de			;8170
	djnz L_816F		;8171
	ret			;8173
L_8174:
	ld a,(0e330h)		;8174   ; C = el primer caracter que choca; los disparos del tipo 4 (p02:8208)
	ld c,a			;8177   ; C = 0xE330
	ld iy,0e470h		;8178   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	ld b,009h		;817c   ; B = 9
L_817E:
	push bc			;817e   ; cada disparo del tipo 4
	ld a,(iy+000h)		;817f
	cp 004h		;8182   ; los de tipo 4: p02:8208
	call z,L_8208		;8184
	ld bc,00010h		;8187   ; el siguiente
	add iy,bc		;818a
	pop bc			;818c
	djnz L_817E		;818d
	ret			;818f
L_8190:
	ld a,(0e330h)		;8190   ; cada disparo con la rutina de choque de su tipo
	ld c,a			;8193
	ld iy,0e470h		;8194   ; apunta a los disparos del jugador (9 fichas de 0x10, IY)
	ld b,009h		;8198   ; B = 9
L_819A:
	push bc			;819a   ; cada disparo con su rutina de choque
	call L_81A7		;819b   ; p02:81A7
	ld bc,00010h		;819e   ; el siguiente
	add iy,bc		;81a1
	pop bc			;81a3
	djnz L_819A		;81a4
	ret			;81a6
L_81A7:
	ld a,(iy+000h)		;81a7
	dec a			;81aa
	ret m			;81ab   ; libre, nada
	call 0408fh		;81ac   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_81AF: 8 destinos del despachador p00:408F (call en p02:81AC, el
;   indice en A): 81BF, 81BF, 81EC, 8208, 8267, 8242, 8242, 8207; lo leen
;   p02:81AC (16 bytes)
;   0x81af..0x81bf  (16 bytes)
DATA_tabla_81AF:
	defw 081bfh,081bfh,081ech,08208h,08267h,08242h,08242h,08207h	; 81af

; ======================================================================
; CODIGO 0x81bf..0x8366  (423 bytes)
; ======================================================================


L_81BF:
	ld a,(iy+005h)		;81bf   ; el de la izquierda (x - 8) y luego el suyo
	sub 008h		;81c2   ; x - 8
	ld h,a			;81c4
	call L_81D0		;81c5
	ld a,(iy+000h)		;81c8   ; si se acabo, nada mas
	or a			;81cb
	ret z			;81cc
	ld h,(iy+005h)		;81cd   ; y la suya
L_81D0:
	ld l,(iy+003h)		;81d0   ; si choca con el escenario, se acaba: con 0xE340 a 0 o 2, p02:8326; si no, el sonido 0x27
	call L_82C3		;81d3   ; choca? (p02:82C3)
	ret nc			;81d6
	ld (iy+000h),000h		;81d7   ; se acaba
	call L_81E4		;81db
	jp z,L_8326		;81de   ; con 0xE340 a 0 o 2, p02:8326
	jp 042e2h		;81e1   ; sonido_27: pide el sonido 0x27
L_81E4:
	ld a,(0e340h)		;81e4   ; Z con 0xE340 = 0 o 2
	or a			;81e7
	ret z			;81e8
	cp 002h		;81e9   ; con 2, Z
	ret			;81eb
L_81EC:
	ld a,(iy+009h)		;81ec   ; con IY+09, p02:81BF; si no, el suyo
	and a			;81ef
	jp nz,L_81BF		;81f0
	ld h,(iy+005h)		;81f3   ; H = la x, L = la y
	ld l,(iy+003h)		;81f6
	call L_82C3		;81f9   ; choca? (p02:82C3)
	ret nc			;81fc
	ld (iy+000h),000h		;81fd   ; se acaba
	call L_81E4		;8201   ; con 0xE340 distinto de 0 y 2 (p02:81E4), el sonido 0x27
	jp nz,042e2h		;8204   ; sonido_27: pide el sonido 0x27
L_8207:
	ret			;8207
L_8208:
	ld h,(iy+005h)		;8208   ; a lo largo del disparo (IY+0A caracteres hacia la derecha)
	ld l,(iy+003h)		;820b   ; HL = (y, x) del disparo
	call 05168h		;820e   ; su sitio en el escenario (p00:5168)
	ex de,hl			;8211
	ld a,(iy+00ah)		;8212   ; IY+0A = cuantos caracteres; sin largo, nada
	or a			;8215
	ret z			;8216
	ld b,a			;8217
L_8218:
	call L_823E		;8218   ; si choca: con 0xE340 a 0 o 2, p02:8326; si no, se corta ahi
	jr nc,L_8227		;821b   ; no choca: el siguiente
	call L_81E4		;821d   ; con 0xE340 distinto de 0 y 2 (p02:81E4), se corta
	jr nz,L_822B		;8220
	call L_8326		;8222   ; se rompe (p02:8326): sigue
	jr nc,L_822B		;8225
L_8227:
	inc de			;8227   ; el caracter siguiente
	djnz L_8218		;8228
	ret			;822a
L_822B:
	ld a,(iy+00ah)		;822b   ; el largo hasta donde choca; IY+01 = 2
	inc b			;822e   ; IY+0A = los que hay hasta el que choca; ninguno: se acaba (p01:7E2F)
	sub b			;822f
	jp c,07e2fh		;8230
	jp z,07e2fh		;8233
	ld (iy+00ah),a		;8236   ; IY+01 = 2
	ld (iy+001h),002h		;8239
	ret			;823d
L_823E:
	ld a,(de)			;823e   ; acarreo si el caracter de DE choca (>= C)
	cp c			;823f   ; C = el primero que choca
	ccf			;8240
	ret			;8241
L_8242:
	ld h,(iy+005h)		;8242   ; lo mismo, pero si choca se acaba entero
	ld l,(iy+003h)		;8245   ; HL = (y, x) del disparo
	call 05168h		;8248
	ex de,hl			;824b
	ld a,(iy+00ah)		;824c   ; su largo IY+0A; sin largo, nada
	or a			;824f
	ret z			;8250
	ld b,a			;8251
L_8252:
	call L_823E		;8252   ; cada caracter del disparo
	jr nc,L_8263		;8255
	call L_81E4		;8257
	jp nz,07e2fh		;825a   ; choca: se acaba
	call L_8326		;825d   ; si no se rompe, se acaba (p01:7E2F)
	jp nc,07e2fh		;8260
L_8263:
	inc de			;8263   ; el siguiente
	djnz L_8252		;8264
	ret			;8266
L_8267:
	ld h,(iy+005h)		;8267   ; hacia abajo (una fila cada 0x20) y, con el scroll, otra vez una columna a la izquierda
	ld l,(iy+003h)		;826a
	call 05168h		;826d
	ld (0f000h),hl		;8270   ; 0xF000 = su sitio
	ex de,hl			;8273
	ld a,(iy+00ah)		;8274   ; su largo IY+0A; sin largo, a p02:82B9
	or a			;8277
	jr z,L_82B9		;8278
	ld b,a			;827a
L_827B:
	call L_823E		;827b   ; cada caracter de la columna
	jr nc,L_828C		;827e
	call L_81E4		;8280
	jp nz,07e2fh		;8283   ; choca: se acaba
	call L_8326		;8286   ; si no se rompe, se acaba
	jp nc,07e2fh		;8289
L_828C:
	ld a,020h		;828c   ; la fila siguiente (+ 0x20)
	call 0408ah		;828e   ; de_mas_a: DE = DE + A
	djnz L_827B		;8291
	ld a,(0e320h)		;8293   ; lee 1 si el scroll avanzo este cuadro
	or a			;8296
	jr z,L_82B9		;8297
	ld de,(0f000h)		;8299   ; con el scroll, desde la columna de la izquierda (0xF000 - 1)
	dec de			;829d
	ld b,(iy+00ah)		;829e
L_82A1:
	call L_823E		;82a1   ; la columna de al lado
	jr nc,L_82B2		;82a4
	call L_81E4		;82a6
	jp nz,07e2fh		;82a9   ; choca: se acaba
	call L_8326		;82ac   ; si no se rompe, se acaba
	jp nc,07e2fh		;82af
L_82B2:
	ld a,020h		;82b2
	call 0408ah		;82b4   ; de_mas_a: DE = DE + A
	djnz L_82A1		;82b7
L_82B9:
	ld a,(iy+00ah)		;82b9   ; IY+0D = 8 x largo
	add a,a			;82bc   ; x 8
	add a,a			;82bd
	add a,a			;82be
	ld (iy+00dh),a		;82bf
	ret			;82c2
L_82C3:
	call 05168h		;82c3   ; acarreo si choca el caracter de HL o el de su derecha (sin pasar de la columna 0x1F)
	ex de,hl			;82c6   ; DE = el sitio
	call L_82D0		;82c7
	ret c			;82ca
	inc de			;82cb   ; el de la derecha, salvo en la columna 0x1F
	ld a,e			;82cc
	and 01fh		;82cd
	ret z			;82cf
L_82D0:
	ld a,(de)			;82d0
	cp c			;82d1   ; acarreo con el caracter C en adelante
	ccf			;82d2
	ret			;82d3
L_82D4:
	call 05168h		;82d4   ; 0xE372 = el sitio de HL en el escenario
	ld (0e372h),hl		;82d7
L_82DA:
	ld a,(0e330h)		;82da   ; acarreo si choca ese caracter o el de su derecha
	ld c,a			;82dd
	call L_82E7		;82de   ; ese caracter
	ret c			;82e1
	inc hl			;82e2   ; el de la derecha, salvo en la columna 0x1F
	ld a,l			;82e3
	and 01fh		;82e4
	ret z			;82e6
L_82E7:
	ld a,(hl)			;82e7
	cp c			;82e8   ; acarreo con el caracter C en adelante
	ccf			;82e9
	ret			;82ea
L_82EB:
	ld a,(0e400h)		;82eb   ; el jugador contra el escenario: si choca, p02:872D
	dec a			;82ee   ; sin jugador, nada
	ret m			;82ef
	ld a,(0e330h)		;82f0   ; lee el primer caracter del escenario que choca (el byte 0x58DF + fase)
	ld c,a			;82f3
	call L_82FB		;82f4   ; debajo del jugador
	ret nc			;82f7
	jp L_872D		;82f8   ; choca: el jugador tocado (p02:872D)
L_82FB:
	ld a,(0e404h)		;82fb   ; el caracter debajo del jugador: (y + 8, x)
	add a,008h		;82fe   ; L = la y + 8, H = la x
	ld l,a			;8300
	ld a,(0e406h)		;8301   ; lee la x del jugador
	ld h,a			;8304
	and 007h		;8305   ; con x & 7 menor de 4, ese caracter y el de su derecha; si no, solo el de la derecha
	cp 004h		;8307
	push af			;8309
	call 05168h		;830a   ; su sitio en el escenario
	ex de,hl			;830d
	pop af			;830e
	jr nc,L_8315		;830f
	call L_8316		;8311   ; con x & 7 menor de 4, este
	ret c			;8314
L_8315:
	inc de			;8315   ; y el de la derecha
L_8316:
	ld a,(de)			;8316   ; acarreo si choca; con 0xE436 = 5 solo si p02:8326 no lo rompe
	cp c			;8317   ; C: el primero que choca
	ccf			;8318
	ret nc			;8319
	ld a,(0e436h)		;831a   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 005h		;831d   ; sin el efecto 5, choca
	scf			;831f
	ret nz			;8320
	call L_8326		;8321   ; con el 5, choca si no lo rompe (p02:8326)
	ccf			;8324
	ret			;8325
L_8326:
	ld a,(0e241h)		;8326   ; en las fases 1 a 5 no se rompe nada (sin acarreo)
	cp 006h		;8329
	ccf			;832b
	ret nc			;832c
	ld hl,04d03h		;832d   ; en la 6 se rompen los caracteres 0x4D-0x4F; de la 7 en adelante, el 0x66
	jr z,L_8335		;8330
	ld hl,06601h		;8332
L_8335:
	ld a,(de)			;8335   ; el caracter menos H, por debajo de L: se rompe
	sub h			;8336
	cp l			;8337
	ret nc			;8338
	xor a			;8339   ; el caracter a 0, el sonido 0x2C y acarreo
	ld (de),a			;833a
	call 042fbh		;833b   ; sonido_2C: pide el sonido 0x2C
	scf			;833e
	ret			;833f
L_8340:
	ld a,(0e241h)		;8340   ; en la fase 2, sin scroll y en 0x1D1: copia los 0x18 bytes de 0x8366 a 0xE3A0
	cp 002h		;8343   ; solo en la fase 2
	ret nz			;8345
	ld a,(0e320h)		;8346   ; lee 1 si el scroll avanzo este cuadro
	and a			;8349   ; sin scroll este cuadro
	ret nz			;834a
	ld hl,(0e243h)		;834b   ; lee la posicion del scroll (16 bits)
	ld de,001d1h		;834e   ; y con el scroll en 0x1D1
	rst 20h			;8351
	ret nz			;8352
	ld hl,08366h		;8353   ; las 3 piezas (0x18 bytes de 0x8366) a 0xE3A0
	ld de,0e3a0h		;8356
	ld bc,00018h		;8359
	ldir		;835c
	xor a			;835e   ; 0xE3B8 y 0xE9E0 a 0
	ld (0e3b8h),a		;835f   ; sin pieza en la mano (0xE3B8 = 0)
	ld (0e9e0h),a		;8362   ; guarda el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)
	ret			;8365

; ----------------------------------------------------------------------
; DATOS resto_8366: lo apuntan con el banco puesto p02:8353 (0x8366); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:8353 (24 bytes)
;   0x8366..0x837e  (24 bytes)
DATA_resto_8366:
	defb 001h,020h,0f0h,0c0h,00ah,000h,000h,000h,002h,050h,0f0h,0c4h,00ah,000h,000h,000h	; 8366  . .......P......
	defb 003h,080h,0f0h,0c8h,00ah,000h,000h,000h	; 8376  ........

; ======================================================================
; CODIGO 0x837e..0x847f  (257 bytes)
; ======================================================================


L_837E:
	call L_848B		;837e   ; en la fase 2 (desde el scroll 0x1D0): las 3 piezas de 0xE3A0 (8 bytes)
	ret nz			;8381   ; fuera de la fase 2 o antes de 0x1D0, nada
	ld hl,0e3a0h		;8382   ; las 3 piezas de 0xE3A0 (8 bytes cada una)
	ld b,003h		;8385
L_8387:
	ld a,(hl)			;8387   ; su tipo (0 no hay; bit 7, la lleva el jugador)
	and a			;8388
	jp m,L_83A5		;8389   ; con el bit 7, siguen al jugador (p02:83A5)
	inc l			;838c   ; la x (byte 2)
	inc l			;838d
	and a			;838e
	jr z,L_83B8		;838f   ; sin pieza, la siguiente
	ld a,(0e320h)		;8391   ; con el scroll se van a la izquierda; al salirse, a 0
	and a			;8394
	jr z,L_83B8		;8395
	ld a,(hl)			;8397   ; la x 8 menos
	sub 008h		;8398
	ld (hl),a			;839a
	jr nc,L_83B8		;839b
	dec l			;839d   ; al salirse, la pieza a 0
	dec l			;839e
	ld (hl),000h		;839f
	inc l			;83a1
	inc l			;83a2
	jr L_83B8		;83a3
L_83A5:
	call 04537h		;83a5   ; la posicion del jugador (y, x + 0x10); sin jugador, y = 0xE0
	ld a,(0e400h)		;83a8   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	dec a			;83ab   ; sin jugador (o tocado), y = 0xE0
	jp p,L_83B1		;83ac
	ld e,0e0h		;83af
L_83B1:
	inc l			;83b1   ; la y
	ld (hl),e			;83b2   ; su y = la del jugador
	inc l			;83b3
	ld a,010h		;83b4   ; y la x + 0x10
	add a,d			;83b6
	ld (hl),a			;83b7   ; su x = la del jugador + 0x10
L_83B8:
	ld de,00006h		;83b8   ; la siguiente (8 bytes)
	add hl,de			;83bb
	djnz L_8387		;83bc
	ret			;83be
L_83BF:
	call L_848B		;83bf   ; si el jugador toca una (a menos de 0x10 en y y en x):
	ret nz			;83c2   ; fuera de la fase 2 o antes de 0x1D0, nada
	ld a,(0e3b8h)		;83c3   ; con una pieza ya en la mano, nada
	and a			;83c6
	ret nz			;83c7
	ld b,003h		;83c8
	call 04537h		;83ca   ; la posicion del jugador (p00:4537): E = y, D = x
	ld hl,0e3a0h		;83cd
L_83D0:
	ld a,(hl)			;83d0   ; cada pieza que haya
	and a			;83d1
	jr z,L_83E6		;83d2   ; sin pieza, la siguiente
	inc l			;83d4
	ld a,(hl)			;83d5   ; su y menos la del jugador, a menos de 0x10
	inc l			;83d6
	sub e			;83d7   ; a menos de 0x10 en y
	add a,010h		;83d8
	cp 020h		;83da
	jr nc,L_83E6		;83dc
	ld a,(hl)			;83de   ; su x menos la del jugador, a menos de 0x10
	sub d			;83df   ; y en x
	add a,010h		;83e0
	cp 020h		;83e2
	jr c,L_83EF		;83e4
L_83E6:
	ld a,l			;83e6   ; la siguiente (8 bytes)
	and 0f8h		;83e7   ; el principio de la pieza siguiente
	add a,008h		;83e9
	ld l,a			;83eb
	djnz L_83D0		;83ec
	ret			;83ee
L_83EF:
	ld a,l			;83ef   ; se queda con el (bit 7), 0xE3B8 = su tipo, 0xE880 = 0x81 y el sonido 0x06
	and 0f8h		;83f0
	ld l,a			;83f2
	ld a,(hl)			;83f3   ; su tipo y el bit 7: la lleva
	set 7,(hl)		;83f4
	ld (0e3b8h),a		;83f6
	ld a,081h		;83f9
	ld (0e880h),a		;83fb   ; 0xE880 = 0x81
	jp 0423dh		;83fe   ; sonido_06: pide el sonido 0x06
L_8401:
	call L_848B		;8401   ; borra del escenario las que no lleva (2 x 2)
	ret nz			;8404   ; fuera de la fase 2 o antes de 0x1D0, nada
	ld ix,0e3a0h		;8405   ; las 3 piezas
	ld b,003h		;8409
L_840B:
	ld a,(ix+000h)		;840b   ; cada pieza que no lleve el jugador
	bit 7,a		;840e   ; la que lleva, no
	jr nz,L_8429		;8410
	and a			;8412
	jr z,L_8429		;8413   ; sin pieza, no
	ld l,(ix+001h)		;8415   ; su sitio en el escenario
	ld h,(ix+002h)		;8418   ; L = la y, H = la x
	call 05168h		;841b   ; su sitio en el escenario (p00:5168)
	xor a			;841e   ; 2 x 2 caracteres a 0
	ld (hl),a			;841f
	inc hl			;8420
	ld (hl),a			;8421
	ld de,0001fh		;8422   ; la fila de abajo (+ 0x20 - 1)
	add hl,de			;8425
	ld (hl),a			;8426
	inc hl			;8427
	ld (hl),a			;8428
L_8429:
	ld de,00008h		;8429   ; la siguiente (8 bytes)
	add ix,de		;842c
	djnz L_840B		;842e
	ret			;8430
L_8431:
	call L_848B		;8431   ; pinta en el escenario las que no lleva: 2 x 2 de 0x847B + 4 x tipo
	ret nz			;8434   ; fuera de la fase 2 o antes de 0x1D0, nada
	ld ix,0e3a0h		;8435   ; las 3 piezas
	ld b,003h		;8439
L_843B:
	push bc			;843b   ; cada pieza
	ld a,(ix+000h)		;843c
	bit 7,a		;843f   ; la que lleva: al sprite
	jr nz,L_8471		;8441
	and a			;8443
	jr z,L_8468		;8444   ; sin pieza, nada
	ld l,(ix+001h)		;8446   ; su sitio en el escenario
	ld h,(ix+002h)		;8449   ; L = la y, H = la x
	call 05168h		;844c   ; su sitio en el escenario
	ld a,(ix+000h)		;844f   ; los 4 caracteres de 0x847B + 4 x tipo
	add a,a			;8452   ; x 4
	add a,a			;8453
	ld de,l847bh		;8454
	call 0408ah		;8457   ; de_mas_a: DE = DE + A
	ex de,hl			;845a
	ldi		;845b   ; los 2 de arriba
	ldi		;845d
	ld a,01eh		;845f   ; la fila de abajo
	call 0408ah		;8461   ; de_mas_a: DE = DE + A
	ldi		;8464   ; los 2 de abajo
	ldi		;8466
L_8468:
	pop bc			;8468
	ld de,00008h		;8469   ; la siguiente (8 bytes)
	add ix,de		;846c
	djnz L_843B		;846e
	ret			;8470
L_8471:
	push ix		;8471   ; la que lleva va en el sprite de 0xEB78
	pop hl			;8473   ; HL = la ficha + 1: y, x, dibujo y color
	inc l			;8474
	ld de,0eb78h		;8475
	ld bc,00004h		;8478   ; 4 bytes
L_847B:
	ldir		;847b
	jr L_8468		;847d

; ----------------------------------------------------------------------
; DATOS sin_lector_847F: 12 codigos de caracter seguidos (0x44-0x4D): no los
;   lee ninguna instruccion (ni direccion cargada ni tabla que apunte): SIN
;   LECTOR a la vista; lo leen nadie (12 bytes)
;   0x847f..0x848b  (12 bytes)
DATA_sin_lector_847F:
	defb 044h,045h,046h,047h,044h,048h,046h,049h,04ah,04bh,04ch,04dh	; 847f  DEFGDHFIJKLM

; ======================================================================
; CODIGO 0x848b..0x84ca  (63 bytes)
; ======================================================================


L_848B:
	ld a,(0e241h)		;848b   ; Z en la fase 2 desde el scroll 0x1D0; NZ si no
	cp 002h		;848e   ; solo en la fase 2
	ret nz			;8490
	ld hl,(0e243h)		;8491   ; lee la posicion del scroll (16 bits)
	and a			;8494   ; el scroll - 0x1D0
	ld de,001d0h		;8495
	sbc hl,de		;8498
	jr c,L_849E		;849a
	xor a			;849c   ; desde 0x1D0: Z
	ret			;849d
L_849E:
	or 0ffh		;849e   ; antes: NZ
	ret			;84a0
L_84A1:
	ld hl,084d4h		;84a1   ; la ficha del jugador al empezar: 0x10 bytes de 0x84D4 en 0xE400 y 6 de 0x84E4 en 0xE430
	ld de,0e400h		;84a4   ; apunta a el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	ld bc,00010h		;84a7   ; 0x10 bytes
	ldir		;84aa
	ld hl,084e4h		;84ac   ; y 6 de 0x84E4 en 0xE430
	ld de,0e430h		;84af
	ld bc,00006h		;84b2
	ldir		;84b5
L_84B7:
	ld hl,084cah		;84b7   ; su dibujo y color segun el personaje (0x84CA + 2 x 0xE24E) en 0xE408 y 0xE40A
	ld a,(0e24eh)		;84ba   ; lee el personaje (de 0 a 4; se elige en p01:64C7)
	add a,a			;84bd   ; x 2
	call 04085h		;84be   ; hl_mas_a: HL = HL + A
	ld de,0e408h		;84c1   ; 0xE408 = el dibujo, 0xE40A = el color
	ldi		;84c4
	inc de			;84c6
	ldi		;84c7
	ret			;84c9

; ----------------------------------------------------------------------
; DATOS resto_84CA: lo apuntan con el banco puesto p02:84B7 (0x84CA), p02:84A1
;   (0x84D4), p02:84AC (0x84E4); el tamano es lo que hay hasta lo siguiente,
;   no sale de recorrerlo; lo leen p02:84B7, p02:84A1, p02:84AC (32 bytes)
;   0x84ca..0x84ea  (32 bytes)
DATA_resto_84CA:
	defb 009h,00fh,004h,00fh,006h,00bh,007h,00fh,005h,00fh,001h,000h,000h,000h,060h,000h	; 84ca  ..............`.
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h	; 84da   ...............

; ======================================================================
; CODIGO 0x84ea..0x8694  (426 bytes)
; ======================================================================


L_84EA:
	call L_84F6		;84ea   ; cada cuadro: moverse, las otras dos fichas y lo de detras
	call L_85C8		;84ed   ; las otras dos fichas (p02:85C8)
	call L_864A		;84f0   ; p02:864A
	jp L_86C0		;84f3   ; y p02:86C0
L_84F6:
	ld a,(0e400h)		;84f6   ; con jugador y algun bit de direccion en los mandos
	dec a			;84f9   ; sin jugador, nada
	ret m			;84fa
	ld a,(0e209h)		;84fb   ; lee los mandos (el joystick 1 y las filas 4 y 8 del teclado)
	and 00fh		;84fe   ; sin direccion, nada
	ret z			;8500
	ld c,a			;8501   ; C = las direcciones
	ld a,(0e402h)		;8502   ; DE = 0x200 + la velocidad (0xE402) x 0x80
	and 007h		;8505   ; la velocidad (0 a 7)
	ld d,a			;8507
	ld e,000h		;8508
	srl d		;850a   ; x 0x80
	rr e		;850c
	ld hl,00200h		;850e   ; + 0x200
	add hl,de			;8511
	ex de,hl			;8512
	ld a,(0e436h)		;8513   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	ld b,a			;8516   ; B = el efecto
	rr c		;8517   ; bit 0 arriba, bit 1 abajo, bit 2 izquierda, bit 3 derecha
	call c,L_852C		;8519   ; arriba (p02:852C)
	rr c		;851c
	call c,L_8565		;851e   ; abajo (p02:8565)
	rr c		;8521
	call c,L_8595		;8523   ; izquierda (p02:8595)
	rr c		;8526
	call c,L_85AC		;8528   ; derecha (p02:85AC)
	ret			;852b
L_852C:
	ld hl,(0e403h)		;852c   ; arriba: la y baja DE, sin pasar del borde de arriba
	and a			;852f   ; la y - DE
	sbc hl,de		;8530
	ld a,h			;8532   ; lejos de arriba (H + 0x10 de 0x13 en adelante), se guarda
	add a,010h		;8533
	cp 013h		;8535
	jr nc,L_8591		;8537
	ld a,b			;8539   ; con 0xE436 = 6 (o en la fase 4 con el scroll de 0x70 a 0x15F) sale por arriba y entra por abajo
	cp 006h		;853a   ; con el efecto 6, p02:8556
	jr z,L_8556		;853c
	ld a,(0e241h)		;853e   ; lee la fase (de 1 a 9)
	cp 004h		;8541   ; en la fase 4
	ret nz			;8543
	push de			;8544
	push hl			;8545
	ld hl,(0e243h)		;8546   ; lee la posicion del scroll (16 bits)
	ld de,00070h		;8549   ; el scroll - 0x70, por debajo de 0xF0
	and a			;854c
	sbc hl,de		;854d
	ld de,000f0h		;854f
	rst 20h			;8552
	pop hl			;8553
	pop de			;8554
	ret nc			;8555   ; si no, se queda donde estaba
L_8556:
	ld a,h			;8556   ; hasta 8 por encima, se guarda
	add a,008h		;8557
	cp 018h		;8559
	jr c,L_8591		;855b
	call 0424ch		;855d   ; el sonido 0x09 y la y en 0xA5
	ld hl,0a500h		;8560   ; mas: y = 0xA5
	jr L_8591		;8563
L_8565:
	ld hl,(0e403h)		;8565   ; abajo: la y sube DE, sin pasar de 0xA5
	add hl,de			;8568   ; la y + DE
	ld a,h			;8569
	add a,010h		;856a
	cp 0b5h		;856c   ; por debajo de 0xA5, se guarda
	jr c,L_8591		;856e
	ld a,b			;8570
	cp 006h		;8571   ; con el efecto 6, p02:858B
	jr z,L_858B		;8573
	ld a,(0e241h)		;8575   ; lee la fase (de 1 a 9)
	cp 004h		;8578   ; en la fase 4
	ret nz			;857a
	push de			;857b
	ld hl,(0e243h)		;857c   ; lee la posicion del scroll (16 bits)
	ld de,00070h		;857f   ; el scroll - 0x70, por debajo de 0xF0
	and a			;8582
	sbc hl,de		;8583
	ld de,000f0h		;8585
	rst 20h			;8588
	pop de			;8589
	ret nc			;858a   ; si no, se queda donde estaba
L_858B:
	call 0424ch		;858b   ; por abajo, con el sonido 0x09, entra por arriba
	ld hl,00000h		;858e   ; y = 0
L_8591:
	ld (0e403h),hl		;8591   ; guarda la y del jugador con su parte fina (16 bits)
	ret			;8594
L_8595:
	ld hl,(0e405h)		;8595   ; izquierda: la x baja DE, sin pasar de 0x08
	and a			;8598
	sbc hl,de		;8599   ; la x - DE
	ld a,h			;859b
	cp 008h		;859c   ; de 8 en adelante, se guarda
	jr nc,L_85C4		;859e
	ld a,b			;85a0   ; con 0xE436 = 7 sale por la izquierda y entra por la derecha (sonido 0x09)
	cp 007h		;85a1
	ret nz			;85a3   ; sin el efecto 7, se queda
	call 0424ch		;85a4   ; sonido_09: pide el sonido 0x09
	ld hl,0f000h		;85a7   ; x = 0xF0
	jr L_85C4		;85aa
L_85AC:
	ld hl,(0e405h)		;85ac   ; derecha: la x sube DE, sin pasar de 0xD8
	add hl,de			;85af   ; la x + DE
	ld a,h			;85b0
	cp 0d8h		;85b1
	jr c,L_85C4		;85b3   ; por debajo de 0xD8, se guarda
	ld a,b			;85b5   ; con 0xE436 = 7 sale por la derecha y entra por la izquierda
	cp 007h		;85b6
	ret nz			;85b8   ; sin el efecto 7, se queda
	ld a,h			;85b9
	cp 0f0h		;85ba   ; hasta 0xF0, se guarda
	jr c,L_85C4		;85bc
	call 0424ch		;85be   ; sonido_09: pide el sonido 0x09
	ld hl,00000h		;85c1   ; mas: x = 0
L_85C4:
	ld (0e405h),hl		;85c4   ; guarda la x del jugador con su parte fina (16 bits)
	ret			;85c7
L_85C8:
	ld a,(0e209h)		;85c8   ; las otras dos fichas, cuando el jugador se mueve: 0xE40E + 1
	and 00fh		;85cb
	ret z			;85cd   ; sin moverse, nada
	ld hl,0e40eh		;85ce   ; apunta a el paso del recorrido que siguen las otras dos fichas
	inc (hl)			;85d1   ; + 1
	ld a,(0e410h)		;85d2   ; la segunda sigue el recorrido guardado en 0xE440
	and a			;85d5
	ret z			;85d6   ; sin la segunda, nada
	ld hl,0e440h		;85d7   ; HL = su recorrido (0xE440)
	ld de,0e404h		;85da   ; apunta a la y del jugador
	call L_85FD		;85dd   ; lo guardado y lo de ahora (p02:85FD)
	ld hl,0e414h		;85e0
	ld (hl),c			;85e3   ; 0xE414 = C (su y), 0xE416 = B (su x)
	inc hl			;85e4
	inc hl			;85e5
	ld (hl),b			;85e6
	ld a,(0e420h)		;85e7   ; y la tercera el de 0xE450
	and a			;85ea
	ret z			;85eb   ; sin la tercera, nada
	ld hl,0e450h		;85ec
	ld de,0e414h		;85ef   ; lo de la segunda
	call L_85FD		;85f2
	ld hl,0e424h		;85f5
	ld (hl),c			;85f8   ; 0xE424 = C, 0xE426 = B
	inc hl			;85f9
	inc hl			;85fa
	ld (hl),b			;85fb
	ret			;85fc
L_85FD:
	ld a,(0e40eh)		;85fd   ; el paso k (0xE40E & 7) del recorrido: C, B = lo guardado y se guarda lo de ahora
	and 007h		;8600   ; x 2
	add a,a			;8602
	call 04085h		;8603   ; hl_mas_a: HL = HL + A
	ld c,(hl)			;8606   ; C = la y guardada; se guarda la de ahora
	ld a,(de)			;8607
	ld (hl),a			;8608
	inc hl			;8609
	inc de			;860a
	inc de			;860b
	ld b,(hl)			;860c   ; B = la x guardada; la de ahora
	ld a,(de)			;860d
	ld (hl),a			;860e
	ret			;860f
L_8610:
	call 04537h		;8610   ; una ficha mas que dispara: en 0xE410 si esta libre, si no en 0xE420
	ld hl,0e410h		;8613   ; apunta a la segunda ficha que dispara como el jugador
	ld a,(hl)			;8616   ; la segunda libre: p02:862F
	and a			;8617
	jr z,L_862F		;8618
	ld hl,0e420h		;861a   ; la tercera solo si la segunda ya esta
	ld a,(hl)			;861d
	and a			;861e
	ret nz			;861f   ; con las dos, nada
	ld (hl),001h		;8620   ; la tercera, en uso
	ld a,(0e414h)		;8622   ; la tercera sale donde esta la segunda
	ld e,a			;8625   ; E = la y de la segunda, D = su x
	ld a,(0e416h)		;8626
	ld d,a			;8629
	ld bc,0e450h		;862a   ; BC = su recorrido (0xE450)
	jr L_8637		;862d
L_862F:
	ld (hl),001h		;862f   ; la segunda sale donde esta el jugador
	call 04537h		;8631
	ld bc,0e440h		;8634   ; BC = el recorrido de la segunda (0xE440)
L_8637:
	inc l			;8637   ; su y y su x
	inc l			;8638
	inc l			;8639
	inc l			;863a
	ld (hl),e			;863b
	inc l			;863c
	inc l			;863d
	ld (hl),d			;863e
	ld l,c			;863f   ; y su recorrido (16 pasos) lleno con esa posicion
	ld h,b			;8640
	ld b,010h		;8641
L_8643:
	ld (hl),e			;8643   ; 16 pasos con la misma posicion
	inc l			;8644
	ld (hl),d			;8645
	inc l			;8646
	djnz L_8643		;8647
	ret			;8649
L_864A:
	call L_864F		;864a   ; el dibujo del jugador y el de las otras dos
	jr $+80		;864d
L_864F:
	ld c,000h		;864f   ; con el jugador vivo, el dibujo y el color cambian cada 8 cuadros
	ld a,(0e400h)		;8651   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	and a			;8654   ; sin jugador, nada
	ret z			;8655
	jp m,L_8667		;8656
	ld a,(0e203h)		;8659   ; lee la cuenta de cuadros del juego
	and 008h		;865c   ; el dibujo 0 u 8 (0xE407)
	ld (0e407h),a		;865e
	add a,004h		;8661   ; y el dibujo del segundo sprite 4 o 0x0C (0xE409)
	ld (0e409h),a		;8663
	ret			;8666
L_8667:
	ld hl,0e300h		;8667   ; con el bit 7 (tocado): 0xE300 cuenta; al acabar, p02:868F
	dec (hl)			;866a   ; 0xE300 - 1
	jr z,L_868F		;866b
L_866D:
	ld a,(0e24eh)		;866d   ; el dibujo de la tabla 0x8694 (0x8698 con el personaje 1) segun la cuenta
	ld hl,08694h		;8670
	dec a			;8673   ; personaje 1
	jr nz,L_8679		;8674
	ld hl,08698h		;8676
L_8679:
	ld a,(0e300h)		;8679   ; lee la cuenta de cuadros del jugador tocado
	rra			;867c   ; / 8
	rra			;867d
	rra			;867e
	and 007h		;867f
	call 04085h		;8681   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;8684
	ld (0e407h),a		;8685
	call 0a552h		;8688   ; y el color de p03:A552
	ld (0e408h),a		;868b
	ret			;868e
L_868F:
	xor a			;868f   ; 0xE213 = 0
	ld (0e213h),a		;8690   ; 0xE213 = 0
	ret			;8693

; ----------------------------------------------------------------------
; DATOS resto_8694: lo apuntan con el banco puesto p02:8670 (0x8694), p02:8676
;   (0x8698); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p02:8670, p02:8676 (9 bytes)
;   0x8694..0x869d  (9 bytes)
DATA_resto_8694:
	defb 04ch,048h,044h,040h,048h,044h,048h,044h,040h	; 8694  LHD@HDHD@

; ======================================================================
; CODIGO 0x869d..0x876f  (210 bytes)
; ======================================================================


L_869D:
	ld hl,0e40dh		;869d   ; 0xE40D cuenta: las otras dos fichas alternan el dibujo 0x10 y 0x14 cada 8 cuadros
	inc (hl)			;86a0
	ld ix,0e410h		;86a1   ; apunta a la segunda ficha que dispara como el jugador
	call L_86AC		;86a5
	ld ix,0e420h		;86a8   ; apunta a la tercera ficha que dispara como el jugador
L_86AC:
	ld a,(ix+000h)		;86ac   ; si la ficha esta, su dibujo
	and a			;86af
	ret z			;86b0
	ld a,(0e40dh)		;86b1   ; 0xE40D & 8
	and 008h		;86b4
	ld c,010h		;86b6   ; 0x10 o 0x14 cada 8 cuadros
	jr z,L_86BC		;86b8
	ld c,014h		;86ba
L_86BC:
	ld (ix+007h),c		;86bc   ; IX+07 = C
	ret			;86bf
L_86C0:
	call L_86C5		;86c0   ; los sprites del jugador y de las otras dos
	jr L_86FB		;86c3
L_86C5:
	call 04537h		;86c5   ; el del jugador en 0xEB00: y, x, dibujo y color de 0xE407
	ld c,e			;86c8   ; C = la y, B = la x
	ld b,d			;86c9
	ld hl,0eb00h		;86ca   ; apunta a los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)
	ld de,0e407h		;86cd
	call L_86EE		;86d0   ; el del jugador
	ld a,(0e436h)		;86d3   ; con 0xE400 = 2 (y 0xE436 distinto de 5), otro mas abajo: x + 8 (+4 con el personaje 4)
	cp 005h		;86d6   ; con el efecto 5, sin el otro
	jr z,L_86EE		;86d8
	ld a,(0e400h)		;86da   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	cp 002h		;86dd   ; sin barrera, sin el otro
	jr nz,L_86EE		;86df
	ld a,(0e24eh)		;86e1   ; lee el personaje (de 0 a 4; se elige en p01:64C7)
	cp 004h		;86e4   ; personaje 4: 4; los demas 8
	ld a,008h		;86e6
	jr nz,L_86EC		;86e8
	ld a,004h		;86ea
L_86EC:
	add a,b			;86ec
	ld b,a			;86ed
L_86EE:
	ld (hl),c			;86ee   ; [y][x][dibujo][color]
	inc l			;86ef
	ld (hl),b			;86f0
	inc l			;86f1
	ld a,(de)			;86f2   ; el dibujo y el color de DE
	ld (hl),a			;86f3
	inc l			;86f4
	inc e			;86f5
	ld a,(de)			;86f6
	ld (hl),a			;86f7
	inc l			;86f8
	inc e			;86f9
	ret			;86fa
L_86FB:
	ld hl,0eb08h		;86fb   ; las otras dos en 0xEB08 y 0xEB0C; el color 8 u 0x0B cada 4 cuadros
	ld de,0e410h		;86fe   ; apunta a la segunda ficha que dispara como el jugador
	call L_8707		;8701
	ld de,0e420h		;8704   ; apunta a la tercera ficha que dispara como el jugador
L_8707:
	ld a,(de)			;8707   ; sin la ficha, el sprite fuera
	and a			;8708
	jr z,L_8726		;8709
	inc e			;870b   ; su y, su x y su dibujo
	inc e			;870c
	inc e			;870d
	inc e			;870e
	ex de,hl			;870f
	ldi		;8710
	inc hl			;8712
	ldi		;8713
	ldi		;8715
	ex de,hl			;8717
	ld a,(0e203h)		;8718   ; lee la cuenta de cuadros del juego
	and 004h		;871b
	ld a,008h		;871d   ; el color 8, u 0x0B cada 4 cuadros
	jr z,L_8723		;871f
	ld a,00bh		;8721
L_8723:
	ld (hl),a			;8723
	inc hl			;8724
	ret			;8725
L_8726:
	ld (hl),0e0h		;8726   ; sin ella, el sprite fuera
	inc l			;8728
	inc l			;8729
	inc l			;872a
	inc l			;872b
	ret			;872c
L_872D:
	ld a,(0e229h)		;872d   ; el jugador tocado (salvo con 0xE229): 0xE400 = 0xFF
	and a			;8730   ; con 0xE229, nada
	ret nz			;8731
	ld hl,0e400h		;8732   ; apunta a el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	ld a,(hl)			;8735
	and a			;8736
	ret m			;8737   ; ya tocado, nada
	ld (hl),0ffh		;8738
	xor a			;873a   ; se pierden las otras dos fichas, 0xE40B, 0xE40A y 0xE274
	ld (0e407h),a		;873b
	ld (0e410h),a		;873e   ; guarda la segunda ficha que dispara como el jugador
	ld (0e420h),a		;8741   ; guarda la tercera ficha que dispara como el jugador
	ld (0e40bh),a		;8744   ; 0xE40B = 0
	ld (0e40ah),a		;8747   ; 0xE40A = 0
	ld (0e274h),a		;874a   ; 0xE274 = 0
	ld a,008h		;874d   ; el color 8 y la cuenta 0xE300 (0x1F, 0x27 con el personaje 1)
	ld (0e408h),a		;874f   ; 0xE408 = 8
	ld a,(0e24eh)		;8752   ; lee el personaje (de 0 a 4; se elige en p01:64C7)
	dec a			;8755   ; personaje 1: 0x27; los demas 0x1F
	ld a,01fh		;8756
	jr nz,L_875C		;8758
	ld a,027h		;875a
L_875C:
	ld (0e300h),a		;875c   ; guarda la cuenta de cuadros del jugador tocado
	call L_866D		;875f   ; el dibujo, la orden 0x80 y el sonido 0x0A
	call 04328h		;8762   ; orden_80: la orden 0x80 al motor (p04:619D)
	jp 04251h		;8765   ; sonido_0A: pide el sonido 0x0A
L_8768:
	ld a,(0e241h)		;8768   ; el final de la fase: la rutina de cada fase (tabla de detras)
	dec a			;876b   ; la fase - 1
	call 0408fh		;876c   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_876F: 9 destinos del despachador p00:408F (call en p02:876C, el
;   indice en A): 8781, 87E8, 8835, 8879, 88B4, 88C7, 88F3, 890C, 891B; lo
;   leen p02:876C (18 bytes)
;   0x876f..0x8781  (18 bytes)
DATA_tabla_876F:
	defw 08781h,087e8h,08835h,08879h,088b4h,088c7h,088f3h,0890ch	; 876f
	defw 0891bh	; 877f  -> L_891B

; ======================================================================
; CODIGO 0x8781..0x8946  (453 bytes)
; ======================================================================


L_8781:
	ld a,(0e245h)		;8781   ; fase 1, segun 0xE245: 0 espera a que el scroll llegue al final (0xE327)
	dec a			;8784
	jr z,L_87C6		;8785   ; paso 1: p02:87C6
L_8787:
	dec a			;8787
	jr z,L_87DB		;8788   ; paso 2: p02:87DB
	dec a			;878a
	jp z,L_8932		;878b   ; paso 3: p02:8932
	ld a,(0e327h)		;878e   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8791
	ret z			;8792
	call L_8874		;8793   ; llega: el paso siguiente, 0xE333 = 0x258 y lo que sale (0xE340) = 2
	ld hl,00258h		;8796
	ld (0e333h),hl		;8799
	ld l,002h		;879c   ; L = 2
L_879E:
	xor a			;879e   ; 0xE345 y 0xE342 a 0, 0xE340 = L, 0xE34D = 1 y 0xE343 = 8
	ld (0e345h),a		;879f   ; guarda 1 cuando el jefe ha caido
	ld (0e342h),a		;87a2   ; 0xE342 = 0
	ld h,a			;87a5   ; 0xE340 = L y 0xE341 (su paso) = 0
	ld (0e340h),hl		;87a6   ; guarda el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n) y el byte siguiente (16 bits)
	ld a,001h		;87a9   ; 0xE34D = 1
	ld (0e34dh),a		;87ab
	ld a,008h		;87ae   ; 0xE343 = 8
	ld (0e343h),a		;87b0
	ld a,(0e340h)		;87b3   ; salvo con 0xE340 = 2 o de 8 en adelante, el caracter que choca = el byte 0x8945 + 0xE340
	cp 008h		;87b6
	ret nc			;87b8
	cp 002h		;87b9   ; con el 2, nada
	ret z			;87bb
	ld hl,l8945h		;87bc
	call 044fch		;87bf   ; byte_de_hl: A = el byte HL + A
	ld (0e330h),a		;87c2   ; guarda el primer caracter del escenario que choca (el byte 0x58DF + fase)
	ret			;87c5
L_87C6:
	ld a,(0e342h)		;87c6   ; paso 1: al acabar (0xE342), 0xE327 y 0xE345 a 0 y el final en 0x17F
	and a			;87c9
	ret z			;87ca
	xor a			;87cb
	ld (0e327h),a		;87cc   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld (0e345h),a		;87cf   ; guarda 1 cuando el jefe ha caido
	ld hl,0017fh		;87d2   ; 0xE325 = 0x17F
	ld (0e325h),hl		;87d5
	jp L_8874		;87d8
L_87DB:
	ld a,(0e327h)		;87db   ; paso 2: al volver a llegar, lo que sale = 1
	or a			;87de
	ret z			;87df
	ld l,001h		;87e0   ; L = 1
	call L_879E		;87e2
	jp L_8874		;87e5
L_87E8:
	ld a,(0e245h)		;87e8   ; fase 2, segun 0xE245: 0 espera a que el scroll tenga 0xE244 distinto de 0 y 0xE243 de 0x60 en adelante
	dec a			;87eb   ; paso 1: p02:8816
	jr z,L_8816		;87ec
	dec a			;87ee   ; paso 2: p02:8829
	jr z,L_8829		;87ef
	dec a			;87f1   ; paso 3: p02:8932
	jp z,L_8932		;87f2
	ld hl,0e244h		;87f5   ; el byte alto del scroll, distinto de 0
	ld a,(hl)			;87f8
	or a			;87f9
	ret z			;87fa
	dec hl			;87fb
	ld a,(hl)			;87fc
	cp 060h		;87fd   ; y el bajo, de 0x60 en adelante
	ret c			;87ff
	call 07107h		;8800   ; entonces p01:7107 cada cuadro
	ld a,(0e327h)		;8803   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8806
	ret z			;8807
	call L_8874		;8808   ; al llegar, 0xE3E6 = 8 y 0xE3E7 = 0xA0
	ld a,008h		;880b
	ld (0e3e6h),a		;880d
	ld a,0a0h		;8810   ; 0xE3E7 = 0xA0
	ld (0e3e7h),a		;8812
	ret			;8815
L_8816:
	ld a,(0e3e6h)		;8816   ; paso 1: al acabar 0xE3E6, el final 0x40 mas alla (p02:892A)
	or a			;8819
	jp nz,07107h		;881a   ; mientras, p01:7107
	ld (0e327h),a		;881d   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld de,00040h		;8820   ; DE = 0x40
	call L_892A		;8823
	jp L_8874		;8826
L_8829:
	ld a,(0e327h)		;8829   ; paso 2: lo que sale = 3
	or a			;882c
	ret z			;882d
	ld l,003h		;882e   ; L = 3
	call L_879E		;8830
	jr L_8874		;8833
L_8835:
	ld a,(0e245h)		;8835   ; fase 3: al llegar, 0xE3E0 = 1, 0xE3E1 = 0 y 0xE3E2 = 0x20
	dec a			;8838
	jr z,L_8858		;8839   ; paso 1: p02:8858
	dec a			;883b
	jr z,L_886A		;883c   ; paso 2: p02:886A
	dec a			;883e
	jp z,L_8932		;883f   ; paso 3: p02:8932
	ld a,(0e327h)		;8842   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8845
	ret z			;8846
	call L_8874		;8847
	xor a			;884a
	ld (0e3e1h),a		;884b
	inc a			;884e
	ld (0e3e0h),a		;884f
	ld a,020h		;8852
	ld (0e3e2h),a		;8854
	ret			;8857
L_8858:
	ld a,(0e3e0h)		;8858   ; paso 1: al acabar 0xE3E0, el final 0x20 mas alla
	or a			;885b
	ret nz			;885c
	xor a			;885d
	ld (0e327h),a		;885e   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld de,00020h		;8861   ; DE = 0x20
	call L_892A		;8864
	jp L_8874		;8867
L_886A:
	ld a,(0e327h)		;886a   ; paso 2: lo que sale = 4
	or a			;886d
	ret z			;886e
	ld l,004h		;886f   ; L = 4
	call L_879E		;8871
L_8874:
	ld hl,0e245h		;8874   ; 0xE245 + 1
	inc (hl)			;8877
	ret			;8878
L_8879:
	ld a,(0e245h)		;8879   ; fase 4: al llegar, 0xE3E8 = 1 y p01:70D8
	dec a			;887c
	jr z,L_8896		;887d   ; paso 1: p02:8896
	dec a			;887f
	jr z,L_88A8		;8880   ; paso 2: p02:88A8
	dec a			;8882
	jp z,L_8932		;8883   ; paso 3: p02:8932
	ld a,(0e327h)		;8886   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8889
	ret z			;888a
	call L_8874		;888b
	ld a,001h		;888e
	ld (0e3e8h),a		;8890   ; 0xE3E8 = 1
	jp 070d8h		;8893   ; y p01:70D8
L_8896:
	ld a,(0e3e8h)		;8896   ; paso 1: al acabar 0xE3E8, el final 0x20 mas alla
	or a			;8899
	ret nz			;889a
L_889B:
	xor a			;889b
	ld (0e327h),a		;889c   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld de,00020h		;889f   ; DE = 0x20
	call L_892A		;88a2
	jp L_8874		;88a5
L_88A8:
	ld a,(0e327h)		;88a8   ; paso 2: lo que sale = 5
	or a			;88ab
	ret z			;88ac
	ld l,005h		;88ad   ; L = 5
	call L_879E		;88af
	jr L_8874		;88b2
L_88B4:
	ld a,(0e245h)		;88b4   ; fase 5: lo que sale = 6
	dec a			;88b7
	jp z,L_8932		;88b8   ; paso 1: p02:8932
	ld a,(0e327h)		;88bb   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;88be
	ret z			;88bf
	ld l,006h		;88c0   ; L = 6
	call L_879E		;88c2
	jr L_8874		;88c5
L_88C7:
	ld a,(0e245h)		;88c7   ; fase 6: al llegar, 0xE3EA = 1
	dec a			;88ca
	jr z,L_88E0		;88cb   ; paso 1: p02:88E0
	dec a			;88cd
	jr z,L_88E7		;88ce   ; paso 2: p02:88E7
	dec a			;88d0
	jp z,L_8932		;88d1   ; paso 3: p02:8932
	ld a,(0e327h)		;88d4   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;88d7
	ret z			;88d8
	ld a,001h		;88d9
	ld (0e3eah),a		;88db   ; 0xE3EA = 1
	jr L_8874		;88de
L_88E0:
	ld a,(0e3eah)		;88e0   ; paso 1: al acabar 0xE3EA, el final 0x20 mas alla
	and a			;88e3
	ret nz			;88e4
	jr L_889B		;88e5   ; el final 0x20 mas alla (p02:889B)
L_88E7:
	ld a,(0e327h)		;88e7   ; paso 2: lo que sale = 7
	or a			;88ea
	ret z			;88eb
	ld l,007h		;88ec   ; L = 7
	call L_879E		;88ee
	jr L_8874		;88f1
L_88F3:
	ld a,(0e245h)		;88f3   ; fase 7: lo que sale = 1
	dec a			;88f6
	jr z,L_8932		;88f7   ; paso 1: p02:8932
	ld a,(0e327h)		;88f9   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;88fc
	ret z			;88fd
	ld l,001h		;88fe   ; L = 1
L_8900:
	ld h,000h		;8900   ; 0xE346 = L, 0xE342 = 0 y el paso siguiente
	ld (0e346h),hl		;8902   ; 0xE346 = L, 0xE347 = 0
	xor a			;8905
	ld (0e342h),a		;8906   ; 0xE342 = 0
	jp L_8874		;8909
L_890C:
	ld a,(0e245h)		;890c   ; fase 8: al llegar, 0xE346 = 2
	dec a			;890f
	jr z,L_8932		;8910
	ld a,(0e327h)		;8912   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8915
	ret z			;8916
	ld l,002h		;8917   ; L = 2
	jr L_8900		;8919
L_891B:
	ld a,(0e245h)		;891b   ; fase 9: al llegar, 0xE346 = 3
	dec a			;891e
	jr z,L_8932		;891f
	ld a,(0e327h)		;8921   ; lee 1 cuando el scroll llega a 0xE325 (el final de la fase)
	or a			;8924
	ret z			;8925
	ld l,003h		;8926   ; L = 3
	jr L_8900		;8928
L_892A:
	ld hl,(0e325h)		;892a   ; el final de la fase (0xE325) DE mas alla
	add hl,de			;892d   ; + DE
	ld (0e325h),hl		;892e
	ret			;8931
L_8932:
	ld a,(0e342h)		;8932   ; el ultimo paso: cuando 0xE342 vuelve a 1 y el jugador sigue vivo
	and a			;8935
	ret z			;8936   ; sin 0xE342, nada
	ld a,(0e400h)		;8937   ; lee el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)
	and a			;893a
	ret m			;893b   ; con el jugador tocado (bit 7), nada
	xor a			;893c   ; 0xE342 = 0 y 0xE21B = 1: la fase acabada
	ld (0e342h),a		;893d
	ld a,001h		;8940
	ld (0e21bh),a		;8942
L_8945:
	ret			;8945

; ----------------------------------------------------------------------
; DATOS por_A_8946: 7 bytes, uno por A de 1 a 7 (p02:87BC: 0x8945 + A;
;   p02:87B6 sale con 8 o mas y con 2): el valor de 0xE330; lo leen p02:87BF
;   (7 bytes)
;   0x8946..0x894d  (7 bytes)
DATA_por_A_8946:
	defb 051h,050h,059h,050h,040h,060h,030h	; 8946

; ======================================================================
; CODIGO 0x894d..0x8994  (71 bytes)
; ======================================================================


L_894D:
	ld ix,0e500h		;894d   ; las 12 fichas de 0xE500, una tras otra
	ld b,00ch		;8951   ; B = 12
L_8953:
	push bc			;8953
	ld a,(ix+000h)		;8954   ; lee el tipo de la ficha (0: libre)
	and a			;8957
	jr z,L_8973		;8958   ; libre: la siguiente
	call L_897C		;895a   ; con 0xE436 = 3 solo se mueven las del tipo 0x0F
	jr c,L_8973		;895d   ; con 0xE436 = 3: la siguiente
	call L_898D		;895f   ; la rutina de su tipo
	ld a,(ix+000h)		;8962   ; lee el tipo de la ficha (0: libre)
	or a			;8965
	jr z,L_8973		;8966   ; liberada: la siguiente
	call L_8A02		;8968   ; con el scroll (p02:8A02), con su velocidad (p02:8A80, p02:8A1E)
	jr c,L_8973		;896b   ; con acarreo, no se mueve con su velocidad
	call L_8A80		;896d
	call L_8A1E		;8970
L_8973:
	ld bc,00040h		;8973   ; la siguiente (0x40 bytes)
	add ix,bc		;8976
	pop bc			;8978
	djnz L_8953		;8979
L_897B:
	ret			;897b
L_897C:
	ld a,(0e436h)		;897c   ; acarreo con 0xE436 = 3, salvo en el tipo 0x0F
	cp 003h		;897f
	jr nz,L_898B		;8981
	ld a,(ix+000h)		;8983   ; lee el tipo de la ficha (0: libre)
	cp 00fh		;8986
	ret z			;8988
	scf			;8989
	ret			;898a
L_898B:
	xor a			;898b
	ret			;898c
L_898D:
	ld a,(ix+000h)		;898d   ; la rutina del tipo IX+00 (tabla de detras)
	dec a			;8990
	call 0408fh		;8991   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_8994: 44 destinos del despachador p00:408F (call en p02:8991, el
;   indice en A): 932A, 5FEB, 940D, 961C, 9679, 96FD, 97E0, 988E, 897B, 9918,
;   9A4F, 9A4F, 9A4F, A32C, 91ED, 9D20, 9BDC, 9C27, 9BDC, 9E1A, 9248, 9E7E,
;   9EEB, 9F64, A03B, A05F, A108, A4B5, A12B, 897B, A1DD, 8B12, 897B, 897B,
;   897B, 897B, 897B, 897B, 92C2, 8B12, 9D20, A3FD, A58A, A62A; lo leen
;   p02:8991 (88 bytes)
;   0x8994..0x89ec  (88 bytes)
DATA_tabla_8994:
	defw 0932ah,05febh,0940dh,0961ch,09679h,096fdh,097e0h,0988eh	; 8994
	defw 0897bh,09918h,09a4fh,09a4fh,09a4fh,0a32ch,091edh,09d20h	; 89a4
	defw 09bdch,09c27h,09bdch,09e1ah,09248h,09e7eh,09eebh,09f64h	; 89b4
	defw 0a03bh,0a05fh,0a108h,0a4b5h,0a12bh,0897bh,0a1ddh,08b12h	; 89c4
	defw 0897bh,0897bh,0897bh,0897bh,0897bh,0897bh,092c2h,08b12h	; 89d4
	defw 09d20h,0a3fdh,0a58ah,0a62ah	; 89e4  -> L_9D20 0xa3fd 0xa58a 0xa62a

; ======================================================================
; CODIGO 0x89ec..0x8beb  (511 bytes)
; ======================================================================


L_89EC:
	ld a,(ix+000h)		;89ec   ; tipos 0x23, 0x24 y el 0x26 con IX+2A distinto de 1: 0xE336 = 0
	sub 023h		;89ef
	cp 002h		;89f1
	jr c,L_89FD		;89f3
	cp 004h		;89f5
	ret nz			;89f7
	ld a,(ix+02ah)		;89f8
	dec a			;89fb
	ret z			;89fc
L_89FD:
	xor a			;89fd
	ld (0e336h),a		;89fe
	ret			;8a01
L_8A02:
	ld a,(ix+010h)		;8a02   ; con el bit 3 de IX+10 va con el scroll
	and 008h		;8a05
	ret z			;8a07
L_8A08:
	ld a,(0e320h)		;8a08   ; la x 8 menos; al salirse por la izquierda, se libera (acarreo)
	and a			;8a0b
	ret z			;8a0c
	ld a,(ix+006h)		;8a0d   ; lee la x
	sub 008h		;8a10
	ld (ix+006h),a		;8a12   ; guarda la x
	ret nc			;8a15
	call L_89EC		;8a16
	call L_8AB2		;8a19
	scf			;8a1c
	ret			;8a1d
L_8A1E:
	ld a,(ix+000h)		;8a1e   ; el tipo 1 solo se mueve uno de cada dos cuadros (uno de cada cuatro con 0xE22C)
	cp 001h		;8a21
	jr nz,L_8A34		;8a23
	ld a,(0e22ch)		;8a25
	and a			;8a28
	ld b,001h		;8a29
	jr z,L_8A2F		;8a2b
	ld b,003h		;8a2d
L_8A2F:
	ld a,(0e203h)		;8a2f   ; lee la cuenta de cuadros del juego
	and b			;8a32
	ret nz			;8a33
L_8A34:
	bit 2,(ix+010h)		;8a34   ; con el bit 2 de IX+10, la velocidad; al salirse, se libera
	ret z			;8a38
	call L_8A42		;8a39
	ret c			;8a3c
	call L_8AB2		;8a3d
	or a			;8a40
	ret			;8a41
L_8A42:
	ld a,(ix+003h)		;8a42   ; y y x + su velocidad, con la parte fina
	add a,(ix+007h)		;8a45   ; le suma la velocidad en y (fina)
	ld (ix+003h),a		;8a48   ; guarda la y fina
	ld a,(ix+004h)		;8a4b   ; lee la y
	adc a,(ix+008h)		;8a4e   ; le suma la velocidad en y
	ld (ix+004h),a		;8a51   ; guarda la y
	ld a,(ix+005h)		;8a54   ; lee la x fina
	add a,(ix+009h)		;8a57   ; le suma la velocidad en x (fina)
	ld (ix+005h),a		;8a5a   ; guarda la x fina
	ld a,(ix+006h)		;8a5d   ; lee la x
	adc a,(ix+00ah)		;8a60   ; le suma la velocidad en x
	ld (ix+006h),a		;8a63   ; guarda la x
	ld a,(ix+004h)		;8a66   ; acarreo mientras siga en la pantalla: y < 0xA8 y x < 0xF9 (0xF1 los tipos 1 y 0x1B)
	cp 0a8h		;8a69
	ret nc			;8a6b
	ld a,(ix+000h)		;8a6c   ; lee el tipo de la ficha (0: libre)
	cp 001h		;8a6f
	ld c,0f1h		;8a71
	jr z,L_8A7B		;8a73
	cp 01bh		;8a75
	jr z,L_8A7B		;8a77
	ld c,0f9h		;8a79
L_8A7B:
	ld a,(ix+006h)		;8a7b   ; lee la x
	cp c			;8a7e
	ret			;8a7f
L_8A80:
	bit 0,(ix+017h)		;8a80   ; la aceleracion: bit 0 de IX+17 en y, bit 1 en x
	call nz,L_8A9F		;8a84
	bit 1,(ix+017h)		;8a87   ; mira el bit 1 de bit 0: acelera en y; bit 1: acelera en x
	ret z			;8a8b
	ld a,(ix+009h)		;8a8c   ; lee la velocidad en x (fina)
	add a,(ix+01ah)		;8a8f   ; le suma la aceleracion en x (fina)
	ld (ix+009h),a		;8a92   ; guarda la velocidad en x (fina)
	ld a,(ix+00ah)		;8a95   ; lee la velocidad en x
	adc a,(ix+01bh)		;8a98   ; le suma la aceleracion en x
	ld (ix+00ah),a		;8a9b   ; guarda la velocidad en x
	ret			;8a9e
L_8A9F:
	ld a,(ix+007h)		;8a9f   ; lee la velocidad en y (fina)
	add a,(ix+018h)		;8aa2   ; le suma la aceleracion en y (fina)
	ld (ix+007h),a		;8aa5   ; guarda la velocidad en y (fina)
	ld a,(ix+008h)		;8aa8   ; lee la velocidad en y
	adc a,(ix+019h)		;8aab   ; le suma la aceleracion en y
	ld (ix+008h),a		;8aae   ; guarda la velocidad en y
	ret			;8ab1
L_8AB2:
	ld a,(ix+000h)		;8ab2   ; la ficha se libera: 0xE8C7 - 1 y su tipo, IX+10 e IX+0B a 0
	cp 012h		;8ab5
	jr z,L_8ADA		;8ab7
L_8AB9:
	ld hl,0e8c7h		;8ab9   ; apunta a cuantos enemigos hay (fichas de 0xE500 en uso)
	dec (hl)			;8abc
	xor a			;8abd
	ld (ix+000h),a		;8abe   ; guarda el tipo de la ficha (0: libre)
	ld (ix+010h),a		;8ac1   ; guarda las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld (ix+00bh),a		;8ac4   ; guarda las marcas (bit 7: se ve; bit 0: va al escenario)
	bit 0,(ix+015h)		;8ac7   ; si contaba en un grupo (bit 0 de IX+15), resta uno al grupo
	ret z			;8acb
	ld a,(ix+016h)		;8acc   ; lee el grupo de 0xE390
	call 06cbch		;8acf
	ret c			;8ad2
	inc l			;8ad3
	dec (hl)			;8ad4   ; el grupo sin nadie: a 0
	ret nz			;8ad5
	dec l			;8ad6
	ld (hl),000h		;8ad7
	ret			;8ad9
L_8ADA:
	ld hl,0e8c7h		;8ada   ; el tipo 0x12 deja otra del tipo 0x12 con el dibujo 0x60 + IX+2A en su sitio
	dec (hl)			;8add
	xor a			;8ade
	ld (ix+000h),a		;8adf   ; guarda el tipo de la ficha (0: libre)
	ld (ix+010h),a		;8ae2   ; guarda las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld (ix+00bh),a		;8ae5   ; guarda las marcas (bit 7: se ve; bit 0: va al escenario)
	ld a,(ix+02ah)		;8ae8
	add a,060h		;8aeb
	ld b,a			;8aed
	ld de,0844ch		;8aee
	ld a,012h		;8af1
	ld c,000h		;8af3
	jp L_8B20		;8af5
L_8AF8:
	ld a,(ix+01eh)		;8af8   ; la animacion: cada B + 1 cuadros el paso siguiente (de 0 a C - 1)
	inc (ix+01eh)		;8afb   ; sube la cuenta de la animacion
	and b			;8afe
	ret nz			;8aff
	ld a,(ix+01fh)		;8b00   ; lee el paso de la animacion
	inc a			;8b03   ; el paso siguiente; al llegar a C, el 0
	cp c			;8b04
	jr c,L_8B08		;8b05
	xor a			;8b07
L_8B08:
	ld (ix+01fh),a		;8b08   ; IX+1C = el byte HL + paso
	call 044fch		;8b0b   ; byte_de_hl: A = el byte HL + A
	ld (ix+01ch),a		;8b0e   ; guarda el dibujo del sprite
	ret			;8b11
L_8B12:
	set 3,(ix+010h)		;8b12   ; bit 3 de IX+10 (con el scroll) y sin el 2
L_8B16:
	res 2,(ix+010h)		;8b16   ; pone a cero el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ret			;8b1a
L_8B1B:
	set 2,(ix+010h)		;8b1b   ; bit 2 de IX+10 (con su velocidad)
	ret			;8b1f
L_8B20:
	push ix		;8b20   ; p02:8B28 guardando IX
	call L_8B28		;8b22
	pop ix		;8b25
	ret			;8b27
L_8B28:
	ld hl,0e8c0h		;8b28   ; crea una ficha en 0xE500: E = la y, D = la x, A = el tipo, C y B
	ld (hl),e			;8b2b   ; 0xE8C0 = E (y), 0xE8C1 = D (x)
	inc l			;8b2c
	ld (hl),d			;8b2d
	inc l			;8b2e
	ld (hl),a			;8b2f   ; 0xE8C2 = A (el tipo), 0xE8C3 = C, 0xE8C4 = B
	inc l			;8b30
	ld (hl),c			;8b31
	inc l			;8b32
	ld (hl),b			;8b33
	xor a			;8b34   ; 0xE8C5 = 0 y busca una libre
	ld (0e8c5h),a		;8b35
	ld hl,0e500h		;8b38   ; apunta a los enemigos: 12 fichas de 0x40 bytes (p02:8B28 los crea)
	ld b,00ch		;8b3b   ; las 12 fichas (0x40 bytes)
	ld de,00040h		;8b3d
	xor a			;8b40
L_8B41:
	cp (hl)			;8b41   ; la primera libre (tipo 0)
	jr z,L_8B49		;8b42
	add hl,de			;8b44
	djnz L_8B41		;8b45
	xor a			;8b47   ; no hay: Z
	ret			;8b48
L_8B49:
	push hl			;8b49   ; DE = su plantilla: 0x8D0E + 4 x tipo
	ld a,(0e8c2h)		;8b4a   ; HL = el tipo
	ld l,a			;8b4d
	ld h,000h		;8b4e
	ld e,l			;8b50
	ld d,h			;8b51
	add hl,hl			;8b52   ; x 4
	add hl,hl			;8b53
	ld de,08d0eh		;8b54
	add hl,de			;8b57
	ex de,hl			;8b58
	pop hl			;8b59
	push de			;8b5a
	ld de,(0e8c0h)		;8b5b   ; DE = (y, x)
	exx			;8b5f
	ld hl,0e8c7h		;8b60   ; 0xE8C7 + 1
	inc (hl)			;8b63   ; una mas en uso
	exx			;8b64
	push hl			;8b65   ; IX = la ficha; 0xE8C5 = el tipo
	pop ix		;8b66
	ld a,(0e8c2h)		;8b68   ; 0xE8C5 = el tipo
	ld (0e8c5h),a		;8b6b
	ld (hl),a			;8b6e   ; tipo, y y x; lo demas a 0
	inc l			;8b6f
	xor a			;8b70   ; IX+01 a IX+03 = 0
	ld (hl),a			;8b71
	inc l			;8b72
	ld (hl),a			;8b73
	inc l			;8b74
	ld (hl),a			;8b75
	inc l			;8b76
	ld (hl),e			;8b77   ; IX+04 = y, IX+05 = 0, IX+06 = x
	inc l			;8b78
	ld (hl),a			;8b79
	inc l			;8b7a
	ld (hl),d			;8b7b
	ld de,00005h		;8b7c   ; de la plantilla: IX+0B (las marcas) = su byte 0, IX+0C = C, IX+0D (los golpes) = su byte 1
	add hl,de			;8b7f
	ex de,hl			;8b80
	pop hl			;8b81
	ldi		;8b82   ; IX+0B = el byte 0 de la plantilla
	ld a,(0e8c3h)		;8b84   ; IX+0C = C
	ld (de),a			;8b87
	inc e			;8b88
	ldi		;8b89   ; IX+0D = el byte 1
	inc hl			;8b8b
	xor a			;8b8c   ; con el bit 6 de su byte 3, IX+0E = la espera de p02:8C4A (0 sin el)
	bit 6,(hl)		;8b8d
	dec hl			;8b8f
	call nz,L_8C4A		;8b90
	ld (de),a			;8b93   ; IX+0E
	inc e			;8b94
	ld a,(0e8c4h)		;8b95   ; IX+0F = B e IX+10 = 7
	ld (de),a			;8b98
	inc e			;8b99
	ld a,007h		;8b9a   ; IX+10 = 7
	ld (de),a			;8b9c
	ld a,005h		;8b9d
	call 0408ah		;8b9f   ; de_mas_a: DE = DE + A
	ld a,(0e8c2h)		;8ba2   ; los tipos 1, 4 y 7 cuentan en un grupo (IX+15 = 1, IX+16 = 0xE8CE)
	cp 00fh		;8ba5   ; los tipos 0x0F y 0x15, sin grupo
	jr z,L_8BC7		;8ba7
	cp 015h		;8ba9
	jr z,L_8BC7		;8bab
	xor a			;8bad   ; IX+15 = 0
	ld (de),a			;8bae
	ld a,(0e8c2h)		;8baf
	cp 001h		;8bb2
	jr z,L_8BBE		;8bb4
	cp 004h		;8bb6
	jr z,L_8BBE		;8bb8
	cp 007h		;8bba
	jr nz,L_8BC7		;8bbc
L_8BBE:
	ld a,001h		;8bbe   ; IX+15 = 1: cuenta en el grupo 0xE8CE
	ld (de),a			;8bc0
	inc e			;8bc1
	ld a,(0e8ceh)		;8bc2   ; IX+16 = 0xE8CE
	ld (de),a			;8bc5
	dec e			;8bc6
L_8BC7:
	inc e			;8bc7   ; IX+17 = 0
	inc e			;8bc8
	xor a			;8bc9
	ld (de),a			;8bca
	ld a,005h		;8bcb   ; DE = IX+1C
	call 0408ah		;8bcd   ; de_mas_a: DE = DE + A
	ldi		;8bd0   ; IX+1C (el dibujo) = el byte 2 de la plantilla
	ld a,(hl)			;8bd2   ; IX+1D = la cifra baja del byte 3
	and 00fh		;8bd3
	ld (de),a			;8bd5
	inc e			;8bd6
	inc e			;8bd7
	xor a			;8bd8   ; IX+1F = 0
	ld (de),a			;8bd9
	ld a,(0e8c3h)		;8bda   ; con C distinto de 0, IX+1D = 8
	and a			;8bdd
	jr z,L_8BE4		;8bde
	ld (ix+01dh),008h		;8be0   ; IX+1D = 8
L_8BE4:
	ld a,(0e8c2h)		;8be4   ; y la rutina de crear de su tipo (tabla de detras)
	dec a			;8be7
	call 0408fh		;8be8   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_8BEB: 44 destinos del despachador p00:408F (call en p02:8BE8, el
;   indice en A): 92F5, 5F8E, 93CA, 95FD, 9668, 96DC, 97A3, 983C, 8B12, 98F9,
;   9A33, 9A33, 9A33, A2E2, 91CC, A382, 9B86, 9BEB, 9DB5, 9DC0, 91CC, 9E49,
;   9ED3, 9F39, A002, A042, A0BF, A4AC, A11A, A14C, A181, 9272, 9286, 928E,
;   929A, 9296, 928A, 927D, 92F4, 9272, A38B, A3CF, A56D, A60D; lo leen
;   p02:8BE8 (88 bytes)
;   0x8beb..0x8c43  (88 bytes)
DATA_tabla_8BEB:
	defw 092f5h,05f8eh,093cah,095fdh,09668h,096dch,097a3h,0983ch	; 8beb
	defw 08b12h,098f9h,09a33h,09a33h,09a33h,0a2e2h,091cch,0a382h	; 8bfb
	defw 09b86h,09bebh,09db5h,09dc0h,091cch,09e49h,09ed3h,09f39h	; 8c0b
	defw 0a002h,0a042h,0a0bfh,0a4ach,0a11ah,0a14ch,0a181h,09272h	; 8c1b
	defw 09286h,0928eh,0929ah,09296h,0928ah,0927dh,092f4h,09272h	; 8c2b
	defw 0a38bh,0a3cfh,0a56dh,0a60dh	; 8c3b

; ======================================================================
; CODIGO 0x8c43..0x8c5c  (25 bytes)
; ======================================================================


L_8C43:
	call L_8C4A		;8c43   ; IX+0E = la espera de p02:8C4A
	ld (ix+00eh),a		;8c46
	ret			;8c49
L_8C4A:
	push hl			;8c4a   ; A = el byte 0x8C5C + dificultad, mas los 3 bits bajos de la cuenta de cuadros
	ld a,(0e268h)		;8c4b   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	ld hl,08c5ch		;8c4e
	call 04085h		;8c51   ; hl_mas_a: HL = HL + A
	ld a,(0e203h)		;8c54   ; lee la cuenta de cuadros del juego
	and 007h		;8c57
	add a,(hl)			;8c59
	pop hl			;8c5a
	ret			;8c5b

; ----------------------------------------------------------------------
; DATOS resto_8C5C: lo apuntan con el banco puesto p02:8C4E (0x8C5C); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:8C4E (25 bytes)
;   0x8c5c..0x8c75  (25 bytes)
DATA_resto_8C5C:
	defb 068h,060h,048h,040h,038h,030h,028h,024h,020h,01ch,01ah,018h,014h,010h,00eh,00ch	; 8c5c  h`H@80($ .......
	defb 0ddh,05eh,004h,0ddh,056h,006h,0cdh,04bh,08fh	; 8c6c  .^..V..K.

; ======================================================================
; CODIGO 0x8c75..0x8c8d  (24 bytes)
; ======================================================================


L_8C75:
	ld de,(0e8d4h)		;8c75   ; la velocidad calculada (0xE8D4/0xE8D6) en IX+07/08 e IX+09/0A
	call L_8CB3		;8c79
	ld de,(0e8d6h)		;8c7c   ; lee la velocidad en x calculada (16 bits)
	jr $+58		;8c80
L_8C82:
	ld e,(ix+004h)		;8c82   ; la velocidad hacia el jugador desde la ficha (rapidez A)
	ld d,(ix+006h)		;8c85
	call L_8F3F		;8c88
	jr L_8C75		;8c8b

; ----------------------------------------------------------------------
; DATOS ld_a_80_8C8D: `ld a,80h` (3E 80) que cae en el codigo de detras;
;   ninguna instruccion salta aqui: sin lector a la vista; lo leen nadie (2
;   bytes)
;   0x8c8d..0x8c8f  (2 bytes)
DATA_ld_a_80_8C8D:
	defb 03eh,080h	; 8c8d

; ======================================================================
; CODIGO 0x8c8f..0x8d12  (131 bytes)
; ======================================================================


L_8C8F:
	ld e,(ix+004h)		;8c8f   ; la velocidad hacia el punto HL desde la ficha (rapidez A)
	ld d,(ix+006h)		;8c92
	ld (0e8d1h),a		;8c95   ; guarda la rapidez del disparo que se calcula
	ld a,h			;8c98
	ld (0f000h),a		;8c99
	ld a,l			;8c9c
	ld (0f001h),a		;8c9d
	call L_8FB7		;8ca0
	ld d,001h		;8ca3
	call L_8F53		;8ca5
	ld de,(0e8d6h)		;8ca8   ; lee la velocidad en x calculada (16 bits)
	call L_8CBA		;8cac
	ld de,(0e8d4h)		;8caf   ; lee la velocidad en y calculada (16 bits)
L_8CB3:
	ld (ix+007h),e		;8cb3   ; IX+07/08 = DE
	ld (ix+008h),d		;8cb6
	ret			;8cb9
L_8CBA:
	ld (ix+009h),e		;8cba   ; IX+09/0A = DE
	ld (ix+00ah),d		;8cbd
	ret			;8cc0
L_8CC1:
	ld e,(ix+009h)		;8cc1   ; DE = IX+09/0A
	ld d,(ix+00ah)		;8cc4
	ret			;8cc7
L_8CC8:
	ld e,(ix+007h)		;8cc8   ; DE = IX+07/08
	ld d,(ix+008h)		;8ccb
	ret			;8cce
L_8CCF:
	call L_8CD9		;8ccf   ; la velocidad en x y en y a 0
	jr L_8CB3		;8cd2
L_8CD4:
	ld d,000h		;8cd4   ; la velocidad en y a 0
	ld e,d			;8cd6
	jr L_8CB3		;8cd7
L_8CD9:
	ld d,000h		;8cd9   ; la velocidad en x a 0
	ld e,d			;8cdb
	jr L_8CBA		;8cdc
L_8CDE:
	call L_8CBA		;8cde   ; IX+09/0A = DE e IX+07/08 = HL
	ex de,hl			;8ce1
	jr L_8CB3		;8ce2
L_8CE4:
	ld e,(ix+009h)		;8ce4   ; la velocidad en x cambia de signo
	ld d,(ix+00ah)		;8ce7
	call 0517ch		;8cea   ; menos_de: DE = -DE
	ld (ix+009h),e		;8ced
	ld (ix+00ah),d		;8cf0
	ret			;8cf3
L_8CF4:
	ld e,(ix+007h)		;8cf4   ; la velocidad en y cambia de signo
	ld d,(ix+008h)		;8cf7
	call 0517ch		;8cfa   ; menos_de: DE = -DE
	ld (ix+007h),e		;8cfd
	ld (ix+008h),d		;8d00
	ret			;8d03
L_8D04:
	ld (ix+018h),e		;8d04   ; la aceleracion en y = DE
	ld (ix+019h),d		;8d07
	ret			;8d0a
L_8D0B:
	ld (ix+01ah),e		;8d0b   ; la aceleracion en x = DE
	ld (ix+01bh),d		;8d0e
	ret			;8d11

; ----------------------------------------------------------------------
; DATOS fichas_8D12: fichas de 4 bytes por tipo (p03:A794: 0x8D11 + 4 x
;   IX+00); p03:A798 lee el primero y mira los bits 4 y 5; el tamano es lo que
;   hay hasta el codigo de detras; lo leen p03:A798 (176 bytes)
;   0x8d12..0x8dc2  (176 bytes)
DATA_fichas_8D12:
	defb 081h,001h,000h,040h	; 8d12
	defb 081h,001h,004h,050h	; 8d16
	defb 080h,001h,050h,055h	; 8d1a
	defb 080h,001h,0f0h,049h	; 8d1e
	defb 080h,001h,0ech,00eh	; 8d22
	defb 080h,001h,0b8h,04ah	; 8d26
	defb 080h,001h,098h,04dh	; 8d2a
	defb 080h,001h,088h,05ch	; 8d2e
	defb 081h,010h,012h,000h	; 8d32
	defb 080h,001h,0d0h,044h	; 8d36
	defb 080h,001h,0e8h,048h	; 8d3a
	defb 080h,001h,0f0h,04dh	; 8d3e
	defb 080h,001h,0a8h,047h	; 8d42
	defb 080h,001h,0e8h,04dh	; 8d46
	defb 080h,000h,044h,00fh	; 8d4a
	defb 080h,001h,0d8h,00bh	; 8d4e
	defb 080h,001h,0c8h,00ah	; 8d52
	defb 080h,003h,060h,045h	; 8d56
	defb 080h,001h,0cch,009h	; 8d5a
	defb 080h,006h,0d0h,047h	; 8d5e
	defb 080h,000h,044h,00fh	; 8d62
	defb 080h,001h,0e0h,01ah	; 8d66
	defb 080h,001h,0c0h,059h	; 8d6a
	defb 080h,001h,0d0h,006h	; 8d6e
	defb 080h,001h,0d8h,00bh	; 8d72
	defb 080h,001h,0e0h,00ah	; 8d76
	defb 080h,030h,0f8h,00eh	; 8d7a
	defb 080h,001h,080h,00fh	; 8d7e
	defb 080h,0ffh,0e8h,007h	; 8d82
	defb 080h,006h,0c8h,007h	; 8d86
	defb 080h,001h,0e0h,00eh	; 8d8a
	defb 081h,000h,013h,000h	; 8d8e
	defb 081h,000h,016h,000h	; 8d92
	defb 081h,000h,017h,000h	; 8d96
	defb 081h,000h,018h,000h	; 8d9a
	defb 081h,000h,018h,000h	; 8d9e
	defb 081h,000h,015h,000h	; 8da2
	defb 081h,000h,000h,000h	; 8da6
	defb 081h,000h,0c4h,005h	; 8daa
	defb 081h,000h,013h,000h	; 8dae
	defb 080h,030h,0e0h,008h	; 8db2
	defb 081h,060h,014h,050h	; 8db6
	defb 081h,050h,011h,050h	; 8dba
	defb 081h,040h,010h,050h	; 8dbe

; ======================================================================
; CODIGO 0x8dc2..0x8f49  (391 bytes)
; ======================================================================


L_8DC2:
	ld ix,0e500h		;8dc2   ; los enemigos que van al escenario (bits 0 y 7 de IX+0B): guarda lo de debajo
	ld b,00ch		;8dc6
L_8DC8:
	push bc			;8dc8   ; cada enemigo
	call L_8DD5		;8dc9
	ld bc,00040h		;8dcc   ; el siguiente (0x40)
	add ix,bc		;8dcf
	pop bc			;8dd1
	djnz L_8DC8		;8dd2
	ret			;8dd4
L_8DD5:
	ld a,(ix+000h)		;8dd5
	and a			;8dd8
	ret z			;8dd9
	ld a,(ix+00bh)		;8dda   ; solo con los bits 0 y 7 de IX+0B
	ld c,a			;8ddd
	rra			;8dde
	ret nc			;8ddf
	rl c		;8de0
	ret nc			;8de2
	ld h,(ix+006h)		;8de3   ; 2 x 2 caracteres del escenario en IX+30
	ld l,(ix+004h)		;8de6
	call 05168h		;8de9
	ld bc,00202h		;8dec   ; 2 x 2 en IX+30
	push ix		;8def
	pop de			;8df1
	ld a,e			;8df2
	add a,030h		;8df3
	ld e,a			;8df5
L_8DF6:
	push bc			;8df6
	push hl			;8df7
	ld b,000h		;8df8
	ldir		;8dfa
	pop hl			;8dfc
	ld a,020h		;8dfd
	call 04085h		;8dff   ; hl_mas_a: HL = HL + A
	pop bc			;8e02
	djnz L_8DF6		;8e03
	ret			;8e05
L_8E06:
	ld ix,0e500h		;8e06   ; y los devuelve al escenario
	ld b,00ch		;8e0a   ; las 12 fichas
L_8E0C:
	push bc			;8e0c
	bit 0,(ix+00bh)		;8e0d   ; mira el bit 0 de las marcas (bit 7: se ve; bit 0: va al escenario)
	jr z,L_8E41		;8e11   ; sin esa marca, o libre, la siguiente
	ld a,(ix+000h)		;8e13   ; lee el tipo de la ficha (0: libre)
	and a			;8e16
	jr z,L_8E41		;8e17
	ld a,(ix+006h)		;8e19   ; lee la x
	ld h,a			;8e1c
	cp 0f8h		;8e1d   ; con la x de 0xF8 en adelante, no
	jr nc,L_8E41		;8e1f
	ld l,(ix+004h)		;8e21   ; lee la y
	call 05168h		;8e24   ; su sitio en el escenario (p00:5168)
	ex de,hl			;8e27   ; DE = ese sitio
	ld bc,00202h		;8e28   ; 2 x 2 caracteres
	push ix		;8e2b   ; HL = la ficha + 0x30 (los 4 que guarda)
	pop hl			;8e2d
	ld a,l			;8e2e
	add a,030h		;8e2f
	ld l,a			;8e31
L_8E32:
	push bc			;8e32   ; cada fila, 2 bytes
	push de			;8e33
	ld b,000h		;8e34
	ldir		;8e36
	pop de			;8e38
	ld a,020h		;8e39   ; la fila siguiente (+ 0x20)
	call 0408ah		;8e3b   ; de_mas_a: DE = DE + A
	pop bc			;8e3e
	djnz L_8E32		;8e3f
L_8E41:
	ld bc,00040h		;8e41   ; la ficha siguiente (0x40 bytes)
	add ix,bc		;8e44
	pop bc			;8e46
	djnz L_8E0C		;8e47
	ret			;8e49
L_8E4A:
	ld a,(0e436h)		;8e4a   ; los 9 disparos de los enemigos: se mueven con su velocidad
	cp 003h		;8e4d
	ret z			;8e4f   ; con el efecto 3, quietos
	ld ix,0e800h		;8e50   ; apunta a los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)
	ld b,009h		;8e54   ; B = 9
L_8E56:
	ld a,(ix+000h)		;8e56   ; cada uno en uso y sin el bit 7
	and a			;8e59
	jr z,L_8E6F		;8e5a
	jp m,L_8E6F		;8e5c
	call L_8A42		;8e5f   ; al salirse (o con la x de 0xF0 en adelante), se liberan
	jr nc,L_8E6B		;8e62
	ld a,(ix+006h)		;8e64   ; dentro, con la x por debajo de 0xF0, sigue
	cp 0f0h		;8e67
	jr c,L_8E6F		;8e69
L_8E6B:
	ld (ix+000h),000h		;8e6b   ; se libera
L_8E6F:
	ld de,00010h		;8e6f   ; el siguiente (0x10 bytes)
	add ix,de		;8e72
	djnz L_8E56		;8e74
	ret			;8e76
L_8E77:
	ld a,(0e340h)		;8e77   ; sin 0xE340, los que chocan con el escenario se liberan
	and a			;8e7a
	ret nz			;8e7b   ; con jefe, no
	ld ix,0e800h		;8e7c   ; apunta a los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)
	ld b,009h		;8e80   ; B = 9
L_8E82:
	ld a,(ix+000h)		;8e82   ; cada disparo de los enemigos
	and a			;8e85
	jr z,L_8E94		;8e86
	jp m,L_8E94		;8e88
	call L_8E9C		;8e8b   ; si choca con el escenario, se libera
	jr nc,L_8E94		;8e8e
	ld (ix+000h),000h		;8e90   ; se libera
L_8E94:
	ld de,00010h		;8e94   ; el siguiente (0x10 bytes)
	add ix,de		;8e97
	djnz L_8E82		;8e99
	ret			;8e9b
L_8E9C:
	ld l,(ix+004h)		;8e9c   ; acarreo si el caracter en su sitio choca
	ld h,(ix+006h)		;8e9f   ; su sitio (y, x) en el escenario
	call 05168h		;8ea2
	ld a,(0e330h)		;8ea5   ; lee el primer caracter del escenario que choca (el byte 0x58DF + fase)
	dec a			;8ea8   ; acarreo con el caracter de 0xE330 en adelante
	cp (hl)			;8ea9
	ret			;8eaa
L_8EAB:
	dec (ix+00eh)		;8eab   ; cada IX+0E cuadros, un disparo hacia el jugador
	ret nz			;8eae   ; al acabar
L_8EAF:
	ld hl,0e380h		;8eaf   ; con 0xE380 ya puesto este cuadro, otra vez en el siguiente
	ld a,(hl)			;8eb2   ; ya hubo uno este cuadro (0xE380)
	and a			;8eb3
	jr z,L_8EBB		;8eb4
	ld (ix+00eh),001h		;8eb6   ; IX+0E = 1: lo intenta en el siguiente
	ret			;8eba
L_8EBB:
	call L_8EC1		;8ebb   ; desde la ficha y la espera siguiente
	jp L_8C43		;8ebe   ; y la espera siguiente (p02:8C43)
L_8EC1:
	ld e,(ix+004h)		;8ec1   ; E = su y, D = su x
	ld d,(ix+006h)		;8ec4
	jp L_8EDC		;8ec7
L_8ECA:
	ld (0e8d4h),bc		;8eca   ; un disparo con la velocidad BC/HL ya hecha, desde (y + 8, x)
	ld (0e8d6h),hl		;8ece   ; guarda la velocidad en x calculada (16 bits)
	ld a,e			;8ed1   ; E = y + 8
	add a,008h		;8ed2
	ld e,a			;8ed4
	ld a,(0e8d0h)		;8ed5   ; demasiado cerca (0xE8D0), no
	and a			;8ed8
	ret nz			;8ed9
	jr L_8EFE		;8eda
L_8EDC:
	ld a,e			;8edc   ; desde (y + 8, x) hacia el jugador
	add a,008h		;8edd
	ld e,a			;8edf
L_8EE0:
	ld a,(0e268h)		;8ee0   ; la rapidez: 0x50 + 2 x dificultad, como mucho 0x60
	add a,a			;8ee3
	add a,050h		;8ee4
	cp 060h		;8ee6
	jr c,L_8EEC		;8ee8
	ld a,060h		;8eea
L_8EEC:
	ld (0e8d1h),a		;8eec   ; guarda la rapidez del disparo que se calcula
	push de			;8eef
	call L_8F4E		;8ef0   ; la velocidad hacia el jugador (p02:8F4E)
	pop de			;8ef3
	ld a,(0e8d0h)		;8ef4   ; demasiado cerca (0xE8D0) o con 0xE8C6, no dispara
	and a			;8ef7
	ret nz			;8ef8
	ld a,(0e8c6h)		;8ef9   ; con 0xE8C6, no
	and a			;8efc
	ret nz			;8efd
L_8EFE:
	ld hl,0e800h		;8efe   ; busca un hueco en 0xE800
	ld b,009h		;8f01
L_8F03:
	ld a,(hl)			;8f03   ; cada ficha de 0xE800: libre?
	and a			;8f04   ; libre
	jr z,L_8F0E		;8f05
	ld a,010h		;8f07   ; la siguiente
	add a,l			;8f09
	ld l,a			;8f0a
	djnz L_8F03		;8f0b   ; los 9
	ret			;8f0d
L_8F0E:
	ld a,001h		;8f0e   ; 0xE380 = 1; el disparo: tipo 1, y, x y la velocidad de 0xE8D4/0xE8D6
	ld (0e380h),a		;8f10
	ld (hl),a			;8f13   ; IX+00 = 1
	inc l			;8f14
	inc l			;8f15
	inc l			;8f16
	xor a			;8f17   ; IX+03 = 0, IX+04 = y
	ld (hl),a			;8f18
	inc l			;8f19
	ld (hl),e			;8f1a
	inc l			;8f1b
	ld (hl),a			;8f1c   ; IX+05 = 0, IX+06 = x
	inc l			;8f1d
	ld (hl),d			;8f1e
	inc l			;8f1f
	ld de,(0e8d4h)		;8f20   ; lee la velocidad en y calculada (16 bits)
	ld (hl),e			;8f24   ; IX+07/08 = la velocidad en y
	inc l			;8f25
	ld (hl),d			;8f26
	ld de,(0e8d6h)		;8f27   ; lee la velocidad en x calculada (16 bits)
	inc l			;8f2b
	ld (hl),e			;8f2c   ; IX+09/0A = la velocidad en x
	inc l			;8f2d
	ld (hl),d			;8f2e
	inc l			;8f2f
	ld (hl),02ch		;8f30   ; dibujo 0x2C, color 9 (0x0F con 0xE385)
	inc l			;8f32
	ld a,(0e385h)		;8f33   ; con 0xE385, el color 0x0F
	or a			;8f36
	ld a,009h		;8f37
	jr z,L_8F3D		;8f39
	ld a,00fh		;8f3b
L_8F3D:
	ld (hl),a			;8f3d
	ret			;8f3e
L_8F3F:
	ld (0e8d1h),a		;8f3f   ; la velocidad hacia el jugador con rapidez A y la direccion tal cual
	call L_8FAB		;8f42   ; dy y dx hasta el jugador (p02:8FAB)
	ld d,001h		;8f45   ; D = 1: la direccion tal cual
	jr $+12		;8f47

; ----------------------------------------------------------------------
; DATOS ld_a_80_8F49: `ld a,80h` (3E 80) que cae en el codigo de detras;
;   ninguna instruccion salta aqui: sin lector a la vista; lo leen nadie (2
;   bytes)
;   0x8f49..0x8f4b  (2 bytes)
DATA_ld_a_80_8F49:
	defb 03eh,080h	; 8f49

; ======================================================================
; CODIGO 0x8f4b..0x9029  (222 bytes)
; ======================================================================


L_8F4B:
	ld (0e8d1h),a		;8f4b   ; la velocidad hacia el jugador con rapidez A y la direccion un poco al azar
L_8F4E:
	call L_8FAB		;8f4e   ; dy y dx hasta el jugador (p02:8FAB)
	ld d,000h		;8f51   ; D = 0: con azar
L_8F53:
	ld a,(0e8d9h)		;8f53   ; E = la direccion (0xE8D9, de 0 a 0x3F); con D = 1, la de antes
	ld e,a			;8f56
	dec d			;8f57   ; con D = 1, sin azar
	jr z,L_8F75		;8f58
	call 04544h		;8f5a   ; un azar de 0 a 15 que se suma (o se resta con el bit 6), entre 0 y 0x3F
	ld b,a			;8f5d   ; B = el azar
	and 00fh		;8f5e
	bit 6,b		;8f60   ; con el bit 6, se resta (sin bajar de 0)
	jr z,L_8F6D		;8f62
	ld b,a			;8f64
	ld a,c			;8f65
	sub b			;8f66
	jr nc,L_8F6A		;8f67
	xor a			;8f69
L_8F6A:
	ld e,a			;8f6a
	jr L_8F75		;8f6b
L_8F6D:
	add a,e			;8f6d   ; sin el, se suma (hasta 0x3F)
	cp 03fh		;8f6e
	jr c,L_8F74		;8f70
	ld a,03fh		;8f72
L_8F74:
	ld e,a			;8f74
L_8F75:
	ld d,000h		;8f75   ; las dos componentes de la tabla de 0x9129: [direccion] y [0x3F - direccion]
	ld a,e			;8f77
	sub 03fh		;8f78   ; A = 0x3F - direccion
	neg		;8f7a
	ld hl,09129h		;8f7c   ; la tabla 0x9129
	push hl			;8f7f
	add hl,de			;8f80
	ld c,(hl)			;8f81   ; C = [direccion]
	pop hl			;8f82
	ld e,a			;8f83
	add hl,de			;8f84
	ld a,(hl)			;8f85   ; [0x3F - direccion] a 0xE8D8
	ld (0e8d8h),a		;8f86
	ld e,c			;8f89
	call L_900B		;8f8a   ; x rapidez (p02:900B); con 0xE8D2, en negativo: la velocidad en y
	ld a,(0e8d2h)		;8f8d   ; con 0xE8D2
	and a			;8f90
	call nz,0517ch		;8f91   ; menos_de: DE = -DE
	ld (0e8d4h),de		;8f94   ; guarda la velocidad en y calculada (16 bits)
	ld a,(0e8d8h)		;8f98   ; y la otra, con 0xE8D3: la velocidad en x
	ld e,a			;8f9b
	call L_900B		;8f9c
	ld a,(0e8d3h)		;8f9f   ; con 0xE8D3
	and a			;8fa2
	call nz,0517ch		;8fa3   ; menos_de: DE = -DE
	ld (0e8d6h),de		;8fa6   ; guarda la velocidad en x calculada (16 bits)
	ret			;8faa
L_8FAB:
	ld a,(0e404h)		;8fab   ; el punto: el jugador (0xE404, 0xE406)
	ld (0f000h),a		;8fae   ; 0xF000 = la y del jugador
	ld a,(0e406h)		;8fb1   ; lee la x del jugador
	ld (0f001h),a		;8fb4   ; 0xF001 = la x
L_8FB7:
	ld hl,0e8d2h		;8fb7   ; dy = |punto - y| (0xE8D2 = 1 si es negativo), solo la cifra alta
	ld (hl),000h		;8fba   ; 0xE8D2 = 0
	ld a,(0f000h)		;8fbc
	sub e			;8fbf
	jr nc,L_8FC5		;8fc0
	neg		;8fc2
	inc (hl)			;8fc4
L_8FC5:
	inc hl			;8fc5   ; dx = |punto - x| (0xE8D3 = 1 si es negativo)
	ld (hl),000h		;8fc6
	and 0f0h		;8fc8   ; la cifra alta de dy
	ld e,a			;8fca
	ld a,(0f001h)		;8fcb
	sub d			;8fce
	jr nc,L_8FD4		;8fcf
	neg		;8fd1
	inc (hl)			;8fd3
L_8FD4:
	ld d,a			;8fd4   ; 0xE8D0 = 1 si estan a menos de 0x30
	ld hl,0e8d0h		;8fd5
	ld (hl),000h		;8fd8   ; 0xE8D0 = 0
	add a,e			;8fda   ; dx + dy por debajo de 0x30: 0xE8D0 = 1
	jr c,L_8FE2		;8fdb
	cp 030h		;8fdd
	jr nc,L_8FE2		;8fdf
	inc (hl)			;8fe1
L_8FE2:
	ld a,d			;8fe2   ; la direccion de la tabla de 0x9029 (dx / 16 + dy) en 0xE8D9
	rra			;8fe3   ; dx / 16
	rra			;8fe4
	rra			;8fe5
	rra			;8fe6
	and 00fh		;8fe7
	add a,e			;8fe9
	ld hl,09029h		;8fea
	call 04085h		;8fed   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;8ff0
	ld (0e8d9h),a		;8ff1
	ld c,a			;8ff4
	ld hl,(0e8d2h)		;8ff5   ; y la de 0 a 0xFF en 0xE8DA (con los signos)
	ld a,h			;8ff8
	ld b,000h		;8ff9
	and a			;8ffb
	jr z,L_9000		;8ffc
	ld b,080h		;8ffe
L_9000:
	cp l			;9000
	ld a,c			;9001
	jr z,L_9006		;9002
	neg		;9004
L_9006:
	add a,b			;9006
	ld (0e8dah),a		;9007   ; guarda la direccion hacia el jugador (0-0xFF)
	ret			;900a
L_900B:
	ld a,(0e8d1h)		;900b   ; DE = (E x 0xE8D1) / 32
	ld h,a			;900e   ; H = la rapidez
	call L_901D		;900f
	xor a			;9012   ; x 8 y la parte alta
	add hl,hl			;9013
	adc a,a			;9014
	add hl,hl			;9015
	adc a,a			;9016
	add hl,hl			;9017
	adc a,a			;9018
	ld l,h			;9019
	ld h,a			;901a
	ex de,hl			;901b
	ret			;901c
L_901D:
	ld b,008h		;901d   ; HL = E x H (8 bits)
	ld l,000h		;901f
	ld d,l			;9021
L_9022:
	add hl,hl			;9022
	jr nc,L_9026		;9023
	add hl,de			;9025
L_9026:
	djnz L_9022		;9026
	ret			;9028

; ----------------------------------------------------------------------
; DATOS resto_9029: lo apuntan con el banco puesto p02:8FEA (0x9029), p02:9880
;   (0x9094), p02:8F7C (0x9129), p02:9D60 (0x9129); el tamano es lo que hay
;   hasta lo siguiente, no sale de recorrerlo; lo leen p02:8FEA, p02:9880,
;   p02:8F7C, p02:9D60 (320 bytes)
;   0x9029..0x9169  (320 bytes)
DATA_resto_9029:
	defb 020h,00dh,008h,006h,004h,004h,003h,003h,002h,002h,002h,002h,001h,001h,001h,001h	; 9029   ...............
	defb 033h,020h,016h,010h,00dh,00bh,009h,008h,007h,006h,006h,005h,005h,004h,004h,004h	; 9039  3 ..............
	defb 038h,02ah,020h,019h,015h,011h,00fh,00dh,00ch,00ah,009h,009h,008h,007h,007h,006h	; 9049  8* .............
	defb 03ah,02fh,027h,020h,01bh,017h,014h,012h,010h,00eh,00dh,00ch,00bh,00ah,00ah,009h	; 9059  :/' ............
	defb 03bh,033h,02bh,025h,020h,01ch,019h,016h,014h,012h,010h,00fh,00eh,00dh,00ch,00bh	; 9069  .3+% ...........
	defb 03ch,035h,02eh,029h,024h,020h,01ch,01ah,017h,015h,014h,012h,011h,010h,00fh,00eh	; 9079  <5.)$ ..........
	defb 03dh,037h,031h,02ch,027h,023h,020h,01dh,01ah,018h,016h,015h,013h,012h,011h,010h	; 9089  =71,'# .........
	defb 03dh,038h,033h,02eh,02ah,026h,023h,020h,01dh,01bh,019h,017h,016h,015h,013h,012h	; 9099  =83.*&# ........
	defb 03dh,039h,034h,030h,02ch,028h,025h,022h,020h,01eh,01ch,01ah,018h,017h,015h,014h	; 90a9  =940,(%" .......
	defb 03eh,039h,035h,031h,02eh,02ah,027h,025h,022h,020h,01eh,01ch,01ah,019h,017h,016h	; 90b9  >951.*'%" ......
	defb 03eh,03ah,036h,033h,02fh,02ch,029h,027h,024h,022h,020h,01eh,01ch,01bh,019h,018h	; 90c9  >:63/,)'$" .....
	defb 03eh,03bh,037h,034h,031h,02eh,02bh,028h,026h,024h,022h,020h,01eh,01dh,01bh,01ah	; 90d9  >.741.+(&$" ....
	defb 03eh,03bh,038h,035h,032h,02fh,02ch,02ah,028h,025h,023h,022h,020h,01eh,01dh,01ch	; 90e9  >.852/,*(%#" ...
	defb 03eh,03bh,038h,036h,033h,030h,02eh,02bh,029h,027h,025h,023h,021h,020h,01eh,01dh	; 90f9  >.8630.+)'%#! ..
	defb 03eh,03ch,039h,036h,034h,031h,02fh,02ch,02ah,028h,026h,025h,023h,021h,020h,01eh	; 9109  ><9641/,*(&%#! .
	defb 03fh,03ch,039h,037h,034h,032h,030h,02dh,02bh,029h,028h,026h,024h,023h,021h,020h	; 9119  ?<97420-+)(&$#!
	defb 000h,006h,00ch,012h,019h,01fh,026h,02ch,032h,038h,03eh,044h,04ah,050h,056h,05ch	; 9129  ......&,28>DJPV\
	defb 062h,068h,06dh,073h,079h,07eh,084h,089h,08eh,093h,099h,09eh,0a2h,0a7h,0ach,0b1h	; 9139  bhmsy~..........
	defb 0b5h,0b9h,0beh,0c2h,0c6h,0cah,0ceh,0d1h,0d5h,0d8h,0dch,0dfh,0e2h,0e5h,0e7h,0eah	; 9149  ................
	defb 0edh,0efh,0f1h,0f3h,0f5h,0f7h,0f8h,0fah,0fbh,0fch,0fdh,0feh,0feh,0ffh,0ffh,0ffh	; 9159  ................

; ======================================================================
; CODIGO 0x9169..0x9198  (47 bytes)
; ======================================================================


L_9169:
	ld bc,(0e346h)		;9169   ; lo que sale con 0xE346 (1 a 3): B = 0xE347 el paso
	dec c			;916d
	ret m			;916e
	dec b			;916f
	jr z,L_9182		;9170
	dec b			;9172
	jr z,$+40		;9173
	dec b			;9175
	jr z,$+53		;9176
	ld hl,0e343h		;9178   ; 0xE343 = 0x3C y el paso siguiente
	ld (hl),03ch		;917b
L_917D:
	ld hl,0e347h		;917d
	inc (hl)			;9180
	ret			;9181
L_9182:
	ld hl,0e343h		;9182   ; al acabar 0xE343, crea el de la tabla 0x9198 + 0xE346 en (0, 0x80)
	dec (hl)			;9185
	ret nz			;9186
	ld a,c			;9187
	ld hl,09198h		;9188
	call 044fch		;918b   ; byte_de_hl: A = el byte HL + A
	ld de,08000h		;918e
	ld c,000h		;9191
	call L_8B28		;9193
	jr L_917D		;9196

; ----------------------------------------------------------------------
; DATOS resto_9198: lo apuntan con el banco puesto p02:9188 (0x9198); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:9188 (3 bytes)
;   0x9198..0x919b  (3 bytes)
DATA_resto_9198:
	defb 02ch,02bh,02ah	; 9198

; ======================================================================
; CODIGO 0x919b..0x91e9  (78 bytes)
; ======================================================================


L_919B:
	call L_91BC		;919b   ; si ya no quedan enemigos: 0xE34F = 1 y 0xE343 = 0x78
	ret nz			;919e
	ld a,001h		;919f
	ld (0e34fh),a		;91a1
	ld a,078h		;91a4
	ld (0e343h),a		;91a6
	jr $-44		;91a9
L_91AB:
	ld hl,0e343h		;91ab   ; al acabar: 0xE346 y 0xE34F a 0 y 0xE342 = 1
	dec (hl)			;91ae
	ret nz			;91af
	xor a			;91b0
	ld (0e346h),a		;91b1
	ld (0e34fh),a		;91b4
	inc a			;91b7
	ld (0e342h),a		;91b8
	ret			;91bb
L_91BC:
	ld hl,0e500h		;91bc   ; Z si no queda ningun enemigo en 0xE500
	ld de,00040h		;91bf
	ld b,00ch		;91c2
	xor a			;91c4
L_91C5:
	cp (hl)			;91c5   ; alguno en uso: NZ
	ret nz			;91c6
	add hl,de			;91c7
	djnz L_91C5		;91c8
	xor a			;91ca   ; ninguno: Z
	ret			;91cb
L_91CC:
	ld (ix+010h),008h		;91cc   ; al crearlo: IX+10 = 8, dibujo 0x30 y el color de 0x91E9 + (0xE384 & 3)
	ld (ix+002h),000h		;91d0
	ld (ix+01ch),030h		;91d4
	ld hl,0e384h		;91d8
	ld a,(hl)			;91db
	inc (hl)			;91dc
	ld hl,091e9h		;91dd
	and 003h		;91e0
	call 044fch		;91e2   ; byte_de_hl: A = el byte HL + A
	ld (ix+01dh),a		;91e5
	ret			;91e8

; ----------------------------------------------------------------------
; DATOS resto_91E9: lo apuntan con el banco puesto p02:91DD (0x91E9); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:91DD (4 bytes)
;   0x91e9..0x91ed  (4 bytes)
DATA_resto_91E9:
	defb 008h,00fh,005h,00bh	; 91e9

; ======================================================================
; CODIGO 0x91ed..0x93b3  (454 bytes)
; ======================================================================


L_91ED:
	inc (ix+002h)		;91ed   ; cada 4 cuadros el dibujo + 4, hasta 0x3D
	ld a,(ix+002h)		;91f0
	cp 004h		;91f3
	ret c			;91f5
	ld (ix+002h),000h		;91f6
	ld a,(ix+01ch)		;91fa   ; lee el dibujo del sprite
	add a,004h		;91fd
	ld (ix+01ch),a		;91ff   ; guarda el dibujo del sprite
	cp 03dh		;9202
	ret c			;9204
	ld (ix+015h),000h		;9205   ; acabado: deja de contar en su grupo y se libera
	ld a,(ix+00ch)		;9209
	push af			;920c
	call L_8AB2		;920d
	ld a,(ix+004h)		;9210   ; en su sitio (alineado a 8), segun IX+0C:
	and 0f8h		;9213
	ld e,a			;9215
	ld a,(ix+006h)		;9216   ; lee la x
	and 0f8h		;9219
	ld d,a			;921b
	pop af			;921c
	or a			;921d   ; 0: nada; 3: uno del tipo 0x28
	ret z			;921e
	ld c,a			;921f
	cp 003h		;9220
	ld a,028h		;9222
	jp z,L_8B20		;9224
	ld a,(0e9e0h)		;9227   ; con 0xE9E0 libre: 2 el objeto de p01:6A18; en las fases 1-6, uno de cada 8 tambien
	and a			;922a
	jr nz,L_9243		;922b
	dec c			;922d
	dec c			;922e
	jp z,06a18h		;922f
	ld a,(0e241h)		;9232   ; lee la fase (de 1 a 9)
	cp 007h		;9235
	jr nc,L_9243		;9237
	ld hl,0e335h		;9239
	inc (hl)			;923c
	ld a,(hl)			;923d
	and 007h		;923e
	jp z,06a18h		;9240
L_9243:
	ld a,020h		;9243   ; si no, uno del tipo 0x20
	jp L_8B20		;9245
L_9248:
	ld a,(0e99bh)		;9248   ; IX+2A - 0xE99B
	neg		;924b
	add a,(ix+02ah)		;924d
	ld (ix+02ah),a		;9250
	inc (ix+002h)		;9253   ; cada 4 cuadros el dibujo + 4, hasta 0x3D, y p02:8ADA
	ld a,(ix+002h)		;9256
	cp 004h		;9259
	ret c			;925b
	ld (ix+002h),000h		;925c
	ld a,(ix+01ch)		;9260   ; lee el dibujo del sprite
	add a,004h		;9263
	ld (ix+01ch),a		;9265   ; guarda el dibujo del sprite
	cp 03dh		;9268
	ret c			;926a
	ld (ix+015h),000h		;926b   ; bit 0: cuenta en un grupo de 0xE390 = 0x00
	jp L_8ADA		;926f
L_9272:
	ld (ix+010h),001h		;9272   ; IX+10 = 1, dibujo 0x13 y con el scroll
	ld (ix+01ch),013h		;9276   ; el dibujo del sprite = 0x13
	jp L_8A08		;927a
L_927D:
	ld (ix+00bh),000h		;927d   ; sin sprite (IX+0B = 0) e IX+10 = 0x0B
	ld (ix+010h),00bh		;9281   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x0B
	ret			;9285
L_9286:
	ld c,016h		;9286   ; dibujo 0x16
	jr L_92A1		;9288
L_928A:
	ld c,015h		;928a   ; dibujo 0x15
	jr L_92A1		;928c
L_928E:
	ld c,017h		;928e   ; dibujo 0x17 e IX+2A = 1
	ld (ix+02ah),001h		;9290
	jr L_92A1		;9294
L_9296:
	ld b,008h		;9296   ; IX+2A = 8 y dibujo 0x18
	jr L_929C		;9298
L_929A:
	ld b,001h		;929a   ; IX+2A = 1 y dibujo 0x18
L_929C:
	ld (ix+02ah),b		;929c
	ld c,018h		;929f
L_92A1:
	ld (ix+01ch),c		;92a1   ; el dibujo, IX+0B = 0x81 (se ve y va al escenario), IX+10 = 9
	ld (ix+00bh),081h		;92a4   ; las marcas (bit 7: se ve; bit 0: va al escenario) = 0x81
	ld a,009h		;92a8
	ld (ix+010h),a		;92aa   ; guarda las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld l,(ix+004h)		;92ad   ; y borra 2 x 2 del escenario donde esta
	ld h,(ix+006h)		;92b0   ; lee la x
	call 05168h		;92b3
	xor a			;92b6
	ld (hl),a			;92b7
	inc hl			;92b8
	ld (hl),a			;92b9
	ld bc,0001fh		;92ba
	add hl,bc			;92bd
	ld (hl),a			;92be
	inc hl			;92bf
	ld (hl),a			;92c0
	ret			;92c1
L_92C2:
	ld a,(ix+004h)		;92c2   ; sube (la y - 1, sin pasar de 0)
	or a			;92c5
	jp z,L_92CC		;92c6
	dec (ix+004h)		;92c9   ; baja la y
L_92CC:
	dec (ix+002h)		;92cc   ; al acabar IX+02: con IX+28 = 0x22, o al acabar IX+2A, se libera
	ret nz			;92cf
	ld a,(ix+028h)		;92d0
	cp 022h		;92d3
	jp z,L_8AB2		;92d5
	dec (ix+02ah)		;92d8
	jp z,L_8AB2		;92db
	ld (ix+000h),024h		;92de   ; si no, pasa al tipo 0x24 en la y de IX+29 con el dibujo 0x18
	ld (ix+00bh),081h		;92e2   ; las marcas (bit 7: se ve; bit 0: va al escenario) = 0x81
	set 0,(ix+010h)		;92e6   ; pone a uno el bit 0 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld a,(ix+029h)		;92ea
	ld (ix+004h),a		;92ed   ; guarda la y
	ld (ix+01ch),018h		;92f0   ; el dibujo del sprite = 0x18
L_92F4:
	ret			;92f4
L_92F5:
	ld a,(0e241h)		;92f5   ; en las fases pares sale por la izquierda (x = 0) hacia la derecha; en las impares por la derecha
	rra			;92f8
	jr c,L_9304		;92f9
	ld (ix+006h),000h		;92fb   ; la x = 0x00
	ld de,00800h		;92ff
	jr L_930C		;9302
L_9304:
	ld a,0f0h		;9304
	ld (ix+006h),a		;9306   ; guarda la x
	ld de,0f800h		;9309
L_930C:
	push de			;930c   ; IX+28 = 1 si sale por debajo de y = 0x60
	call L_8C43		;930d
	pop de			;9310
	ld b,000h		;9311
	ld a,(ix+004h)		;9313   ; lee la y
	cp 060h		;9316
	jr c,L_931B		;9318
	inc b			;931a
L_931B:
	ld (ix+028h),b		;931b
	ld (ix+01eh),000h		;931e   ; sin velocidad en y y la de x
	push de			;9322
	call L_8CCF		;9323
	pop de			;9326
	jp L_8CBA		;9327
L_932A:
	ld a,(0e241h)		;932a   ; dispara (p02:93B7) en las fases 4 en adelante o con 0xE24A
	cp 004h		;932d
	jr nc,L_9337		;932f
	ld a,(0e24ah)		;9331   ; lee sube cada vez que se acaba la fase 6
	and a			;9334
	jr z,L_933A		;9335
L_9337:
	call L_93B7		;9337
L_933A:
	call L_93AA		;933a   ; la animacion y su paso IX+01
	ld a,(ix+001h)		;933d
	dec a			;9340
	jr z,L_936C		;9341
	dec a			;9343
	jr z,L_938D		;9344
	dec a			;9346
	ret z			;9347
	ld a,(0e241h)		;9348   ; paso 0: hasta x = 0x40 (fases impares) o 0xB0 (pares)
	rra			;934b
	ld a,(ix+006h)		;934c   ; lee la x
	jr nc,L_9356		;934f
	cp 040h		;9351
	ret nz			;9353
	jr L_9359		;9354
L_9356:
	cp 0b0h		;9356
	ret nz			;9358
L_9359:
	inc (ix+001h)		;9359   ; luego en vertical (hacia arriba o abajo segun IX+28)
	ld de,00800h		;935c
	ld a,(ix+028h)		;935f
	and a			;9362
	call nz,0517ch		;9363   ; menos_de: DE = -DE
	call L_8CB3		;9366
	jp L_8CE4		;9369
L_936C:
	ld a,(ix+006h)		;936c   ; paso 1: en x = 0x78 se alinea y se va en horizontal
	cp 078h		;936f
	ret nz			;9371
	ld a,(ix+004h)		;9372   ; lee la y
	and 0f8h		;9375
	ld (ix+004h),a		;9377   ; guarda la y
	inc (ix+001h)		;937a
	call L_8CD9		;937d
	ld de,00800h		;9380
	ld a,(ix+028h)		;9383
	rra			;9386
	call nc,0517ch		;9387   ; menos_de: DE = -DE
	jp L_8CB3		;938a
L_938D:
	ld a,(ix+028h)		;938d   ; paso 2: hasta y = 0x90 o 0x10, y otra vez en vertical
	rra			;9390
	ld a,(ix+004h)		;9391   ; lee la y
	jr nc,L_939B		;9394
	cp 090h		;9396
	ret nz			;9398
	jr L_939E		;9399
L_939B:
	cp 010h		;939b
	ret nz			;939d
L_939E:
	inc (ix+001h)		;939e
	call L_8CF4		;93a1
	ld de,00800h		;93a4
	jp L_8CBA		;93a7
L_93AA:
	ld bc,00304h		;93aa   ; la animacion de 0x93B3: 4 dibujos, uno cada 4 cuadros
	ld hl,093b3h		;93ad
	jp L_8AF8		;93b0

; ----------------------------------------------------------------------
; DATOS resto_93B3: lo apuntan con el banco puesto p02:93AD (0x93B3); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:93AD (4 bytes)
;   0x93b3..0x93b7  (4 bytes)
DATA_resto_93B3:
	defb 000h,001h,002h,003h	; 93b3

; ======================================================================
; CODIGO 0x93b7..0x9413  (92 bytes)
; ======================================================================


L_93B7:
	dec (ix+00eh)		;93b7   ; cada IX+0E cuadros, un disparo hacia el jugador desde (y, x + 8)
	ret nz			;93ba
	call L_8C43		;93bb
	ld e,(ix+004h)		;93be   ; lee la y
	ld a,(ix+006h)		;93c1   ; lee la x
	add a,008h		;93c4
	ld d,a			;93c6
	jp L_8EDC		;93c7
L_93CA:
	ld a,(ix+004h)		;93ca   ; IX+28 = 0 (dibujo 0x68) arriba, 1 (dibujo 0x50) abajo
	cp 060h		;93cd
	ld bc,00068h		;93cf
	jr c,L_93D7		;93d2
	ld bc,00150h		;93d4
L_93D7:
	ld (ix+028h),b		;93d7
	ld (ix+01ch),c		;93da   ; guarda el dibujo del sprite
	ld (ix+029h),00ah		;93dd   ; IX+29 = 0x0A; IX+2B = 0x1E una de cada 4 (0xE8E2), 0 las demas
	ld a,(0e8e2h)		;93e1
	and 003h		;93e4
	ld a,01eh		;93e6
	jr z,L_93EB		;93e8
	xor a			;93ea
L_93EB:
	ld (ix+02bh),a		;93eb
	ld (ix+01eh),000h		;93ee   ; la cuenta de la animacion = 0x00
	call L_8CD4		;93f2   ; la velocidad: 0 en y, 0x200 en x
	ld de,00200h		;93f5
	call L_8CBA		;93f8
L_93FB:
	ld a,(0e203h)		;93fb   ; IX+02 = 0x2D + (4 x 0xE8E2 + cuadros) & 0x1F
	ld b,a			;93fe
	ld a,(0e8e2h)		;93ff
	add a,a			;9402
	add a,a			;9403
	add a,b			;9404
	and 01fh		;9405
	add a,02dh		;9407
	ld (ix+002h),a		;9409
	ret			;940c
L_940D:
	ld a,(ix+001h)		;940d   ; segun su paso (tabla de detras)
	call 0408fh		;9410   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_9413: 4 destinos del despachador p00:408F (call en p02:9410, el
;   indice en A): 941B, 9467, 94A3, 9474; lo leen p02:9410 (8 bytes)
;   0x9413..0x941b  (8 bytes)
DATA_tabla_9413:
	defw 0941bh,09467h,094a3h,09474h	; 9413  -> L_941B L_9467 L_94A3 L_9474

; ======================================================================
; CODIGO 0x941b..0x95a6  (395 bytes)
; ======================================================================


L_941B:
	call L_95E0		;941b   ; paso 0: si lo tocan, p02:9447
	jr c,L_9447		;941e
	dec (ix+002h)		;9420   ; al acabar IX+02, para y espera 0x3C cuadros
	jr z,L_9430		;9423
	call L_95D5		;9425   ; si choca de frente, p02:9455; si no, sigue el suelo (p02:94AC)
	jr c,L_9455		;9428
	call L_94AC		;942a
	jp L_958A		;942d
L_9430:
	inc (ix+001h)		;9430
	ld (ix+002h),03ch		;9433
	call L_95AE		;9437
	call L_94A8		;943a
	call L_953E		;943d
	ld (ix+010h),00bh		;9440   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x0B
	jp L_8CD9		;9444
L_9447:
	ld (ix+010h),007h		;9447   ; IX+10 = 7, paso 2 y hacia la izquierda (-0x200)
	ld (ix+001h),002h		;944b
	ld de,0fe00h		;944f
	jp L_8CBA		;9452
L_9455:
	ld (ix+010h),00bh		;9455   ; IX+10 = 0x0B, paso 3, IX+2B = 8 y quieto
	ld (ix+001h),003h		;9459
	ld (ix+02bh),008h		;945d
	call L_95C7		;9461
	jp L_8CD9		;9464
L_9467:
	call L_95E0		;9467   ; paso 1: espera IX+02 y luego p02:954A
	jr c,L_9447		;946a
	dec (ix+002h)		;946c
	jr z,L_9486		;946f
	jp L_954A		;9471
L_9474:
	call L_95E0		;9474   ; paso 3: cada IX+2B cuadros, otra vez hacia la derecha
	jr c,L_9447		;9477
	dec (ix+02bh)		;9479
	ret nz			;947c
	ld (ix+02bh),01eh		;947d
	ld de,00200h		;9481
	jr L_9497		;9484
L_9486:
	call L_93FB		;9486   ; hacia el jugador: a la derecha si esta a la derecha (0x200), si no -0x200
	ld a,(0e406h)		;9489   ; lee la x del jugador
	cp (ix+006h)		;948c   ; compara con la x
	ld de,00200h		;948f
	jr nc,L_9497		;9492
	ld de,0fe00h		;9494
L_9497:
	call L_8CBA		;9497   ; IX+10 = 7 y el paso 0
	ld (ix+010h),007h		;949a   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x07
	ld (ix+001h),000h		;949e
	ret			;94a2
L_94A3:
	call L_958A		;94a3   ; p02:958A y p02:94AC
	jr L_94AC		;94a6
L_94A8:
	ld a,001h		;94a8   ; 0xE8E1 = 1
	jr L_94AD		;94aa
L_94AC:
	xor a			;94ac   ; 0xE8E1 = 0
L_94AD:
	ld (0e8e1h),a		;94ad
	ld a,(ix+004h)		;94b0   ; IX+2A = la y; con el bit 0 de IX+28 va por el techo
	ld (ix+02ah),a		;94b3
	bit 0,(ix+028h)		;94b6
	jr z,L_9501		;94ba
L_94BC:
	ld h,(ix+006h)		;94bc   ; mira el escenario debajo de los pies (y + 0x10)
	ld a,(ix+004h)		;94bf   ; lee la y
	add a,010h		;94c2
	ld l,a			;94c4
	call L_82D4		;94c5
	jr nc,L_94EF		;94c8
	ld b,00ah		;94ca   ; si es solido, sube hasta 10 caracteres buscando el hueco
L_94CC:
	push bc			;94cc
	ld hl,(0e372h)		;94cd
	ld bc,0ffe0h		;94d0
	add hl,bc			;94d3
	ld (0e372h),hl		;94d4
	call L_82DA		;94d7
	pop bc			;94da
	ret nc			;94db
	ld a,(ix+004h)		;94dc   ; lee la y
	sub 008h		;94df
	ld (ix+004h),a		;94e1   ; guarda la y
	djnz L_94CC		;94e4
L_94E6:
	ld a,(ix+02ah)		;94e6   ; no lo encuentra: vuelve a su y y p02:9447
	ld (ix+004h),a		;94e9   ; guarda la y
	jp L_9447		;94ec
L_94EF:
	ld a,(ix+004h)		;94ef   ; si no hay suelo, baja 8 (hasta 0xA9)
	cp 0a9h		;94f2
	ret nc			;94f4
	add a,008h		;94f5
	ld (ix+004h),a		;94f7   ; guarda la y
	ld a,(0e8e1h)		;94fa
	or a			;94fd
	jr nz,L_94BC		;94fe
	ret			;9500
L_9501:
	ld b,00ah		;9501   ; por el techo: hasta 10 caracteres
L_9503:
	push bc			;9503   ; mira el escenario en su sitio
	ld h,(ix+006h)		;9504   ; lee la x
	ld l,(ix+004h)		;9507   ; lee la y
	call L_82D4		;950a   ; choca: baja 8 y vuelve a mirar
	pop bc			;950d
	jr nc,L_951C		;950e
	ld a,(ix+004h)		;9510   ; lee la y
	add a,008h		;9513
	ld (ix+004h),a		;9515   ; guarda la y
	djnz L_9503		;9518
	jr L_94E6		;951a   ; no encuentra el hueco
L_951C:
	ld hl,(0e372h)		;951c   ; mira la fila de encima
	ld bc,0ffe0h		;951f
	add hl,bc			;9522
	ld (0e372h),hl		;9523
	call L_82DA		;9526
	ret c			;9529   ; hay techo: se queda
	ld a,(ix+004h)		;952a   ; lee la y
	rla			;952d   ; o se saldria por arriba
	ret c			;952e
	ld a,(ix+004h)		;952f   ; lee la y
	sub 008h		;9532
	ld (ix+004h),a		;9534   ; guarda la y
	ld a,(0e8e1h)		;9537   ; y sigue subiendo mientras 0xE8E1
	or a			;953a
	jr nz,L_951C		;953b
	ret			;953d
L_953E:
	ld a,(0e268h)		;953e   ; IX+0E = 0x26 - 2 x dificultad
	add a,a			;9541
	sub 026h		;9542
	neg		;9544
	ld (ix+00eh),a		;9546
	ret			;9549
L_954A:
	dec (ix+00eh)		;954a   ; cada IX+0E cuadros, si el jugador queda del lado bueno:
	ret nz			;954d
	call L_953E		;954e
	call L_95AE		;9551   ; el dibujo mirando al jugador
	bit 0,(ix+028h)		;9554   ; por el techo, el jugador por encima; por el suelo, por debajo
	jr z,L_9563		;9558
	ld a,(0e404h)		;955a   ; lee la y del jugador
	cp (ix+004h)		;955d   ; compara con la y
	ret nc			;9560
	jr L_956A		;9561
L_9563:
	ld a,(0e404h)		;9563   ; lee la y del jugador
	cp (ix+004h)		;9566   ; compara con la y
	ret c			;9569
L_956A:
	ld e,(ix+004h)		;956a   ; la direccion hacia el jugador
	ld d,(ix+006h)		;956d   ; lee la x
	call L_8FAB		;9570
	ld a,(0e8dah)		;9573   ; lee la direccion hacia el jugador (0-0xFF)
	cp 080h		;9576   ; doblada en el primer cuadrante
	jr c,L_957C		;9578
	neg		;957a
L_957C:
	cp 040h		;957c
	jr c,L_9582		;957e
	sub 040h		;9580
L_9582:
	sub 008h		;9582   ; solo si esta entre 8 y 0x38: dispara (p02:8EAF)
	cp 030h		;9584
	ret nc			;9586
	jp L_8EAF		;9587
L_958A:
	ld a,(ix+00ah)		;958a   ; la animacion: segun hacia donde va (IX+0A) y por donde (bit 0 de IX+28)
	or a			;958d
	ld hl,095a6h		;958e
	jp p,L_9596		;9591
	inc hl			;9594
	inc hl			;9595
L_9596:
	bit 0,(ix+028h)		;9596
	jr z,L_95A0		;959a
	ld bc,00004h		;959c
	add hl,bc			;959f
L_95A0:
	ld bc,00302h		;95a0   ; cada 3 cuadros, dos dibujos
	jp L_8AF8		;95a3

; ----------------------------------------------------------------------
; DATOS resto_95A6: lo apuntan con el banco puesto p02:958E (0x95A6); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:958E (8 bytes)
;   0x95a6..0x95ae  (8 bytes)
DATA_resto_95A6:
	defb 068h,06ch,074h,078h,050h,054h,05ch,060h	; 95a6  hltxPT\`

; ======================================================================
; CODIGO 0x95ae..0x9758  (426 bytes)
; ======================================================================


L_95AE:
	bit 0,(ix+028h)		;95ae   ; el dibujo segun el lado del jugador: 0x70/0x7C (suelo) o 0x58/0x64 (techo)
	ld bc,0707ch		;95b2
	jr z,L_95BA		;95b5
	ld bc,05864h		;95b7
L_95BA:
	ld a,(0e406h)		;95ba   ; lee la x del jugador
	cp (ix+006h)		;95bd   ; compara con la x
	jr nc,L_95C3		;95c0
	ld b,c			;95c2
L_95C3:
	ld (ix+01ch),b		;95c3   ; guarda el dibujo del sprite
	ret			;95c6
L_95C7:
	bit 0,(ix+028h)		;95c7   ; el dibujo 0x84 (0x80 por el techo)
	ld b,084h		;95cb
	jr z,L_95D1		;95cd
	ld b,080h		;95cf
L_95D1:
	ld (ix+01ch),b		;95d1   ; guarda el dibujo del sprite
	ret			;95d4
L_95D5:
	ld a,(ix+02bh)		;95d5   ; IX+2B cuenta; acarreo al llegar a 0
	and a			;95d8
	ret z			;95d9
	dec (ix+02bh)		;95da
	ret nz			;95dd
	scf			;95de
	ret			;95df
L_95E0:
	ld a,(0e203h)		;95e0   ; cada 32 cuadros IX+29 baja; al llegar a 0, acarreo
	and 01fh		;95e3
	jr nz,L_95EE		;95e5
	dec (ix+029h)		;95e7
	jr nz,L_95EE		;95ea
	scf			;95ec
	ret			;95ed
L_95EE:
	ld hl,(0e323h)		;95ee   ; acarreo si el scroll ya paso de 0x10 antes del final
	ld de,00010h		;95f1
	or a			;95f4
	sbc hl,de		;95f5
	ld de,(0e243h)		;95f7   ; lee la posicion del scroll (16 bits)
	rst 20h			;95fb
	ret			;95fc
L_95FD:
	call L_8C43		;95fd   ; al crearlo: en x = 0xF0, la animacion a 0 y acelera en y
	ld a,0f0h		;9600
	ld (ix+006h),a		;9602   ; guarda la x
	xor a			;9605
	ld (ix+01eh),a		;9606   ; guarda la cuenta de la animacion
	ld (ix+017h),001h		;9609   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
L_960D:
	ld hl,0f800h		;960d   ; la velocidad (-0x800 en x, -0x200 en y) y la aceleracion 0x80
	ld de,0fe00h		;9610
	call L_8CDE		;9613
	ld de,00080h		;9616
	jp L_8D04		;9619
L_961C:
	ld a,(ix+001h)		;961c   ; paso 1: espera; paso 0: anima y dispara (con la dificultad de 4 en adelante)
	dec a			;961f
	jr z,L_9645		;9620
	call L_9656		;9622
	ld a,(0e268h)		;9625   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 004h		;9628
	call nc,L_8EAB		;962a
	ld a,(ix+004h)		;962d   ; al llegar a y = 0x99, paso 1: 0x28 cuadros quieto y sin sprite
	cp 099h		;9630
	ret c			;9632
	inc (ix+001h)		;9633
	ld (ix+028h),028h		;9636
	ld (ix+010h),000h		;963a   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x00
	res 7,(ix+00bh)		;963e   ; pone a cero el bit 7 de las marcas (bit 7: se ve; bit 0: va al escenario)
	jp L_8CCF		;9642
L_9645:
	dec (ix+028h)		;9645   ; al acabar, vuelve a moverse y a verse
	ret nz			;9648
	dec (ix+001h)		;9649
	ld (ix+010h),007h		;964c   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x07
	set 7,(ix+00bh)		;9650   ; pone a uno el bit 7 de las marcas (bit 7: se ve; bit 0: va al escenario)
	jr L_960D		;9654
L_9656:
	inc (ix+01eh)		;9656   ; el dibujo 0xF0 o 0xF4 cada 8 cuadros
	ld a,(ix+01eh)		;9659   ; lee la cuenta de la animacion
	and 008h		;965c
	ld a,0f0h		;965e
	jr z,L_9664		;9660
	ld a,0f4h		;9662
L_9664:
	ld (ix+01ch),a		;9664   ; guarda el dibujo del sprite
	ret			;9667
L_9668:
	ld a,(0e203h)		;9668   ; la velocidad en x: 0x400 (o -0x400 cada 4 cuadros), -0x200 en y
	rra			;966b
	rra			;966c
	ld hl,00400h		;966d
	call c,05184h		;9670   ; menos_hl: HL = -HL
	ld de,0fe00h		;9673
	jp L_8CDE		;9676
L_9679:
	ld a,(ix+001h)		;9679   ; paso 1: p02:96AE; paso 0: rebota con el escenario
	dec a			;967c
	jr z,L_96AE		;967d
	bit 7,(ix+008h)		;967f   ; subiendo: mira su sitio
	jp p,L_969F		;9683
	ld h,(ix+006h)		;9686   ; lee la x
	ld l,(ix+004h)		;9689   ; lee la y
	call L_82D4		;968c
	ret nc			;968f
L_9690:
	ld (ix+001h),001h		;9690   ; choca: paso 1, 0x10 cuadros quieto y la velocidad en y cambia de signo
	ld (ix+002h),010h		;9694
	ld (ix+010h),00bh		;9698   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x0B
	jp L_8CF4		;969c
L_969F:
	ld h,(ix+006h)		;969f   ; bajando: mira 0x10 mas abajo
	ld a,(ix+004h)		;96a2   ; lee la y
	add a,010h		;96a5
	ld l,a			;96a7
	call L_82D4		;96a8
	ret nc			;96ab
	jr L_9690		;96ac
L_96AE:
	call L_96BE		;96ae   ; paso 1: anima y al acabar IX+02 vuelve a moverse
	dec (ix+002h)		;96b1
	ret nz			;96b4
	ld (ix+010h),007h		;96b5   ; las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll) = 0x07
	ld (ix+001h),000h		;96b9
	ret			;96bd
L_96BE:
	inc (ix+01eh)		;96be   ; cada 4 cuadros, el dibujo 0xEC o 0xF0
	ld a,(ix+01eh)		;96c1   ; lee la cuenta de la animacion
	cp 004h		;96c4
	ret c			;96c6
	ld (ix+01eh),000h		;96c7   ; la cuenta de la animacion = 0x00
	inc (ix+01fh)		;96cb   ; sube el paso de la animacion
	bit 0,(ix+01fh)		;96ce   ; mira el bit 0 de el paso de la animacion
	ld a,0ech		;96d2
	jr z,L_96D8		;96d4
	ld a,0f0h		;96d6
L_96D8:
	ld (ix+01ch),a		;96d8   ; guarda el dibujo del sprite
	ret			;96db
L_96DC:
	ld a,(ix+006h)		;96dc   ; IX+28 = 1 en la mitad izquierda, 0 en la derecha; con el scroll
	cp 080h		;96df
	ld a,001h		;96e1
	jr c,L_96E6		;96e3
	xor a			;96e5
L_96E6:
	ld (ix+028h),a		;96e6
	set 3,(ix+010h)		;96e9   ; pone a uno el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	call L_8CD9		;96ed
	ld de,0fd00h		;96f0   ; hacia arriba (-0x300), o hacia abajo sin IX+0F
	ld a,(ix+00fh)		;96f3
	or a			;96f6
	call z,0517ch		;96f7   ; menos_de: DE = -DE
	jp L_8CB3		;96fa
L_96FD:
	call L_9768		;96fd   ; el color alterna; paso 1: p02:9771
	ld a,(ix+001h)		;9700
	dec a			;9703
	jr z,$+109		;9704
	ld a,(ix+00fh)		;9706   ; sin IX+0F, p02:9760; con el, espera a que el jugador quede por encima
	or a			;9709
	jr z,$+86		;970a
	ld a,(0e404h)		;970c   ; lee la y del jugador
	cp (ix+004h)		;970f   ; compara con la y
	ret c			;9712
L_9713:
	inc (ix+001h)		;9713   ; paso siguiente: deja el scroll y va hacia el jugador
	res 3,(ix+010h)		;9716   ; pone a cero el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld a,(0e268h)		;971a   ; la rapidez en x de 0x9758 segun la dificultad / 4
	rra			;971d
	rra			;971e
	and 003h		;971f
	ld de,09758h		;9721
	call 044ech		;9724   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld a,(0e406h)		;9727   ; hacia la izquierda si el jugador esta a la izquierda (dibujo 0xB0 a la derecha)
	cp (ix+006h)		;972a   ; compara con la x
	push af			;972d
	call nc,0517ch		;972e   ; menos_de: DE = -DE
	call L_8CBA		;9731
	pop af			;9734
	jr c,L_973B		;9735
	ld (ix+01ch),0b0h		;9737   ; el dibujo del sprite = 0xB0
L_973B:
	ld a,(ix+028h)		;973b   ; con IX+28, acelera en y hacia IX+29 (la y de ahora)
	and a			;973e
	jp z,L_8CD4		;973f
	ld (ix+017h),001h		;9742   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld a,(ix+004h)		;9746   ; lee la y
	ld (ix+029h),a		;9749
	call L_978E		;974c
	call L_8CB3		;974f
	ld de,00100h		;9752
	jp L_8D04		;9755

; ----------------------------------------------------------------------
; DATOS resto_9758: lo apuntan con el banco puesto p02:9721 (0x9758); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:9721 (8 bytes)
;   0x9758..0x9760  (8 bytes)
DATA_resto_9758:
	defb 000h,0feh,000h,0fdh,000h,0fch,000h,0fbh	; 9758  ........

; ======================================================================
; CODIGO 0x9760..0x979f  (63 bytes)
; ======================================================================


L_9760:
	ld a,(0e404h)		;9760   ; espera a que el jugador quede por debajo
	cp (ix+004h)		;9763   ; compara con la y
	jr c,$-83		;9766
L_9768:
	ld a,(ix+01dh)		;9768   ; el color xor 3
	xor 003h		;976b
	ld (ix+01dh),a		;976d   ; guarda el color del sprite
	ret			;9770
L_9771:
	call L_977F		;9771   ; paso 1: anima y, con IX+28, va hacia IX+29
	ld a,(ix+028h)		;9774
	and a			;9777
	ret z			;9778
	call L_978E		;9779
	jp L_97EE		;977c
L_977F:
	ld a,(0e203h)		;977f   ; cada 4 cuadros el dibujo xor 4
	and 003h		;9782
	ret nz			;9784
	ld a,(ix+01ch)		;9785   ; lee el dibujo del sprite
	xor 004h		;9788
	ld (ix+01ch),a		;978a   ; guarda el dibujo del sprite
	ret			;978d
L_978E:
	ld a,(0e268h)		;978e   ; D = la rapidez de 0x979F segun la dificultad / 4
	rra			;9791
	rra			;9792
	and 003h		;9793
	ld hl,0979fh		;9795
	call 044fch		;9798   ; byte_de_hl: A = el byte HL + A
	ld d,a			;979b
	ld e,000h		;979c
	ret			;979e

; ----------------------------------------------------------------------
; DATOS resto_979F: lo apuntan con el banco puesto p02:9795 (0x979F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p02:9795 (4 bytes)
;   0x979f..0x97a3  (4 bytes)
DATA_resto_979F:
	defb 0fbh,0fah,0f9h,0f8h	; 979f

; ======================================================================
; CODIGO 0x97a3..0x9a2b  (648 bytes)
; ======================================================================


L_97A3:
	call L_8C43		;97a3   ; al crearlo: en x = 0xF0, IX+29 = su y y acelera en y
	ld a,0f0h		;97a6
	ld (ix+006h),a		;97a8   ; guarda la x
	ld a,(ix+004h)		;97ab   ; lee la y
	ld (ix+029h),a		;97ae
	xor a			;97b1
	ld (ix+01eh),a		;97b2   ; guarda la cuenta de la animacion
	ld (ix+017h),001h		;97b5   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld a,(0e8cah)		;97b9   ; IX+28 = 1 una de cada dos (0xE8CA)
	rra			;97bc
	ld a,001h		;97bd
	jr nc,L_97C2		;97bf
	xor a			;97c1
L_97C2:
	ld (ix+028h),a		;97c2
	ld a,(0e268h)		;97c5   ; velocidad en y -0x100 (-0x300 con la dificultad de 8 en adelante) y -0x600 en x
	cp 008h		;97c8
	ld hl,0ff00h		;97ca
	ld de,0fe00h		;97cd
	jr c,L_97D4		;97d0
	add hl,de			;97d2
	ex de,hl			;97d3
L_97D4:
	ld hl,0fa00h		;97d4
	call L_8CDE		;97d7
	ld de,00080h		;97da
	jp L_8D04		;97dd
L_97E0:
	call L_9813		;97e0   ; anima y dispara (dificultad de 4 en adelante)
	ld a,(0e268h)		;97e3   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 004h		;97e6
	call nc,L_8EAB		;97e8
	ld de,0fa00h		;97eb
L_97EE:
	ld a,(ix+019h)		;97ee   ; la aceleracion en y hacia IX+29: si pasa, cambia de signo
	rla			;97f1
	ld a,(ix+004h)		;97f2   ; lee la y
	ld b,(ix+029h)		;97f5
	jr c,L_9801		;97f8
	cp b			;97fa
	ret c			;97fb
	call 0517ch		;97fc   ; menos_de: DE = -DE
	jr L_9804		;97ff
L_9801:
	inc b			;9801   ; un poco mas alla
	cp b			;9802
	ret nc			;9803
L_9804:
	call L_8CB3		;9804   ; la velocidad en y y la aceleracion cambian de signo
	ld e,(ix+018h)		;9807   ; lee la aceleracion en y (fina)
	ld d,(ix+019h)		;980a   ; lee la aceleracion en y
	call 0517ch		;980d   ; menos_de: DE = -DE
	jp L_8D04		;9810
L_9813:
	ld a,(ix+028h)		;9813   ; los dibujos 0x9C/0x98 (0xA4/0xA0 con IX+28 impar), uno cada 8 cuadros
	rra			;9816
	ld bc,0989ch		;9817
	jr nc,L_981F		;981a
	ld bc,0a0a4h		;981c
L_981F:
	inc (ix+01eh)		;981f   ; sube la cuenta de la animacion
	ld a,(ix+01eh)		;9822   ; lee la cuenta de la animacion
	and 008h		;9825
	jr z,L_982A		;9827
	ld b,c			;9829
L_982A:
	ld (ix+01ch),b		;982a   ; guarda el dibujo del sprite
	ld bc,00d07h		;982d   ; y los colores 0x0D/0x07 cada 2 cuadros
	ld a,(ix+01eh)		;9830   ; lee la cuenta de la animacion
	and 002h		;9833
	jr z,L_9838		;9835
	ld b,c			;9837
L_9838:
	ld (ix+01dh),b		;9838   ; guarda el color del sprite
	ret			;983b
L_983C:
	xor a			;983c   ; al crearlo: la animacion a 0, IX+2A = 0, acelera en y, IX+29 = 5, en x = 0xF0
	ld (ix+01eh),a		;983d   ; guarda la cuenta de la animacion
	ld (ix+02ah),a		;9840
	ld (ix+017h),001h		;9843   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld (ix+029h),005h		;9847
	ld (ix+006h),0f0h		;984b   ; la x = 0xF0
	ld a,(ix+004h)		;984f   ; lee la y
	cp 060h		;9852   ; IX+28 = 1 si sale por arriba (y < 0x60)
	ld a,001h		;9854
	jr c,L_9859		;9856
	xor a			;9858
L_9859:
	ld (ix+028h),a		;9859
	ld de,0fe00h		;985c   ; la velocidad: -0x200 en x y -0x400 en y (+0x400 si va hacia abajo)
	ld hl,0fc00h		;985f
L_9862:
	ld a,(ix+028h)		;9862
	rra			;9865
	push af			;9866
	call c,05184h		;9867   ; menos_hl: HL = -HL
	call L_8CDE		;986a
	pop af			;986d
	ld de,00080h		;986e   ; la aceleracion 0x80 (o -0x80)
	call c,0517ch		;9871   ; menos_de: DE = -DE
	call L_8D04		;9874
	ld a,(ix+028h)		;9877   ; los dibujos 0x8C/0x88 o 0x94/0x90 segun hacia donde va
	rra			;987a
	ld bc,0888ch		;987b
	jr nc,L_9883		;987e
	ld bc,09094h		;9880
L_9883:
	ld a,(ix+00ah)		;9883   ; lee la velocidad en x
	rla			;9886
	jr nc,L_988A		;9887
	ld b,c			;9889
L_988A:
	ld (ix+01ch),b		;988a   ; guarda el dibujo del sprite
	ret			;988d
L_988E:
	call L_98D7		;988e   ; dispara a veces y cuenta; sigue con su velocidad mientras no vaya hacia el suelo
	call L_98EF		;9891
	ld a,(ix+028h)		;9894
	rra			;9897
	ld a,(ix+008h)		;9898   ; lee la velocidad en y
	jr nc,L_989F		;989b
	neg		;989d
L_989F:
	rla			;989f
	ret c			;98a0
	ld h,(ix+006h)		;98a1   ; mira el suelo (o el techo) delante
	ld a,(ix+028h)		;98a4
	rra			;98a7
	ld a,(ix+004h)		;98a8   ; lee la y
	jr c,L_98AF		;98ab
	add a,010h		;98ad
L_98AF:
	ld l,a			;98af
	call L_82D4		;98b0
	ret nc			;98b3
	ld de,0fe00h		;98b4   ; si lo toca, rebota: hacia la izquierda (o hacia el jugador cuando IX+29 baja de 5)
	ld a,(ix+029h)		;98b7
	cp 005h		;98ba
	jr nc,L_98C7		;98bc
	ld a,(0e406h)		;98be   ; lee la x del jugador
	cp (ix+006h)		;98c1   ; compara con la x
	call nc,0517ch		;98c4   ; menos_de: DE = -DE
L_98C7:
	inc (ix+02ah)		;98c7   ; IX+2A + 1; uno de cada 4 rebota el doble de alto
	ld a,(ix+02ah)		;98ca
	and 003h		;98cd
	ld hl,0fc00h		;98cf
	jr nz,L_98D5		;98d2
	add hl,hl			;98d4
L_98D5:
	jr L_9862		;98d5
L_98D7:
	ld a,(ix+02ah)		;98d7   ; dispara en el rebote 0 (y en el 2 con la dificultad de 8 en adelante)
	and 003h		;98da
	jr z,L_98E7		;98dc
	cp 002h		;98de
	ret nz			;98e0
	ld a,(0e268h)		;98e1   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;98e4
	ret c			;98e6
L_98E7:
	ld a,(ix+008h)		;98e7   ; parado en y: un disparo hacia el jugador
	or a			;98ea
	ret nz			;98eb
	jp L_8EC1		;98ec
L_98EF:
	ld a,(0e203h)		;98ef   ; cada 32 cuadros IX+29 - 1
	and 01fh		;98f2
	ret nz			;98f4
	dec (ix+029h)		;98f5
	ret			;98f8
L_98F9:
	call L_8C43		;98f9   ; al crearlo: IX+02 = 0x0C, IX+28 = 0xF0, hacia la derecha (o la izquierda si sale por la derecha)
	ld (ix+01eh),000h		;98fc   ; la cuenta de la animacion = 0x00
	ld (ix+002h),00ch		;9900   ; IX+02 = 0x0C
	ld (ix+028h),0f0h		;9904   ; IX+28 = 0xF0
	ld a,(ix+006h)		;9908   ; lee la x
	rla			;990b
	ld de,00200h		;990c   ; 0x200 hacia el centro (al reves en la mitad derecha)
	call c,0517ch		;990f   ; menos_de: DE = -DE
	call L_8CBA		;9912   ; la velocidad en x (p02:8CBA), sin velocidad en y
	jp L_8CD4		;9915
L_9918:
	ld a,(ix+002h)		;9918   ; IX+02 cuenta; dispara con la dificultad de 8 en adelante
	and a			;991b
	jr z,L_9921		;991c
	dec (ix+002h)		;991e   ; hasta 0
L_9921:
	call L_99EF		;9921   ; IX+28 baja (p02:99EF)
	ld a,(0e268h)		;9924   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;9927
	call nc,L_8EAB		;9929
	ld a,(ix+001h)		;992c   ; su paso (IX+01)
	dec a			;992f
	jr z,L_9969		;9930
	call L_99F8		;9932   ; paso 0: anima; si el jugador queda delante y la cuenta acabo, se para en x
	call L_99D0		;9935   ; el jugador delante (p02:99D0)?
	jr c,L_9940		;9938
	call L_99AE		;993a   ; o si choca con el escenario
	ret nc			;993d
	jr L_9945		;993e
L_9940:
	ld a,(ix+002h)		;9940   ; con la cuenta acabada
	and a			;9943
	ret nz			;9944
L_9945:
	call L_8CD9		;9945   ; va hacia la y del jugador y con el scroll; el paso siguiente
	set 3,(ix+010h)		;9948   ; pone a uno el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld a,(0e404h)		;994c   ; lee la y del jugador
	cp (ix+004h)		;994f   ; compara con la y
	ld de,00200h		;9952   ; 0x200 (al reves con el jugador mas arriba)
	call c,0517ch		;9955   ; menos_de: DE = -DE
	call L_8CB3		;9958   ; la velocidad en y (p02:8CB3)
	ld (ix+002h),00ch		;995b   ; IX+02 = 0x0C
	inc (ix+001h)		;995f   ; el paso 1
	call L_9B0B		;9962   ; si choca en vertical, la velocidad en y cambia de signo
	jp c,L_8CF4		;9965
	ret			;9968
L_9969:
	call L_9A0F		;9969   ; paso 1: si el jugador queda en su y (o choca), vuelve al paso 0
	call L_99E3		;996c   ; el jugador en su y (p02:99E3)?
	jr c,L_9977		;996f
	call L_9B0B		;9971   ; o choca en vertical (p02:9B0B)
	ret nc			;9974
	jr L_997C		;9975
L_9977:
	ld a,(ix+002h)		;9977   ; con la cuenta acabada
	and a			;997a
	ret nz			;997b
L_997C:
	call L_8CD4		;997c   ; hacia la x del jugador (si queda tiempo), si no a la izquierda
	ld a,(ix+028h)		;997f   ; sin IX+28, a la izquierda
	and a			;9982
	jr z,L_9995		;9983
	call L_95EE		;9985   ; pasado el scroll 0x10 antes del final (p02:95EE), a la izquierda
	jr c,L_9995		;9988
	ld a,(0e406h)		;998a   ; lee la x del jugador
	cp (ix+006h)		;998d   ; compara con la x
	ld de,00200h		;9990   ; 0x200 hacia la derecha si el jugador esta a la derecha
	jr nc,L_9998		;9993
L_9995:
	ld de,0fe00h		;9995   ; -0x200: a la izquierda
L_9998:
	call L_8CBA		;9998   ; la velocidad en x (p02:8CBA)
	res 3,(ix+010h)		;999b   ; pone a cero el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld (ix+002h),00ch		;999f   ; IX+02 = 0x0C e IX+01 = 0
	ld (ix+001h),000h		;99a3
	call L_99AE		;99a7   ; si choca de frente, la velocidad en x cambia de signo
	jp c,L_8CE4		;99aa
	ret			;99ad
L_99AE:
	ld a,(ix+00ah)		;99ae   ; el escenario delante: (y + 4, x o x + 0x10) y una fila mas abajo
	rla			;99b1   ; con velocidad negativa, x + 0; positiva, x + 0x10
	ld b,000h		;99b2
	jr c,L_99B8		;99b4
	ld b,010h		;99b6
L_99B8:
	ld a,(ix+006h)		;99b8   ; lee la x
	add a,b			;99bb
	ld h,a			;99bc
	ld a,(ix+004h)		;99bd   ; lee la y
	add a,004h		;99c0   ; L = la y + 4
	ld l,a			;99c2
	push hl			;99c3
	call L_82D4		;99c4   ; acarreo si choca (p02:82D4)
	pop hl			;99c7
	ret c			;99c8
	ld a,l			;99c9   ; y la fila de abajo
	add a,008h		;99ca
	ld l,a			;99cc
	jp L_82D4		;99cd
L_99D0:
	ld a,(0e406h)		;99d0   ; acarreo si el jugador queda delante en x segun hacia donde va
	ld b,a			;99d3   ; B = la del jugador, C = la suya
	ld c,(ix+006h)		;99d4   ; lee la x
	ld a,(ix+00ah)		;99d7   ; lee la velocidad en x
L_99DA:
	rla			;99da   ; hacia la izquierda (bit 7): al reves
	jr nc,L_99E0		;99db
	ld a,b			;99dd
	ld b,c			;99de
	ld c,a			;99df
L_99E0:
	ld a,b			;99e0   ; acarreo si B < C
	cp c			;99e1
	ret			;99e2
L_99E3:
	ld a,(0e404h)		;99e3   ; lo mismo en y
	ld b,a			;99e6
	ld c,(ix+004h)		;99e7   ; lee la y
	ld a,(ix+008h)		;99ea   ; lee la velocidad en y
	jr L_99DA		;99ed
L_99EF:
	ld a,(ix+028h)		;99ef   ; IX+28 cuenta hasta 0
	and a			;99f2
	ret z			;99f3
	dec (ix+028h)		;99f4   ; IX+28 - 1
	ret			;99f7
L_99F8:
	ld a,(ix+00ah)		;99f8   ; los dibujos 0xDC/0xD8 o 0xD4/0xD0 segun hacia donde va, cada 8 cuadros
	rla			;99fb   ; con velocidad negativa, 0xDC/0xD8; si no, 0xD4/0xD0
	ld bc,0d8dch		;99fc
	jr c,L_9A04		;99ff
	ld bc,0d0d4h		;9a01
L_9A04:
	ld a,(ix+01eh)		;9a04   ; lee la cuenta de la animacion
	and 008h		;9a07   ; cada 8 cuadros
	jr z,L_9A0C		;9a09
	ld b,c			;9a0b
L_9A0C:
	ld (ix+01ch),b		;9a0c   ; guarda el dibujo del sprite
L_9A0F:
	inc (ix+01eh)		;9a0f   ; el color de 0x9A2B (0x9A2F con IX+0C) segun la cuenta
	ld a,(ix+00ch)		;9a12   ; con IX+0C, la tabla 0x9A2F
	and a			;9a15
	ld hl,09a2bh		;9a16
	jr z,L_9A1E		;9a19
	ld hl,09a2fh		;9a1b
L_9A1E:
	ld a,(ix+01eh)		;9a1e   ; lee la cuenta de la animacion
	rra			;9a21   ; cada 2 cuadros, de 4 colores
	and 003h		;9a22
	call 044fch		;9a24   ; byte_de_hl: A = el byte HL + A
	ld (ix+01dh),a		;9a27   ; guarda el color del sprite
	ret			;9a2a

; ----------------------------------------------------------------------
; DATOS resto_9A2B: lo apuntan con el banco puesto p02:9A16 (0x9A2B), p02:9A1B
;   (0x9A2F); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p02:9A16, p02:9A1B (8 bytes)
;   0x9a2b..0x9a33  (8 bytes)
DATA_resto_9A2B:
	defb 004h,007h,00ah,009h,008h,006h,008h,009h	; 9a2b  ........

; ======================================================================
; CODIGO 0x9a33..0x9c30  (509 bytes)
; ======================================================================


L_9A33:
	push de			;9a33   ; al crearlo: con el scroll, la velocidad en x de p02:9B21 y sin velocidad en y
	call L_8C43		;9a34   ; su espera de disparo (p02:8C43)
	pop de			;9a37
	xor a			;9a38
	ld (ix+01eh),a		;9a39   ; guarda la cuenta de la animacion
	ld (ix+029h),a		;9a3c   ; IX+29 e IX+02 a 0
	ld (ix+002h),a		;9a3f
	set 3,(ix+010h)		;9a42   ; pone a uno el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	call L_9B21		;9a46   ; la velocidad en x (p02:9B21)
	call L_8CBA		;9a49   ; a IX+09/0A, sin velocidad en y
	jp L_8CD4		;9a4c
L_9A4F:
	call L_9B47		;9a4f   ; anima y dispara (dificultad de 4 en adelante); segun su paso:
	ld a,(0e268h)		;9a52   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 004h		;9a55
	call nc,L_8EAB		;9a57
	ld a,(ix+001h)		;9a5a   ; su paso (IX+01)
	dec a			;9a5d
	jr z,L_9AC0		;9a5e   ; paso 1: p02:9AC0
	dec a			;9a60
	jp z,L_9AF7		;9a61   ; paso 2: p02:9AF7
	call L_9B02		;9a64   ; paso 0: cada 16 cuadros, o si no tiene suelo, salta
	jr nz,L_9A73		;9a67
	call L_9B0B		;9a69   ; sin suelo (p02:9B0B)
	jr c,L_9A73		;9a6c
	inc (ix+001h)		;9a6e   ; el paso 1
	jr L_9A83		;9a71
L_9A73:
	ld a,(ix+006h)		;9a73   ; si toca el escenario por delante tambien
	sub 004h		;9a76   ; H = la x - 4
	ld h,a			;9a78
	ld a,(ix+004h)		;9a79   ; lee la y
	add a,008h		;9a7c   ; L = la y + 8
	ld l,a			;9a7e
	call L_82D4		;9a7f   ; acarreo si choca (p02:82D4)
	ret nc			;9a82
L_9A83:
	call L_8CD9		;9a83   ; el salto: los tipos 0x0B y 0x0C mas o menos alto por turno (0x39 entre 2^k)
	ld a,(ix+000h)		;9a86   ; lee el tipo de la ficha (0: libre)
	cp 00dh		;9a89   ; el tipo 0x0D: p02:9AA3
	jr z,L_9AA3		;9a8b
	ld a,(ix+029h)		;9a8d
	inc (ix+029h)		;9a90   ; IX+29 + 1
	and 007h		;9a93   ; B = (IX+29 & 7)
	ld b,a			;9a95
	ld a,039h		;9a96   ; 0x39 rotado B veces: el acarreo decide, por turno
L_9A98:
	rra			;9a98
	djnz L_9A98		;9a99
	call L_9B3A		;9a9b   ; DE = la del salto (p02:9B3A); sin acarreo, hacia arriba
	call nc,0517ch		;9a9e   ; menos_de: DE = -DE
	jr L_9AAF		;9aa1
L_9AA3:
	ld a,(0e404h)		;9aa3   ; el tipo 0x0D salta hacia la y del jugador
	cp (ix+004h)		;9aa6   ; compara con la y
	ld de,00180h		;9aa9   ; 0x180, hacia arriba si el jugador esta mas arriba
	call c,0517ch		;9aac   ; menos_de: DE = -DE
L_9AAF:
	ld a,(ix+006h)		;9aaf   ; alineado a 4 en x y el paso siguiente
	add a,004h		;9ab2   ; la x + 4, de 8 en 8
	and 0f8h		;9ab4
	ld (ix+006h),a		;9ab6   ; guarda la x
	call L_8CB3		;9ab9   ; la velocidad en y (p02:8CB3)
	inc (ix+001h)		;9abc   ; el paso siguiente
	ret			;9abf
L_9AC0:
	call L_9B0B		;9ac0   ; paso 1: si toca el techo, la velocidad en y cambia de signo
	jr nc,L_9AC8		;9ac3   ; si choca, la velocidad en y al reves (p02:8CF4)
	jp L_8CF4		;9ac5
L_9AC8:
	ld a,(ix+006h)		;9ac8   ; si toca el suelo, aterriza (p02:9ADF)
	sub 00ch		;9acb   ; H = la x - 0x0C
	ld h,a			;9acd
	ld a,(ix+008h)		;9ace   ; lee la velocidad en y
	rla			;9ad1   ; subiendo, + 0; bajando, + 0x10
	ld a,010h		;9ad2
	jr c,L_9AD7		;9ad4
	xor a			;9ad6
L_9AD7:
	add a,(ix+004h)		;9ad7   ; le suma la y
	ld l,a			;9ada
	call L_82D4		;9adb   ; acarreo si choca (p02:82D4)
	ret c			;9ade
L_9ADF:
	ld a,(ix+004h)		;9adf   ; en el suelo: alineado, sin velocidad en y, otra vez en x y paso 0
	add a,004h		;9ae2   ; la y + 4, de 8 en 8
	and 0f8h		;9ae4
	ld (ix+004h),a		;9ae6   ; guarda la y
	call L_8CD4		;9ae9   ; sin velocidad en y
	call L_9B21		;9aec   ; la velocidad en x (p02:9B21) a IX+09/0A
	call L_8CBA		;9aef
	ld (ix+001h),000h		;9af2   ; IX+01 = 0
	ret			;9af6
L_9AF7:
	call L_9B0B		;9af7   ; paso 2: aterriza al tocar o cada 16 cuadros
	jr c,L_9ADF		;9afa   ; si choca, aterriza (p02:9ADF)
	call L_9B02		;9afc   ; cada 16 cuadros (p02:9B02)
	ret nz			;9aff
	jr L_9ADF		;9b00
L_9B02:
	inc (ix+002h)		;9b02   ; IX+02 + 1; Z cada 16
	ld a,(ix+002h)		;9b05
	and 00fh		;9b08
	ret			;9b0a
L_9B0B:
	ld a,(ix+006h)		;9b0b   ; el escenario debajo (o encima si sube): (y + 0x10 o y, x + 4)
	add a,004h		;9b0e   ; H = la x + 4
	ld h,a			;9b10
	ld a,(ix+008h)		;9b11   ; lee la velocidad en y
	rla			;9b14   ; subiendo (bit 7), + 0; bajando, + 0x10
	ld a,010h		;9b15
	jr nc,L_9B1A		;9b17
	xor a			;9b19
L_9B1A:
	add a,(ix+004h)		;9b1a   ; le suma la y
	ld l,a			;9b1d
	jp L_82D4		;9b1e   ; acarreo si choca (p02:82D4)
L_9B21:
	ld a,(ix+000h)		;9b21   ; DE = la velocidad en x: -0x280 el tipo 0x0C, -0x180 los demas (mas con dificultad 8)
	sub 00ch		;9b24   ; el tipo 0x0C
	ld de,0fd80h		;9b26
	jr z,L_9B2E		;9b29
	ld de,0fe80h		;9b2b
L_9B2E:
	ld a,(0e268h)		;9b2e   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;9b31   ; con dificultad 8 o mas, -0x180 mas
	ret c			;9b33
	ld hl,0fe80h		;9b34
	add hl,de			;9b37
	ex de,hl			;9b38
	ret			;9b39
L_9B3A:
	ld a,(ix+000h)		;9b3a   ; DE = la del salto: 0x280 el tipo 0x0C, 0x180 los demas
	cp 00ch		;9b3d   ; el tipo 0x0C: 0x280
	ld de,00280h		;9b3f
	ret z			;9b42
	ld de,00180h		;9b43
	ret			;9b46
L_9B47:
	ld a,(ix+000h)		;9b47   ; los dibujos y colores de los tipos 0x0B, 0x0C y los demas
	sub 00bh		;9b4a   ; el tipo 0x0B: los dibujos 0xE8/0xEC y los colores 7/2
	ld de,0e8ech		;9b4c
	ld bc,00702h		;9b4f
	jr z,L_9B63		;9b52
	dec a			;9b54   ; el tipo 0x0C
	ld de,0f0f4h		;9b55   ; los dibujos 0xF0 y 0xF4 (no es la RAM 0xF0F4) con los colores 0x0D/0x05
	ld bc,00d05h		;9b58
	jr z,L_9B63		;9b5b
	ld de,0a8ach		;9b5d   ; los demas: 0xA8/0xAC y los colores 7/0x0A
	ld bc,0070ah		;9b60
L_9B63:
	inc (ix+01eh)		;9b63   ; sube la cuenta de la animacion
	ld a,(ix+01eh)		;9b66   ; lee la cuenta de la animacion
	and 008h		;9b69   ; cada 8 cuadros, el otro dibujo
	jr z,L_9B6E		;9b6b
	ld d,e			;9b6d
L_9B6E:
	ld (ix+01ch),d		;9b6e   ; guarda el dibujo del sprite
	ld a,(ix+00ch)		;9b71   ; con IX+0C, los colores 8/9
	and a			;9b74
	jr z,L_9B7A		;9b75
	ld bc,00809h		;9b77
L_9B7A:
	ld a,(ix+01eh)		;9b7a   ; lee la cuenta de la animacion
	and 002h		;9b7d   ; cada 2 cuadros, el otro color
	jr z,L_9B82		;9b7f
	ld b,c			;9b81
L_9B82:
	ld (ix+01dh),b		;9b82   ; guarda el color del sprite
	ret			;9b85
L_9B86:
	call 04540h		;9b86   ; la velocidad en x al azar (4 a 0xB, la mitad en el tipo 0x13)
	and 007h		;9b89
	add a,004h		;9b8b
	ld d,a			;9b8d
	ld e,000h		;9b8e
	srl d		;9b90   ; x 0x80
	rr e		;9b92
	ld a,(ix+000h)		;9b94   ; lee el tipo de la ficha (0: libre)
	cp 013h		;9b97
	jr nz,L_9B9F		;9b99
	srl d		;9b9b   ; el tipo 0x13, la mitad
	rr e		;9b9d
L_9B9F:
	ld a,(ix+00fh)		;9b9f   ; con IX+0F = 0, al reves
	and a			;9ba2
	call z,0517ch		;9ba3   ; menos_de: DE = -DE
	call L_8CBA		;9ba6   ; la velocidad en x (p02:8CBA)
	call 04540h		;9ba9   ; y la aceleracion en y al azar: 0x24 a 0x40
	and 007h		;9bac
	inc a			;9bae   ; B = 1 a 8
	ld b,a			;9baf
	add a,a			;9bb0   ; x 4 + 0x20
	add a,a			;9bb1
	add a,020h		;9bb2
	ld e,a			;9bb4
	ld d,000h		;9bb5
	call L_8D04		;9bb7   ; la aceleracion en y (p02:8D04)
	ld (ix+017h),001h		;9bba   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld hl,00000h		;9bbe   ; y la velocidad en y: 0x60 x azar + 0x200 (0x300 el tipo 0x13), hacia arriba
	ld de,00060h		;9bc1   ; 0x60 x B
L_9BC4:
	add hl,de			;9bc4
	djnz L_9BC4		;9bc5
	ld a,(ix+000h)		;9bc7   ; lee el tipo de la ficha (0: libre)
	cp 013h		;9bca
	ld de,00300h		;9bcc   ; + 0x300 el tipo 0x13, + 0x200 los demas
	jr z,L_9BD4		;9bcf
	ld de,00200h		;9bd1
L_9BD4:
	add hl,de			;9bd4
	ex de,hl			;9bd5
	call 0517ch		;9bd6   ; menos_de: DE = -DE
	jp L_8CB3		;9bd9   ; la velocidad en y (p02:8CB3)
L_9BDC:
	ld hl,00600h		;9bdc   ; la velocidad en y, como mucho 0x600
	call L_8CC8		;9bdf   ; DE = la velocidad en y
	bit 7,d		;9be2   ; subiendo, nada
	ret nz			;9be4
	rst 20h			;9be5   ; por debajo de 0x600, nada
	ret nc			;9be6
	ex de,hl			;9be7
	jp L_8CB3		;9be8   ; como mucho 0x600
L_9BEB:
	ld a,(0e345h)		;9beb   ; con 0xE345 se libera; si no, sin sprite y con el bit 4 de IX+10
	and a			;9bee
	jp nz,L_8AB9		;9bef
	set 4,(ix+010h)		;9bf2   ; pone a uno el bit 4 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	res 7,(ix+00bh)		;9bf6   ; pone a cero el bit 7 de las marcas (bit 7: se ve; bit 0: va al escenario)
	xor a			;9bfa
	ld (ix+01eh),a		;9bfb   ; guarda la cuenta de la animacion
	ld (ix+01fh),a		;9bfe   ; guarda el paso de la animacion
	ld (ix+017h),a		;9c01   ; guarda bit 0: acelera en y; bit 1: acelera en x
	call L_9D8E		;9c04   ; una espera al azar y IX+29 = 0x40
	ld (ix+029h),040h		;9c07   ; IX+29 = 0x40
	call L_9D74		;9c0b   ; el centro de 0xE995/0xE996
	ld a,(ix+00fh)		;9c0e   ; IX+02 = IX+0F
	ld (ix+002h),a		;9c11
	ld a,(0e983h)		;9c14   ; en 0xE983 + 0x1C, 0xE985 + 0x1C y sin moverse solo
	add a,01ch		;9c17
	ld (ix+003h),a		;9c19   ; guarda la y fina
	ld a,(0e985h)		;9c1c   ; su x: la del jefe (0xE985) + 0x1C
	add a,01ch		;9c1f
	ld (ix+005h),a		;9c21   ; guarda la x fina
	jp L_8B16		;9c24   ; sin moverse solo (p02:8B16)
L_9C27:
	call L_9D20		;9c27   ; anima y su paso (tabla de detras)
	ld a,(ix+001h)		;9c2a   ; su paso (IX+01)
	call 0408fh		;9c2d   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_9C30: 6 destinos del despachador p00:408F (call en p02:9C2D, el
;   indice en A): 9C3C, 9C67, 9CB5, 9CE8, 9D04, 9D14; lo leen p02:9C2D (12
;   bytes)
;   0x9c30..0x9c3c  (12 bytes)
DATA_tabla_9C30:
	defw 09c3ch,09c67h,09cb5h,09ce8h,09d04h,09d14h	; 9c30

; ======================================================================
; CODIGO 0x9c3c..0x9ffc  (960 bytes)
; ======================================================================


L_9C3C:
	ld a,(0e345h)		;9c3c   ; con 0xE345 se libera
	and a			;9c3f
	jp nz,L_8AB9		;9c40
	ld hl,0e99bh		;9c43   ; IX+2A - 0xE99B (gira con la pieza)
	ld a,(hl)			;9c46
	neg		;9c47
	add a,(ix+02ah)		;9c49
	ld (ix+02ah),a		;9c4c
	ld a,(ix+002h)		;9c4f   ; IX+02 - 0xE99B: al pasar de 0, se ve y va al paso siguiente
	sub (hl)			;9c52
	ld (ix+002h),a		;9c53
	jr z,L_9C59		;9c56   ; a 0 o por debajo
	ret nc			;9c58
L_9C59:
	neg		;9c59   ; IX+2D = lo que paso
	ld (ix+02dh),a		;9c5b
	set 7,(ix+00bh)		;9c5e   ; pone a uno el bit 7 de las marcas (bit 7: se ve; bit 0: va al escenario)
	call L_9C8E		;9c62   ; su sitio (p02:9C8E)
	jr L_9C8A		;9c65
L_9C67:
	ld hl,0e99bh		;9c67   ; gira; IX+2D crece con 0xE99B hasta 0x20
	ld a,(hl)			;9c6a
	neg		;9c6b
	add a,(ix+02ah)		;9c6d
	ld (ix+02ah),a		;9c70
	ld a,(ix+02dh)		;9c73   ; IX+2D + 0xE99B
	add a,(hl)			;9c76
	ld (ix+02dh),a		;9c77
	sub 020h		;9c7a   ; hasta 0x20
	jr c,L_9C8E		;9c7c
	push af			;9c7e
	call L_9D74		;9c7f   ; en 0x20: a la vuelta (IX+2A = 0x80)
	ld (ix+02ah),080h		;9c82
	pop af			;9c86
	call L_9D38		;9c87   ; p02:9D38
L_9C8A:
	inc (ix+001h)		;9c8a   ; el paso siguiente
	ret			;9c8d
L_9C8E:
	ld e,(ix+02dh)		;9c8e   ; la posicion a distancia IX+2D del centro 0xE983 (x 0x40)
	ld h,040h		;9c91   ; H = 0x40 (p02:901D)
	call L_901D		;9c93
	ld a,(0e983h)		;9c96   ; D = la y del jefe + 0x1C
	add a,01ch		;9c99
	ld d,a			;9c9b
	ld e,000h		;9c9c
	add hl,de			;9c9e
	ld (ix+003h),l		;9c9f   ; guarda la y fina
	ld (ix+004h),h		;9ca2   ; guarda la y
	ld d,(ix+02dh)		;9ca5   ; la x: 0x84 - IX+2D
	ld hl,08400h		;9ca8   ; 0x8400 - IX+2D x 0x100
	or a			;9cab
	sbc hl,de		;9cac
	ld (ix+005h),l		;9cae   ; guarda la x fina
	ld (ix+006h),h		;9cb1   ; guarda la x
	ret			;9cb4
L_9CB5:
	call L_9D32		;9cb5   ; gira alrededor del centro y dispara de vez en cuando
	call L_9D81		;9cb8   ; p02:9D81
	ld a,(0e345h)		;9cbb   ; con 0xE345, el paso siguiente
	and a			;9cbe
	jr nz,L_9C8A		;9cbf
	ld a,(0e980h)		;9cc1   ; con el bit 7 de 0xE980 y el angulo entre 0x90 y 0xB0:
	bit 7,a		;9cc4   ; sin el bit 7, nada
	ret z			;9cc6
	ld a,(ix+02ah)		;9cc7   ; el angulo IX+2A
	sub 090h		;9cca
	cp 021h		;9ccc
	ret nc			;9cce
	ld (ix+001h),005h		;9ccf   ; se suelta (paso 5) hacia el jugador con rapidez 0xB0 + 2 x dificultad
	res 4,(ix+010h)		;9cd3   ; pone a cero el bit 4 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld hl,0e980h		;9cd7   ; apunta a el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)
	res 7,(hl)		;9cda   ; el bit 7 de 0xE980 a 0
	ld a,(0e268h)		;9cdc   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;9cdf
	add a,0b0h		;9ce0
	call L_8C82		;9ce2   ; la velocidad hacia el jugador (p02:8C82)
	jp L_8B1B		;9ce5   ; con su velocidad (p02:8B1B)
L_9CE8:
	call L_9D32		;9ce8   ; gira hasta el angulo 0x80 y luego se aleja
	ld a,(ix+02ah)		;9ceb   ; el angulo - 1 - 0x80
	dec a			;9cee
	sub 080h		;9cef
	ret nc			;9cf1
	ld hl,0e99bh		;9cf2   ; 0xE99B
	inc a			;9cf5
	neg		;9cf6
	sub (hl)			;9cf8
	ret nc			;9cf9
	add a,01fh		;9cfa   ; + 0x1F: IX+2D
	ld (ix+02dh),a		;9cfc
	call L_9C8E		;9cff
	jr L_9C8A		;9d02
L_9D04:
	ld hl,0e99bh		;9d04   ; IX+2D baja con 0xE99B; al llegar a 0 se libera
	ld a,(ix+02dh)		;9d07
	sub (hl)			;9d0a
	ld (ix+02dh),a		;9d0b
	jp nc,L_9C8E		;9d0e
	jp L_8AB2		;9d11
L_9D14:
	ld a,(0e99bh)		;9d14   ; IX+2A - 0xE99B
	neg		;9d17
	add a,(ix+02ah)		;9d19
	ld (ix+02ah),a		;9d1c
	ret			;9d1f
L_9D20:
	inc (ix+01eh)		;9d20   ; cada 4 cuadros el dibujo xor 4
	ld a,(ix+01eh)		;9d23   ; lee la cuenta de la animacion
	and 003h		;9d26
	ret nz			;9d28
	ld a,(ix+01ch)		;9d29   ; lee el dibujo del sprite
	xor 004h		;9d2c
	ld (ix+01ch),a		;9d2e   ; guarda el dibujo del sprite
	ret			;9d31
L_9D32:
	call L_9D74		;9d32   ; el centro y el angulo de ahora
	ld a,(0e99bh)		;9d35
L_9D38:
	neg		;9d38   ; IX+2A - A: el angulo
	add a,(ix+02ah)		;9d3a
	ld (ix+02ah),a		;9d3d
	call L_9D58		;9d40   ; la y = centro + seno del angulo x radio (IX+29)
	add a,(ix+02ch)		;9d43
	ld (ix+004h),a		;9d46   ; guarda la y
	ld a,040h		;9d49   ; la x = centro + coseno (angulo + 0x40) x radio
	add a,(ix+02ah)		;9d4b
	call L_9D58		;9d4e
	add a,(ix+02bh)		;9d51
	ld (ix+006h),a		;9d54   ; guarda la x
	ret			;9d57
L_9D58:
	ld c,a			;9d58   ; A = seno(A) x IX+29 / 256 con su signo (tabla de 0x9129)
	bit 6,a		;9d59
	jr z,L_9D5E		;9d5b
	cpl			;9d5d
L_9D5E:
	and 03fh		;9d5e
	ld hl,09129h		;9d60   ; E = el seno de la tabla de 0x9129
	call 04085h		;9d63   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;9d66
	ld h,(ix+029h)		;9d67   ; por el radio IX+29
	call L_901D		;9d6a
	ld a,h			;9d6d
	bit 7,c		;9d6e
	ret z			;9d70
	neg		;9d71
	ret			;9d73
L_9D74:
	ld a,(0e996h)		;9d74   ; el centro: IX+2B = 0xE996 e IX+2C = 0xE995
	ld (ix+02bh),a		;9d77
	ld a,(0e995h)		;9d7a
	ld (ix+02ch),a		;9d7d
	ret			;9d80
L_9D81:
	ld a,(ix+01fh)		;9d81   ; IX+1F 1: dispara si el angulo esta entre 0x60 y 0x9F
	dec a			;9d84
	jr z,L_9D9E		;9d85
	dec (ix+00eh)		;9d87   ; si no, cuenta IX+0E y luego IX+1F + 1
	ret nz			;9d8a
	inc (ix+01fh)		;9d8b   ; sube el paso de la animacion
L_9D8E:
	call L_8C4A		;9d8e   ; la espera: la de p02:8C4A + un azar de 0x20 a 0x50
	ld c,a			;9d91
	call 04540h		;9d92
	and 030h		;9d95
	add a,020h		;9d97
	add a,c			;9d99
	ld (ix+00eh),a		;9d9a
	ret			;9d9d
L_9D9E:
	ld a,(ix+02ah)		;9d9e
	sub 060h		;9da1
	cp 040h		;9da3
	ret nc			;9da5
	dec (ix+01fh)		;9da6   ; baja el paso de la animacion
	ld e,(ix+004h)		;9da9   ; lee la y
	ld a,(ix+006h)		;9dac   ; lee la x
	add a,008h		;9daf
	ld d,a			;9db1
	jp L_8EDC		;9db2
L_9DB5:
	call 04540h		;9db5   ; IX+0F al azar (0 o 1) y la velocidad de p02:9B86
	and 001h		;9db8
	ld (ix+00fh),a		;9dba
	jp L_9B86		;9dbd
L_9DC0:
	ld a,(0e268h)		;9dc0   ; IX+0D + dificultad / 2 & 7
	rra			;9dc3
	and 007h		;9dc4
	add a,(ix+00dh)		;9dc6   ; le suma los golpes que le quedan (p03:A6F6)
	ld (ix+00dh),a		;9dc9   ; guarda los golpes que le quedan (p03:A6F6)
	ld a,(0e404h)		;9dcc   ; hacia el jugador con rapidez 0x30 + 4 x dificultad
	ld h,a			;9dcf
	ld a,(0e406h)		;9dd0   ; lee la x del jugador
	ld l,a			;9dd3
	ld a,(0e268h)		;9dd4   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	add a,a			;9dd7
	add a,a			;9dd8
	add a,030h		;9dd9
	call L_8C8F		;9ddb
	ld e,080h		;9dde   ; acelera en y 0x80
	ld d,000h		;9de0
	ld (ix+018h),e		;9de2   ; guarda la aceleracion en y (fina)
	ld (ix+019h),d		;9de5   ; guarda la aceleracion en y
	ld (ix+01ah),d		;9de8   ; guarda la aceleracion en x (fina)
	ld (ix+01bh),d		;9deb   ; guarda la aceleracion en x
	ld (ix+01eh),d		;9dee   ; guarda la cuenta de la animacion
	ld (ix+017h),001h		;9df1   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld l,(ix+007h)		;9df5   ; IX+20/21 = la velocidad en y que salio; la de ahora, -0x400
	ld h,(ix+008h)		;9df8   ; lee la velocidad en y
	ld (ix+020h),l		;9dfb
	ld (ix+021h),h		;9dfe
	ld de,0fc00h		;9e01
	jp L_8CB3		;9e04
L_9E07:
	cp 010h		;9e07   ; A entre 0x10 y 0x70
	jr c,L_9E11		;9e09
	cp 070h		;9e0b
	ret c			;9e0d
	ld a,070h		;9e0e
	ret			;9e10
L_9E11:
	ld a,010h		;9e11
	ret			;9e13
L_9E14:
	cp 070h		;9e14   ; A, como mucho 0x70
	ret c			;9e16
	ld a,070h		;9e17
	ret			;9e19
L_9E1A:
	call L_9D20		;9e1a   ; la y + IX+20/21 y la aceleracion hacia 0x400 de velocidad
	ld l,(ix+003h)		;9e1d   ; lee la y fina
	ld h,(ix+004h)		;9e20   ; lee la y
	ld e,(ix+020h)		;9e23
	ld d,(ix+021h)		;9e26
	add hl,de			;9e29
	ld (ix+003h),l		;9e2a   ; guarda la y fina
	ld (ix+004h),h		;9e2d   ; guarda la y
	ld hl,00400h		;9e30
L_9E33:
	call L_8CC8		;9e33   ; sin pasar de HL: al llegar, la aceleracion cambia de signo
	bit 7,d		;9e36
	call nz,0517ch		;9e38   ; menos_de: DE = -DE
	rst 20h			;9e3b
	ret nc			;9e3c
	ld e,(ix+018h)		;9e3d   ; lee la aceleracion en y (fina)
	ld d,(ix+019h)		;9e40   ; lee la aceleracion en y
	call 0517ch		;9e43   ; menos_de: DE = -DE
	jp L_8D04		;9e46
L_9E49:
	call L_8C43		;9e49   ; al crearlo: la velocidad en y (-0x600 o -0xA00 con dificultad 8) y en x
	xor a			;9e4c
	ld (ix+01eh),a		;9e4d   ; guarda la cuenta de la animacion
	ld a,(0e268h)		;9e50   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 008h		;9e53
	ld hl,0fa00h		;9e55
	ld de,00180h		;9e58
	jr c,L_9E63		;9e5b
	ld hl,0f600h		;9e5d
	ld de,00200h		;9e60
L_9E63:
	ld a,(ix+004h)		;9e63   ; hacia arriba si sale por debajo de y = 0x60
	cp 060h		;9e66
	call nc,05184h		;9e68   ; menos_hl: HL = -HL
	ld a,(ix+00fh)		;9e6b   ; sin IX+0F, desde x = 0xF8 hacia la izquierda; con el, desde x = 0
	and a			;9e6e
	ld b,000h		;9e6f
	jr nz,L_9E78		;9e71
	ld b,0f8h		;9e73
	call 0517ch		;9e75   ; menos_de: DE = -DE
L_9E78:
	ld (ix+006h),b		;9e78   ; guarda la x
	jp L_8CDE		;9e7b
L_9E7E:
	ld a,(ix+001h)		;9e7e   ; paso 1: p02:9EB1; paso 0: dispara (dificultad 0x0C) y mira el escenario
	dec a			;9e81
	jr z,L_9EB1		;9e82
	ld a,(0e268h)		;9e84   ; lee la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas
	cp 00ch		;9e87
	call nc,L_8EAB		;9e89
	ld a,(ix+006h)		;9e8c   ; lee la x
	sub 004h		;9e8f
	ld h,a			;9e91
	ld a,(ix+008h)		;9e92   ; lee la velocidad en y
	rla			;9e95
	ld a,010h		;9e96
	jr nc,L_9E9B		;9e98
	xor a			;9e9a
L_9E9B:
	add a,(ix+004h)		;9e9b   ; le suma la y
	ld l,a			;9e9e
	call L_82D4		;9e9f
	ret nc			;9ea2
	inc (ix+001h)		;9ea3   ; lo toca: paso 1, IX+28 = 6, quieto y el sonido 0x15
	ld (ix+028h),006h		;9ea6
	res 2,(ix+010h)		;9eaa   ; pone a cero el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	jp 04288h		;9eae   ; sonido_15: pide el sonido 0x15
L_9EB1:
	ld a,(ix+028h)		;9eb1   ; los dibujos 0xE4/0xE8 mientras IX+28 cuenta
	sub 002h		;9eb4
	cp 002h		;9eb6
	ld a,0e4h		;9eb8
	jr nc,L_9EBE		;9eba
	ld a,0e8h		;9ebc
L_9EBE:
	ld (ix+01ch),a		;9ebe   ; guarda el dibujo del sprite
	dec (ix+028h)		;9ec1
	ret nz			;9ec4
	ld (ix+01ch),0e0h		;9ec5   ; al acabar, el dibujo 0xE0 y otra vez en marcha en vertical al reves
	dec (ix+001h)		;9ec9
	set 2,(ix+010h)		;9ecc   ; pone a uno el bit 2 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	jp L_8CF4		;9ed0
L_9ED3:
	call L_8C43		;9ed3   ; al crearlo: IX+02 = 0x1C, con el scroll y hacia la izquierda (-0x200)
	ld (ix+01eh),000h		;9ed6   ; la cuenta de la animacion = 0x00
	ld (ix+002h),01ch		;9eda
	set 3,(ix+010h)		;9ede   ; pone a uno el bit 3 de las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	call L_8CD4		;9ee2
	ld de,0fe00h		;9ee5
	jp L_8CBA		;9ee8
L_9EEB:
	call L_8EAB		;9eeb   ; dispara; cada 0x1C cuadros la velocidad en x cambia de signo
	call L_9EFC		;9eee
	dec (ix+002h)		;9ef1
	ret nz			;9ef4
	ld (ix+002h),01ch		;9ef5
	jp L_8CE4		;9ef9
L_9EFC:
	ld a,(ix+00fh)		;9efc   ; los dibujos 0xC0/0xC4 (0xC8/0xCC con IX+0F impar)
	rra			;9eff
	ld bc,0c0c4h		;9f00
	jr nc,L_9F08		;9f03
	ld bc,0c8cch		;9f05
L_9F08:
	ld a,(ix+00ch)		;9f08   ; los colores 0x0A/0x05 (0x09/0x08 con IX+0C)
	and a			;9f0b
	ld de,00a05h		;9f0c
	jr z,L_9F14		;9f0f
	ld de,00908h		;9f11
L_9F14:
	ld a,(ix+01eh)		;9f14   ; lee la cuenta de la animacion
	ld h,a			;9f17
	inc (ix+01eh)		;9f18   ; sube la cuenta de la animacion
	and 008h		;9f1b
	jr z,L_9F21		;9f1d
	ld b,c			;9f1f
	ld d,e			;9f20
L_9F21:
	ld a,(ix+00ah)		;9f21   ; hacia la derecha, 0x30 dibujos mas alla
	rla			;9f24
	ld a,b			;9f25
	jr c,L_9F2A		;9f26
	add a,030h		;9f28
L_9F2A:
	ld (ix+01ch),a		;9f2a   ; guarda el dibujo del sprite
	ld (ix+01dh),d		;9f2d   ; guarda el color del sprite
	ld a,h			;9f30   ; cada 16 cuadros el sonido 0x1D
	and 00fh		;9f31
	cp 008h		;9f33
	ret nz			;9f35
	jp 042b0h		;9f36   ; sonido_1D: pide el sonido 0x1D
L_9F39:
	ld a,(ix+004h)		;9f39   ; al crearlo: IX+28 = la y; acelera en y; -0x200 en x y -0x400 en y (+ si sale por la derecha)
	ld (ix+028h),a		;9f3c
	xor a			;9f3f
	ld (ix+002h),a		;9f40
	ld (ix+01eh),a		;9f43   ; guarda la cuenta de la animacion
	ld (ix+02ah),a		;9f46
	ld (ix+017h),001h		;9f49   ; bit 0: acelera en y; bit 1: acelera en x = 0x01
	ld a,(ix+006h)		;9f4d   ; lee la x
	cp 060h		;9f50
	ld hl,0fc00h		;9f52
	call nc,05184h		;9f55   ; menos_hl: HL = -HL
	ld de,0fe00h		;9f58
	call L_8CDE		;9f5b
	ld de,00040h		;9f5e
	jp L_8D04		;9f61
L_9F64:
	call L_9F95		;9f64   ; anima, IX+10 = C de p02:9FA7 y la aceleracion hacia IX+28
	call L_9FA7		;9f67
	ld (ix+010h),c		;9f6a   ; guarda las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)
	ld a,(ix+019h)		;9f6d   ; lee la aceleracion en y
	rla			;9f70
	ld a,(ix+004h)		;9f71   ; lee la y
	ld b,(ix+028h)		;9f74
	ld de,0fc00h		;9f77
	jr c,L_9F83		;9f7a
	cp b			;9f7c
	ret c			;9f7d
	call 0517ch		;9f7e   ; menos_de: DE = -DE
	jr L_9F86		;9f81
L_9F83:
	inc b			;9f83
	cp b			;9f84
	ret nc			;9f85
L_9F86:
	call L_8CB3		;9f86
	ld e,(ix+018h)		;9f89   ; lee la aceleracion en y (fina)
	ld d,(ix+019h)		;9f8c   ; lee la aceleracion en y
	call 0517ch		;9f8f   ; menos_de: DE = -DE
	jp L_8D04		;9f92
L_9F95:
	ld bc,0d0d4h		;9f95   ; los dibujos 0xD0/0xD4 cada 8 cuadros
	inc (ix+01eh)		;9f98   ; sube la cuenta de la animacion
	ld a,(ix+01eh)		;9f9b   ; lee la cuenta de la animacion
	and 008h		;9f9e
	jr z,L_9FA3		;9fa0
	ld b,c			;9fa2
L_9FA3:
	ld (ix+01ch),b		;9fa3   ; guarda el dibujo del sprite
	ret			;9fa6
L_9FA7:
	ld c,004h		;9fa7   ; IX+02 cuenta 0x28 cuadros: segun el tramo, C = 4 (quieto) o 7 (en marcha)
	ld a,(ix+002h)		;9fa9
	inc (ix+002h)		;9fac
	cp 028h		;9faf
	jr c,L_9FB7		;9fb1
	xor a			;9fb3
	ld (ix+002h),a		;9fb4
L_9FB7:
	sub 010h		;9fb7   ; los 16 primeros: tramo 0
	ld b,000h		;9fb9
	jr c,L_9FC8		;9fbb
	inc b			;9fbd
	sub 008h		;9fbe   ; los 8 siguientes: tramo 1
	jr c,L_9FC8		;9fc0
	inc b			;9fc2
	sub 008h		;9fc3
	jr c,L_9FC8		;9fc5
	dec b			;9fc7
L_9FC8:
	dec b			;9fc8
	jr z,L_9FF1		;9fc9
	dec b			;9fcb
	jr z,L_9FF7		;9fcc
	ld c,007h		;9fce
L_9FD0:
	ld a,(ix+00ch)		;9fd0   ; el color de 0x9FFC (0x9FFF con IX+0C) por turno de 6
	and a			;9fd3
	ld hl,09ffch		;9fd4
	jr z,L_9FDC		;9fd7
	ld hl,09fffh		;9fd9
L_9FDC:
	ld a,(ix+02ah)		;9fdc
	inc a			;9fdf
	cp 006h		;9fe0
	jr c,L_9FE5		;9fe2
	xor a			;9fe4
L_9FE5:
	ld (ix+02ah),a		;9fe5
	srl a		;9fe8
	call 044fch		;9fea   ; byte_de_hl: A = el byte HL + A
	ld (ix+01dh),a		;9fed   ; guarda el color del sprite
	ret			;9ff0
L_9FF1:
	ld a,(ix+002h)		;9ff1
	rra			;9ff4
	jr c,L_9FD0		;9ff5
L_9FF7:
	ld (ix+01dh),000h		;9ff7   ; sin color (0): parpadea
	ret			;9ffb

; ----------------------------------------------------------------------
; DATOS resto_9FFC: lo apuntan con el banco puesto p02:9FD4 (0x9FFC), p02:9FD9
;   (0x9FFF); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p02:9FD4, p02:9FD9 (4 bytes)
;   0x9ffc..0xa000  (4 bytes)
DATA_resto_9FFC:
	defb 004h,005h,007h,006h	; 9ffc
