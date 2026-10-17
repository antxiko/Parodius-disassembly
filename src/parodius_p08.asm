; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 08 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS rachas_7FF6_cola: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80
;   destino, >0x80 copia, 0 acaba) (sigue del banco 7); lo leen p07:7D9C (66
;   bytes)
;   0x8000..0x8042  (66 bytes)
DATA_rachas_7FF6_cola:
	defb 008h,011h,085h,07fh,013h,014h,015h,005h,010h,000h,083h,003h,004h,06ah,003h,011h	; 8000  .............j..
	defb 08ah,078h,079h,07ah,07bh,011h,031h,081h,082h,020h,021h,010h,000h,083h,008h,009h	; 8010  .xyz{.1.. !.....
	defb 06bh,005h,011h,088h,07ch,011h,011h,031h,081h,082h,020h,021h,010h,000h,082h,006h	; 8020  k...|..1.. !....
	defb 007h,009h,011h,085h,080h,032h,033h,034h,00ah,07fh,000h,07fh,000h,07fh,000h,00bh	; 8030  .....234........
	defb 000h,000h	; 8040

; ======================================================================
; CODIGO 0x8042..0x8245  (515 bytes)
; ======================================================================


copia_escena:		; copia a 0xE3F4 la ficha de 6 bytes de HL y pone 0xE3F0 = 1
	ld de,0e3f4h		;8042   ; apunta a la ficha de 6 bytes de la escena (p08:8042)
	ld bc,00006h		;8045   ; 6 bytes
	ldir		;8048
	ld hl,00001h		;804a   ; 0xE3F0 = 1 y 0xE3F1 = 0
	ld (0e3f0h),hl		;804d   ; guarda el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2) y el byte siguiente (16 bits)
	ret			;8050
L_8051:
	ld a,(0e3f1h)		;8051   ; la escena que aparece, segun 0xE3F1:
	dec a			;8054
	jr z,L_807A		;8055   ; 1: p08:807A
	dec a			;8057
	jr z,L_8097		;8058   ; 2: p08:8097
	xor a			;805a   ; 0: los colores a 0 y los dibujos con C = 0xF0
	ld (0e3f2h),a		;805b
	ld c,000h		;805e   ; C = 0
	call caracteres_e3f4		;8060   ; caracteres_e3f4: la lista de caracteres de 0xE3F4 con las rachas de p08:8120
	ld a,001h		;8063   ; 0xE3F2 = 1: los dibujos
	ld (0e3f2h),a		;8065
	ld c,0f0h		;8068
	call caracteres_e3f4		;806a   ; caracteres_e3f4: la lista de caracteres de 0xE3F4 con las rachas de p08:8120
	call copias_e3f6		;806d   ; sus copias, 0xE3F3 = 1 y el paso siguiente
	ld a,001h		;8070
	ld (0e3f3h),a		;8072
L_8075:
	ld hl,0e3f1h		;8075   ; el paso siguiente (0xE3F1)
	inc (hl)			;8078
	ret			;8079
L_807A:
	xor a			;807a   ; 1: los colores con C = 0xE3F3 (cada cuadro gira 3 bits a la izquierda y + 1, hasta 0xFF) y sus copias
	ld (0e3f2h),a		;807b   ; 0xE3F2 = 0: los colores
	ld a,(0e3f3h)		;807e
	ld c,a			;8081
	call caracteres_e3f4		;8082   ; caracteres_e3f4: la lista de caracteres de 0xE3F4 con las rachas de p08:8120
	call copias_e3f6		;8085   ; copias_e3f6: las dos listas de copias de 0xE3F6 y 0xE3F8 (p00:48B7)
	ld hl,0e3f3h		;8088
	ld a,(hl)			;808b
	cp 0ffh		;808c   ; hasta 0xFF; entonces el paso siguiente
	jr z,L_8075		;808e
	rlca			;8090
	rlca			;8091
	rlca			;8092
	or 001h		;8093
	ld (hl),a			;8095
	ret			;8096
L_8097:
	ld a,001h		;8097   ; 2: los dibujos enteros (C = 0xFF), sus copias, p00:5863 y se acaba (0xE3F0 = 0)
	ld (0e3f2h),a		;8099   ; 0xE3F2 = 1: los dibujos
	ld c,0ffh		;809c
	call caracteres_e3f4		;809e   ; caracteres_e3f4: la lista de caracteres de 0xE3F4 con las rachas de p08:8120
	call copias_e3f6		;80a1   ; copias_e3f6: las dos listas de copias de 0xE3F6 y 0xE3F8 (p00:48B7)
	call 05863h		;80a4   ; p00:5863
	xor a			;80a7
	ld (0e3f0h),a		;80a8   ; guarda el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
	ret			;80ab
caracteres_e3f4:		; la lista de caracteres de 0xE3F4 con las rachas de p08:8120
	ld ix,(0e3f4h)		;80ac   ; lee la ficha de 6 bytes de la escena (p08:8042) y el byte siguiente (16 bits)
L_80B0:
	ld a,(ix+000h)		;80b0   ; cada ficha de 6 bytes hasta un 0: los tercios del byte 0 (bit 0 0x1000, bit 1 0x0800, bit 2 0x0000)
	and a			;80b3
	ret z			;80b4   ; un 0 acaba
	rra			;80b5
	ld de,01000h		;80b6
	call c,L_80D7		;80b9
	bit 1,(ix+000h)		;80bc   ; el bit 1
	ld de,00800h		;80c0
	call nz,L_80D7		;80c3
	bit 2,(ix+000h)		;80c6   ; el bit 2
	ld de,00000h		;80ca
	call nz,L_80D7		;80cd
	ld de,00006h		;80d0   ; la siguiente
	add ix,de		;80d3
	jr L_80B0		;80d5
L_80D7:
	ld l,(ix+003h)		;80d7   ; el caracter del byte 3 x 8 en ese tercio
	ld h,000h		;80da
	add hl,hl			;80dc   ; x 8
	add hl,hl			;80dd
	add hl,hl			;80de
	add hl,de			;80df
	ld a,(0e3f2h)		;80e0   ; con 0xE3F2 = 0, los colores (0x2000 mas) de las rachas de los bytes 1-2
	dec a			;80e3
	jr z,L_80F8		;80e4
	ld de,02000h		;80e6   ; + 0x2000: los colores
	add hl,de			;80e9
	ld e,(ix+001h)		;80ea
	ld d,(ix+002h)		;80ed
	push ix		;80f0   ; guardando IX
	call rachas_8120		;80f2   ; rachas_8120: rachas de DE a la VRAM sin el 0x80 de otro destino
	pop ix		;80f5
	ret			;80f7
L_80F8:
	ld de,00000h		;80f8   ; con 0xE3F2 = 1, los dibujos de las rachas de los bytes 4-5
	add hl,de			;80fb
	ld e,(ix+004h)		;80fc
	ld d,(ix+005h)		;80ff
	push ix		;8102   ; guardando IX
	call rachas_8120		;8104   ; rachas_8120: rachas de DE a la VRAM sin el 0x80 de otro destino
	pop ix		;8107
	ret			;8109
copias_e3f6:		; las dos listas de copias de 0xE3F6 y 0xE3F8 (p00:48B7)
	xor a			;810a   ; 0xF000 = 0: en horizontal
	ld (0f000h),a		;810b
	ld ix,(0e3f6h)		;810e   ; las de 0xE3F6
	call 048b7h		;8112   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	ld hl,0f000h		;8115   ; 0xF000 = 1: en vertical
	inc (hl)			;8118
	ld ix,(0e3f8h)		;8119   ; las de 0xE3F8
	jp 048b7h		;811d   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
rachas_8120:		; rachas de DE a la VRAM sin el 0x80 de otro destino
	call 04f1ah		;8120   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
L_8123:
	ld a,(de)			;8123   ; un 0 acaba; con el bit 7, B bytes seguidos; sin el, B veces el mismo
	and a			;8124
	ret z			;8125
	inc de			;8126
	ld b,a			;8127
	and 07fh		;8128
	cp b			;812a
	jr z,L_8145		;812b
	ld b,a			;812d
L_812E:
	ld a,(de)			;812e   ; cada byte AND C al VDP; en los colores, C gira 3 bits por byte
	and c			;812f
	inc de			;8130
	exx			;8131
	out (c),a		;8132
	exx			;8134
	ld a,(0e3f2h)		;8135   ; en los dibujos (0xE3F2 = 1), C se queda
	and a			;8138
	jr nz,L_8141		;8139
	rrc c		;813b
	rrc c		;813d
	rrc c		;813f
L_8141:
	djnz L_812E		;8141   ; los B bytes y la racha siguiente
	jr L_8123		;8143
L_8145:
	ld a,(de)			;8145   ; el mismo byte B veces, AND C
	inc de			;8146
L_8147:
	and c			;8147   ; AND C al VDP
	exx			;8148
	out (c),a		;8149
	exx			;814b
	ex af,af'			;814c
	ld a,(0e3f2h)		;814d   ; en los colores, C gira 3 bits
	and a			;8150
	jr nz,L_8159		;8151
	rrc c		;8153
	rrc c		;8155
	rrc c		;8157
L_8159:
	ex af,af'			;8159   ; B veces y la racha siguiente
	djnz L_8147		;815a
	jr L_8123		;815c
empieza_lista3:		; 0xE3F4 = HL (la lista de 3 bytes), 0xE3F1 = 0, 0xE3F0 = 2
	ld (0e3f4h),hl		;815e   ; guarda la ficha de 6 bytes de la escena (p08:8042) y el byte siguiente (16 bits)
	xor a			;8161
	ld (0e3f1h),a		;8162
	ld a,002h		;8165
	ld (0e3f0h),a		;8167   ; guarda el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
	ret			;816a
L_816B:
	ld a,(0e3f0h)		;816b   ; la lista que desaparece (0xE3F0 = 2), segun 0xE3F1:
	cp 002h		;816e
	ret nz			;8170
	ld a,(0e3f1h)		;8171
	dec a			;8174
	jr z,L_81B4		;8175
	ld ix,(0e3f4h)		;8177   ; 0: los dibujos con 0xF0 (0xE3F3)
	ld a,0f0h		;817b
	ld (0e3f3h),a		;817d
L_8180:
	ld a,(ix+000h)		;8180   ; cada ficha de 3 bytes hasta un 0: el byte 2 dice los tercios (bit 2 0x0000, bit 1 0x0800, bit 0 0x1000)
	and a			;8183
	jr z,L_81AC		;8184
	bit 2,(ix+002h)		;8186
	ld de,00000h		;818a
	call nz,L_81F7		;818d
	bit 1,(ix+002h)		;8190
	ld de,00800h		;8194
	call nz,L_81F7		;8197
	bit 0,(ix+002h)		;819a
	ld de,01000h		;819e
	call nz,L_81F7		;81a1
	inc ix		;81a4   ; la siguiente
	inc ix		;81a6
	inc ix		;81a8
	jr L_8180		;81aa
L_81AC:
	ld a,07fh		;81ac   ; 0xE3F3 = 0x7F y el paso siguiente
	ld (0e3f3h),a		;81ae
	jp L_8075		;81b1
L_81B4:
	ld ix,(0e3f4h)		;81b4   ; 1: los colores (0x2000, 0x2800, 0x3000) con 0xE3F3
L_81B8:
	ld a,(ix+000h)		;81b8   ; cada ficha de 3 bytes hasta un 0, en los tercios del byte 2
	and a			;81bb
	jr z,L_81E4		;81bc
	bit 2,(ix+002h)		;81be
	ld de,02000h		;81c2
	call nz,L_81F7		;81c5
	bit 1,(ix+002h)		;81c8
	ld de,02800h		;81cc
	call nz,L_81F7		;81cf
	bit 0,(ix+002h)		;81d2
	ld de,03000h		;81d6
	call nz,L_81F7		;81d9
	inc ix		;81dc   ; la siguiente (3 bytes)
	inc ix		;81de
	inc ix		;81e0
	jr L_81B8		;81e2
L_81E4:
	ld hl,0e3f3h		;81e4   ; cada cuadro 0xE3F3 / 2; al llegar a 0, p00:5863 y se acaba (0xE3F0 = 0)
	ld a,(hl)			;81e7
	and a			;81e8
	jr z,L_81EF		;81e9
	srl a		;81eb
	ld (hl),a			;81ed
	ret			;81ee
L_81EF:
	call 05863h		;81ef
	xor a			;81f2
	ld (0e3f0h),a		;81f3   ; guarda el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
	ret			;81f6
L_81F7:
	ld l,(ix+001h)		;81f7   ; BC = el byte 1 x 8 bytes desde el caracter del byte 0 en ese tercio
	ld h,000h		;81fa
	add hl,hl			;81fc
	add hl,hl			;81fd
	add hl,hl			;81fe
	ld c,l			;81ff
	ld b,h			;8200
	ld l,(ix+000h)		;8201
	ld h,000h		;8204
	add hl,hl			;8206
	add hl,hl			;8207
	add hl,hl			;8208
	add hl,de			;8209
	push hl			;820a
	ld de,0e500h		;820b   ; a 0xE500 (de paso), AND 0xE3F3 y otra vez a la VRAM
	push bc			;820e
	call 00059h		;820f   ; BIOS LDIRMV - Block transfers to memory from VRAM
	pop bc			;8212
	push bc			;8213
	call L_8220		;8214
	pop bc			;8217
	ld hl,0e500h		;8218   ; apunta a los enemigos: 12 fichas de 0x40 bytes (p02:8B28 los crea)
	pop de			;821b
	call 0005ch		;821c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;821f
L_8220:
	ld hl,0e500h		;8220   ; cada byte de 0xE500 AND E
	ld a,(0e3f3h)		;8223
	ld e,a			;8226
	ld a,(0e3f1h)		;8227   ; en los colores (paso 1), E gira 3 bits por byte
	dec a			;822a
	jr z,L_8237		;822b
L_822D:
	ld a,e			;822d   ; sin girar (paso 0)
	and (hl)			;822e
	ld (hl),a			;822f
	inc hl			;8230
	dec bc			;8231   ; BC bytes
	ld a,b			;8232
	or c			;8233
	jr nz,L_822D		;8234
	ret			;8236
L_8237:
	ld a,e			;8237   ; E gira 3 bits a la derecha
	rrca			;8238
	rrca			;8239
	rrca			;823a
	ld e,a			;823b
	and (hl)			;823c   ; y AND con cada byte
	ld (hl),a			;823d
	inc hl			;823e
	dec bc			;823f   ; BC bytes
	ld a,b			;8240
	or c			;8241
	jr nz,L_8237		;8242
	ret			;8244

; ----------------------------------------------------------------------
; DATOS escenas_8245: 10 fichas de 6 bytes (p07:7E80: 0x8245 + 6 x 0xE312, de
;   0 a 9), que p08:8042 copia a 0xE3F4: lista de caracteres (p08:80AC) y dos
;   listas de copias (p08:810A); lo leen p07:7E8A (60 bytes)
;   0x8245..0x8281  (60 bytes)
DATA_escenas_8245:
	defb 081h,082h,0a4h,082h,0aeh,082h	; 8245
	defb 088h,082h,0a4h,082h,0aeh,082h	; 824b
	defb 081h,082h,0a4h,082h,0aeh,082h	; 8251
	defb 081h,082h,0a4h,082h,0aeh,082h	; 8257
	defb 081h,082h,0a4h,082h,0aeh,082h	; 825d
	defb 08fh,082h,0a4h,082h,0aeh,082h	; 8263
	defb 081h,082h,0a4h,082h,0aeh,082h	; 8269
	defb 096h,082h,0a4h,082h,0aeh,082h	; 826f
	defb 081h,082h,0a4h,082h,0aeh,082h	; 8275
	defb 09dh,082h,0a5h,082h,0afh,082h	; 827b

; ----------------------------------------------------------------------
; DATOS caracteres_8281: lista de caracteres (p08:80AC) de la ficha 0 de
;   0x8245; lo leen p08:80AC (7 bytes)
;   0x8281..0x8288  (7 bytes)
DATA_caracteres_8281:
	defb 006h,0c6h,082h,001h,0f6h,086h,000h	; 8281

; ----------------------------------------------------------------------
; DATOS caracteres_8288: lista de caracteres (p08:80AC) de la ficha 1 de
;   0x8245; lo leen p08:80AC (7 bytes)
;   0x8288..0x828f  (7 bytes)
DATA_caracteres_8288:
	defb 006h,021h,087h,001h,076h,08ah,000h	; 8288

; ----------------------------------------------------------------------
; DATOS caracteres_828F: lista de caracteres (p08:80AC) de la ficha 5 de
;   0x8245; lo leen p08:80AC (7 bytes)
;   0x828f..0x8296  (7 bytes)
DATA_caracteres_828F:
	defb 006h,05dh,08ch,001h,086h,08fh,000h	; 828f

; ----------------------------------------------------------------------
; DATOS caracteres_8296: lista de caracteres (p08:80AC) de la ficha 7 de
;   0x8245; lo leen p08:80AC (7 bytes)
;   0x8296..0x829d  (7 bytes)
DATA_caracteres_8296:
	defb 006h,0c3h,090h,001h,03dh,093h,000h	; 8296

; ----------------------------------------------------------------------
; DATOS caracteres_829D: lista de caracteres (p08:80AC) de la ficha 9 de
;   0x8245; lo leen p08:80AC (7 bytes)
;   0x829d..0x82a4  (7 bytes)
DATA_caracteres_829D:
	defb 006h,042h,095h,001h,08fh,096h,000h	; 829d

; ----------------------------------------------------------------------
; DATOS copias_82A4: lista de copias (p08:810A -> p00:48B7) de la ficha 0 de
;   0x8245; lo leen p08:8112 (1 bytes)
;   0x82a4..0x82a5  (1 bytes)
DATA_copias_82A4:
	defb 000h	; 82a4

; ----------------------------------------------------------------------
; DATOS copias_82A5: lista de copias (p08:810A -> p00:48B7) de la ficha 9 de
;   0x8245; lo leen p08:8112 (9 bytes)
;   0x82a5..0x82ae  (9 bytes)
DATA_copias_82A5:
	defb 024h,02bh,036h,005h,02ah,031h,036h,001h,000h	; 82a5  $+6.*16..

; ----------------------------------------------------------------------
; DATOS copias_82AE: lista de copias (p08:810A -> p00:48B7) de la ficha 0 de
;   0x8245; lo leen p08:8112 (1 bytes)
;   0x82ae..0x82af  (1 bytes)
DATA_copias_82AE:
	defb 000h	; 82ae

; ----------------------------------------------------------------------
; DATOS copias_82AF: lista de copias (p08:810A -> p00:48B7) de la ficha 9 de
;   0x8245; lo leen p08:8112 (13 bytes)
;   0x82af..0x82bc  (13 bytes)
DATA_copias_82AF:
	defb 029h,030h,036h,001h,02ah,032h,036h,001h,031h,033h,036h,001h,000h	; 82af  )06.*26.136..

; ----------------------------------------------------------------------
; DATOS lista3_82BC: fichas de 3 bytes [n][m][tercios] que p08:816B recorre
;   hasta un 0 (p07:7ECD -> p08:815E); lo leen p08:8180 (10 bytes)
;   0x82bc..0x82c6  (10 bytes)
DATA_lista3_82BC:
	defb 001h,03fh,006h	; 82bc
	defb 040h,040h,006h	; 82bf
	defb 080h,040h,006h	; 82c2
	defb 000h	; 82c5

; ----------------------------------------------------------------------
; DATOS rachas_82C6: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x2000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8281 (p08:80D7);
;   lo leen p08:80AC (1072 bytes)
;   0x82c6..0x86f6  (1072 bytes)
DATA_rachas_82C6:
	defb 083h,000h,018h,00eh,005h,00fh,004h,000h,086h,080h,08ch,007h,007h,018h,00eh,005h	; 82c6  ................
	defb 00fh,081h,08fh,003h,000h,002h,080h,003h,000h,081h,004h,004h,003h,003h,007h,002h	; 82d6  ................
	defb 000h,083h,080h,0c0h,0c0h,003h,080h,088h,000h,030h,01ch,01eh,01fh,01fh,01eh,01eh	; 82e6  .........0......
	defb 007h,000h,099h,001h,070h,078h,07fh,07fh,0f8h,0f8h,0f0h,0f0h,000h,001h,0ffh,0ffh	; 82f6  ....px..........
	defb 007h,007h,00fh,00fh,000h,080h,0c0h,0c0h,0e0h,0e0h,0c0h,0c0h,006h,000h,09ah,0ffh	; 8306  ................
	defb 07fh,0c1h,060h,070h,070h,030h,000h,0ffh,0ffh,080h,0c0h,0e1h,0e1h,063h,003h,0ffh	; 8316  ..`pp0.......c..
	defb 0ffh,0c0h,0e0h,0e0h,0c0h,080h,006h,0ffh,0ffh,004h,00fh,084h,0ffh,07fh,00fh,00fh	; 8326  ................
	defb 003h,007h,087h,027h,0f7h,0f7h,007h,00fh,0cfh,0cfh,003h,08fh,096h,0bfh,0ffh,0efh	; 8336  ...'............
	defb 000h,008h,03ch,0feh,0feh,0deh,01eh,01eh,007h,00fh,00eh,00eh,01ch,01eh,03fh,06fh	; 8346  ..<...........?o
	defb 000h,01fh,00fh,003h,000h,087h,008h,084h,01eh,0ffh,0ffh,000h,001h,003h,000h,0a1h	; 8356  ................
	defb 00ch,0feh,0feh,000h,0e0h,0f0h,0f8h,0f8h,001h,001h,003h,003h,007h,006h,00ch,018h	; 8366  ................
	defb 0e0h,0f8h,0dch,08eh,00fh,007h,007h,00fh,01fh,03fh,07eh,0fch,0f8h,0f0h,0e0h,0c0h	; 8376  .........?~.....
	defb 080h,009h,000h,002h,001h,094h,003h,007h,00fh,01dh,0e0h,0f0h,0e0h,0ffh,0cfh,080h	; 8386  ................
	defb 000h,0ffh,002h,002h,011h,0f9h,0f8h,000h,001h,0ffh,003h,000h,085h,080h,0c0h,0f0h	; 8396  ................
	defb 07ch,0bfh,007h,00fh,084h,03fh,07fh,03fh,017h,003h,007h,082h,0f7h,0c7h,008h,08fh	; 83a6  |....?.?........
	defb 004h,01eh,085h,07eh,03eh,01ch,000h,08fh,007h,00fh,082h,086h,006h,005h,003h,085h	; 83b6  ...~>...........
	defb 001h,000h,000h,001h,001h,003h,081h,082h,0c3h,0f0h,003h,0e0h,003h,0c0h,08dh,080h	; 83c6  ................
	defb 020h,000h,000h,001h,003h,00eh,070h,000h,01fh,03eh,07fh,0ffh,004h,0f0h,002h,000h	; 83d6   .....p..>......
	defb 002h,0ffh,005h,000h,084h,030h,0f8h,0fch,07ch,003h,078h,082h,030h,0c0h,005h,000h	; 83e6  .....0..|.x.0...
	defb 093h,003h,07fh,000h,0ffh,07fh,000h,0ffh,07fh,000h,0ffh,002h,0ffh,0ffh,002h,0ffh	; 83f6  ................
	defb 0ffh,000h,09fh,006h,005h,000h,085h,0c0h,0ffh,07ch,038h,030h,004h,000h,005h,007h	; 8406  .........|80....
	defb 002h,003h,085h,000h,087h,083h,080h,0c0h,004h,0ffh,002h,002h,082h,006h,01eh,003h	; 8416  ................
	defb 0ffh,081h,0feh,007h,00fh,081h,007h,003h,001h,002h,000h,083h,07fh,03fh,000h,003h	; 8426  .............?..
	defb 0c3h,08dh,087h,007h,0ffh,0ffh,000h,080h,080h,000h,000h,00ch,0feh,0feh,000h,005h	; 8436  ................
	defb 0f0h,002h,0ffh,081h,0e0h,005h,000h,002h,0ffh,081h,000h,005h,078h,002h,0f8h,081h	; 8446  ............x...
	defb 038h,008h,003h,002h,0ffh,003h,0c0h,002h,0ffh,083h,080h,0ffh,0ffh,003h,003h,002h	; 8456  8...............
	defb 0ffh,083h,001h,0e0h,0e0h,006h,0c0h,081h,006h,003h,003h,002h,083h,08ah,003h,007h	; 8466  ................
	defb 000h,080h,0c0h,0c0h,080h,080h,0ffh,0ffh,005h,000h,085h,030h,0f8h,0f8h,00ch,00fh	; 8476  ...........0....
	defb 006h,007h,006h,000h,083h,020h,078h,000h,003h,007h,002h,00fh,08dh,00eh,01eh,000h	; 8486  ..... x.........
	defb 000h,080h,080h,0c0h,0c0h,060h,070h,00ch,007h,007h,003h,00fh,002h,01eh,002h,00fh	; 8496  .....`p.........
	defb 082h,0ffh,07fh,003h,00fh,091h,01fh,006h,044h,0e8h,0e0h,01fh,00fh,001h,001h,078h	; 84a6  ........D......x
	defb 070h,070h,0e0h,0ffh,0ffh,0c7h,0c7h,003h,000h,087h,00ch,0feh,0feh,000h,080h,03fh	; 84b6  pp.............?
	defb 01fh,006h,000h,002h,0ffh,002h,007h,004h,00fh,002h,0ffh,003h,080h,003h,000h,002h	; 84c6  ................
	defb 0fch,006h,078h,006h,000h,092h,001h,003h,01ch,03ch,038h,078h,070h,0e0h,0ffh,0ffh	; 84d6  ..x......<8xp...
	defb 038h,03ch,01eh,01fh,00fh,00fh,0ffh,0ffh,004h,000h,088h,080h,0e0h,0f8h,0feh,000h	; 84e6  8<..............
	defb 000h,0ffh,07fh,004h,000h,084h,01eh,03ch,0ffh,0ffh,003h,078h,086h,0f0h,000h,000h	; 84f6  .......<...x....
	defb 0ffh,0ffh,00fh,003h,007h,085h,000h,006h,0ffh,0ffh,0c0h,003h,080h,004h,01fh,003h	; 8506  ................
	defb 03fh,09bh,06fh,0c3h,0e3h,067h,02fh,00fh,01fh,037h,047h,087h,0ffh,0ffh,08eh,08eh	; 8516  ?.o..g/..7G.....
	defb 0ffh,0ffh,08eh,008h,0fch,0fch,000h,010h,0f8h,0f8h,000h,00fh,01fh,003h,01eh,003h	; 8526  ................
	defb 03ch,008h,078h,087h,007h,00ch,030h,0c0h,007h,003h,000h,005h,003h,002h,0ffh,002h	; 8536  <.x...0.........
	defb 003h,004h,0c0h,002h,0ffh,08ch,0c0h,0c1h,0ffh,03fh,00eh,0c0h,0e0h,0e0h,000h,080h	; 8546  .........?......
	defb 000h,000h,003h,001h,002h,003h,083h,001h,0f0h,0f0h,003h,0e0h,083h,0fch,0c7h,0c1h	; 8556  ................
	defb 003h,00fh,002h,01eh,085h,01ch,0bch,0f8h,04fh,08fh,005h,00fh,008h,007h,090h,003h	; 8566  ........O.......
	defb 08eh,0ffh,0ffh,08eh,086h,0ffh,0ffh,080h,010h,0f8h,0f8h,000h,00ch,0feh,0feh,004h	; 8576  ................
	defb 000h,08ah,001h,003h,007h,00ch,030h,078h,0f8h,0f0h,0e0h,0c0h,006h,000h,087h,001h	; 8586  ......0x........
	defb 01fh,007h,003h,003h,078h,0f8h,003h,0f0h,085h,0e0h,0c0h,000h,001h,001h,004h,000h	; 8596  ....x...........
	defb 083h,0ffh,07fh,0c3h,003h,0e3h,094h,0c3h,003h,0ffh,0ffh,0c1h,0c3h,0c3h,0c7h,0cch	; 85a6  ................
	defb 0c0h,0ffh,0ffh,0c0h,0c0h,080h,000h,000h,00eh,0ffh,0ffh,007h,000h,095h,01fh,080h	; 85b6  ................
	defb 000h,000h,001h,003h,00fh,0f8h,080h,07ch,0ffh,0ffh,0efh,0c7h,003h,003h,001h,000h	; 85c6  .......|........
	defb 000h,080h,0c0h,003h,0e0h,082h,0c0h,038h,003h,01eh,002h,03ch,002h,0ffh,006h,000h	; 85d6  .......8...<....
	defb 002h,0ffh,005h,000h,084h,006h,0ffh,0ffh,00eh,007h,007h,085h,000h,080h,0c0h,0e0h	; 85e6  ................
	defb 0e0h,003h,0c0h,081h,001h,005h,000h,084h,010h,01fh,083h,0c1h,003h,0e1h,093h,060h	; 85f6  ...............`
	defb 000h,0ffh,000h,080h,0c0h,0c1h,0c1h,0c3h,003h,0ffh,0c0h,0f0h,0f0h,0e0h,0c0h,080h	; 8606  ................
	defb 006h,0ffh,005h,000h,002h,001h,089h,003h,078h,078h,0f0h,0f0h,0ffh,0ffh,0f0h,0f0h	; 8616  ........xx......
	defb 004h,000h,002h,0ffh,002h,001h,003h,000h,085h,0c0h,0e0h,0f0h,0f0h,0e0h,003h,000h	; 8626  ................
	defb 082h,0ffh,07fh,003h,000h,003h,007h,002h,0ffh,083h,007h,00fh,00fh,003h,0c0h,002h	; 8636  ................
	defb 0ffh,003h,0c0h,002h,000h,083h,00eh,0ffh,0ffh,003h,000h,089h,01fh,03eh,03ch,07ch	; 8646  .............><|
	defb 078h,038h,000h,000h,0ffh,004h,000h,084h,0ffh,07fh,000h,0ffh,003h,000h,098h,003h	; 8656  x8..............
	defb 0ffh,0ffh,01fh,0ffh,00fh,00eh,00ch,018h,090h,0c0h,0c0h,003h,007h,007h,00eh,00eh	; 8666  ................
	defb 01ch,038h,060h,0f0h,0f0h,0ffh,0ffh,004h,0f0h,002h,001h,002h,0ffh,004h,001h,008h	; 8676  .8`.............
	defb 0e0h,002h,00fh,003h,01fh,002h,03eh,08bh,07ch,0e0h,0e0h,0f0h,070h,078h,03ch,03eh	; 8686  ......>.|...px<>
	defb 01fh,000h,000h,004h,001h,002h,0ffh,082h,03eh,078h,004h,0e0h,004h,0ffh,005h,0f0h	; 8696  ........>x......
	defb 083h,070h,0ffh,0ffh,003h,001h,083h,007h,003h,001h,007h,0e0h,081h,0c0h,003h,000h	; 86a6  .p..............
	defb 09dh,001h,003h,007h,01eh,0f0h,07ch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h,01fh,00fh	; 86b6  ......|.........
	defb 00fh,007h,003h,001h,000h,000h,080h,0c0h,0f0h,0fch,0feh,0ffh,0ffh,03eh,005h,001h	; 86c6  .............>..
	defb 088h,00fh,003h,001h,000h,000h,038h,07ch,07ch,006h,0feh,003h,07ch,004h,038h,004h	; 86d6  ......8||...|.8.
	defb 010h,003h,000h,081h,038h,003h,07ch,081h,038h,004h,000h,002h,080h,004h,000h,000h	; 86e6  ....8.|.8.......

; ----------------------------------------------------------------------
; DATOS rachas_86F6: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x0000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8281 (p08:80D7);
;   lo leen p08:80AC (43 bytes)
;   0x86f6..0x8721  (43 bytes)
DATA_rachas_86F6:
	defb 040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h	; 86f6  @.@.@.@.@.@.@.@.
	defb 040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h	; 8706  @.@.@.@.@.@.@.@.
	defb 040h,0f0h,040h,0f0h,040h,0f0h,040h,0f0h,010h,0f0h,000h	; 8716  @.@.@.@....

; ----------------------------------------------------------------------
; DATOS rachas_8721: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x2000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8288 (p08:80D7);
;   lo leen p08:80AC (853 bytes)
;   0x8721..0x8a76  (853 bytes)
DATA_rachas_8721:
	defb 002h,000h,088h,001h,000h,02eh,0fbh,0e4h,060h,00ch,0f0h,003h,000h,083h,001h,006h	; 8721  ........`.......
	defb 03ch,00bh,000h,08dh,00dh,033h,0ffh,0beh,010h,008h,060h,000h,004h,018h,002h,046h	; 8731  <....3....`....F
	defb 0c0h,004h,000h,090h,006h,007h,03ah,000h,030h,044h,000h,0ffh,0feh,0e0h,0fch,0eah	; 8741  ......:.0D......
	defb 0feh,0fch,0f8h,0f8h,00ch,0f0h,002h,0ffh,016h,07fh,003h,0ffh,085h,0feh,0ffh,0fdh	; 8751  ................
	defb 0ffh,0feh,003h,0ffh,085h,0bfh,06fh,01fh,02bh,00fh,003h,0ffh,084h,060h,00fh,01fh	; 8761  ......o.+....`..
	defb 00fh,004h,0ffh,09dh,07fh,03fh,0bfh,0ffh,0ffh,0feh,0feh,0f8h,07eh,0beh,03ch,079h	; 8771  .....?......~.<y
	defb 03fh,06bh,075h,007h,067h,067h,0e7h,08fh,0ffh,01ch,03ch,01ch,03fh,03fh,01ch,03fh	; 8781  ?ku.gg....<.??.?
	defb 01fh,004h,0e7h,09fh,0c7h,00fh,0ffh,0ffh,01eh,03ch,059h,03fh,05fh,07fh,039h,03ch	; 8791  .........<Y?_.9<
	defb 06bh,035h,09fh,0cfh,0e7h,0ffh,0e7h,0e7h,07fh,058h,0b8h,0dfh,07fh,03fh,07fh,01fh	; 87a1  k5.......X...?..
	defb 0c7h,00fh,01fh,005h,0ffh,0edh,02fh,01bh,005h,080h,0f0h,0fch,0ffh,0ffh,0c0h,0c0h	; 87b1  ....../.........
	defb 0e0h,0e0h,0f0h,0f0h,0d0h,0f0h,080h,0b0h,0bch,03fh,07fh,07fh,0ffh,0d7h,0f0h,0c0h	; 87c1  .........?......
	defb 0ffh,0fbh,0fah,0feh,0edh,09bh,0e2h,0d0h,0d3h,0d1h,093h,0b3h,0b1h,0b5h,077h,063h	; 87d1  ..............wc
	defb 067h,067h,0e7h,0e3h,0e3h,0cdh,0cfh,087h,013h,09fh,08fh,0afh,033h,00fh,04ch,0b2h	; 87e1  gg..........3.L.
	defb 09ch,032h,00eh,0bch,0fch,0b9h,079h,0f3h,063h,073h,0f3h,073h,0f3h,073h,0f3h,0bbh	; 87f1  .2....y.cs.s.s..
	defb 0f9h,0b0h,0e4h,0bch,0f2h,0b6h,0cfh,0efh,0f7h,0d3h,0deh,0efh,0efh,0f3h,01fh,03fh	; 8801  ...............?
	defb 03fh,07fh,07fh,000h,003h,00ch,000h,005h,000h,00bh,033h,0eeh,09eh,03ch,0ffh,05fh	; 8811  ?.........3..<._
	defb 0e7h,013h,003h,005h,001h,0abh,002h,00dh,033h,00ch,060h,007h,000h,003h,016h,0ffh	; 8821  ........3.`.....
	defb 07fh,0bfh,0dfh,0f7h,00fh,01fh,03fh,07fh,0ffh,005h,0f8h,0e7h,0f0h,0a8h,080h,0a0h	; 8831  ......?.........
	defb 001h,003h,007h,00fh,01fh,03fh,07eh,01ch,003h,003h,006h,006h,060h,080h,003h,00fh	; 8841  .....?~.....`...
	defb 03fh,003h,0ffh,098h,07fh,0ffh,0fah,000h,04bh,0e7h,0f7h,0f7h,005h,002h,080h,0e0h	; 8851  ?.......K.......
	defb 0f0h,0f8h,0fch,0feh,03fh,09fh,00eh,0e0h,038h,0d8h,06ch,0ach,003h,0ffh,0c1h,05dh	; 8861  ....?...8.l....]
	defb 0b7h,00ah,001h,080h,0beh,03fh,0bfh,05fh,0bfh,07fh,003h,0fch,003h,0a0h,0bch,09fh	; 8871  .....?._........
	defb 09fh,0cfh,0c3h,0e0h,0fch,0ffh,0feh,070h,007h,07bh,07bh,03fh,07fh,0f0h,007h,007h	; 8881  .......p.{{?....
	defb 097h,09fh,0c9h,0edh,0d0h,0f0h,0d0h,0e8h,0d8h,0b8h,0f0h,0cch,03ch,07ch,07ch,0bch	; 8891  ............<||.
	defb 0dch,0ceh,0eeh,0e6h,0f8h,01fh,041h,068h,06ch,0fch,0ddh,0fbh,08fh,007h,001h,0ffh	; 88a1  ......Ahl.......
	defb 004h,0dfh,0a4h,0feh,0f5h,0ach,0d0h,080h,001h,003h,007h,05fh,02ah,003h,040h,0e0h	; 88b1  ..........._*.@.
	defb 0b0h,0b8h,0fch,08fh,038h,003h,0fch,086h,07bh,0cdh,0b5h,0feh,003h,0f8h,0e7h,0ech	; 88c1  ....8...{.......
	defb 05bh,016h,015h,006h,006h,003h,003h,004h,020h,0cbh,0b5h,0cdh,07bh,086h,0fch,001h	; 88d1  [....... ...{...
	defb 087h,07fh,055h,056h,05bh,0ech,0e7h,0f0h,0fch,01fh,0ach,06ch,0d8h,038h,0e0h,000h	; 88e1  ..UV[......l.8..
	defb 020h,0c0h,01fh,08fh,0cfh,0efh,05fh,071h,03eh,00fh,01fh,0beh,0feh,0feh,01fh,0f1h	; 88f1   ....._q>.......
	defb 00fh,0feh,000h,020h,060h,0e0h,040h,0c0h,080h,000h,0f8h,001h,00fh,0bfh,0a7h,0beh	; 8901  ... `.@.........
	defb 0b8h,000h,06fh,0eeh,0a0h,07dh,0fdh,0fch,07ch,07dh,0f4h,016h,0c2h,0afh,02fh,0cfh	; 8911  ..o..}..|}..../.
	defb 02fh,0efh,064h,06eh,06eh,003h,06ah,085h,04bh,074h,0e9h,0ddh,0ddh,003h,0d5h,082h	; 8921  /.dnn.j.Kt......
	defb 0f5h,00bh,003h,06bh,005h,06ah,084h,0f5h,035h,035h,015h,004h,0d5h,002h,0ffh,0b9h	; 8931  ...k.j..55......
	defb 000h,0bbh,0bbh,000h,038h,0afh,0f0h,0f0h,000h,0eeh,0eeh,000h,00eh,0ebh,06bh,06ah	; 8941  ....8.........kj
	defb 000h,0fbh,0fbh,000h,003h,0fah,0f5h,015h,000h,0beh,0beh,000h,081h,0feh,07fh,07fh	; 8951  ................
	defb 000h,0efh,0efh,000h,0e0h,0bfh,0fdh,0feh,000h,076h,076h,000h,038h,0afh,038h,038h	; 8961  .........vv.8.88
	defb 039h,0bah,03ah,01ah,040h,0c4h,00eh,00eh,0ceh,005h,02eh,002h,003h,081h,073h,004h	; 8971  9.:.@.........s.
	defb 08bh,084h,000h,080h,080h,09ch,004h,0a2h,084h,000h,0e0h,0e0h,0e7h,004h,0e8h,084h	; 8981  ................
	defb 000h,038h,038h,039h,004h,0bah,08dh,0a0h,0f4h,0f8h,06ch,0ech,07ch,07dh,0a2h,0eah	; 8991  .889......l.|}..
	defb 02ch,028h,0e9h,0e8h,004h,029h,08ah,03fh,0c0h,03fh,0bfh,0bdh,0bah,0bdh,0bdh,0ffh	; 89a1  ,(...).?.?......
	defb 000h,003h,0ffh,0a6h,07fh,0ffh,0ffh,0feh,001h,0ffh,0ffh,0f7h,0ebh,0f7h,0f7h,005h	; 89b1  ................
	defb 00bh,01fh,017h,03fh,01eh,032h,06dh,0ffh,080h,0c0h,0a0h,0c0h,0f0h,0a0h,050h,07ah	; 89c1  ...?.2m.......Pz
	defb 029h,0a9h,0fbh,076h,00eh,09eh,07dh,029h,029h,069h,004h,029h,082h,069h,0beh,004h	; 89d1  )..v..}))i.).i..
	defb 0bdh,0b4h,0b9h,0b8h,0b0h,000h,0ffh,000h,0ffh,036h,008h,000h,0c0h,00fh,0f7h,017h	; 89e1  .........6......
	defb 057h,017h,017h,003h,01bh,024h,056h,062h,028h,030h,010h,003h,00fh,0adh,0f2h,066h	; 89f1  W....$Vb(0.....f
	defb 00ch,060h,060h,0d0h,000h,009h,000h,07fh,0ffh,048h,0a2h,049h,0a4h,0b0h,002h,0fah	; 8a01  .``......H.I....
	defb 0fah,060h,090h,044h,090h,0c0h,003h,0dfh,0d9h,020h,008h,022h,032h,0dbh,058h,09ah	; 8a11  .`.D..... ."2.X.
	defb 0dbh,002h,040h,004h,000h,0aah,0aah,000h,000h,089h,04dh,0d8h,092h,0aah,0aah,000h	; 8a21  ..@.......M.....
	defb 002h,006h,083h,0b2h,090h,080h,080h,001h,009h,008h,018h,000h,000h,030h,080h,082h	; 8a31  .............0..
	defb 042h,0c4h,081h,082h,023h,010h,090h,000h,020h,070h,020h,001h,001h,08ah,008h,010h	; 8a41  B...#... p .....
	defb 010h,038h,030h,010h,000h,030h,038h,028h,018h,010h,000h,001h,003h,008h,008h,00ch	; 8a51  .80..08(........
	defb 014h,01ch,00ch,088h,040h,021h,050h,030h,030h,020h,000h,004h,00ah,020h,050h,060h	; 8a61  ....@!P00 ... P`
	defb 020h,020h,003h,000h,000h	; 8a71

; ----------------------------------------------------------------------
; DATOS rachas_8A76: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x0000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8288 (p08:80D7);
;   lo leen p08:80AC (487 bytes)
;   0x8a76..0x8c5d  (487 bytes)
DATA_rachas_8A76:
	defb 033h,0f7h,002h,070h,081h,0f7h,07fh,070h,00eh,070h,014h,050h,003h,054h,081h,044h	; 8a76  3..p...p.p.P.T.D
	defb 042h,040h,01eh,054h,00ah,040h,083h,054h,040h,040h,004h,070h,008h,040h,086h,050h	; 8a86  B@.T.@.T@@.p.@.P
	defb 070h,070h,050h,0c0h,0c0h,008h,040h,088h,054h,040h,040h,050h,050h,040h,070h,070h	; 8a96  ppP...@.T@@PP@pp
	defb 009h,050h,085h,070h,050h,070h,070h,050h,007h,070h,002h,050h,003h,054h,085h,050h	; 8aa6  .P.pPppP.p.P.T.P
	defb 054h,050h,040h,0b0h,009h,040h,002h,050h,002h,040h,084h,050h,040h,050h,050h,003h	; 8ab6  TP@..@.P.@.P@PP.
	defb 040h,007h,050h,002h,040h,081h,050h,003h,040h,003h,050h,086h,040h,050h,050h,054h	; 8ac6  @.P.@.P.@.P.@PPT
	defb 050h,050h,004h,040h,081h,050h,003h,054h,005h,040h,005h,070h,003h,040h,003h,070h	; 8ad6  PP.@.P.T.@.p.@.p
	defb 007h,050h,085h,090h,070h,050h,070h,070h,003h,050h,08ah,090h,070h,050h,070h,070h	; 8ae6  .P..pPpp.P..pPpp
	defb 050h,070h,050h,070h,070h,004h,080h,082h,070h,050h,003h,070h,002h,090h,083h,0a0h	; 8af6  PpPpp...pP.p....
	defb 070h,050h,003h,070h,002h,090h,083h,0a9h,070h,050h,004h,070h,083h,090h,0a0h,0a0h	; 8b06  pP.p....pP.p....
	defb 004h,0b0h,002h,090h,082h,0b0h,0a0h,004h,0b0h,002h,090h,006h,0b0h,003h,090h,081h	; 8b16  ................
	defb 0b0h,005h,050h,002h,040h,093h,090h,050h,080h,090h,050h,080h,090h,080h,090h,050h	; 8b26  ..P.@..P..P....P
	defb 0a0h,090h,050h,080h,090h,080h,080h,090h,090h,006h,080h,002h,090h,005h,080h,002h	; 8b36  ..P.............
	defb 090h,002h,080h,089h,090h,080h,080h,060h,090h,090h,080h,080h,070h,003h,080h,003h	; 8b46  .......`....p...
	defb 070h,085h,090h,050h,080h,080h,090h,003h,070h,085h,090h,050h,080h,080h,090h,003h	; 8b56  p..P....p..P....
	defb 060h,085h,090h,050h,080h,080h,090h,003h,060h,085h,090h,050h,080h,080h,098h,003h	; 8b66  `..P....`..P....
	defb 070h,085h,090h,050h,080h,080h,090h,003h,070h,088h,090h,050h,080h,080h,090h,080h	; 8b76  p..P....p..P....
	defb 080h,090h,003h,080h,002h,020h,002h,080h,081h,090h,007h,080h,081h,090h,007h,080h	; 8b86  ..... ..........
	defb 081h,090h,007h,080h,081h,090h,007h,080h,081h,090h,005h,080h,002h,0c0h,002h,020h	; 8b96  ...............
	defb 003h,0c0h,086h,020h,080h,080h,090h,050h,080h,003h,090h,002h,0e0h,084h,050h,0e0h	; 8ba6  ... ...P......P.
	defb 0e0h,0a0h,004h,0e0h,084h,050h,0e0h,0e0h,0fah,004h,0e0h,092h,050h,0e0h,0e0h,0a0h	; 8bb6  .....P......P...
	defb 0e0h,0e0h,020h,0c0h,020h,0c0h,0c0h,020h,020h,0c0h,000h,020h,0c0h,020h,003h,0c0h	; 8bc6  .. . ..  .. . ..
	defb 003h,020h,002h,0c0h,081h,020h,003h,0c0h,002h,090h,083h,080h,090h,090h,003h,080h	; 8bd6  . ... ..........
	defb 00bh,0e0h,004h,040h,009h,0e0h,08dh,0c0h,020h,020h,0c0h,020h,0c0h,040h,040h,020h	; 8be6  ...@....  . .@@
	defb 020h,0c0h,0c0h,060h,003h,090h,002h,080h,082h,0e0h,044h,004h,020h,084h,050h,0e0h	; 8bf6   ..`......D. .P.
	defb 0e0h,040h,004h,020h,084h,0e0h,040h,0e0h,040h,003h,0a0h,08bh,090h,0e0h,040h,0e0h	; 8c06  .@. ..@.@.....@.
	defb 040h,020h,0a0h,020h,020h,0e0h,050h,004h,0a0h,002h,090h,082h,0e0h,050h,003h,0a0h	; 8c16  @ .  .P......P..
	defb 003h,090h,084h,0e0h,050h,090h,0a0h,006h,090h,081h,0a0h,003h,090h,08fh,0a0h,090h	; 8c26  ....P...........
	defb 0a0h,090h,0a0h,0a0h,090h,090h,040h,050h,090h,090h,0a0h,090h,0a0h,003h,090h,002h	; 8c36  ......@P........
	defb 0a0h,006h,090h,002h,0a0h,082h,090h,0a0h,005h,090h,002h,0a0h,003h,090h,085h,0a0h	; 8c46  ................
	defb 090h,0a0h,090h,0a0h,005h,090h,000h	; 8c56

; ----------------------------------------------------------------------
; DATOS rachas_8C5D: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x2000 + 8 x caracter desde el 1, ficha 0 de la lista 0x828F (p08:80D7);
;   lo leen p08:80AC (809 bytes)
;   0x8c5d..0x8f86  (809 bytes)
DATA_rachas_8C5D:
	defb 093h,001h,007h,001h,001h,006h,000h,000h,003h,028h,0ffh,02ah,0a0h,03fh,000h,088h	; 8c5d  .........(.*.?..
	defb 07fh,005h,001h,001h,005h,000h,002h,022h,084h,07fh,000h,000h,020h,003h,000h,084h	; 8c6d  .......".... ...
	defb 007h,000h,000h,007h,003h,000h,097h,0feh,044h,028h,0feh,082h,0feh,000h,0a8h,007h	; 8c7d  ........D(......
	defb 001h,006h,000h,003h,002h,003h,000h,0ffh,024h,0fbh,0f8h,0feh,002h,0feh,005h,000h	; 8c8d  ........$.......
	defb 002h,001h,09ch,007h,003h,000h,020h,000h,000h,014h,03fh,0c8h,07fh,005h,001h,001h	; 8c9d  ...... ...?.....
	defb 000h,000h,007h,000h,000h,0a4h,03fh,03fh,000h,020h,0ffh,021h,021h,041h,09eh,009h	; 8cad  ......??. .!!A..
	defb 000h,08dh,040h,004h,048h,010h,000h,040h,040h,020h,008h,000h,000h,004h,004h,003h	; 8cbd  ..@.H..@@ ......
	defb 000h,08ah,010h,008h,000h,008h,080h,010h,010h,000h,008h,002h,003h,000h,0a2h,002h	; 8ccd  ................
	defb 000h,000h,050h,090h,000h,040h,004h,010h,040h,000h,004h,080h,000h,040h,020h,020h	; 8cdd  ..P..@..@....@
	defb 092h,008h,002h,000h,022h,012h,001h,000h,020h,000h,040h,080h,000h,020h,000h,000h	; 8ced  ...."... .@.. ..
	defb 007h,004h,000h,082h,0feh,001h,006h,000h,087h,03fh,028h,0b7h,0b7h,037h,036h,034h	; 8cfd  .........?(..764
	defb 003h,036h,003h,037h,081h,036h,003h,037h,09ah,036h,037h,0b7h,0b7h,037h,037h,017h	; 8d0d  .6.7.6.7.67..77.
	defb 017h,007h,0ffh,07fh,003h,0f7h,097h,097h,0f7h,0c7h,0ffh,053h,069h,017h,057h,05fh	; 8d1d  ...........Si.W_
	defb 05fh,0bfh,0ffh,003h,07fh,084h,07bh,077h,08fh,0ffh,007h,000h,081h,0c0h,006h,000h	; 8d2d  _.....{w........
	defb 0d2h,007h,07fh,001h,007h,00fh,01eh,01fh,03eh,01bh,05fh,0efh,097h,067h,0d7h,02eh	; 8d3d  ........>._..g..
	defb 0eeh,05fh,0bfh,077h,0f4h,0f4h,0f8h,0fch,0f3h,00bh,0ech,097h,09fh,0e0h,01dh,0deh	; 8d4d  ._.w............
	defb 0e0h,003h,00dh,000h,0ddh,03bh,0c0h,0c0h,0f8h,0ffh,047h,076h,0b9h,0c7h,03fh,003h	; 8d5d  ..........Gv..?.
	defb 03fh,0feh,0f1h,0fah,0fdh,0feh,0ffh,07fh,03fh,01fh,007h,07fh,03fh,07fh,0f6h,0dch	; 8d6d  ?.......?...?...
	defb 030h,060h,0c0h,0ffh,01fh,03ch,040h,0ffh,0f3h,0fbh,0f8h,0f8h,075h,0bfh,01fh,078h	; 8d7d  0`...<@.....u..x
	defb 0fch,002h,0cfh,006h,000h,0c6h,0f8h,007h,0feh,0f1h,08fh,07ch,0c3h,03fh,0c0h,09fh	; 8d8d  ...........|.?..
	defb 04fh,002h,017h,0ffh,030h,085h,02eh,003h,0c0h,0e0h,0e0h,0c8h,0e0h,0f4h,0e0h,0f2h	; 8d9d  O...0...........
	defb 04eh,01ah,08bh,03eh,098h,033h,074h,0e3h,00fh,0ffh,03ch,012h,060h,081h,06bh,0cbh	; 8dad  N..>.3t...<.`.k.
	defb 0e1h,0c8h,01fh,020h,01fh,09bh,0cfh,0c0h,070h,070h,058h,058h,0a8h,0b0h,0d3h,0c7h	; 8dbd  ... ....ppXX....
	defb 000h,003h,00eh,03dh,05fh,0efh,074h,0b0h,01ah,014h,00dh,00dh,004h,001h,090h,0c0h	; 8dcd  ...=_.t.........
	defb 0deh,09fh,047h,0b1h,0c0h,001h,081h,0c8h,01ch,0ceh,0ffh,03fh,0e0h,0bfh,07fh,003h	; 8ddd  ..G........?....
	defb 000h,002h,048h,083h,044h,084h,084h,003h,000h,085h,040h,07ch,090h,015h,025h,003h	; 8ded  ..H.D.....@|..%.
	defb 000h,0b4h,080h,040h,028h,018h,038h,000h,000h,03ch,024h,044h,008h,008h,070h,000h	; 8dfd  ...@(.8..<$D..p.
	defb 004h,038h,008h,07eh,008h,030h,000h,004h,018h,060h,018h,004h,000h,010h,07eh,00ch	; 8e0d  .8.~.0...`....~.
	defb 040h,03ch,000h,042h,041h,051h,020h,000h,080h,0c0h,040h,080h,000h,008h,018h,03fh	; 8e1d  @<.BAQ ...@....?
	defb 018h,008h,000h,000h,080h,080h,003h,0c0h,004h,0e0h,08ah,010h,0f0h,0e7h,0cfh,0efh	; 8e2d  ................
	defb 06fh,007h,003h,008h,00fh,004h,000h,08ch,001h,00fh,03fh,07ch,077h,0ffh,0ffh,0f8h	; 8e3d  o.........?|w...
	defb 0c0h,0e9h,0fch,0feh,003h,000h,0a6h,00fh,0feh,0c2h,0f8h,01ch,0fch,0e0h,0c0h,080h	; 8e4d  ................
	defb 0fdh,0f0h,0fch,0ffh,080h,0c0h,07fh,076h,036h,01bh,004h,019h,004h,0c0h,0e0h,0e0h	; 8e5d  .......v6.......
	defb 080h,006h,00eh,018h,001h,080h,080h,090h,0e0h,002h,00fh,03fh,00fh,004h,01fh,007h	; 8e6d  ...........?....
	defb 03fh,004h,01fh,008h,0ffh,002h,0feh,086h,0fdh,0f9h,0fah,0feh,0fch,0fdh,005h,0ffh	; 8e7d  ?...............
	defb 083h,07fh,00fh,000h,005h,03dh,002h,019h,094h,098h,0ffh,07fh,03fh,01fh,01fh,08fh	; 8e8d  .....=......?...
	defb 087h,0c7h,047h,033h,039h,09ch,05eh,08fh,0cfh,083h,061h,09eh,01ch,005h,0ffh,09bh	; 8e9d  ..G39.^...a.....
	defb 0d9h,0feh,0ffh,0e9h,0feh,0fch,0c0h,0f0h,0a0h,018h,08eh,0e7h,0f1h,0f8h,0fch,0feh	; 8ead  ................
	defb 0e0h,0f8h,0feh,0ffh,07fh,03ch,098h,0c2h,0e7h,0e6h,0e0h,003h,0f0h,002h,0f8h,002h	; 8ebd  .....<..........
	defb 0ffh,08bh,099h,066h,066h,099h,0ffh,000h,080h,063h,08fh,03fh,07fh,003h,0ffh,0b1h	; 8ecd  ...ff....c.?....
	defb 07fh,01fh,083h,030h,001h,0d8h,0b4h,0d8h,036h,034h,061h,043h,003h,007h,007h,00fh	; 8edd  ...0....64aC....
	defb 0e6h,01fh,00eh,060h,007h,03fh,07fh,0e0h,0c0h,0ffh,0ffh,07fh,07fh,03fh,00eh,000h	; 8eed  ...`.?.......?..
	defb 0f0h,03fh,00fh,080h,0e0h,078h,03ch,09fh,0c4h,0f4h,0f8h,0fch,0dch,098h,070h,001h	; 8efd  .?...x<.......p.
	defb 000h,007h,0ffh,089h,000h,0ffh,0ffh,0f8h,0fch,0feh,0ffh,0ffh,000h,007h,07fh,0e8h	; 8f0d  ................
	defb 060h,0f0h,03ch,00eh,060h,07ch,07fh,07fh,00fh,007h,007h,003h,0e0h,0f0h,0fch,0ffh	; 8f1d  `.<.`|..........
	defb 0c0h,0e0h,030h,001h,01ch,00eh,01eh,002h,003h,018h,09fh,0dfh,0cfh,087h,007h,0e1h	; 8f2d  ..0.............
	defb 0e0h,00ch,0fch,0feh,0feh,001h,0feh,0ffh,081h,000h,070h,07eh,0bfh,00eh,0e5h,072h	; 8f3d  ..........p~...r
	defb 0e8h,0f4h,0f6h,077h,073h,07bh,07bh,03bh,000h,0c1h,0f0h,0fch,003h,007h,00eh,00eh	; 8f4d  ...ws{{.........
	defb 0f1h,00eh,0f1h,0f1h,0f8h,0fch,0c0h,000h,0e0h,0f0h,0f8h,0fch,07eh,08fh,0e7h,063h	; 8f5d  ............~..c
	defb 007h,0feh,0e0h,000h,007h,07fh,01eh,004h,087h,00bh,020h,0e0h,0c2h,01fh,00fh,006h	; 8f6d  .......... .....
	defb 0b0h,0d8h,04ch,064h,076h,036h,03eh,0c0h,000h	; 8f7d  ..Ldv6>..

; ----------------------------------------------------------------------
; DATOS rachas_8F86: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x0000 + 8 x caracter desde el 1, ficha 0 de la lista 0x828F (p08:80D7);
;   lo leen p08:80AC (317 bytes)
;   0x8f86..0x90c3  (317 bytes)
DATA_rachas_8F86:
	defb 068h,0f0h,040h,0e0h,006h,0f0h,049h,0a0h,014h,090h,081h,098h,006h,090h,081h,080h	; 8f86  h.@...I.........
	defb 009h,090h,002h,098h,004h,090h,002h,080h,002h,098h,008h,090h,002h,080h,083h,090h	; 8f96  ................
	defb 098h,098h,006h,090h,003h,0a9h,082h,090h,098h,006h,090h,003h,0a9h,081h,098h,007h	; 8fa6  ................
	defb 0a0h,093h,0a9h,090h,080h,080h,090h,080h,090h,0a9h,090h,098h,0a9h,090h,090h,0a9h	; 8fb6  ................
	defb 090h,090h,098h,0a0h,0a0h,00bh,090h,082h,0f0h,090h,003h,080h,08fh,098h,090h,0f0h	; 8fc6  ................
	defb 090h,080h,090h,080h,090h,0f0h,090h,080h,090h,090h,0a9h,0a0h,008h,090h,081h,080h	; 8fd6  ................
	defb 005h,090h,085h,060h,080h,090h,080h,080h,005h,090h,081h,0a0h,004h,090h,002h,0a0h	; 8fe6  ...`............
	defb 088h,080h,0a0h,0a0h,090h,090h,0a9h,090h,090h,045h,080h,002h,0a0h,006h,090h,083h	; 8ff6  .........E......
	defb 080h,0f0h,0f0h,004h,090h,002h,080h,082h,050h,070h,00bh,050h,002h,054h,081h,040h	; 9006  ........Pp.P.T.@
	defb 008h,050h,002h,040h,004h,054h,004h,040h,002h,054h,007h,040h,081h,050h,003h,040h	; 9016  .P.@.T.@.T.@.P.@
	defb 081h,0a0h,003h,090h,004h,040h,003h,020h,018h,0c0h,081h,0c2h,026h,0c0h,003h,020h	; 9026  .....@. ....&..
	defb 081h,0c2h,00ah,0c0h,002h,0c2h,005h,020h,009h,0c0h,002h,020h,002h,0c0h,081h,020h	; 9036  ....... ... ...
	defb 009h,0c0h,082h,0f0h,0a0h,003h,0c0h,003h,020h,00ah,0c0h,083h,0f0h,070h,050h,003h	; 9046  ........ ....pP.
	defb 040h,082h,0c0h,020h,005h,0c0h,082h,0c2h,020h,003h,0a0h,002h,0a9h,004h,090h,006h	; 9056  @.. .... .......
	defb 080h,002h,020h,003h,0c0h,004h,090h,003h,080h,01bh,0e0h,084h,0f0h,050h,020h,020h	; 9066  .. ..........P
	defb 006h,0c0h,006h,0e0h,084h,070h,0c0h,0e0h,0e0h,003h,070h,006h,0c0h,08ch,020h,070h	; 9076  .....p....p... p
	defb 020h,020h,0c0h,0c0h,0fch,0cah,0c0h,0a0h,020h,020h,003h,0c0h,084h,020h,0c0h,020h	; 9086    ......  ... .
	defb 020h,006h,0c0h,004h,020h,004h,0fch,082h,0c7h,0fch,003h,0c7h,084h,0c5h,0c0h,0c0h	; 9096   ... ...........
	defb 0c8h,003h,0c6h,004h,0c0h,002h,090h,090h,080h,0e0h,0e0h,0f0h,070h,050h,0e0h,0f0h	; 90a6  ............pP..
	defb 0e0h,0e9h,0f8h,080h,060h,060h,090h,090h,005h,080h,081h,0c8h,000h	; 90b6  ....``.......

; ----------------------------------------------------------------------
; DATOS rachas_90C3: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x2000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8296 (p08:80D7);
;   lo leen p08:80AC (634 bytes)
;   0x90c3..0x933d  (634 bytes)
DATA_rachas_90C3:
	defb 003h,000h,085h,07ch,0f7h,0a5h,04bh,0f8h,005h,000h,0bbh,080h,0c0h,003h,000h,000h	; 90c3  ...|..K.........
	defb 003h,007h,007h,003h,0f0h,0fch,000h,0fch,0f1h,0e7h,0cdh,08fh,09bh,01ah,000h,00fh	; 90d3  ................
	defb 0e0h,0f8h,0bch,0c0h,01fh,07fh,000h,080h,0e2h,001h,07ch,01eh,0ceh,0e7h,0abh,0fch	; 90e3  ..........|.....
	defb 07ch,09ch,0ech,07ch,029h,038h,007h,01fh,035h,003h,0f8h,0feh,00fh,027h,0c0h,0f0h	; 90f3  |..|)8..5....'..
	defb 0d8h,007h,01fh,03fh,03fh,02ah,003h,000h,085h,0c0h,0f0h,0f8h,0f9h,0fbh,003h,000h	; 9103  ...??*..........
	defb 085h,003h,007h,078h,0feh,0d4h,003h,000h,0a8h,0f0h,0fch,0beh,07fh,07bh,0c7h,09fh	; 9113  ...x.........{..
	defb 03fh,003h,0e0h,0fch,0feh,0bbh,0c7h,0efh,0cch,081h,007h,00fh,01fh,01fh,0feh,0c6h	; 9123  ?...............
	defb 001h,0f8h,0feh,0ffh,0ffh,0f6h,014h,008h,001h,00dh,03dh,039h,071h,061h,0f8h,0feh	; 9133  ..........=9qa..
	defb 08bh,005h,0feh,088h,020h,0c7h,0e7h,023h,0f6h,0f6h,0e4h,0e0h,003h,039h,0edh,079h	; 9143  .... ..#.....9.y
	defb 078h,078h,0fch,0fch,0c0h,08fh,03ch,07bh,077h,0a4h,033h,026h,015h,0cfh,002h,0f8h	; 9153  xx....<{w.3&....
	defb 0feh,01fh,07fh,0d1h,0d0h,068h,003h,0e0h,078h,07ch,03ch,0beh,003h,0fch,0dfh,06dh	; 9163  .....h..x|<....m
	defb 026h,070h,007h,018h,02fh,02dh,015h,096h,08bh,045h,080h,030h,041h,083h,07ch,0feh	; 9173  &p../-...E.0A.|.
	defb 004h,009h,031h,0ffh,01fh,03fh,03bh,037h,036h,0b6h,0adh,0adh,089h,00eh,019h,099h	; 9183  ..1..?.76.......
	defb 099h,07eh,0e7h,07eh,06bh,046h,063h,067h,04dh,01bh,016h,015h,0feh,03fh,079h,020h	; 9193  .~.~kFcgM....?y
	defb 0f6h,0beh,0f6h,0f4h,0cch,064h,0ffh,01fh,07fh,07eh,0fch,0f9h,0fch,078h,000h,007h	; 91a3  .....d...~...x..
	defb 0c3h,038h,0feh,001h,064h,06fh,06fh,02fh,087h,0e3h,078h,032h,006h,07fh,0c4h,0fch	; 91b3  .8..doo/..x2....
	defb 09eh,0beh,0beh,09fh,09fh,087h,0d3h,066h,0ceh,020h,070h,07ch,00fh,023h,020h,074h	; 91c3  .......f. p|.# t
	defb 07eh,000h,002h,041h,080h,0f0h,000h,048h,024h,0dbh,0f6h,0b0h,047h,0dfh,09fh,03fh	; 91d3  ~..A...H$...G..?
	defb 03fh,00dh,063h,000h,0f0h,0fch,0feh,0feh,0fdh,018h,040h,0e1h,067h,04fh,00fh,01fh	; 91e3  ?.c.......@.gO..
	defb 03fh,04dh,005h,0e0h,0fch,0feh,0ffh,0ffh,0bfh,069h,022h,007h,04fh,00fh,05fh,03bh	; 91f3  ?M.......i".O._.
	defb 016h,0f9h,0f3h,004h,0f7h,002h,0d7h,0ffh,0fbh,0fdh,0ffh,0feh,0dfh,0ddh,097h,094h	; 9203  ................
	defb 087h,087h,0cfh,0cfh,0c5h,0e3h,0e3h,0e1h,07bh,06fh,07dh,06fh,02fh,096h,084h,000h	; 9213  ........{o}o/...
	defb 0e4h,0b1h,0dbh,069h,0abh,0b2h,0a0h,00eh,07fh,03eh,080h,03eh,07fh,07fh,0ffh,06fh	; 9223  ...i.....>.>...o
	defb 002h,010h,0c4h,020h,098h,0c7h,0c0h,0e0h,07fh,07fh,083h,007h,007h,0feh,0e9h,0feh	; 9233  ... ............
	defb 0edh,0ebh,0d8h,086h,027h,07eh,07eh,030h,03fh,03fh,07bh,07fh,077h,075h,02dh,00bh	; 9243  ....'~~0??{.wu-.
	defb 0b7h,09bh,0c9h,0feh,0bbh,0bah,0eah,06ch,04eh,03dh,00bh,010h,00fh,03fh,03fh,07fh	; 9253  .......lN=...??.
	defb 0dbh,0b3h,0c1h,005h,083h,0e0h,0f2h,0fah,094h,014h,026h,026h,040h,0f7h,0ddh,0fbh	; 9263  ..........&&@...
	defb 0c1h,0ebh,0f2h,0a6h,0a6h,0f6h,072h,0d2h,03fh,07fh,07fh,022h,002h,059h,04dh,0eeh	; 9273  ......r.?..".YM.
	defb 0bfh,0dfh,0cfh,0efh,0efh,0e7h,0f7h,083h,0f6h,0c0h,0e0h,003h,0f0h,002h,0f8h,094h	; 9283  ................
	defb 0dch,0e8h,0f0h,0c0h,00fh,03fh,07fh,07fh,089h,0bfh,0feh,0bdh,07fh,077h,0feh,0b2h	; 9293  .....?.......w..
	defb 06ch,007h,01fh,03fh,003h,07fh,0bah,0ffh,0b7h,0e3h,0f9h,0fch,0fch,0feh,0feh,07eh	; 92a3  l..?...........~
	defb 0bah,066h,06ch,0cch,0d8h,0a0h,00fh,03fh,03fh,07fh,06eh,0ddh,0ddh,036h,094h,0e1h	; 92b3  .fl....??.n..6..
	defb 0f1h,0fch,0ech,0dch,080h,03fh,0b7h,066h,067h,0efh,06eh,066h,036h,014h,0c0h,0e0h	; 92c3  .....?.fg.nf6...
	defb 0f0h,0d0h,0d0h,0c0h,08fh,03fh,07fh,0e8h,08ah,06eh,07fh,07fh,03fh,0e0h,00fh,007h	; 92d3  .....?...n..?...
	defb 0f9h,003h,0f3h,0b1h,0d7h,0e7h,0aeh,0ceh,09dh,0fch,07ch,06ch,0feh,0b6h,0b7h,0bah	; 92e3  ..........|l....
	defb 0cdh,0f3h,0bfh,0feh,0bfh,056h,05bh,05bh,02dh,066h,020h,040h,040h,07eh,03ch,018h	; 92f3  .....V[[-f @@~<.
	defb 000h,010h,0feh,010h,008h,07fh,008h,004h,004h,000h,000h,008h,00fh,039h,004h,004h	; 9303  .............9..
	defb 000h,000h,002h,004h,004h,003h,002h,0a1h,004h,030h,070h,070h,060h,040h,000h,0c0h	; 9313  .........0pp`@..
	defb 0c0h,060h,070h,010h,003h,0c1h,040h,000h,001h,030h,020h,003h,004h,000h,000h,024h	; 9323  .`p...@..0 ....$
	defb 028h,000h,006h,00eh,008h,000h,060h,080h,000h,000h	; 9333  (.....`...

; ----------------------------------------------------------------------
; DATOS rachas_933D: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x0000 + 8 x caracter desde el 1, ficha 0 de la lista 0x8296 (p08:80D7);
;   lo leen p08:80AC (517 bytes)
;   0x933d..0x9542  (517 bytes)
DATA_rachas_933D:
	defb 004h,050h,003h,054h,081h,040h,006h,050h,082h,040h,0e0h,005h,050h,083h,040h,0e0h	; 933d  .P.T.@.P.@..P.@.
	defb 0e0h,004h,050h,005h,040h,082h,090h,050h,003h,040h,002h,030h,003h,090h,082h,0a0h	; 934d  ..P.@..P.@.0....
	defb 0c0h,003h,030h,083h,0a0h,090h,0b0h,003h,0a0h,083h,090h,0a0h,020h,003h,0c0h,08ch	; 935d  ..0......... ...
	defb 090h,080h,080h,083h,020h,020h,0c0h,050h,050h,040h,050h,040h,004h,050h,007h,040h	; 936d  ....  .PP@P@.P.@
	defb 085h,090h,080h,050h,050h,054h,007h,090h,081h,080h,004h,040h,003h,090h,086h,098h	; 937d  ...PPT.....@....
	defb 050h,050h,040h,050h,070h,003h,050h,084h,0e0h,050h,050h,070h,003h,050h,083h,054h	; 938d  PP@Pp.P..PPp.P.T
	defb 040h,040h,004h,0c0h,08dh,020h,0c0h,032h,020h,0c2h,0c0h,0c0h,0cah,0cah,0cbh,020h	; 939d  @@... .2 ......
	defb 0a0h,090h,003h,0a0h,002h,0b0h,004h,0a0h,084h,090h,0a0h,090h,090h,005h,030h,084h	; 93ad  ..............0.
	defb 020h,0a0h,090h,0a0h,004h,030h,086h,032h,020h,0c2h,040h,040h,080h,005h,0c0h,082h	; 93bd   ....0.2 .@@....
	defb 040h,090h,003h,098h,085h,080h,050h,050h,080h,090h,004h,080h,002h,050h,084h,098h	; 93cd  @.....PP.....P..
	defb 080h,020h,020h,003h,0a3h,096h,0a4h,050h,040h,040h,050h,040h,050h,040h,040h,054h	; 93dd  .  ....P@@P@P@@T
	defb 0a4h,0a4h,0a0h,090h,0a9h,0a6h,0b0h,0c0h,020h,0c0h,0c0h,020h,004h,0c0h,003h,0c2h	; 93ed  ........ .. ....
	defb 002h,0c0h,085h,020h,0c0h,0b0h,080h,000h,003h,070h,082h,050h,070h,003h,080h,081h	; 93fd  ... .....p.Pp...
	defb 0b0h,003h,070h,084h,075h,090h,0a0h,0a0h,005h,0b0h,002h,0c0h,002h,0cah,084h,0cbh	; 940d  ..p.u...........
	defb 0c0h,0c2h,0c2h,003h,0c0h,086h,020h,0c0h,0c0h,020h,0c0h,050h,003h,0e0h,002h,0a0h	; 941d  ...... .. .P....
	defb 082h,090h,0a0h,003h,050h,002h,0e0h,003h,050h,005h,0a0h,083h,0f0h,0e0h,0f0h,003h	; 942d  ....P...P.......
	defb 040h,082h,0a0h,0f0h,003h,0e0h,081h,0b0h,007h,090h,082h,020h,0c0h,005h,090h,083h	; 943d  @.......... ....
	defb 098h,0c0h,020h,012h,050h,004h,054h,081h,070h,007h,050h,08ah,020h,0c0h,0c0h,020h	; 944d  .. .P.T.p.P. ..
	defb 0c0h,0c0h,020h,020h,0c0h,020h,003h,0c0h,088h,020h,0c0h,080h,0a0h,0a0h,0c0h,050h	; 945d  ..  . ... .....P
	defb 050h,003h,040h,006h,050h,084h,040h,050h,0e0h,0e0h,003h,0feh,082h,0e0h,0f0h,004h	; 946d  P.@.P.@P........
	defb 0e0h,082h,0a0h,090h,003h,0a0h,005h,090h,083h,080h,090h,080h,003h,098h,002h,080h	; 947d  ................
	defb 083h,090h,080h,080h,004h,050h,081h,0e0h,006h,050h,002h,040h,083h,0e0h,050h,050h	; 948d  .....P...P.@..PP
	defb 005h,054h,003h,040h,084h,050h,040h,040h,050h,003h,040h,081h,050h,003h,080h,005h	; 949d  .T.@.P@@P.@.P...
	defb 098h,002h,080h,006h,090h,088h,085h,084h,084h,094h,084h,094h,090h,090h,003h,040h	; 94ad  ...............@
	defb 081h,0c0h,003h,020h,081h,0c2h,003h,0e0h,096h,0f0h,0e0h,0f0h,0e0h,0f0h,090h,090h	; 94bd  ... ............
	defb 0b0h,030h,030h,020h,020h,0c0h,090h,090h,0b0h,0b0h,030h,030h,020h,0c0h,090h,003h	; 94cd  .00  .....00 ...
	defb 080h,084h,090h,070h,050h,040h,003h,050h,081h,0e0h,003h,050h,086h,040h,050h,050h	; 94dd  ...pP@.P...P.@PP
	defb 0e0h,050h,0f0h,003h,0a2h,082h,040h,050h,003h,040h,002h,0a0h,08ah,020h,040h,050h	; 94ed  .P....@P.@... @P
	defb 040h,040h,0c0h,0c0h,0c2h,0c2h,098h,003h,090h,084h,0c9h,092h,092h,0c9h,004h,090h	; 94fd  @@..............
	defb 084h,060h,090h,060h,060h,003h,090h,082h,060h,090h,003h,060h,089h,0c2h,020h,0c0h	; 950d  .`.``...`..`.. .
	defb 020h,0c0h,0c0h,020h,0c0h,0d0h,003h,0fdh,004h,0d0h,020h,0f0h,081h,070h,004h,0f0h	; 951d   .. ...... ..p..
	defb 002h,070h,084h,0b0h,070h,0f0h,070h,003h,0f0h,084h,0b0h,0a0h,070h,070h,003h,0f0h	; 952d  .p..p.p.....pp..
	defb 083h,070h,0f0h,0f0h,000h	; 953d

; ----------------------------------------------------------------------
; DATOS rachas_9542: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x2000 + 8 x caracter desde el 1, ficha 0 de la lista 0x829D (p08:80D7);
;   lo leen p08:80AC (333 bytes)
;   0x9542..0x968f  (333 bytes)
DATA_rachas_9542:
	defb 002h,000h,081h,0ffh,003h,055h,09dh,00fh,018h,000h,000h,0ffh,00ah,02ch,0dah,0ffh	; 9542  .....U.......,..
	defb 088h,000h,000h,0ffh,058h,031h,063h,0a0h,041h,000h,000h,0ffh,00eh,0f3h,0f9h,009h	; 9552  ....X1c.A.......
	defb 098h,000h,000h,0ffh,003h,0aah,082h,0f0h,0b8h,003h,004h,0a0h,00ch,008h,008h,019h	; 9562  ................
	defb 01ah,00fh,038h,07ch,0f0h,074h,0bfh,07ch,0ffh,0ffh,010h,038h,036h,0ach,0ffh,092h	; 9572  ..8|.t.|...86...
	defb 0ffh,0ffh,040h,0d2h,0c0h,0deh,0ffh,060h,0dfh,0efh,0efh,0dfh,003h,0deh,0a1h,0eeh	; 9582  ..@....`........
	defb 06eh,0f2h,0f5h,0fah,079h,07ah,07bh,070h,072h,0a4h,040h,0a0h,050h,0f8h,080h,010h	; 9592  n...yz{pr.@.P...
	defb 0a0h,0fdh,06ah,039h,0f2h,009h,010h,031h,081h,050h,0ach,056h,0aah,0d7h,07bh,00fh	; 95a2  ..j9...1.P.V..{.
	defb 004h,020h,0f4h,030h,010h,010h,098h,0d8h,014h,032h,035h,020h,069h,060h,0ffh,0ffh	; 95b2  . .0.....25 i`..
	defb 07fh,0bfh,05fh,080h,002h,000h,0ffh,0ffh,072h,0f8h,0e6h,000h,020h,000h,0feh,0feh	; 95c2  .._.....r... ...
	defb 045h,01ah,067h,000h,004h,000h,07fh,07fh,050h,020h,0ffh,000h,044h,000h,0ffh,0ffh	; 95d2  E.g.....P ..D...
	defb 002h,005h,0ffh,000h,044h,000h,0ffh,0ffh,095h,02ah,0ffh,000h,044h,000h,0ffh,0ffh	; 95e2  ....D....*..D...
	defb 058h,08ch,02ch,004h,016h,006h,0ffh,0ffh,000h,000h,0ffh,024h,049h,0b6h,0ffh,088h	; 95f2  X.,........$I...
	defb 044h,0aah,055h,0aah,055h,000h,0ffh,0ffh,0dfh,0e0h,049h,000h,022h,000h,0ffh,0ffh	; 9602  D.U.U.....I."...
	defb 000h,000h,0ffh,000h,015h,021h,0fch,0f3h,000h,000h,0ffh,000h,0a8h,084h,037h,0cdh	; 9612  .....!........7.
	defb 000h,0ffh,000h,000h,0ffh,000h,0ffh,003h,000h,002h,05fh,081h,052h,003h,05ah,002h	; 9622  .........._.R.Z.
	defb 000h,002h,0fah,004h,0aah,094h,05fh,050h,05eh,0bch,0b3h,0beh,0bfh,0a0h,0fah,00ah	; 9632  ......_P^.......
	defb 07ah,00dh,0cdh,01dh,0fdh,005h,0a6h,0a0h,0a7h,0a7h,003h,0bfh,085h,000h,065h,005h	; 9642  z.............e.
	defb 0e5h,085h,003h,0fdh,003h,000h,003h,001h,0b3h,003h,002h,002h,0bfh,0a3h,0b1h,0b8h	; 9652  ................
	defb 0a0h,0beh,0a0h,0beh,0beh,0bfh,0bfh,000h,0bfh,0bfh,0a3h,0b1h,0b8h,0a0h,0beh,0a0h	; 9662  ................
	defb 0beh,0beh,0bfh,0bfh,000h,0feh,000h,000h,0feh,000h,0feh,000h,000h,0ffh,000h,0ffh	; 9672  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 9682  .............

; ----------------------------------------------------------------------
; DATOS rachas_968F: rachas (p08:8120, sin el 0x80 de destino) que van a
;   0x0000 + 8 x caracter desde el 1, ficha 0 de la lista 0x829D (p08:80D7);
;   lo leen p08:80AC (41 bytes)
;   0x968f..0x96b8  (41 bytes)
DATA_rachas_968F:
	defb 07fh,0b0h,03ch,0b0h,081h,0d0h,006h,0b0h,081h,0d0h,007h,0b0h,081h,0dbh,009h,0b0h	; 968f  ..<.............
	defb 081h,0c0h,007h,0b0h,081h,0c0h,003h,0b0h,008h,0a0h,030h,090h,008h,0b0h,00ah,080h	; 969f  ..........0.....
	defb 081h,060h,00ch,080h,081h,060h,018h,0a0h,000h	; 96af  .`...`...

; ----------------------------------------------------------------------
; DATOS rachas_96B8: rachas (p00:4F7F) a 0x3800 de la ficha 0 (p07:7EA6); lo
;   leen p07:7EA6 (110 bytes)
;   0x96b8..0x9726  (110 bytes)
DATA_rachas_96B8:
	defb 07fh,000h,00bh,000h,084h,00ch,074h,075h,076h,004h,000h,084h,008h,009h,00ah,00bh	; 96b8  ......tuv.......
	defb 014h,000h,084h,07dh,07eh,07fh,080h,004h,000h,084h,018h,019h,01ah,01bh,014h,000h	; 96c8  ...}~...........
	defb 084h,089h,08ah,08bh,08ch,004h,000h,084h,028h,029h,02ah,02bh,014h,000h,084h,01bh	; 96d8  ........()*+....
	defb 091h,092h,093h,005h,000h,083h,038h,039h,03ah,035h,000h,082h,077h,078h,005h,000h	; 96e8  ......89:5..wx..
	defb 084h,079h,07ah,07bh,07ch,014h,000h,084h,081h,082h,083h,084h,004h,000h,084h,085h	; 96f8  .yz{|...........
	defb 086h,087h,088h,015h,000h,082h,08dh,08eh,005h,000h,084h,00ch,08fh,090h,076h,014h	; 9708  ..............v.
	defb 000h,084h,094h,095h,096h,097h,005h,000h,082h,098h,093h,06bh,000h,000h	; 9718  ...........k..

; ----------------------------------------------------------------------
; DATOS rachas_9726: rachas (p00:4F7F) a 0x3800 de la ficha 1 (p07:7EA6); lo
;   leen p07:7EA6 (155 bytes)
;   0x9726..0x97c1  (155 bytes)
DATA_rachas_9726:
	defb 07fh,000h,00bh,000h,08ch,001h,008h,045h,046h,00ah,004h,001h,002h,005h,006h,003h	; 9726  .......EF.......
	defb 003h,014h,000h,08ch,002h,009h,047h,048h,00bh,006h,007h,039h,03ah,00eh,00fh,010h	; 9736  ......GH...9:...
	defb 014h,000h,08ch,003h,009h,049h,04ah,00ch,00dh,02ah,029h,031h,02eh,011h,012h,014h	; 9746  .....IJ..*)1....
	defb 000h,08ch,04bh,04ch,04dh,04eh,04fh,050h,02bh,03bh,03ch,02fh,013h,014h,014h,000h	; 9756  ..KLMNOP+.</....
	defb 08ch,051h,052h,053h,054h,055h,056h,03dh,03eh,03fh,040h,015h,016h,014h,000h,08ch	; 9766  .QRSTUV=>?@.....
	defb 057h,058h,059h,05ah,05bh,05ch,05dh,041h,042h,043h,017h,018h,014h,000h,08ch,05eh	; 9776  WXYZ[\]ABC.....^
	defb 05fh,060h,061h,062h,063h,02ch,032h,044h,01bh,019h,030h,014h,000h,08ch,064h,065h	; 9786  _`abc,2D..0...de
	defb 066h,067h,068h,024h,025h,01dh,020h,038h,026h,01ah,014h,000h,08ch,069h,06ah,06bh	; 9796  fgh$%. 8&....ijk
	defb 06ch,06dh,028h,01ch,01eh,021h,023h,027h,035h,014h,000h,08ch,06eh,06fh,070h,071h	; 97a6  lm(..!#'5...nopq
	defb 072h,037h,02dh,01fh,022h,033h,034h,036h,04ah,000h,000h	; 97b6  r7-."346J..

; ----------------------------------------------------------------------
; DATOS rachas_97C1: rachas (p00:4F7F) a 0x3800 de la ficha 2 (p07:7EA6); lo
;   leen p07:7EA6 (67 bytes)
;   0x97c1..0x9804  (67 bytes)
DATA_rachas_97C1:
	defb 07fh,000h,06bh,000h,08ch,001h,002h,003h,004h,000h,000h,005h,006h,007h,000h,000h	; 97c1  ..k.............
	defb 099h,014h,000h,08ch,010h,011h,012h,013h,000h,000h,014h,015h,016h,017h,000h,09ah	; 97d1  ................
	defb 014h,000h,08ch,020h,021h,022h,023h,000h,000h,024h,025h,026h,027h,000h,09bh,014h	; 97e1  ... !"#..$%&'...
	defb 000h,08ch,030h,031h,032h,033h,000h,000h,034h,035h,036h,037h,000h,09ch,07fh,000h	; 97f1  ..0123..4567....
	defb 02bh,000h,000h	; 9801

; ----------------------------------------------------------------------
; DATOS rachas_9804: rachas (p00:4F7F) a 0x3800 de la ficha 3 (p07:7EA6); lo
;   leen p07:7EA6 (66 bytes)
;   0x9804..0x9846  (66 bytes)
DATA_rachas_9804:
	defb 07fh,000h,06bh,000h,08ch,008h,009h,00ah,00bh,000h,000h,00ch,00dh,00eh,00fh,000h	; 9804  ..k.............
	defb 099h,014h,000h,08ch,018h,019h,01ah,01bh,000h,000h,01ch,01dh,01eh,01fh,000h,09ah	; 9814  ................
	defb 014h,000h,08ch,028h,029h,02ah,02bh,000h,000h,02ch,02dh,02eh,02fh,000h,09bh,015h	; 9824  ...()*+..,-./...
	defb 000h,08bh,038h,039h,03ah,000h,000h,03bh,03ch,03dh,03eh,000h,09ch,07fh,000h,02bh	; 9834  ..89:...<=>....+
	defb 000h,000h	; 9844

; ----------------------------------------------------------------------
; DATOS rachas_9846: rachas (p00:4F7F) a 0x3800 de la ficha 4 (p07:7EA6); lo
;   leen p07:7EA6 (67 bytes)
;   0x9846..0x9889  (67 bytes)
DATA_rachas_9846:
	defb 07fh,000h,06bh,000h,084h,001h,03fh,040h,041h,003h,000h,085h,042h,006h,043h,000h	; 9846  ..k...?@A...B.C.
	defb 099h,014h,000h,08ch,047h,048h,049h,04ah,000h,000h,04bh,04ch,04dh,04eh,000h,09ah	; 9856  ....GHIJ..KLMN..
	defb 014h,000h,084h,057h,058h,059h,05ah,003h,000h,085h,05bh,000h,05ch,000h,09bh,014h	; 9866  ...WXYZ...[.\...
	defb 000h,08ch,064h,065h,066h,067h,000h,000h,068h,069h,06ah,06bh,000h,09ch,07fh,000h	; 9876  ..defg..hijk....
	defb 02bh,000h,000h	; 9886

; ----------------------------------------------------------------------
; DATOS rachas_9889: rachas (p00:4F7F) a 0x3800 de la ficha 5 (p07:7EA6); lo
;   leen p07:7EA6 (150 bytes)
;   0x9889..0x991f  (150 bytes)
DATA_rachas_9889:
	defb 07fh,000h,00ch,000h,082h,036h,037h,003h,000h,086h,00eh,00fh,010h,000h,001h,002h	; 9889  .....67.........
	defb 016h,000h,08ah,038h,01fh,02ah,000h,011h,012h,013h,000h,003h,004h,014h,000h,08ch	; 9899  ...8.*..........
	defb 041h,043h,020h,02bh,02ch,02dh,01eh,014h,015h,039h,005h,006h,014h,000h,08ch,042h	; 98a9  AC +,-...9.....B
	defb 046h,02eh,02fh,030h,029h,031h,032h,03dh,03ah,007h,008h,014h,000h,08ch,044h,033h	; 98b9  F./0)12=:.....D3
	defb 028h,022h,023h,021h,034h,035h,03eh,03bh,009h,00ah,014h,000h,08ch,045h,047h,026h	; 98c9  ("#!45>......EG&
	defb 024h,025h,027h,065h,040h,03fh,03ch,00bh,00ch,014h,000h,08ch,058h,050h,052h,05bh	; 98d9  $%'e@?<.....XPR[
	defb 06ah,06bh,062h,063h,064h,017h,016h,00dh,014h,000h,08bh,048h,04ah,051h,04fh,053h	; 98e9  jkbcd......HJQOS
	defb 060h,06ch,066h,04eh,018h,01bh,015h,000h,08bh,049h,04bh,056h,067h,059h,057h,069h	; 98f9  `lfN.....IKVgYWi
	defb 04dh,054h,019h,01ch,015h,000h,08ch,061h,04ch,055h,068h,05ah,05ch,05dh,05dh,05eh	; 9909  MT.....aLUhZ\]]^
	defb 01ah,01dh,05fh,04ah,000h,000h	; 9919

; ----------------------------------------------------------------------
; DATOS rachas_991F: rachas (p00:4F7F) a 0x3800 de la ficha 6 (p07:7EA6); lo
;   leen p07:7EA6 (42 bytes)
;   0x991f..0x9949  (42 bytes)
DATA_rachas_991F:
	defb 07fh,000h,06fh,000h,085h,046h,09dh,000h,000h,099h,01ah,000h,086h,053h,054h,055h	; 991f  ..o..F.......STU
	defb 056h,000h,09ah,01ah,000h,086h,061h,062h,063h,000h,000h,09bh,01ah,000h,086h,070h	; 992f  V.....abc......p
	defb 071h,072h,073h,000h,09ch,07fh,000h,02eh,000h,000h	; 993f  qrs.......

; ----------------------------------------------------------------------
; DATOS rachas_9949: rachas (p00:4F7F) a 0x3800 de la ficha 7 (p07:7EA6); lo
;   leen p07:7EA6 (147 bytes)
;   0x9949..0x99dc  (147 bytes)
DATA_rachas_9949:
	defb 07fh,000h,00eh,000h,083h,04ah,000h,049h,003h,000h,081h,049h,016h,000h,087h,04ah	; 9949  .....J.I...I...J
	defb 000h,049h,04bh,000h,000h,049h,004h,000h,081h,04ah,014h,000h,084h,04bh,000h,000h	; 9959  .IK..I...J...K..
	defb 04ch,005h,000h,083h,049h,000h,04bh,014h,000h,08ch,04ch,049h,000h,000h,04dh,04eh	; 9969  L...I.K...LI..MN
	defb 04fh,050h,000h,000h,049h,04ch,014h,000h,08ch,001h,002h,003h,004h,005h,006h,007h	; 9979  OP..IL..........
	defb 008h,009h,00ah,00bh,00ch,014h,000h,08ch,00dh,00eh,00fh,010h,011h,012h,013h,014h	; 9989  ................
	defb 015h,016h,017h,018h,014h,000h,08ch,019h,01ah,01bh,01ch,01dh,01eh,01fh,020h,021h	; 9999  .............. !
	defb 022h,023h,024h,014h,000h,08ch,025h,026h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 99a9  "#$...%&'()*+,-.
	defb 02fh,030h,014h,000h,08ch,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 99b9  /0...123456789:.
	defb 03ch,014h,000h,08ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,047h,048h	; 99c9  <...=>?@ABCDEFGH
	defb 04ah,000h,000h	; 99d9

; ----------------------------------------------------------------------
; DATOS rachas_99DC: rachas (p00:4F7F) a 0x3800 de la ficha 8 (p07:7EA6); lo
;   leen p07:7EA6 (42 bytes)
;   0x99dc..0x9a06  (42 bytes)
DATA_rachas_99DC:
	defb 07fh,000h,06fh,000h,085h,044h,045h,000h,000h,099h,01ah,000h,086h,04fh,050h,051h	; 99dc  ..o..DE......OPQ
	defb 052h,000h,09ah,01ah,000h,086h,05dh,05eh,05fh,060h,000h,09bh,01ah,000h,086h,06ch	; 99ec  R.....]^_`.....l
	defb 06dh,06eh,06fh,000h,09ch,07fh,000h,02eh,000h,000h	; 99fc  mno.......

; ----------------------------------------------------------------------
; DATOS rachas_9A06: rachas (p00:4F7F) a 0x3800 de la ficha 9 (p07:7EA6); lo
;   leen p07:7EA6 (85 bytes)
;   0x9a06..0x9a5b  (85 bytes)
DATA_rachas_9A06:
	defb 07fh,000h,04bh,000h,08ch,024h,001h,018h,002h,01bh,01eh,01fh,01ch,003h,004h,005h	; 9a06  ..K..$..........
	defb 02bh,014h,000h,08ch,006h,007h,008h,009h,00ah,020h,021h,00bh,00ch,00dh,00eh,00fh	; 9a16  +........ !.....
	defb 014h,000h,08ch,010h,019h,011h,01ah,012h,022h,023h,013h,014h,015h,016h,017h,014h	; 9a26  ........"#......
	defb 000h,004h,029h,084h,02ah,025h,02ch,031h,004h,029h,014h,000h,004h,01dh,084h,028h	; 9a36  ..).*%,1.).....(
	defb 026h,02dh,02fh,004h,01dh,014h,000h,004h,030h,084h,032h,027h,02eh,033h,004h,030h	; 9a46  &-/.....0.2'.3.0
	defb 07fh,000h,00bh,000h,000h	; 9a56

; ======================================================================
; CODIGO 0x9a5b..0x9a8d  (50 bytes)
; ======================================================================


L_9A5B:
	xor a			;9a5b
	ld (0e320h),a		;9a5c   ; la pantalla de los 5: su paso (0xE320) y cual (0xE322) a 0
	ld (0e322h),a		;9a5f
	inc a			;9a62
	ld (0e321h),a		;9a63   ; 0xE321 = 1: en marcha
	ld hl,0e310h		;9a66   ; y 0xE310-0xE314 (sus alturas) a 0
	ld b,005h		;9a69
L_9A6B:
	ld (hl),000h		;9a6b
	inc hl			;9a6d
	djnz L_9A6B		;9a6e
	call L_9AE5		;9a70   ; sus rachas en 0x1800 y sus sprites
	call L_9A77		;9a73
	ret			;9a76
L_9A77:
	ld hl,0eb00h		;9a77   ; los 0x80 bytes de sprites de 0xEB00 fuera y los 0x58 de 0x9A8D
	ld b,080h		;9a7a
L_9A7C:
	ld (hl),0e0h		;9a7c
	inc hl			;9a7e
	djnz L_9A7C		;9a7f
	ld hl,09a8dh		;9a81
	ld de,0eb00h		;9a84   ; apunta a los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)
	ld bc,00058h		;9a87
	ldir		;9a8a
	ret			;9a8c

; ----------------------------------------------------------------------
; DATOS resto_9A8D: lo apuntan con el banco puesto p08:9A81 (0x9A8D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9A81 (88 bytes)
;   0x9a8d..0x9ae5  (88 bytes)
DATA_resto_9A8D:
	defb 057h,000h,000h,000h,057h,000h,000h,000h,057h,000h,000h,000h,057h,000h,000h,000h	; 9a8d  W...W...W...W...
	defb 057h,090h,020h,00fh,057h,090h,024h,004h,057h,060h,018h,007h,057h,060h,01ch,001h	; 9a9d  W. .W.$.W`..W`..
	defb 047h,000h,000h,000h,047h,000h,000h,000h,047h,000h,000h,000h,047h,000h,000h,000h	; 9aad  G...G...G...G...
	defb 047h,088h,010h,00bh,047h,088h,014h,001h,047h,068h,008h,00fh,047h,068h,00ch,001h	; 9abd  G...G...Gh..Gh..
	defb 038h,000h,000h,000h,038h,000h,000h,000h,038h,000h,000h,000h,038h,000h,000h,000h	; 9acd  8...8...8...8...
	defb 038h,078h,000h,009h,038h,078h,004h,00fh	; 9add  8x..8x..

; ======================================================================
; CODIGO 0x9ae5..0x9af7  (18 bytes)
; ======================================================================


L_9AE5:
	ld de,073ffh		;9ae5   ; las rachas de 0x73FF en 0x1800
	ld hl,01800h		;9ae8
	jp 04f7fh		;9aeb   ; rachas: descomprime las rachas de DE en la VRAM HL
L_9AEE:
	call L_9B8F		;9aee   ; sus sprites
	ld a,(0e320h)		;9af1   ; y segun su paso (0xE320):
	call 0408fh		;9af4   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_9AF7: 5 destinos del despachador p00:408F (call en p08:9AF4, el
;   indice en A): 9B01, 9B1C, 9B22, 9B2B, 9B3D; lo leen p08:9AF4 (10 bytes)
;   0x9af7..0x9b01  (10 bytes)
DATA_tabla_9AF7:
	defw 09b01h,09b1ch,09b22h,09b2bh,09b3dh	; 9af7

; ======================================================================
; CODIGO 0x9b01..0x9b6a  (105 bytes)
; ======================================================================


L_9B01:
	call L_9B76		;9b01   ; 0: sube el de 0xE322
	ret c			;9b04
	ld a,(0e322h)		;9b05
	and a			;9b08
	jr nz,L_9B11		;9b09
	ld a,002h		;9b0b
	ld (0e320h),a		;9b0d   ; el primero, sin letrero: el paso 2
	ret			;9b10
L_9B11:
	call 061e4h		;9b11   ; los demas: borra (p07:61E4) y su letrero
	call L_9B42		;9b14
L_9B17:
	ld hl,0e320h		;9b17   ; el paso siguiente (0xE320)
	inc (hl)			;9b1a
	ret			;9b1b
L_9B1C:
	call 0620fh		;9b1c   ; 1: la cortinilla aparece (p07:620F)
	ret nz			;9b1f
	jr L_9B17		;9b20
L_9B22:
	call L_9B5C		;9b22   ; 2: al llegar al tiempo (p08:9B5C), desaparece (p07:61F7)
	ret c			;9b25
	call 061f7h		;9b26
	jr L_9B17		;9b29
L_9B2B:
	call 06239h		;9b2b   ; 3: al acabar (p07:6239), el siguiente (0xE322 + 1); al quinto, el paso 4
	ret nz			;9b2e
	ld hl,0e322h		;9b2f
	inc (hl)			;9b32
	ld a,(hl)			;9b33
	cp 005h		;9b34
	jr z,L_9B17		;9b36
	xor a			;9b38
	ld (0e320h),a		;9b39   ; si no, otra vez el paso 0
	ret			;9b3c
L_9B3D:
	xor a			;9b3d
	ld (0e321h),a		;9b3e   ; 4: se acaba (0xE321 = 0)
	ret			;9b41
L_9B42:
	ld hl,03a00h		;9b42   ; 0x100 bytes de 0x3A00 a 0 y las rachas de 0x9DF4 + 2 x (0xE322 - 1)
	ld bc,00100h		;9b45
	xor a			;9b48
	call 00056h		;9b49   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0e322h)		;9b4c
	dec a			;9b4f
	ld de,09df4h		;9b50
	call 044ech		;9b53   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,03a00h		;9b56
	jp 04f7fh		;9b59   ; rachas: descomprime las rachas de DE en la VRAM HL
L_9B5C:
	ld a,(0e322h)		;9b5c   ; acarreo hasta que 0xE216 llegue a la palabra 0x9B6A + 2 x 0xE322
	ld de,09b6ah		;9b5f
	call 044ech		;9b62   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,(0e216h)		;9b65   ; lee la cuenta de interrupciones (16 bits)
	rst 20h			;9b68
	ret			;9b69

; ----------------------------------------------------------------------
; DATOS resto_9B6A: lo apuntan con el banco puesto p08:9B5F (0x9B6A); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9B5F (12 bytes)
;   0x9b6a..0x9b76  (12 bytes)
DATA_resto_9B6A:
	defb 030h,00ch,088h,00eh,0e0h,010h,038h,013h,008h,016h,060h,018h	; 9b6a  0.....8...`.

; ======================================================================
; CODIGO 0x9b76..0x9bce  (88 bytes)
; ======================================================================


L_9B76:
	ld a,(0e322h)		;9b76   ; cada 8 cuadros sube 0xE310 + 4 - 0xE322; acarreo hasta 0x10
	sub 004h		;9b79
	neg		;9b7b
	ld hl,0e310h		;9b7d
	call 04085h		;9b80   ; hl_mas_a: HL = HL + A
	ld a,(0e203h)		;9b83   ; lee la cuenta de cuadros del juego
	and 007h		;9b86
	scf			;9b88
	ret nz			;9b89
	inc (hl)			;9b8a
	ld a,(hl)			;9b8b
	cp 010h		;9b8c
	ret			;9b8e
L_9B8F:
	ld ix,0e310h		;9b8f   ; los 5 sprites (de dos en dos): la y de 0x9BCE menos su altura (0xE310-0xE314)
	ld hl,09bceh		;9b93
	ld de,0eb10h		;9b96
	ld b,002h		;9b99
	call L_9BBA		;9b9b
	ld de,0eb30h		;9b9e
	ld b,002h		;9ba1
	call L_9BBA		;9ba3
	ld de,0eb50h		;9ba6
	ld b,001h		;9ba9
	call L_9BBA		;9bab
	ld hl,0eb00h		;9bae   ; los 0x80 bytes de 0xEB00 a los atributos (0x3B00)
	ld de,03b00h		;9bb1
	ld bc,00080h		;9bb4
	jp 0005ch		;9bb7   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_9BBA:
	ld a,(hl)			;9bba   ; la y menos la altura en dos sprites seguidos (4 bytes cada uno)
	sub (ix+000h)		;9bbb
	ld (de),a			;9bbe
	inc ix		;9bbf   ; el siguiente de 0xE310 y de 0x9BCE
	inc hl			;9bc1
	inc de			;9bc2   ; 4 bytes mas alla, el otro sprite
	inc de			;9bc3
	inc de			;9bc4
	inc de			;9bc5
	ld (de),a			;9bc6
	inc de			;9bc7   ; y 4 mas, el par siguiente
	inc de			;9bc8
	inc de			;9bc9
	inc de			;9bca
	djnz L_9BBA		;9bcb
	ret			;9bcd

; ----------------------------------------------------------------------
; DATOS resto_9BCE: lo apuntan con el banco puesto p08:9B93 (0x9BCE); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9B93 (5 bytes)
;   0x9bce..0x9bd3  (5 bytes)
DATA_resto_9BCE:
	defb 057h,057h,047h,047h,038h	; 9bce

; ======================================================================
; CODIGO 0x9bd3..0x9c42  (111 bytes)
; ======================================================================


L_9BD3:
	push hl			;9bd3   ; al poner la pausa (p01:6823): 0xE3C0 y 0xE3C1 a 0 y las 8 teclas de 0xE3C2 borradas
	push bc			;9bd4
	ld hl,00000h		;9bd5
	ld (0e3c0h),hl		;9bd8
	ld hl,0e3c2h		;9bdb
	ld b,008h		;9bde
L_9BE0:
	ld (hl),000h		;9be0   ; 8 bytes a 0
	inc hl			;9be2
	djnz L_9BE0		;9be3
	pop bc			;9be5   ; y vuelve con HL y BC
	pop hl			;9be6
	ret			;9be7
L_9BE8:
	ld a,(0e26dh)		;9be8   ; en la pausa (p00:550C), las palabras: con una ya dicha (0xE26D), nada
	and a			;9beb
	ret nz			;9bec
	ld a,(0e400h)		;9bed   ; sin jugador, nada
	dec a			;9bf0
	ret m			;9bf1
	call L_9C98		;9bf2   ; la tecla pulsada (p08:9C98); sin tecla, o la misma que antes (0xE3C1), nada
	and a			;9bf5
	ret z			;9bf6
	ld hl,0e3c1h		;9bf7
	cp (hl)			;9bfa
	ret z			;9bfb
	ld (hl),a			;9bfc   ; la ultima (0xE3C1)
	ld c,a			;9bfd
	cp 00dh		;9bfe   ; 0x0D (RETURN): p08:9C12
	jr z,L_9C12		;9c00
	ld hl,0e3c0h		;9c02   ; si no, a la lista de 0xE3C2 (hasta 8; 0xE3C0 cuantas)
	ld a,(hl)			;9c05
	cp 008h		;9c06
	ret nc			;9c08
	inc (hl)			;9c09
	ld hl,0e3c2h		;9c0a
	call 04085h		;9c0d   ; hl_mas_a: HL = HL + A
	ld (hl),c			;9c10
	ret			;9c11
L_9C12:
	ld hl,L_9BD3		;9c12   ; al acabar, la lista se borra (p08:9BD3)
	push hl			;9c15
	ld bc,00600h		;9c16   ; contra las 6 palabras de 0x9C64: KONAMI, BUTAKO, TAKO18TH, PARO, ZENBU y KATAI
L_9C19:
	push bc			;9c19   ; cada palabra (C de 0 a 5)
	call L_9C24		;9c1a
	pop bc			;9c1d
	jr nc,L_9C39		;9c1e   ; la dice: p08:9C39
	inc c			;9c20   ; la siguiente
	djnz L_9C19		;9c21
	ret			;9c23
L_9C24:
	ld de,09c64h		;9c24   ; acarreo si la palabra C de 0x9C64 (acaba en 0x0D) no es la de 0xE3C2
	ld a,c			;9c27
	call 044ech		;9c28   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,0e3c2h		;9c2b
L_9C2E:
	ld a,(de)			;9c2e   ; letra a letra; al llegar a su 0x0D, la dice (sin acarreo)
	cp 00dh		;9c2f
	ret z			;9c31
	cp (hl)			;9c32   ; una distinta: acarreo
	inc de			;9c33
	inc hl			;9c34
	jr z,L_9C2E		;9c35
	scf			;9c37
	ret			;9c38
L_9C39:
	ld a,001h		;9c39   ; la dice: 0xE26D = 1 y lo suyo (tabla de detras)
	ld (0e26dh),a		;9c3b
	ld a,c			;9c3e
	call 0408fh		;9c3f   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_9C42: 6 destinos del despachador p00:408F (call en p08:9C3F, el
;   indice en A): 9C4E, 9C52, 9C56, 9C5A, 544F, 9C60; lo leen p08:9C3F (12
;   bytes)
;   0x9c42..0x9c4e  (12 bytes)
DATA_tabla_9C42:
	defw 09c4eh,09c52h,09c56h,09c5ah,0544fh,09c60h	; 9c42

; ======================================================================
; CODIGO 0x9c4e..0x9c64  (22 bytes)
; ======================================================================


L_9C4E:
	ld a,008h		;9c4e   ; KONAMI: el objeto de 0xE9E0 sale siempre con el valor 8 (0xE26E, p01:6A32)
	jr L_9C5C		;9c50
L_9C52:
	ld a,007h		;9c52   ; BUTAKO: con el 7
	jr L_9C5C		;9c54
L_9C56:
	ld a,006h		;9c56   ; TAKO18TH: con el 6
	jr L_9C5C		;9c58
L_9C5A:
	ld a,002h		;9c5a   ; PARO: con el 2
L_9C5C:
	ld (0e26eh),a		;9c5c
	ret			;9c5f
L_9C60:
	ld (0e26fh),a		;9c60   ; KATAI: 0xE26F = 5 (la barrera con 0x14 golpes, p00:540B); ZENBU va a p00:544F
	ret			;9c63

; ----------------------------------------------------------------------
; DATOS resto_9C64: lo apuntan con el banco puesto p08:9C24 (0x9C64); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9C24 (52 bytes)
;   0x9c64..0x9c98  (52 bytes)
DATA_resto_9C64:
	defb 070h,09ch,077h,09ch,07eh,09ch,087h,09ch,08ch,09ch,092h,09ch,04bh,04fh,04eh,041h	; 9c64  p.w.~.......KONA
	defb 04dh,049h,00dh,042h,055h,054h,041h,04bh,04fh,00dh,054h,041h,04bh,04fh,031h,038h	; 9c74  MI.BUTAKO.TAKO18
	defb 054h,048h,00dh,050h,041h,052h,04fh,00dh,05ah,045h,04eh,042h,055h,00dh,04bh,041h	; 9c84  TH.PARO.ZENBU.KA
	defb 054h,041h,049h,00dh	; 9c94

; ======================================================================
; CODIGO 0x9c98..0x9cc0  (40 bytes)
; ======================================================================


L_9C98:
	ld b,008h		;9c98   ; la tecla: SNSMAT de las filas 0 a 7; la primera con algo
	ld e,000h		;9c9a
L_9C9C:
	ld a,e			;9c9c
	call 00141h		;9c9d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;9ca0
	and a			;9ca1
	jr nz,L_9CAC		;9ca2
	inc e			;9ca4
	djnz L_9C9C		;9ca5
	xor a			;9ca7   ; ninguna: 0xE3C1 = 0
	ld (0e3c1h),a		;9ca8
	ret			;9cab
L_9CAC:
	ld b,a			;9cac   ; su codigo: el byte 0x9CC0 + 8 x fila + el primer bit pulsado (ASCII; 0x0D el RETURN)
	ld a,e			;9cad
	add a,a			;9cae
	add a,a			;9caf
	add a,a			;9cb0
	ld hl,09cc0h		;9cb1
	call 04085h		;9cb4   ; hl_mas_a: HL = HL + A
	ld a,b			;9cb7
L_9CB8:
	rra			;9cb8
	jr c,L_9CBE		;9cb9
	inc hl			;9cbb
	jr L_9CB8		;9cbc
L_9CBE:
	ld a,(hl)			;9cbe
	ret			;9cbf

; ----------------------------------------------------------------------
; DATOS resto_9CC0: lo apuntan con el banco puesto p08:9CB1 (0x9CC0); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9CB1 (72 bytes)
;   0x9cc0..0x9d08  (72 bytes)
DATA_resto_9CC0:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,05eh,009h,040h,05bh,03bh	; 9cc0  0123456789-^.@[.
	defb 03ah,05dh,02ch,02eh,02fh,05fh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 9cd0  :],./_ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 9ce0  KLMNOPQRSTUVWXYZ
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh	; 9cf0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9d00  ........

; ======================================================================
; CODIGO 0x9d08..0x9d11  (9 bytes)
; ======================================================================


L_9D08:
	call 0441dh		;9d08   ; el viaje al sitio secreto (con 0xE332, p01:6702), segun 0xE303:
	ld a,(0e303h)		;9d0b
	call 0408fh		;9d0e   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_9D11: 4 destinos del despachador p00:408F (call en p08:9D0E, el
;   indice en A): 9D19, 9D23, 9D4E, 9D58; lo leen p08:9D0E (8 bytes)
;   0x9d11..0x9d19  (8 bytes)
DATA_tabla_9D11:
	defw 09d19h,09d23h,09d4eh,09d58h	; 9d11  -> L_9D19 L_9D23 L_9D4E L_9D58

; ======================================================================
; CODIGO 0x9d19..0x9d3e  (37 bytes)
; ======================================================================


L_9D19:
	ld a,01eh		;9d19   ; 0: 0xE304 = 0x1E cuadros de espera
	ld (0e304h),a		;9d1b
L_9D1E:
	ld hl,0e303h		;9d1e   ; el paso siguiente (0xE303)
	inc (hl)			;9d21
	ret			;9d22
L_9D23:
	ld hl,0e304h		;9d23   ; 1: al acabar, los sprites desde 0xEB10 fuera (B = 0: 0x100 bytes)
	dec (hl)			;9d26
	ret nz			;9d27
	ld hl,0eb10h		;9d28
	ld bc,00070h		;9d2b
L_9D2E:
	ld (hl),0e0h		;9d2e
	inc hl			;9d30
	djnz L_9D2E		;9d31
	ld hl,09d3eh		;9d33   ; la lista de 0x9D3E desaparece y el sonido 0x51
	call empieza_lista3		;9d36   ; empieza_lista3: 0xE3F4 = HL (la lista de 3 bytes), 0xE3F1 = 0, 0xE3F0 = 2
	call 04391h		;9d39   ; sonido_51: pide el sonido 0x51
	jr L_9D1E		;9d3c

; ----------------------------------------------------------------------
; DATOS resto_9D3E: lo apuntan con el banco puesto p08:9D33 (0x9D3E); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p08:9D33 (16 bytes)
;   0x9d3e..0x9d4e  (16 bytes)
DATA_resto_9D3E:
	defb 001h,025h,007h,026h,01eh,006h,044h,03ch,007h,080h,040h,007h,0c0h,040h,007h,000h	; 9d3e  .%.&..D<..@..@..

; ======================================================================
; CODIGO 0x9d4e..0x9de5  (151 bytes)
; ======================================================================


L_9D4E:
	call L_816B		;9d4e   ; 2: hasta que acabe (p08:816B)
	ld a,(0e3f0h)		;9d51   ; lee el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)
	and a			;9d54
	ret nz			;9d55
	jr $-56		;9d56
L_9D58:
	ld hl,03800h		;9d58   ; 3: 0x2C0 bytes de la tabla de nombres a 0
	xor a			;9d5b
	ld bc,002c0h		;9d5c
	call 00056h		;9d5f   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0e332h		;9d62   ; la fase = 0xE332 (7, 8 o 9), 0xE332 y 0xE21B a 0, el scroll a 0 y a empezar (p00:5828)
	ld a,(hl)			;9d65
	ld (hl),000h		;9d66
	ld (0e241h),a		;9d68   ; guarda la fase (de 1 a 9)
	xor a			;9d6b
	ld (0e21bh),a		;9d6c
	ld h,a			;9d6f
	ld l,a			;9d70
	ld (0e243h),hl		;9d71   ; guarda la posicion del scroll (16 bits)
	jp 05828h		;9d74
L_9D77:
	ld a,(0e400h)		;9d77   ; cada cuadro: los sitios secretos, en las fases 1 a 6 con jugador
	dec a			;9d7a
	ret m			;9d7b
	ld a,(0e241h)		;9d7c   ; el byte 0x9DE5 + fase - 1: 1 en la fase 1, 2 en la 4, 3 en la 5; 0 las demas
	cp 007h		;9d7f
	ret nc			;9d81
	dec a			;9d82
	ld hl,09de5h		;9d83
	call 04085h		;9d86   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;9d89
	dec a			;9d8a
	ret m			;9d8b
	ld c,a			;9d8c   ; ya visitado (0xE270 + n - 1), nada
	ld hl,0e270h		;9d8d
	call 044fch		;9d90   ; byte_de_hl: A = el byte HL + A
	and a			;9d93
	ret nz			;9d94
	ld hl,09debh		;9d95   ; su sitio en 0x9DEB + 3 x (n - 1): el scroll (16 bits) y la y
	ld a,c			;9d98
	add a,a			;9d99
	add a,c			;9d9a
	call 04085h		;9d9b   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;9d9e
	inc hl			;9d9f
	ld d,(hl)			;9da0
	inc hl			;9da1
	ld c,(hl)			;9da2
	ld hl,(0e243h)		;9da3   ; en los 0x20 caracteres de scroll de pasado ese, su x en la pantalla
	ex de,hl			;9da6
	and a			;9da7
	sbc hl,de		;9da8
	ld de,00020h		;9daa
	add hl,de			;9dad
	ret nc			;9dae
	ld a,l			;9daf
	add a,a			;9db0
	add a,a			;9db1
	add a,a			;9db2
	ld b,a			;9db3
	ld a,(0e406h)		;9db4   ; el jugador a menos de 0x10 en x
	sub b			;9db7
	add a,010h		;9db8
	cp 020h		;9dba
	ret nc			;9dbc
	ld a,(0e404h)		;9dbd   ; y en y
	sub c			;9dc0
	add a,010h		;9dc1
	cp 020h		;9dc3
	ret nc			;9dc5
	xor a			;9dc6   ; 0xE303 = 0, 0xE332 = n + 6 (la fase 7, 8 o 9) y visitado (0xE26F + n = 1)
	ld (0e303h),a		;9dc7
	ld a,(0e241h)		;9dca   ; lee la fase (de 1 a 9)
	dec a			;9dcd
	ld hl,09de5h		;9dce
	call 04085h		;9dd1   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;9dd4
	ld c,a			;9dd5
	add a,006h		;9dd6
	ld (0e332h),a		;9dd8
	ld a,c			;9ddb
	ld hl,0e26fh		;9ddc
	call 04085h		;9ddf   ; hl_mas_a: HL = HL + A
	ld (hl),001h		;9de2
	ret			;9de4

; ----------------------------------------------------------------------
; DATOS resto_9DE5: lo apuntan con el banco puesto p08:9D83 (0x9DE5), p08:9DCE
;   (0x9DE5), p08:9D95 (0x9DEB), p08:9B50 (0x9DF4); el tamano es lo que hay
;   hasta lo siguiente, no sale de recorrerlo; lo leen p08:9D83, p08:9DCE,
;   p08:9D95, p08:9B50 (334 bytes)
;   0x9de5..0x9f33  (334 bytes)
DATA_resto_9DE5:
	defb 001h,000h,000h,002h,003h,000h,01ch,001h,090h,0f0h,000h,008h,05bh,001h,090h,0fch	; 9de5  ............[...
	defb 09dh,04ah,09eh,098h,09eh,0dch,09eh,006h,000h,08dh,05dh,044h,04bh,000h,07ah,073h	; 9df5  .J........]DK.zs
	defb 0b7h,073h,033h,034h,049h,05fh,026h,033h,000h,08dh,0b8h,0b9h,055h,058h,000h,08bh	; 9e05  .s34I_&3....UX..
	defb 0b1h,0bah,055h,058h,090h,03dh,044h,033h,000h,093h,04ch,045h,033h,038h,043h,033h	; 9e15  ..UX.=D3..LE38C3
	defb 041h,0aeh,041h,058h,000h,043h,065h,04bh,08eh,08fh,055h,044h,026h,02dh,000h,092h	; 9e25  A.AX.CeK..UD&-..
	defb 07ah,073h,0bbh,042h,060h,05fh,045h,04ah,0bch,02ch,0bdh,000h,069h,046h,033h,03dh	; 9e35  zs.B`_EJ.,..iF3=
	defb 062h,027h,028h,000h,000h,006h,000h,093h,044h,055h,05fh,068h,035h,027h,0beh,058h	; 9e45  b'(.....DU_h5'.X
	defb 05fh,053h,035h,027h,032h,063h,041h,0bfh,02bh,057h,027h,02dh,000h,08eh,06dh,06eh	; 9e55  _S5'2cA.+W'-..mn
	defb 067h,037h,000h,06dh,0c0h,067h,037h,0c1h,058h,049h,02bh,064h,032h,000h,092h,036h	; 9e65  g7.m.g7.XI+d2..6
	defb 05bh,04ah,0c2h,047h,037h,037h,063h,042h,060h,032h,000h,036h,03dh,053h,035h,057h	; 9e75  [J.G77cB`2.6=S5W
	defb 027h,02eh,000h,08ch,036h,05bh,04bh,000h,0d0h,0d1h,0d2h,073h,067h,0c3h,063h,027h	; 9e85  '...6[K....sg.c'
	defb 02eh,000h,000h,006h,000h,08ch,05dh,041h,03dh,064h,000h,0d3h,0d3h,070h,073h,068h	; 9e95  ......]A=d...psh
	defb 03eh,026h,034h,000h,08ah,0c4h,0c5h,041h,033h,066h,045h,038h,033h,044h,04bh,036h	; 9ea5  >&4....A3fE83DK6
	defb 000h,08ch,066h,063h,045h,03dh,044h,033h,058h,05bh,050h,03fh,05fh,026h,034h,000h	; 9eb5  ..fcE=D3X[P?_&4.
	defb 093h,037h,046h,058h,0c8h,000h,06dh,06eh,05eh,041h,036h,03dh,044h,0aah,03fh,050h	; 9ec5  .7FX..mn^A6=D.?P
	defb 03dh,062h,034h,027h,027h,000h,000h,006h,000h,093h,0c9h,076h,06eh,0cah,07dh,0cbh	; 9ed5  =b4''......vn.}.
	defb 02ch,067h,03eh,026h,000h,05dh,044h,054h,000h,03eh,063h,037h,059h,02dh,000h,093h	; 9ee5  ,g>&.]DT.>c7Y-..
	defb 0cch,073h,0cdh,070h,067h,03eh,064h,000h,0ceh,0c2h,050h,045h,033h,047h,046h,058h	; 9ef5  .s.pg>d...PE3GFX
	defb 05fh,057h,034h,02dh,000h,095h,099h,03ch,046h,0cfh,037h,058h,075h,077h,075h,077h	; 9f05  _W4-...<F.7Xuwuw
	defb 045h,064h,05fh,06ah,059h,050h,03eh,03ch,037h,033h,025h,02bh,000h,08dh,057h,05ch	; 9f15  Ed_jYP><73%+..W\
	defb 03dh,061h,034h,047h,000h,041h,04ah,051h,050h,03eh,026h,02dh,000h,000h	; 9f25  =a4G.AJQP>&-..

; ----------------------------------------------------------------------
; DATOS relleno_ff: 205 bytes a 0xFF hasta el final del banco: relleno; lo
;   leen nadie (205 bytes)
;   0x9f33..0xa000  (205 bytes)
DATA_relleno_ff:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff3  .............
