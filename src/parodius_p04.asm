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
	jp inicia_sonido		;6000   ; las tres entradas del motor: 0x6000 lo pone a cero (p00:4E4F)
L_6003:
	jp empieza_sonido		;6003   ; 0x6003 arranca el sonido A (p00:43CA)
L_6006:
	jp sonido_cuadro		;6006   ; 0x6006 el cuadro del sonido (la interrupcion, p00:4053)
inicia_sonido:		; pone el sonido a cero: canales, 0xE1E2 y el registro 7 del PSG
	ld a,001h		;6009   ; arranca el sonido 1
	call empieza_sonido		;600b   ; empieza_sonido: arranca el sonido A: cabecera de 0x6268 + 2 x A y una partitura por canal
	ld a,0ffh		;600e   ; 0xFF en 0xE1E2 y 0xE1E3
	ld hl,0e1e2h		;6010
	ld (hl),a			;6013
	inc hl			;6014
	ld (hl),a			;6015
	inc hl			;6016
	ld de,0e1e5h		;6017   ; 0xE1E4-0xE1F3 = 1 (el 1 copiado en los 15 bytes de detras)
	ld (hl),001h		;601a
	ld bc,0000fh		;601c
	ldir		;601f
	call L_6FB2		;6021   ; vuelca al SCC (0x9880...) los bytes de 0xE1E4 que marca 0xE1E2: aqui todos
	ld a,0bfh		;6024   ; registro 7 del PSG = 0xBF: tonos y ruido apagados
	ld (0e1dah),a		;6026   ; guarda la copia del registro 7 del PSG
	ld e,a			;6029
	ld a,007h		;602a
	jp 00093h		;602c   ; BIOS WRTPSG - Writes data to PSG-register
empieza_sonido:		; arranca el sonido A: cabecera de 0x6268 + 2 x A y una partitura por canal
	ld c,a			;602f   ; C = el sonido pedido
	cp 080h		;6030   ; 0x80, 0x81, 0x82, 0x85, 0x87 y 0x88 no son sonidos: ordenes al motor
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
	cp 03ch		;604e   ; los sonidos 0x3C, 0x36, 0x33, 0x30, 0x2F, 0x31 y 0x32 llevan su musica en el banco 10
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
	ld a,001h		;606d   ; 0xE1F6 = 1: el cuadro pondra el 10 en 0xA000
	ld (0e1f6h),a		;606f   ; guarda 1 si la musica va en el banco 10 (en 0xA000 en vez del 6)
L_6072:
	cp 03ah		;6072   ; los 0x3A, 0x37, 0x3D, 0x39, 0x3B y 0x38, en el 6
	jr z,L_608D		;6074
	cp 037h		;6076   ; 0x37
	jr z,L_608D		;6078
	cp 03dh		;607a
	jr z,L_608D		;607c
	cp 039h		;607e
	jr z,L_608D		;6080
	cp 03bh		;6082   ; 0x3B y 0x38
	jr z,L_608D		;6084
	cp 038h		;6086
	jr z,L_608D		;6088
	jp L_6091		;608a   ; los demas no cambian 0xE1F6
L_608D:
	xor a			;608d   ; 0xE1F6 = 0; los demas sonidos no lo tocan
	ld (0e1f6h),a		;608e   ; guarda 1 si la musica va en el banco 10 (en 0xA000 en vez del 6)
L_6091:
	ld hl,0e1c3h		;6091   ; 0xE1C3 = el sonido que se arranca
	ld (hl),c			;6094
	ld a,c			;6095
	cp 042h		;6096   ; el 0x42 no se vuelve a arrancar si ya suena en el canal 3 (0xE05A)
	jr nz,L_60A0		;6098
	ld a,(0e05ah)		;609a
	cp 042h		;609d
	ret z			;609f
L_60A0:
	ld hl,06268h		;60a0   ; HL = la palabra 0x6268 + 2 x sonido: su cabecera
	ld a,c			;60a3
	add a,c			;60a4
	ld e,a			;60a5
	ld d,000h		;60a6
	add hl,de			;60a8
	ld e,(hl)			;60a9
	inc hl			;60aa
	ld d,(hl)			;60ab
	ex de,hl			;60ac
	ld de,0e1c4h		;60ad   ; copia los 18 bytes de la cabecera a 0xE1C4
	ld bc,00012h		;60b0
	ldir		;60b3
	ld ix,0e1c6h		;60b5   ; IX recorre las palabras de la cabecera: una partitura por canal
	ld hl,0e1c4h		;60b9   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 7,(hl)		;60bc   ; bit 7 de los canales: el canal 1 del PSG (0xE000)
	jr z,L_60CC		;60be
	inc hl			;60c0   ; A = la prioridad del sonido (segundo byte)
	ld a,(hl)			;60c1
	ld hl,0e001h		;60c2
	call carga_canal		;60c5   ; lo pone si gana en prioridad
	inc ix		;60c8   ; la siguiente partitura
	inc ix		;60ca
L_60CC:
	ld hl,0e1c4h		;60cc   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 6,(hl)		;60cf   ; bit 6: el canal 2 del PSG (0xE02D)
	jr z,L_60DF		;60d1
	inc hl			;60d3
	ld a,(hl)			;60d4
	ld hl,0e02eh		;60d5
	call carga_canal		;60d8   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;60db
	inc ix		;60dd
L_60DF:
	ld hl,0e1c4h		;60df   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 5,(hl)		;60e2   ; bit 5: el canal 3 del PSG (0xE05A)
	jr z,L_60F2		;60e4
	inc hl			;60e6
	ld a,(hl)			;60e7
	ld hl,0e05bh		;60e8
	call carga_canal		;60eb   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;60ee
	inc ix		;60f0
L_60F2:
	ld hl,0e1c4h		;60f2   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 4,(hl)		;60f5   ; bit 4: el canal 1 del SCC (0xE087)
	jr z,L_6105		;60f7
	inc hl			;60f9
	ld a,(hl)			;60fa
	ld hl,0e088h		;60fb
	call carga_canal		;60fe   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;6101
	inc ix		;6103
L_6105:
	ld hl,0e1c4h		;6105   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 3,(hl)		;6108   ; bit 3: el canal 2 del SCC (0xE0B4)
	jr z,L_6118		;610a
	inc hl			;610c
	ld a,(hl)			;610d
	ld hl,0e0b5h		;610e
	call carga_canal		;6111   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;6114
	inc ix		;6116
L_6118:
	ld hl,0e1c4h		;6118   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 2,(hl)		;611b   ; bit 2: el canal 3 del SCC (0xE0E1)
	jr z,L_612B		;611d
	inc hl			;611f
	ld a,(hl)			;6120
	ld hl,0e0e2h		;6121
	call carga_canal		;6124   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;6127
	inc ix		;6129
L_612B:
	ld hl,0e1c4h		;612b   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 1,(hl)		;612e   ; bit 1: el canal 4 del SCC (0xE10E)
	jr z,L_613E		;6130
	inc hl			;6132
	ld a,(hl)			;6133
	ld hl,0e10fh		;6134
	call carga_canal		;6137   ; carga_canal: si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	inc ix		;613a
	inc ix		;613c
L_613E:
	ld hl,0e1c4h		;613e   ; apunta a la cabecera del sonido que se arranca (18 bytes)
	bit 0,(hl)		;6141   ; bit 0: el canal 5 del SCC (0xE13B), y cae en carga_canal
	ret z			;6143
	inc hl			;6144
	ld a,(hl)			;6145
	ld hl,0e13ch		;6146
carga_canal:		; si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura
	ld b,(hl)			;6149   ; B = la prioridad que tiene ahora el canal
	cp b			;614a
	ret c			;614b   ; si es mayor que la del sonido nuevo, se queda como esta
	ex de,hl			;614c
	ld (de),a			;614d   ; la prioridad nueva en IX+01
	dec de			;614e
	ld hl,0e1c3h		;614f   ; y el sonido en IX+00
	ld a,(hl)			;6152
	ld (de),a			;6153
	inc de			;6154
	inc de			;6155
	ld a,(ix+000h)		;6156   ; IX+02/03 = la partitura del canal
	ld (de),a			;6159
	inc de			;615a
	ld a,(ix+001h)		;615b
	ld (de),a			;615e
	inc de			;615f
	ld hl,06169h		;6160   ; y los 36 bytes de 0x6169 (todo a 0 salvo la cuenta de la nota a 1) en IX+04
	ld bc,00024h		;6163
	ldir		;6166
	ret			;6168

; ----------------------------------------------------------------------
; DATOS resto_6169: lo apuntan con el banco puesto p04:6160 (0x6169); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p04:6160 (36 bytes)
;   0x6169..0x618d  (36 bytes)
DATA_resto_6169:
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6169  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6179  ................
	defb 000h,000h,000h,000h	; 6189

; ======================================================================
; CODIGO 0x618d..0x626a  (221 bytes)
; ======================================================================


L_618D:
	ld hl,0e1c2h		;618d   ; la orden 0x85: bit 4 de 0xE1C2 puesto y bit 0 quitado
	set 4,(hl)		;6190
	res 0,(hl)		;6192
	ld hl,0e1d8h		;6194   ; 0xE1D8 = 0 y 0xE1D9 = 9
	ld (hl),000h		;6197
	inc hl			;6199
	ld (hl),009h		;619a
	ret			;619c
L_619D:
	ld hl,0e1c2h		;619d   ; la orden 0x80: quita el bit 0 de 0xE1C2
	res 0,(hl)		;61a0
	jr L_61BE		;61a2   ; y pone 0xE1D8/0xE1D9 a 0
L_61A4:
	ld hl,0e1d6h		;61a4   ; la orden 0x82 (igual que la 0x81): 0xE1D6 = 0x25 y 0xE1D7 = 0x0A
	ld (hl),025h		;61a7
	inc hl			;61a9
	ld (hl),00ah		;61aa
	jp L_61B7		;61ac
L_61AF:
	ld hl,0e1d6h		;61af   ; la orden 0x81: 0xE1D6 = 0x25 y 0xE1D7 = 0x0A
	ld (hl),025h		;61b2
	inc hl			;61b4
	ld (hl),00ah		;61b5
L_61B7:
	ld hl,0e1c2h		;61b7   ; bit 0 de 0xE1C2 puesto y bit 4 quitado
	set 0,(hl)		;61ba
	res 4,(hl)		;61bc
L_61BE:
	ld hl,0e1d8h		;61be   ; 0xE1D8 y 0xE1D9 a 0
	xor a			;61c1
	ld (hl),a			;61c2
	inc hl			;61c3
	ld (hl),a			;61c4
	ret			;61c5
L_61C6:
	ld hl,0e1c2h		;61c6   ; la orden 0x87: quita el bit 1 de 0xE1C2 (deshace la 0x88)
	res 1,(hl)		;61c9
	bit 3,(hl)		;61cb   ; si estaba el bit 3, lo cambia por el bit 0
	jr z,L_61D3		;61cd
	res 3,(hl)		;61cf
	set 0,(hl)		;61d1
L_61D3:
	ld hl,0e168h		;61d3   ; devuelve los canales 3 y 4 (0xE05A, 0x5A bytes) que la 0x88 guardo en 0xE168
	ld de,0e05ah		;61d6
	call L_6264		;61d9
	ld a,(0e1f4h)		;61dc   ; y IX+0C de los canales 1 y 2, guardados en 0xE1F4/0xE1F5
	ld (0e00ch),a		;61df
	ld a,(0e1f5h)		;61e2
	ld (0e039h),a		;61e5
	ld a,0ffh		;61e8   ; 0xE1E2/0xE1E3 = 0xFF: el SCC entero
	ld hl,0e1e2h		;61ea
	ld (hl),a			;61ed
	inc hl			;61ee
	ld (hl),a			;61ef
	call L_6FB2		;61f0   ; vuelca al SCC los bytes de 0xE1E4
	ld hl,0e00dh		;61f3   ; da la vuelta a las dos cifras de IX+0D del canal 1
	ld a,(hl)			;61f6
	rrca			;61f7
	rrca			;61f8
	rrca			;61f9
	rrca			;61fa
	ld (hl),a			;61fb
	ld hl,0e03ah		;61fc   ; y a las del canal 2
	ld a,(hl)			;61ff
	rrca			;6200
	rrca			;6201
	rrca			;6202
	rrca			;6203
	ld (hl),a			;6204
	ret			;6205
L_6206:
	ld hl,0e1c2h		;6206   ; la orden 0x88: bit 1 de 0xE1C2 (el cuadro solo mueve los canales 3 y 4)
	set 1,(hl)		;6209
	bit 0,(hl)		;620b   ; si estaba el bit 0, lo cambia por el bit 3
	jr z,L_6213		;620d
	res 0,(hl)		;620f
	set 3,(hl)		;6211
L_6213:
	ld hl,0e05ah		;6213   ; guarda los canales 3 y 4 (0xE05A, 0x5A bytes) en 0xE168
	ld de,0e168h		;6216
	call L_6264		;6219
	ld a,03fh		;621c   ; enciende el SCC en 0x9800 (0x3F en 0x9000)
	ld (09000h),a		;621e   ; el mapper: pone en 0x8000 el banco de A
	ld hl,0e00ch		;6221   ; guarda IX+0C del canal 1 en 0xE1F4 y lo pone a 0
	ld a,(hl)			;6224
	ld (0e1f4h),a		;6225
	xor a			;6228
	ld (hl),a			;6229
	ld hl,0e039h		;622a   ; y el del canal 2 en 0xE1F5
	ld a,(hl)			;622d
	ld (0e1f5h),a		;622e
	xor a			;6231
	ld (hl),a			;6232
	ld hl,0e066h		;6233   ; IX+0C del canal 3 a 0
	ld (hl),a			;6236
	xor a			;6237
	ld (0988fh),a		;6238   ; 0x988F y los cinco volumenes del SCC a 0: el SCC callado
	ld (0988ah),a		;623b   ; al SCC: el volumen del canal 1 del SCC
	ld (0988bh),a		;623e   ; al SCC: el volumen del canal 2 del SCC
	ld (0988ch),a		;6241   ; al SCC: el volumen del canal 3 del SCC
	ld (0988dh),a		;6244   ; al SCC: el volumen del canal 4 del SCC
	ld (0988eh),a		;6247   ; al SCC: el volumen del canal 5 del SCC
	ld a,005h		;624a   ; vuelve a poner el banco 5 en 0x8000
	ld (09000h),a		;624c   ; el mapper: pone en 0x8000 el banco de A
	ld hl,0e00dh		;624f   ; da la vuelta a las dos cifras de IX+0D del canal 1
	ld a,(hl)			;6252
	rlca			;6253
	rlca			;6254
	rlca			;6255
	rlca			;6256
	ld (hl),a			;6257
	ld hl,0e03ah		;6258   ; y a las del canal 2
	ld a,(hl)			;625b
	rlca			;625c
	rlca			;625d
	rlca			;625e
	rlca			;625f
	ld (hl),a			;6260
	ld c,021h		;6261   ; C = 0x21 al volver
	ret			;6263
L_6264:
	ld bc,0005ah		;6264   ; copia 0x5A bytes: dos canales de 0x2D
	ldir		;6267
	ret			;6269

; ----------------------------------------------------------------------
; DATOS sonidos: 86 punteros, uno por sonido del 1 al 0x56 (A en p04:602F,
;   tabla en 0x6268 + 2 x A): su cabecera [canales][prioridad][una palabra por
;   canal]. La entrada 0 serian los dos ultimos bytes del codigo de delante:
;   no hay sonido 0; lo leen p04:60A0 (172 bytes)
;   0x626a..0x6316  (172 bytes)
DATA_sonidos:
	defw 06316h,06328h,0632eh,06334h,0633ah,06340h,06346h,0634ch	; 626a
	defw 06352h,06358h,0636ah,06370h,06382h,06388h,0638eh,06394h	; 627a
	defw 0639ah,063a0h,063a6h,063ach,063b2h,063b8h,063beh,063c4h	; 628a
	defw 063cah,063d0h,063d6h,063dch,063e2h,063e8h,063eeh,063f4h	; 629a
	defw 063fah,06400h,06406h,0640ch,06412h,06418h,0641eh,06424h	; 62aa
	defw 0642ah,06430h,06436h,0643ch,06442h,06454h,0645ah,0646ch	; 62ba
	defw 0647eh,06490h,064a2h,064b2h,064c0h,064ceh,064dch,064eah	; 62ca
	defw 064f8h,06506h,06514h,06522h,06530h,0653eh,06544h,0654ah	; 62da
	defw 06550h,06556h,0655ch,06562h,06566h,0656ch,06572h,06578h	; 62ea
	defw 0658ah,06590h,06596h,0659ch,065a2h,065a8h,065aeh,065b4h	; 62fa
	defw 065bah,065cch,065d2h,065e4h,065f6h,06608h	; 630a

; ----------------------------------------------------------------------
; DATOS cabecera_01: cabecera del sonido 0x01: canales 0xFF, prioridad 0xF0 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6316..0x6328  (18 bytes)
DATA_cabecera_01:
	defb 0ffh,0f0h,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah,055h,07ah	; 6316  ..UzUzUzUzUzUzUzUz

; ----------------------------------------------------------------------
; DATOS cabecera_02: cabecera del sonido 0x02: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6328..0x632e  (6 bytes)
DATA_cabecera_02:
	defb 030h,002h,056h,07ah,063h,07ah	; 6328

; ----------------------------------------------------------------------
; DATOS cabecera_03: cabecera del sonido 0x03: canales 0x30, prioridad 0x03 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x632e..0x6334  (6 bytes)
DATA_cabecera_03:
	defb 030h,003h,08ch,07ah,090h,07ah	; 632e

; ----------------------------------------------------------------------
; DATOS cabecera_04: cabecera del sonido 0x04: canales 0x30, prioridad 0x03 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6334..0x633a  (6 bytes)
DATA_cabecera_04:
	defb 030h,003h,0c1h,07ah,0d8h,07ah	; 6334

; ----------------------------------------------------------------------
; DATOS cabecera_05: cabecera del sonido 0x05: canales 0x30, prioridad 0x0A y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x633a..0x6340  (6 bytes)
DATA_cabecera_05:
	defb 030h,00ah,0efh,07ah,00fh,07bh	; 633a

; ----------------------------------------------------------------------
; DATOS cabecera_06: cabecera del sonido 0x06: canales 0x30, prioridad 0x0C y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6340..0x6346  (6 bytes)
DATA_cabecera_06:
	defb 030h,00ch,02fh,07bh,07ch,07bh	; 6340

; ----------------------------------------------------------------------
; DATOS cabecera_07: cabecera del sonido 0x07: canales 0x30, prioridad 0x04 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6346..0x634c  (6 bytes)
DATA_cabecera_07:
	defb 030h,004h,0c9h,07bh,0cdh,07bh	; 6346

; ----------------------------------------------------------------------
; DATOS cabecera_08: cabecera del sonido 0x08: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x634c..0x6352  (6 bytes)
DATA_cabecera_08:
	defb 030h,00dh,003h,07ch,087h,07ch	; 634c

; ----------------------------------------------------------------------
; DATOS cabecera_09: cabecera del sonido 0x09: canales 0x30, prioridad 0x0C y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6352..0x6358  (6 bytes)
DATA_cabecera_09:
	defb 030h,00ch,00bh,07dh,024h,07dh	; 6352

; ----------------------------------------------------------------------
; DATOS cabecera_0A: cabecera del sonido 0x0A: canales 0xFF, prioridad 0x47 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6358..0x636a  (18 bytes)
DATA_cabecera_0A:
	defb 0ffh,047h,05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 6358  .G\}q}.}.}.}.}.}.}

; ----------------------------------------------------------------------
; DATOS cabecera_0B: cabecera del sonido 0x0B: canales 0x30, prioridad 0x12 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x636a..0x6370  (6 bytes)
DATA_cabecera_0B:
	defb 030h,012h,0cah,07eh,0ffh,07eh	; 636a

; ----------------------------------------------------------------------
; DATOS cabecera_0C: cabecera del sonido 0x0C: canales 0xFF, prioridad 0x46 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6370..0x6382  (18 bytes)
DATA_cabecera_0C:
	defb 0ffh,046h,030h,07fh,038h,07fh,042h,07fh,049h,07fh,05ah,07fh,06dh,07fh,077h,07fh,082h,07fh	; 6370  .F0.8.B.I.Z.m.w...

; ----------------------------------------------------------------------
; DATOS cabecera_0D: cabecera del sonido 0x0D: canales 0x30, prioridad 0x04 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6382..0x6388  (6 bytes)
DATA_cabecera_0D:
	defb 030h,004h,06eh,080h,078h,080h	; 6382

; ----------------------------------------------------------------------
; DATOS cabecera_0E: cabecera del sonido 0x0E: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6388..0x638e  (6 bytes)
DATA_cabecera_0E:
	defb 030h,00dh,0a7h,080h,0eah,080h	; 6388

; ----------------------------------------------------------------------
; DATOS cabecera_0F: cabecera del sonido 0x0F: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x638e..0x6394  (6 bytes)
DATA_cabecera_0F:
	defb 030h,00dh,02dh,081h,058h,081h	; 638e

; ----------------------------------------------------------------------
; DATOS cabecera_10: cabecera del sonido 0x10: canales 0x30, prioridad 0x0B y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6394..0x639a  (6 bytes)
DATA_cabecera_10:
	defb 030h,00bh,083h,081h,08fh,081h	; 6394

; ----------------------------------------------------------------------
; DATOS cabecera_11: cabecera del sonido 0x11: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x639a..0x63a0  (6 bytes)
DATA_cabecera_11:
	defb 030h,00dh,0c0h,081h,0f7h,081h	; 639a

; ----------------------------------------------------------------------
; DATOS cabecera_12: cabecera del sonido 0x12: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63a0..0x63a6  (6 bytes)
DATA_cabecera_12:
	defb 030h,00dh,02ch,082h,036h,082h	; 63a0

; ----------------------------------------------------------------------
; DATOS cabecera_13: cabecera del sonido 0x13: canales 0x30, prioridad 0x0E y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63a6..0x63ac  (6 bytes)
DATA_cabecera_13:
	defb 030h,00eh,03eh,082h,03eh,082h	; 63a6

; ----------------------------------------------------------------------
; DATOS cabecera_14: cabecera del sonido 0x14: canales 0x30, prioridad 0x0A y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63ac..0x63b2  (6 bytes)
DATA_cabecera_14:
	defb 030h,00ah,03fh,082h,0b3h,082h	; 63ac

; ----------------------------------------------------------------------
; DATOS cabecera_15: cabecera del sonido 0x15: canales 0x30, prioridad 0x05 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63b2..0x63b8  (6 bytes)
DATA_cabecera_15:
	defb 030h,005h,02ah,083h,050h,083h	; 63b2

; ----------------------------------------------------------------------
; DATOS cabecera_16: cabecera del sonido 0x16: canales 0x30, prioridad 0x0E y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63b8..0x63be  (6 bytes)
DATA_cabecera_16:
	defb 030h,00eh,074h,083h,0cah,083h	; 63b8

; ----------------------------------------------------------------------
; DATOS cabecera_17: cabecera del sonido 0x17: canales 0x30, prioridad 0x0A y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63be..0x63c4  (6 bytes)
DATA_cabecera_17:
	defb 030h,00ah,01eh,084h,043h,084h	; 63be

; ----------------------------------------------------------------------
; DATOS cabecera_18: cabecera del sonido 0x18: canales 0x30, prioridad 0x08 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63c4..0x63ca  (6 bytes)
DATA_cabecera_18:
	defb 030h,008h,072h,084h,076h,084h	; 63c4

; ----------------------------------------------------------------------
; DATOS cabecera_19: cabecera del sonido 0x19: canales 0x30, prioridad 0x08 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63ca..0x63d0  (6 bytes)
DATA_cabecera_19:
	defb 030h,008h,0b9h,084h,0d9h,084h	; 63ca

; ----------------------------------------------------------------------
; DATOS cabecera_1A: cabecera del sonido 0x1A: canales 0x30, prioridad 0x0B y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63d0..0x63d6  (6 bytes)
DATA_cabecera_1A:
	defb 030h,00bh,0f9h,084h,011h,085h	; 63d0

; ----------------------------------------------------------------------
; DATOS cabecera_1B: cabecera del sonido 0x1B: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63d6..0x63dc  (6 bytes)
DATA_cabecera_1B:
	defb 030h,002h,076h,085h,082h,085h	; 63d6

; ----------------------------------------------------------------------
; DATOS cabecera_1C: cabecera del sonido 0x1C: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63dc..0x63e2  (6 bytes)
DATA_cabecera_1C:
	defb 030h,00dh,0a4h,085h,0a4h,085h	; 63dc

; ----------------------------------------------------------------------
; DATOS cabecera_1D: cabecera del sonido 0x1D: canales 0x30, prioridad 0x05 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63e2..0x63e8  (6 bytes)
DATA_cabecera_1D:
	defb 030h,005h,0f0h,085h,005h,086h	; 63e2

; ----------------------------------------------------------------------
; DATOS cabecera_1E: cabecera del sonido 0x1E: canales 0x30, prioridad 0x04 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63e8..0x63ee  (6 bytes)
DATA_cabecera_1E:
	defb 030h,004h,01ch,086h,047h,086h	; 63e8

; ----------------------------------------------------------------------
; DATOS cabecera_1F: cabecera del sonido 0x1F: canales 0x30, prioridad 0x09 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63ee..0x63f4  (6 bytes)
DATA_cabecera_1F:
	defb 030h,009h,072h,086h,09ah,086h	; 63ee

; ----------------------------------------------------------------------
; DATOS cabecera_20: cabecera del sonido 0x20: canales 0x30, prioridad 0x09 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63f4..0x63fa  (6 bytes)
DATA_cabecera_20:
	defb 030h,009h,0d9h,086h,0e3h,086h	; 63f4

; ----------------------------------------------------------------------
; DATOS cabecera_21: cabecera del sonido 0x21: canales 0x30, prioridad 0x70 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x63fa..0x6400  (6 bytes)
DATA_cabecera_21:
	defb 030h,070h,01eh,087h,028h,087h	; 63fa

; ----------------------------------------------------------------------
; DATOS cabecera_22: cabecera del sonido 0x22: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6400..0x6406  (6 bytes)
DATA_cabecera_22:
	defb 030h,00dh,042h,087h,04fh,087h	; 6400

; ----------------------------------------------------------------------
; DATOS cabecera_23: cabecera del sonido 0x23: canales 0x30, prioridad 0x22 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6406..0x640c  (6 bytes)
DATA_cabecera_23:
	defb 030h,022h,098h,087h,0b4h,087h	; 6406

; ----------------------------------------------------------------------
; DATOS cabecera_24: cabecera del sonido 0x24: canales 0x30, prioridad 0x10 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x640c..0x6412  (6 bytes)
DATA_cabecera_24:
	defb 030h,010h,014h,088h,018h,088h	; 640c

; ----------------------------------------------------------------------
; DATOS cabecera_25: cabecera del sonido 0x25: canales 0x30, prioridad 0x0E y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6412..0x6418  (6 bytes)
DATA_cabecera_25:
	defb 030h,00eh,05fh,088h,063h,088h	; 6412

; ----------------------------------------------------------------------
; DATOS cabecera_26: cabecera del sonido 0x26: canales 0x30, prioridad 0x0B y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6418..0x641e  (6 bytes)
DATA_cabecera_26:
	defb 030h,00bh,098h,088h,09ch,088h	; 6418

; ----------------------------------------------------------------------
; DATOS cabecera_27: cabecera del sonido 0x27: canales 0x30, prioridad 0x08 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x641e..0x6424  (6 bytes)
DATA_cabecera_27:
	defb 030h,008h,0cfh,088h,0e7h,088h	; 641e

; ----------------------------------------------------------------------
; DATOS cabecera_28: cabecera del sonido 0x28: canales 0x30, prioridad 0x10 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6424..0x642a  (6 bytes)
DATA_cabecera_28:
	defb 030h,010h,00fh,089h,030h,089h	; 6424

; ----------------------------------------------------------------------
; DATOS cabecera_29: cabecera del sonido 0x29: canales 0x30, prioridad 0x12 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x642a..0x6430  (6 bytes)
DATA_cabecera_29:
	defb 030h,012h,053h,089h,057h,089h	; 642a

; ----------------------------------------------------------------------
; DATOS cabecera_2A: cabecera del sonido 0x2A: canales 0x30, prioridad 0x05 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6430..0x6436  (6 bytes)
DATA_cabecera_2A:
	defb 030h,005h,0a0h,089h,0a8h,089h	; 6430

; ----------------------------------------------------------------------
; DATOS cabecera_2B: cabecera del sonido 0x2B: canales 0x30, prioridad 0x13 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6436..0x643c  (6 bytes)
DATA_cabecera_2B:
	defb 030h,013h,0e3h,089h,0f7h,089h	; 6436

; ----------------------------------------------------------------------
; DATOS cabecera_2C: cabecera del sonido 0x2C: canales 0x30, prioridad 0x0A y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x643c..0x6442  (6 bytes)
DATA_cabecera_2C:
	defb 030h,00ah,048h,08ah,050h,08ah	; 643c

; ----------------------------------------------------------------------
; DATOS cabecera_2D: cabecera del sonido 0x2D: canales 0xFF, prioridad 0x46 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6442..0x6454  (18 bytes)
DATA_cabecera_2D:
	defb 0ffh,046h,07ah,08ah,084h,08ah,08eh,08ah,097h,08ah,0a2h,08ah,0aeh,08ah,0bah,08ah,0c6h,08ah	; 6442  .Fz...............

; ----------------------------------------------------------------------
; DATOS cabecera_2E: cabecera del sonido 0x2E: canales 0x30, prioridad 0x14 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6454..0x645a  (6 bytes)
DATA_cabecera_2E:
	defb 030h,014h,047h,08bh,053h,08bh	; 6454

; ----------------------------------------------------------------------
; DATOS cabecera_2F: cabecera del sonido 0x2F: canales 0xFF, prioridad 0x16 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x645a..0x646c  (18 bytes)
DATA_cabecera_2F:
	defb 0ffh,016h,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah,0d1h,0bah	; 645a  ..................

; ----------------------------------------------------------------------
; DATOS cabecera_30: cabecera del sonido 0x30: canales 0xFF, prioridad 0x16 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x646c..0x647e  (18 bytes)
DATA_cabecera_30:
	defb 0ffh,016h,0d7h,0b7h,051h,0b8h,055h,07ah,055h,07ah,0c2h,0b8h,02bh,0b9h,063h,0b9h,0cfh,0b9h	; 646c  ....Q.UzUz..+.c...

; ----------------------------------------------------------------------
; DATOS cabecera_31: cabecera del sonido 0x31: canales 0xFF, prioridad 0x46 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x647e..0x6490  (18 bytes)
DATA_cabecera_31:
	defb 0ffh,046h,080h,0a5h,0ach,0a6h,053h,0a8h,0efh,0a8h,0c9h,0aah,0cch,0abh,003h,0adh,0f8h,0adh	; 647e  .F....S...........

; ----------------------------------------------------------------------
; DATOS cabecera_32: cabecera del sonido 0x32: canales 0xFF, prioridad 0x48 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6490..0x64a2  (18 bytes)
DATA_cabecera_32:
	defb 0ffh,048h,0dch,0aeh,0c7h,0afh,0fch,0b0h,0c6h,0b1h,0ceh,0b2h,0eeh,0b3h,055h,0b5h,00dh,0b7h	; 6490  .H............U...

; ----------------------------------------------------------------------
; DATOS cabecera_33: cabecera del sonido 0x33: canales 0xDF, prioridad 0x70 y
;   7 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (16
;   bytes)
;   0x64a2..0x64b2  (16 bytes)
DATA_cabecera_33:
	defb 0dfh,070h,0e2h,0bdh,00bh,0beh,04ch,0beh,093h,0beh,0ddh,0beh,030h,0bfh,081h,0bfh	; 64a2  .p....L.....0...

; ----------------------------------------------------------------------
; DATOS cabecera_34: cabecera del sonido 0x34: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64b2..0x64c0  (14 bytes)
DATA_cabecera_34:
	defb 0cfh,016h,076h,097h,0fbh,097h,08dh,098h,00dh,099h,01eh,09ah,0b0h,09ah	; 64b2  ..v...........

; ----------------------------------------------------------------------
; DATOS cabecera_35: cabecera del sonido 0x35: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64c0..0x64ce  (14 bytes)
DATA_cabecera_35:
	defb 0cfh,016h,0f0h,09ah,07bh,09bh,032h,09ch,063h,09ch,049h,09dh,01ah,09eh	; 64c0  ....{.2.c.I...

; ----------------------------------------------------------------------
; DATOS cabecera_36: cabecera del sonido 0x36: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64ce..0x64dc  (14 bytes)
DATA_cabecera_36:
	defb 0cfh,016h,0d2h,0bah,02fh,0bbh,0b4h,0bbh,01eh,0bch,0d3h,0bch,0a3h,0bdh	; 64ce  ..../.........

; ----------------------------------------------------------------------
; DATOS cabecera_37: cabecera del sonido 0x37: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64dc..0x64ea  (14 bytes)
DATA_cabecera_37:
	defb 0cfh,016h,037h,0a5h,0d5h,0a5h,025h,0a6h,032h,0a7h,05bh,0a8h,0fah,0a9h	; 64dc  ..7...%.2.[...

; ----------------------------------------------------------------------
; DATOS cabecera_38: cabecera del sonido 0x38: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64ea..0x64f8  (14 bytes)
DATA_cabecera_38:
	defb 0cfh,016h,0b7h,0bah,053h,0bbh,0f2h,0bbh,0e6h,0bch,0bfh,0bdh,0a1h,0beh	; 64ea  ....S.........

; ----------------------------------------------------------------------
; DATOS cabecera_39: cabecera del sonido 0x39: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x64f8..0x6506  (14 bytes)
DATA_cabecera_39:
	defb 0cfh,016h,036h,0b0h,0b3h,0b0h,042h,0b1h,02fh,0b2h,055h,0b3h,0e6h,0b3h	; 64f8  ..6...B./.U...

; ----------------------------------------------------------------------
; DATOS cabecera_3A: cabecera del sonido 0x3A: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x6506..0x6514  (14 bytes)
DATA_cabecera_3A:
	defb 0cfh,016h,000h,0a0h,0e1h,0a0h,086h,0a1h,086h,0a2h,07bh,0a3h,035h,0a4h	; 6506  ..........{.5.

; ----------------------------------------------------------------------
; DATOS cabecera_3B: cabecera del sonido 0x3B: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x6514..0x6522  (14 bytes)
DATA_cabecera_3B:
	defb 0cfh,016h,064h,0b4h,069h,0b5h,017h,0b6h,04fh,0b7h,089h,0b8h,09ch,0b9h	; 6514  ..d.i...O.....

; ----------------------------------------------------------------------
; DATOS cabecera_3C: cabecera del sonido 0x3C: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x6522..0x6530  (14 bytes)
DATA_cabecera_3C:
	defb 0cfh,016h,000h,0a0h,0b0h,0a0h,0d9h,0a1h,0dbh,0a2h,0edh,0a3h,0d8h,0a4h	; 6522  ..............

; ----------------------------------------------------------------------
; DATOS cabecera_3D: cabecera del sonido 0x3D: canales 0xCF, prioridad 0x16 y
;   6 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (14
;   bytes)
;   0x6530..0x653e  (14 bytes)
DATA_cabecera_3D:
	defb 0cfh,016h,007h,0abh,029h,0ach,0cdh,0ach,0b2h,0adh,05ch,0aeh,042h,0afh	; 6530  ....).....\.B.

; ----------------------------------------------------------------------
; DATOS cabecera_3E: cabecera del sonido 0x3E: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x653e..0x6544  (6 bytes)
DATA_cabecera_3E:
	defb 030h,002h,075h,08bh,0b0h,08bh	; 653e

; ----------------------------------------------------------------------
; DATOS cabecera_3F: cabecera del sonido 0x3F: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6544..0x654a  (6 bytes)
DATA_cabecera_3F:
	defb 030h,002h,0e7h,08bh,01ah,08ch	; 6544

; ----------------------------------------------------------------------
; DATOS cabecera_40: cabecera del sonido 0x40: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x654a..0x6550  (6 bytes)
DATA_cabecera_40:
	defb 030h,002h,04bh,08ch,080h,08ch	; 654a

; ----------------------------------------------------------------------
; DATOS cabecera_41: cabecera del sonido 0x41: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6550..0x6556  (6 bytes)
DATA_cabecera_41:
	defb 030h,002h,0b3h,08ch,0dah,08ch	; 6550

; ----------------------------------------------------------------------
; DATOS cabecera_42: cabecera del sonido 0x42: canales 0x30, prioridad 0x09 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6556..0x655c  (6 bytes)
DATA_cabecera_42:
	defb 030h,009h,0f9h,08ch,02ah,08dh	; 6556

; ----------------------------------------------------------------------
; DATOS cabecera_43: cabecera del sonido 0x43: canales 0x30, prioridad 0x10 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x655c..0x6562  (6 bytes)
DATA_cabecera_43:
	defb 030h,010h,05bh,08dh,078h,08dh	; 655c

; ----------------------------------------------------------------------
; DATOS cabecera_44: cabecera del sonido 0x44: canales 0x20, prioridad 0x20 y
;   1 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (4
;   bytes)
;   0x6562..0x6566  (4 bytes)
DATA_cabecera_44:
	defb 020h,020h,03ch,07ah	; 6562

; ----------------------------------------------------------------------
; DATOS cabecera_45: cabecera del sonido 0x45: canales 0x30, prioridad 0x25 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6566..0x656c  (6 bytes)
DATA_cabecera_45:
	defb 030h,025h,085h,08dh,0bah,08dh	; 6566

; ----------------------------------------------------------------------
; DATOS cabecera_46: cabecera del sonido 0x46: canales 0x30, prioridad 0x25 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x656c..0x6572  (6 bytes)
DATA_cabecera_46:
	defb 030h,025h,0efh,08dh,0f1h,08dh	; 656c

; ----------------------------------------------------------------------
; DATOS cabecera_47: cabecera del sonido 0x47: canales 0x30, prioridad 0x13 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6572..0x6578  (6 bytes)
DATA_cabecera_47:
	defb 030h,013h,034h,08eh,067h,08eh	; 6572

; ----------------------------------------------------------------------
; DATOS cabecera_48: cabecera del sonido 0x48: canales 0xFF, prioridad 0x30 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6578..0x658a  (18 bytes)
DATA_cabecera_48:
	defb 0ffh,030h,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh,098h,08eh	; 6578  .0................

; ----------------------------------------------------------------------
; DATOS cabecera_49: cabecera del sonido 0x49: canales 0x30, prioridad 0x02 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x658a..0x6590  (6 bytes)
DATA_cabecera_49:
	defb 030h,002h,098h,08eh,098h,08eh	; 658a

; ----------------------------------------------------------------------
; DATOS cabecera_4A: cabecera del sonido 0x4A: canales 0x30, prioridad 0x08 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6590..0x6596  (6 bytes)
DATA_cabecera_4A:
	defb 030h,008h,099h,08eh,0cch,08eh	; 6590

; ----------------------------------------------------------------------
; DATOS cabecera_4B: cabecera del sonido 0x4B: canales 0x30, prioridad 0x08 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x6596..0x659c  (6 bytes)
DATA_cabecera_4B:
	defb 030h,008h,0ffh,08eh,020h,08fh	; 6596

; ----------------------------------------------------------------------
; DATOS cabecera_4C: cabecera del sonido 0x4C: canales 0x30, prioridad 0x0B y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x659c..0x65a2  (6 bytes)
DATA_cabecera_4C:
	defb 030h,00bh,041h,08fh,056h,08fh	; 659c

; ----------------------------------------------------------------------
; DATOS cabecera_4D: cabecera del sonido 0x4D: canales 0x30, prioridad 0x0B y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x65a2..0x65a8  (6 bytes)
DATA_cabecera_4D:
	defb 030h,00bh,0a4h,085h,0a4h,085h	; 65a2

; ----------------------------------------------------------------------
; DATOS cabecera_4E: cabecera del sonido 0x4E: canales 0x30, prioridad 0x10 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x65a8..0x65ae  (6 bytes)
DATA_cabecera_4E:
	defb 030h,010h,055h,07ah,055h,07ah	; 65a8

; ----------------------------------------------------------------------
; DATOS cabecera_4F: cabecera del sonido 0x4F: canales 0x30, prioridad 0x0F y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x65ae..0x65b4  (6 bytes)
DATA_cabecera_4F:
	defb 030h,00fh,082h,08fh,08ch,08fh	; 65ae

; ----------------------------------------------------------------------
; DATOS cabecera_50: cabecera del sonido 0x50: canales 0x30, prioridad 0x11 y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x65b4..0x65ba  (6 bytes)
DATA_cabecera_50:
	defb 030h,011h,0c7h,08fh,0fah,08fh	; 65b4

; ----------------------------------------------------------------------
; DATOS cabecera_51: cabecera del sonido 0x51: canales 0xFF, prioridad 0x16 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x65ba..0x65cc  (18 bytes)
DATA_cabecera_51:
	defb 0ffh,016h,02bh,090h,070h,090h,08ch,090h,0aah,090h,0b4h,090h,0beh,090h,0c8h,090h,0d2h,090h	; 65ba  ..+.p.............

; ----------------------------------------------------------------------
; DATOS cabecera_52: cabecera del sonido 0x52: canales 0x30, prioridad 0x0D y
;   2 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (6
;   bytes)
;   0x65cc..0x65d2  (6 bytes)
DATA_cabecera_52:
	defb 030h,00dh,080h,091h,0d2h,091h	; 65cc

; ----------------------------------------------------------------------
; DATOS cabecera_53: cabecera del sonido 0x53: canales 0xFF, prioridad 0x47 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x65d2..0x65e4  (18 bytes)
DATA_cabecera_53:
	defb 0ffh,047h,05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 65d2  .G\}q}.}.}.}.}.}.}

; ----------------------------------------------------------------------
; DATOS cabecera_54: cabecera del sonido 0x54: canales 0xFF, prioridad 0x47 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x65e4..0x65f6  (18 bytes)
DATA_cabecera_54:
	defb 0ffh,047h,05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 65e4  .G\}q}.}.}.}.}.}.}

; ----------------------------------------------------------------------
; DATOS cabecera_55: cabecera del sonido 0x55: canales 0xFF, prioridad 0x47 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x65f6..0x6608  (18 bytes)
DATA_cabecera_55:
	defb 0ffh,047h,05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 65f6  .G\}q}.}.}.}.}.}.}

; ----------------------------------------------------------------------
; DATOS cabecera_56: cabecera del sonido 0x56: canales 0xFF, prioridad 0x47 y
;   8 partituras (p04:60B0 copia 18 bytes a 0xE1C4); lo leen p04:60A0 (18
;   bytes)
;   0x6608..0x661a  (18 bytes)
DATA_cabecera_56:
	defb 0ffh,047h,05ch,07dh,071h,07dh,080h,07dh,08fh,07dh,0a4h,07dh,0bbh,07dh,0c8h,07dh,0d7h,07dh	; 6608  .G\}q}.}.}.}.}.}.}

; ======================================================================
; CODIGO 0x661a..0x675c  (322 bytes)
; ======================================================================


sonido_cuadro:		; el sonido de un cuadro: el banco 10 si toca (0xE1F6) y los canales
	ld a,(0e1f6h)		;661a   ; con 0xE1F6 a 1, el banco 10 en 0xA000 (la musica de ese banco)
	or a			;661d
	jr z,L_6625		;661e
	ld a,00ah		;6620
	ld (0b000h),a		;6622   ; el mapper: pone en 0xA000 el banco de A
L_6625:
	ld a,(0e1dah)		;6625   ; A = la copia del registro 7 del PSG
	call L_6E31		;6628
	ld hl,0e1c2h		;662b   ; apunta a el estado del sonido (bits)
	bit 1,(hl)		;662e   ; con el bit 1 de 0xE1C2 (orden 0x88), solo los canales 3 y 4
	jp nz,L_66AF		;6630
	ld a,(0e1c2h)		;6633   ; bit 0 de 0xE1C2: p04:6A10
	bit 0,a		;6636
	call nz,L_6A10		;6638
	ld a,(0e1c2h)		;663b   ; bit 4: p04:6A94
	bit 4,a		;663e
	call nz,L_6A94		;6640
	ld a,001h		;6643   ; los ocho canales uno tras otro, con su bit en 0xE1DB
	ld (0e1dbh),a		;6645   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e000h		;6648   ; apunta a los 8 canales de sonido (0x2D bytes cada uno)
	call canal		;664c   ; canal: un cuadro del canal IX si suena
	ld a,002h		;664f
	ld (0e1dbh),a		;6651   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e02dh		;6654   ; el canal 2 del PSG
	call canal		;6658   ; canal: un cuadro del canal IX si suena
	ld a,004h		;665b
	ld (0e1dbh),a		;665d   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e05ah		;6660   ; el canal 3 del PSG
	call canal		;6664   ; canal: un cuadro del canal IX si suena
	ld a,008h		;6667
	ld (0e1dbh),a		;6669   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e087h		;666c   ; el canal 1 del SCC
	call canal		;6670   ; canal: un cuadro del canal IX si suena
	ld a,010h		;6673
	ld (0e1dbh),a		;6675   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e0b4h		;6678   ; el canal 2 del SCC
	call canal		;667c   ; canal: un cuadro del canal IX si suena
	ld a,020h		;667f
	ld (0e1dbh),a		;6681   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e0e1h		;6684   ; el canal 3 del SCC
	call canal		;6688   ; canal: un cuadro del canal IX si suena
	ld a,040h		;668b
	ld (0e1dbh),a		;668d   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e10eh		;6690   ; el canal 4 del SCC
	call canal		;6694   ; canal: un cuadro del canal IX si suena
	ld a,080h		;6697
	ld (0e1dbh),a		;6699   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e13bh		;669c   ; el canal 5 del SCC
	call canal		;66a0   ; canal: un cuadro del canal IX si suena
	call L_6D6E		;66a3   ; y lo que queda del cuadro (p04:6D6E)
	ret			;66a6
canal:		; un cuadro del canal IX si suena
	ld a,(ix+000h)		;66a7   ; IX+00 a 0: el canal no suena
	or a			;66aa
	call nz,canal_paso		;66ab   ; canal_paso: baja la cuenta del canal y, si llega a 0, lee la partitura
	ret			;66ae
L_66AF:
	ld a,004h		;66af   ; solo los canales 3 y 4 (orden 0x88)
	ld (0e1dbh),a		;66b1   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e05ah		;66b4
	call canal		;66b8   ; canal: un cuadro del canal IX si suena
	ld a,008h		;66bb
	ld (0e1dbh),a		;66bd   ; guarda el bit del canal que se interpreta (1, 2, 4... 0x80)
	ld ix,0e087h		;66c0
	call canal		;66c4   ; canal: un cuadro del canal IX si suena
	ld a,0bbh		;66c7   ; registro 7 del PSG = 0xBB
	ld (0e1dah),a		;66c9   ; guarda la copia del registro 7 del PSG
	call L_6D6E		;66cc
	ret			;66cf
canal_paso:		; baja la cuenta del canal y, si llega a 0, lee la partitura
	dec (ix+004h)		;66d0   ; la nota sigue sonando mientras la cuenta no llegue a 0
	jp nz,L_68BE		;66d3
	ld l,(ix+002h)		;66d6   ; HL = por donde va la partitura
	ld h,(ix+003h)		;66d9   ; lee por donde va la partitura (alto)
L_66DC:
	ld a,(hl)			;66dc   ; 0xFF acaba el canal
	cp 0ffh		;66dd
	jp z,acaba_canal		;66df   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	cp 0d0h		;66e2   ; de 0xD0 en adelante son ordenes: se cumplen y se sigue leyendo
	jr c,L_66ED		;66e4
	call orden		;66e6   ; orden: la orden 0xE0-0xFE de la partitura por la tabla de 0x6AFA
	inc hl			;66e9
	jp L_66DC		;66ea
L_66ED:
	bit 0,(ix+009h)		;66ed   ; una nota: segun el modo (IX+09) va a p04:6704, p04:6769 o a la bateria
	jp nz,L_6704		;66f1
	bit 1,(ix+009h)		;66f4   ; mira el bit 1 de el modo del canal (orden 0xFE)
	jp nz,L_6769		;66f8
	ld a,(ix+009h)		;66fb   ; lee el modo del canal (orden 0xFE)
	and 01ch		;66fe
	jp nz,L_67E2		;6700
	ret			;6703
L_6704:
	ld a,(hl)			;6704   ; modo con el bit 0: la cifra baja es la duracion
	and 00fh		;6705
	ld b,a			;6707
	ld a,(ix+014h)		;6708   ; duracion = IX+14 x (cifra baja + 1)
	jr z,L_6711		;670b
	ld e,a			;670d
L_670E:
	add a,e			;670e
	djnz L_670E		;670f
L_6711:
	ld (ix+004h),a		;6711   ; guarda la cuenta de la nota
	ld a,(hl)			;6714   ; la cifra alta es la nota (0-11 en la tabla; 12 o mas va a p04:6757)
	and 0f0h		;6715
	rrca			;6717
	rrca			;6718
	rrca			;6719
	rrca			;671a
	call guarda_partitura		;671b   ; la partitura sigue en el byte siguiente
	bit 7,(ix+009h)		;671e   ; en un guion de bateria (bit 7) no se toca el tono
	ret nz			;6722
	cp 00ch		;6723
	jr nc,L_6757		;6725
	ld hl,0675ch		;6727   ; HL = el divisor de la nota (tabla de 0x675C)
	ld e,a			;672a
	ld d,000h		;672b
	add hl,de			;672d
	ld l,(hl)			;672e
	ld h,000h		;672f
	ld a,(ix+016h)		;6731   ; doblado tantas veces como diga la octava (IX+16)
	or a			;6734
	jr z,L_673B		;6735
	ld b,a			;6737
L_6738:
	add hl,hl			;6738
	djnz L_6738		;6739
L_673B:
	ld (ix+010h),l		;673b   ; el periodo en IX+10/11
	ld (ix+011h),h		;673e
	ld e,(ix+015h)		;6741   ; E = IX+15 (operando de la 0xEA), retocado por p04:6A70 si 0xE1C2 lleva el bit 0 o el 4; va a IX+12
	ld a,(0e1c2h)		;6744   ; lee el estado del sonido (bits)
	and 011h		;6747
	call nz,L_6A70		;6749
	ld (ix+012h),e		;674c
	ld (ix+00dh),002h		;674f   ; IX+0D = 2 y p04:686D
	call L_686D		;6753
	ret			;6756
L_6757:
	ld (ix+00dh),000h		;6757   ; nota 12 o mas: IX+0D = 0
	ret			;675b

; ----------------------------------------------------------------------
; DATOS notas_psg: 13 bytes: el divisor de cada nota (de do a do) que p04:6727
;   lee con el indice < 12 (p04:6723) y dobla por la octava (p04:6738); el 13
;   no lo lee nadie; lo leen p04:6727 (13 bytes)
;   0x675c..0x6769  (13 bytes)
DATA_notas_psg:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h	; 675c  jd^YTOJFB?.85

; ======================================================================
; CODIGO 0x6769..0x6afa  (913 bytes)
; ======================================================================


L_6769:
	ld a,(ix+00dh)		;6769   ; modo con el bit 1: el largo de la nota depende de IX+0D & 3
	and 003h		;676c
	jr z,L_67D3		;676e   ; 0: no hay tono, solo la duracion (p04:67D3)
	cp 001h		;6770   ; 1: la cifra baja de la nota va a B
	jr z,L_67AA		;6772
	ld a,(hl)			;6774   ; 2 o 3: segun IX+0E, la nota lleva un byte mas
	bit 6,(ix+00eh)		;6775   ; con el bit 6 de IX+0E, el byte es el periodo bajo y se acaba
	jr nz,L_6796		;6779
	bit 5,(ix+00eh)		;677b   ; con el bit 5, la cifra alta a B y la baja al periodo alto
	jr nz,L_679B		;677f
	and 0f0h		;6781   ; sin ninguno: cifra alta a B, cifra baja al periodo alto
	ld b,a			;6783
	xor (hl)			;6784
	ld d,a			;6785
	inc hl			;6786   ; y el byte siguiente al periodo bajo (nota de dos bytes)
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
	and 0f0h		;679b   ; la cifra alta (B) es la del volumen
	rrca			;679d
	rrca			;679e
	rrca			;679f
	rrca			;67a0
	ld b,a			;67a1
	ld a,(hl)			;67a2   ; y la baja va al periodo alto
	and 00fh		;67a3
	ld (ix+011h),a		;67a5
	jr L_67AE		;67a8
L_67AA:
	ld a,(hl)			;67aa
	and 00fh		;67ab
	ld b,a			;67ad
L_67AE:
	ld a,(0e1dbh)		;67ae   ; en los canales del PSG (bit < 8) con el bit 2 de IX+0D, B = 0x10
	cp 008h		;67b1
	jr nc,L_67BD		;67b3
	bit 2,(ix+00dh)		;67b5   ; mira el bit 2 de IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	jr z,L_67BD		;67b9
	ld b,010h		;67bb
L_67BD:
	inc b			;67bd   ; IX+12 = B + 2
	inc b			;67be
	ld (ix+012h),b		;67bf
L_67C2:
	ld e,(ix+012h)		;67c2   ; E = IX+12, retocado por p04:6A70 si 0xE1C2 lleva el bit 0 o el 4
	ld a,(0e1c2h)		;67c5   ; lee el estado del sonido (bits)
	and 011h		;67c8
	call nz,L_6A70		;67ca
	ld (ix+012h),e		;67cd
	call L_686D		;67d0   ; y p04:686D con el nuevo valor
L_67D3:
	bit 7,(ix+009h)		;67d3   ; si no es un guion de bateria, guarda por donde va
	ret nz			;67d7
	call guarda_partitura		;67d8   ; guarda_partitura: IX+02/03 = HL + 1: por donde va la partitura
	ld a,(ix+013h)		;67db   ; la cuenta de la nota = IX+13 (la duracion de la orden 0xE0-0xE3)
	ld (ix+004h),a		;67de   ; guarda la cuenta de la nota
	ret			;67e1
L_67E2:
	set 7,(ix+009h)		;67e2   ; bateria: el bit 7 de IX+09 marca que se lee un guion
	call L_6704		;67e6   ; la duracion como en el modo 1 y A = la cifra alta
	ld b,a			;67e9
	call L_6819		;67ea   ; HL = la tabla de guiones de este modo y octava
	ld a,b			;67ed   ; HL = el guion de la cifra alta (palabra HL + 2 x A)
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
	set 1,(ix+009h)		;67f8   ; el guion se lee con el modo 2 (bit 1 de IX+09) por el mismo interprete
	call L_66DC		;67fc
	res 1,(ix+009h)		;67ff   ; y se vuelve al modo de antes
	res 7,(ix+009h)		;6803   ; pone a cero el bit 7 de el modo del canal (orden 0xFE)
	ld a,(ix+013h)		;6807   ; la cuenta del guion (IX+19) = IX+13
	ld (ix+019h),a		;680a   ; guarda la cuenta del guion de bateria
	inc hl			;680d   ; IX+17/18 = por donde va el guion
	ld (ix+017h),l		;680e   ; guarda por donde va el guion de bateria (bajo)
	ld (ix+018h),h		;6811   ; guarda por donde va el guion de bateria (alto)
	set 0,(ix+00eh)		;6814   ; bit 0 de IX+0E: hay guion en marcha
	ret			;6818
L_6819:
	bit 2,(ix+009h)		;6819   ; la tabla segun el bit de bateria del modo (2, 3 o 4) y la octava IX+2C (0 o 1)
	jp nz,L_682E		;681d
	bit 3,(ix+009h)		;6820   ; mira el bit 3 de el modo del canal (orden 0xFE)
	jp nz,L_6843		;6824
	bit 4,(ix+009h)		;6827   ; mira el bit 4 de el modo del canal (orden 0xFE)
	jp nz,L_6858		;682b
L_682E:
	ld a,(ix+02ch)		;682e   ; lee la octava que eligen los guiones de bateria
	cp 000h		;6831
	jp z,L_683B		;6833
	cp 001h		;6836
	jp z,L_683F		;6838
L_683B:
	ld hl,075d2h		;683b   ; bit 2, octava distinta de 1
	ret			;683e
L_683F:
	ld hl,076b9h		;683f   ; bit 2, octava 1
	ret			;6842
L_6843:
	ld a,(ix+02ch)		;6843   ; lee la octava que eligen los guiones de bateria
	cp 000h		;6846
	jp z,L_6850		;6848
	cp 001h		;684b
	jp z,L_6854		;684d
L_6850:
	ld hl,07798h		;6850   ; bit 3, octava distinta de 1
	ret			;6853
L_6854:
	ld hl,078ach		;6854   ; bit 3, octava 1
	ret			;6857
L_6858:
	ld a,(ix+02ch)		;6858   ; lee la octava que eligen los guiones de bateria
	cp 000h		;685b
	jp z,L_6865		;685d
	cp 001h		;6860
	jp z,L_6869		;6862
L_6865:
	ld hl,079c0h		;6865   ; bit 4, octava distinta de 1
	ret			;6868
L_6869:
	ld hl,07a24h		;6869   ; bit 4, octava 1
	ret			;686c
L_686D:
	call L_68F7		;686d   ; el periodo que sale, con la afinacion (p04:68F7)
	res 4,(ix+00eh)		;6870   ; quita el bit 4 de IX+0E y los bits 3 y 5 de IX+0F
	ld a,(ix+00fh)		;6874
	and 0d7h		;6877
	ld (ix+00fh),a		;6879
	xor a			;687c   ; las cuentas de IX+1D a IX+20 a 0
	ld (ix+01dh),a		;687d
	ld (ix+01eh),a		;6880
	ld (ix+01fh),a		;6883
	ld (ix+020h),a		;6886
	set 2,(ix+00fh)		;6889   ; bit 2 de IX+0F
	ld a,(ix+012h)		;688d   ; A = IX+12; con el bit 7 de IX+0E (orden 0xF7) se le resta IX+29, sin bajar de 0
	bit 7,(ix+00eh)		;6890   ; mira el bit 7 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	jr z,L_689D		;6894
	ld e,(ix+029h)		;6896   ; lee el operando de la orden 0xF7
	sub e			;6899
	call m,L_68BC		;689a
L_689D:
	ld (ix+00ch),a		;689d   ; IX+0C = A
	ld a,(0e1dbh)		;68a0   ; en un canal del PSG con el bit 2 de IX+0D, se queda asi
	cp 008h		;68a3
	jr nc,L_68AC		;68a5
	bit 2,(ix+00dh)		;68a7   ; mira el bit 2 de IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ret nz			;68ab
L_68AC:
	bit 1,(ix+00fh)		;68ac   ; con el bit 1 de IX+0F, IX+0C = IX+25 y quita el bit 2
	ret z			;68b0
	ld a,(ix+025h)		;68b1
	ld (ix+00ch),a		;68b4
	res 2,(ix+00fh)		;68b7
	ret			;68bb
L_68BC:
	xor a			;68bc   ; A = 0 (la resta se paso de 0)
	ret			;68bd
L_68BE:
	bit 0,(ix+00eh)		;68be   ; mientras suena la nota: el guion de bateria si lo hay
	jp nz,L_68D4		;68c2
	bit 2,(ix+00eh)		;68c5   ; con el bit 2 de IX+0E, p04:6912
	call nz,L_6912		;68c9
	bit 0,(ix+00fh)		;68cc   ; con el bit 0 de IX+0F, p04:6960
	call nz,L_6960		;68d0
	ret			;68d3
L_68D4:
	dec (ix+019h)		;68d4   ; el guion: cuando su cuenta llega a 0, su siguiente nota
	ret nz			;68d7
	ld l,(ix+017h)		;68d8   ; lee por donde va el guion de bateria (bajo)
	ld h,(ix+018h)		;68db   ; lee por donde va el guion de bateria (alto)
	ld a,(hl)			;68de   ; 0xFF acaba el guion
	cp 0ffh		;68df
	jr z,L_68EB		;68e1
	set 7,(ix+009h)		;68e3   ; la siguiente nota del guion, otra vez con el bit 7
	call L_67F8		;68e7
	ret			;68ea
L_68EB:
	res 0,(ix+00eh)		;68eb   ; fin del guion: IX+0C y IX+0D a 0
	xor a			;68ef
	ld (ix+00ch),a		;68f0
	ld (ix+00dh),a		;68f3   ; guarda IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ret			;68f6
L_68F7:
	ld e,(ix+010h)		;68f7   ; IX+0A/0B = el periodo (IX+10/11), mas IX+26 con el bit 1 de IX+0E (orden 0xEE)
	ld d,(ix+011h)		;68fa
	bit 1,(ix+00eh)		;68fd   ; mira el bit 1 de IX+0E (marcas de las ordenes 0xEE-0xF7)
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
	inc (ix+01eh)		;6912   ; IX+1E cuenta cuadros
	ld a,(ix+01eh)		;6915
	ld b,(ix+00eh)		;6918   ; con el bit 3 de IX+0E y sin el 4, espera IX+1A cuadros la primera vez
	bit 4,b		;691b
	jr nz,L_6931		;691d
	bit 3,b		;691f
	jr z,L_6931		;6921
	cp (ix+01ah)		;6923
	ret nz			;6926
	ld (ix+01eh),000h		;6927   ; y pone el bit 4
	set 4,(ix+00eh)		;692b   ; pone a uno el bit 4 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	jr L_6935		;692f
L_6931:
	cp (ix+01bh)		;6931   ; si no, cada IX+1B cuadros
	ret nz			;6934
L_6935:
	ld e,(ix+00ah)		;6935   ; suma y resta IX+1C al periodo, una vez cada cosa (IX+1D cambia de signo)
	ld d,(ix+00bh)		;6938   ; DE = el periodo; B = lo que se mueve (IX+1C)
	ld b,(ix+01ch)		;693b
	ld a,(ix+01dh)		;693e   ; IX+1D alterna entre 0 y 0xFF: una vez suma, la otra resta
	cpl			;6941
	ld (ix+01dh),a		;6942
	and a			;6945
	ld a,e			;6946
	jr nz,L_6950		;6947
	add a,b			;6949   ; suma
	ld e,a			;694a
	jr nc,L_6955		;694b
	inc d			;694d
	jr L_6955		;694e
L_6950:
	sub b			;6950   ; resta
	ld e,a			;6951
	jr nc,L_6955		;6952
	dec d			;6954
L_6955:
	ld (ix+00ah),e		;6955   ; el periodo nuevo y la cuenta a 0
	ld (ix+00bh),d		;6958
	ld (ix+01eh),000h		;695b
	ret			;695f
L_6960:
	ld a,(0e1dbh)		;6960   ; en un canal del PSG con el bit 2 de IX+0D no se toca
	cp 008h		;6963
	jr nc,L_696C		;6965
	bit 2,(ix+00dh)		;6967   ; mira el bit 2 de IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ret nz			;696b
L_696C:
	call L_6973		;696c   ; IX+0C = lo que da p04:6973
	ld (ix+00ch),e		;696f
	ret			;6972
L_6973:
	ld e,(ix+00ch)		;6973   ; E = IX+0C; IX+1F cuenta cuadros
	inc (ix+01fh)		;6976
	ld b,(ix+01fh)		;6979
	bit 5,(ix+00fh)		;697c   ; los bits 2, 3 y 5 de IX+0F dicen en que tramo va
	jr nz,L_69F7		;6980
	bit 3,(ix+00fh)		;6982
	jr nz,L_69B5		;6986
	bit 2,(ix+00fh)		;6988
	jr nz,L_69A1		;698c
	ld a,e			;698e   ; tramo primero: sube de 1 en 1 hasta IX+12 y pone el bit 2
	inc a			;698f
	ld e,a			;6990
	cp (ix+012h)		;6991
	ret c			;6994
	set 2,(ix+00fh)		;6995
	ld e,(ix+012h)		;6999
	ld (ix+01fh),000h		;699c
	ret			;69a0
L_69A1:
	ld a,e			;69a1   ; bit 2: baja de 1 en 1 (sin pasar de 0) durante IX+21 cuadros y pone el bit 3
	dec a			;69a2
	jp m,L_69A7		;69a3
	ld e,a			;69a6
L_69A7:
	ld a,b			;69a7   ; al cabo de IX+21 cuadros, al tramo del bit 3
	cp (ix+021h)		;69a8
	ret c			;69ab
	ld (ix+01fh),000h		;69ac
	set 3,(ix+00fh)		;69b0
	ret			;69b4
L_69B5:
	bit 4,(ix+00fh)		;69b5   ; bit 3: si la nota va a acabar (IX+04 <= IX+24), al tramo del bit 5
	jp nz,L_69E1		;69b9
	ld a,(ix+024h)		;69bc
	cp (ix+004h)		;69bf   ; compara con la cuenta de la nota
	call nc,L_6A03		;69c2
	ld a,b			;69c5   ; cada IX+22 cuadros baja 1, y al cabo de IX+23 veces pone el bit 5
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
	ld a,(ix+022h)		;69e1   ; con el bit 4 de IX+0F: le resta IX+22 (sin bajar de 0) y a los IX+23 cuadros el bit 5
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
	ld a,(ix+004h)		;69f7   ; bit 5: cuando quedan menos de IX+24 cuadros de nota, baja de 1 en 1
	cp (ix+024h)		;69fa
	ret nc			;69fd
	ld a,e			;69fe
	dec a			;69ff
	ret m			;6a00
	ld e,a			;6a01
	ret			;6a02
L_6A03:
	set 5,(ix+00fh)		;6a03   ; al tramo del bit 5
	ret			;6a07
guarda_partitura:		; IX+02/03 = HL + 1: por donde va la partitura
	inc hl			;6a08   ; HL + 1: la partitura sigue en el byte siguiente
	ld (ix+002h),l		;6a09   ; guarda por donde va la partitura (bajo)
	ld (ix+003h),h		;6a0c   ; guarda por donde va la partitura (alto)
	ret			;6a0f
L_6A10:
	ld de,0e1d6h		;6a10   ; el fundido de salida (ordenes 0x81/0x82): B = 0x25 cuadros por paso, C = 0x0A pasos
	ld a,(de)			;6a13
	ld b,a			;6a14
	inc de			;6a15
	ld a,(de)			;6a16
	ld c,a			;6a17
	ld hl,0e1d8h		;6a18   ; 0xE1D8 cuenta los cuadros del paso
	inc (hl)			;6a1b
	ld a,(hl)			;6a1c
	cp b			;6a1d
	ret nz			;6a1e
	ld (hl),000h		;6a1f   ; y 0xE1D9 los pasos, que p04:6A70 resta al volumen
	inc hl			;6a21
	inc (hl)			;6a22
	ld a,(hl)			;6a23
	cp c			;6a24
	ret nz			;6a25
	ld hl,0e1c2h		;6a26   ; al ultimo paso: se acaba el fundido
	res 0,(hl)		;6a29
	xor a			;6a2b
	ld hl,0e1d8h		;6a2c
	ld (hl),a			;6a2f
	inc hl			;6a30
	ld (hl),a			;6a31
	ld a,(0e02dh)		;6a32   ; los canales 3 y 4 solo se paran si llevan el mismo sonido que el 2
	ld e,a			;6a35
	ld a,(0e05ah)		;6a36
	cp e			;6a39
	jr nz,L_6A4A		;6a3a
	ld ix,0e05ah		;6a3c
	call acaba_canal		;6a40   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	ld ix,0e087h		;6a43
	call acaba_canal		;6a47   ; acaba_canal: el 0xFF de la partitura: apaga el canal
L_6A4A:
	ld de,0002dh		;6a4a   ; y se paran los canales 1, 2 y los cinco del SCC
	ld ix,0e000h		;6a4d   ; apunta a los 8 canales de sonido (0x2D bytes cada uno)
	call acaba_canal		;6a51   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	add ix,de		;6a54
	call acaba_canal		;6a56   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	ld ix,0e0b4h		;6a59
	call acaba_canal		;6a5d   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	add ix,de		;6a60
	call acaba_canal		;6a62   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	add ix,de		;6a65
	call acaba_canal		;6a67   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	add ix,de		;6a6a
	call acaba_canal		;6a6c   ; acaba_canal: el 0xFF de la partitura: apaga el canal
	ret			;6a6f
L_6A70:
	ld a,(0e02dh)		;6a70   ; el fundido: resta 0xE1D9 a E
	ld b,a			;6a73
	ld a,(0e05ah)		;6a74   ; si los canales 2 y 3 llevan sonidos distintos, el 3 y el 4 (bits 2-3) no se tocan
	cp b			;6a77
	jr z,L_6A80		;6a78
	ld a,(0e1dbh)		;6a7a   ; lee el bit del canal que se interpreta (1, 2, 4... 0x80)
	and 0f3h		;6a7d
	ret z			;6a7f
L_6A80:
	bit 2,(ix+00dh)		;6a80   ; con el bit 2 de IX+0D, E = 0
	jr nz,L_6A91		;6a84
	ld a,(0e1d9h)		;6a86   ; E = E - 0xE1D9, o 0 si se pasa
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
	ld hl,0e1d8h		;6a94   ; el fundido de entrada (orden 0x85): cada 0x25 cuadros 0xE1D9 baja de 9 a 0
	inc (hl)			;6a97
	ld a,(hl)			;6a98
	cp 025h		;6a99
	ret nz			;6a9b
	ld (hl),000h		;6a9c
	inc hl			;6a9e
	dec (hl)			;6a9f
	ret nz			;6aa0
	ld hl,0e1c2h		;6aa1   ; al llegar a 0, se acaba (bit 4 de 0xE1C2 quitado)
	res 4,(hl)		;6aa4
	ld hl,0e1d8h		;6aa6
	ld (hl),000h		;6aa9
	ret			;6aab
acaba_canal:		; el 0xFF de la partitura: apaga el canal
	xor a			;6aac   ; el canal parado: sonido, prioridad, repeticiones, periodo, IX+0C y marcas a 0
	ld (ix+000h),a		;6aad   ; guarda el canal en marcha (su sonido)
	ld (ix+001h),a		;6ab0   ; guarda la prioridad (y el operando de la orden 0xDE)
	ld (ix+005h),a		;6ab3   ; guarda la cuenta de la repeticion 0xFB
	ld (ix+006h),a		;6ab6   ; guarda la cuenta de la repeticion 0xFC
	ld (ix+00ah),a		;6ab9
	ld (ix+00bh),a		;6abc
	ld (ix+00ch),a		;6abf
	ld (ix+00dh),a		;6ac2   ; guarda IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ld (ix+00eh),a		;6ac5   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ld (ix+00fh),a		;6ac8
	ld a,(0e1dbh)		;6acb   ; en los canales del PSG (bit < 8) se recogen las marcas de 0xE1DE
	cp 008h		;6ace
	ret nc			;6ad0
	cp 004h		;6ad1   ; canal 3 (bit 2): quita el bit 1 de 0xE1DE y, si estaba el 3, lo cambia por el 2
	ld hl,0e1deh		;6ad3   ; apunta a las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	jr nz,L_6AE2		;6ad6
	res 1,(hl)		;6ad8
	bit 3,(hl)		;6ada
	ret z			;6adc
	res 3,(hl)		;6add
	set 2,(hl)		;6adf
	ret			;6ae1
L_6AE2:
	res 3,(hl)		;6ae2   ; los demas quitan el bit 3
	ret			;6ae4
orden:		; la orden 0xE0-0xFE de la partitura por la tabla de 0x6AFA
	cp 0e0h		;6ae5   ; de 0xD0 a 0xDF, p04:6D4F
	jp c,orden_d		;6ae7   ; orden_d: la orden 0xD0-0xDF de la partitura: octava, 0xDE y 0xDF
	and 01fh		;6aea   ; HL = el destino de la orden: palabra 0x6AFA + 2 x (orden & 0x1F)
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
	jp (hl)			;6af9   ; la orden; vuelve al interprete con HL en su ultimo byte

; ----------------------------------------------------------------------
; DATOS ordenes: 31 destinos, uno por orden de la partitura de 0xE0 a 0xFE
;   (p04:6AE5: HL = 0x6AFA + 2 x (orden & 0x1F); jp (hl) en p04:6AF9); el 0xFF
;   no llega aqui (lo mira antes p04:66DD); lo leen p04:6AF9 (62 bytes)
;   0x6afa..0x6b38  (62 bytes)
DATA_ordenes:
	defw 06b38h,06b4eh,06b38h,06b4eh,06b6bh,06b95h,06ba9h,06bb9h	; 6afa
	defw 06bcbh,06bdch,06be3h,06beah,06c3dh,06c47h,06c4eh,06c59h	; 6b0a
	defw 06c5fh,06c69h,06c84h,06c93h,06c99h,06c9fh,06ca5h,06cafh	; 6b1a
	defw 06cbah,06cd4h,06cdfh,06ce7h,06d01h,06d16h,06d19h	; 6b2a

; ======================================================================
; CODIGO 0x6b38..0x6e42  (778 bytes)
; ======================================================================


L_6B38:
	pop hl			;6b38   ; ordenes 0xE0 y 0xE2: se descarta la vuelta (pop hl: HL vuelve a la orden)
L_6B39:
	res 6,(ix+00eh)		;6b39   ; IX+0D = orden & 3 y quita el bit 6 de IX+0E
	ld a,(hl)			;6b3d
	and 003h		;6b3e
	ld (ix+00dh),a		;6b40   ; guarda IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ld b,a			;6b43
	inc hl			;6b44   ; IX+13 = el byte siguiente (la duracion)
	ld a,(hl)			;6b45
	ld (ix+013h),a		;6b46   ; guarda la duracion de la nota (orden 0xE0-0xE3)
	ld a,b			;6b49   ; con orden & 3 = 0 no hay operando: HL vuelve atras
	or a			;6b4a
	ret nz			;6b4b
	dec hl			;6b4c
	ret			;6b4d
L_6B4E:
	pop hl			;6b4e   ; ordenes 0xE1 y 0xE3: ademas marcan el ruido en 0xE1DE
	ld a,(0e1dbh)		;6b4f   ; en el canal 3 del PSG (bit 4): bit 0 de 0xE1DE puesto y el 1 quitado
	cp 004h		;6b52
	ld a,(0e1deh)		;6b54   ; lee las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	jr nz,L_6B62		;6b57
	set 0,a		;6b59
	res 1,a		;6b5b
	ld (0e1deh),a		;6b5d   ; guarda las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	jr L_6B39		;6b60
L_6B62:
	set 2,a		;6b62   ; en los otros: bit 2 puesto y el 3 quitado
	res 3,a		;6b64
	ld (0e1deh),a		;6b66   ; guarda las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	jr L_6B39		;6b69
L_6B6B:
	pop hl			;6b6b   ; orden 0xE4 [n]: el periodo del ruido (n & 0x1F)
	inc hl			;6b6c
	ld a,(hl)			;6b6d
	and 01fh		;6b6e
	ld b,a			;6b70
	ld a,(0e1dbh)		;6b71   ; en el canal 3 del PSG va a 0xE1DC (bit 0 de 0xE1DE)
	cp 004h		;6b74
	ld a,b			;6b76
	jr nz,L_6B87		;6b77
	ld (0e1dch),a		;6b79
	ld a,(0e1deh)		;6b7c   ; lee las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	set 0,a		;6b7f
	res 1,a		;6b81
	ld (0e1deh),a		;6b83   ; guarda las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ret			;6b86
L_6B87:
	ld (0e1ddh),a		;6b87   ; en los otros a 0xE1DD (bit 2)
	ld a,(0e1deh)		;6b8a   ; lee las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	set 2,a		;6b8d
	res 3,a		;6b8f
	ld (0e1deh),a		;6b91   ; guarda las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ret			;6b94
L_6B95:
	pop hl			;6b95   ; orden 0xE5 [forma][fino][grueso]: la envolvente del PSG
	inc hl			;6b96
	res 3,(ix+00dh)		;6b97   ; quita el bit 3 de IX+0D
	ld a,(hl)			;6b9b   ; 0xE1DF = la forma (registro 13) y bit 5 de 0xE1DE
	ld (0e1dfh),a		;6b9c
	ld de,0e1deh		;6b9f   ; apunta a las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ld a,(de)			;6ba2
	set 5,a		;6ba3
	ld (de),a			;6ba5
	jp L_6BAA		;6ba6
L_6BA9:
	pop hl			;6ba9   ; orden 0xE6 [fino][grueso]: sin la forma
L_6BAA:
	inc hl			;6baa   ; 0xE1E1 = el periodo fino de la envolvente (registro 12) y bit 6 de 0xE1DE
	ld a,(hl)			;6bab
	ld (0e1e1h),a		;6bac
	ld de,0e1deh		;6baf   ; apunta a las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ld a,(de)			;6bb2
	set 6,a		;6bb3
	ld (de),a			;6bb5
	jp L_6BBA		;6bb6
L_6BB9:
	pop hl			;6bb9   ; orden 0xE7 [grueso]
L_6BBA:
	inc hl			;6bba   ; 0xE1E0 = el periodo grueso (registro 11) y bit 7 de 0xE1DE
	ld a,(hl)			;6bbb
	ld (0e1e0h),a		;6bbc
	ld de,0e1deh		;6bbf   ; apunta a las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ld a,(de)			;6bc2
	set 7,a		;6bc3
	ld (de),a			;6bc5
	set 2,(ix+00dh)		;6bc6   ; y el bit 2 de IX+0D: el volumen lo lleva la envolvente
	ret			;6bca
L_6BCB:
	pop hl			;6bcb   ; orden 0xE8: sin envolvente (bits 5-7 de 0xE1DE y 2-3 de IX+0D a 0)
	ld de,0e1deh		;6bcc   ; apunta a las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)
	ld a,(de)			;6bcf
	and 01fh		;6bd0
	ld (de),a			;6bd2
	ld a,(ix+00dh)		;6bd3   ; lee IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	and 0f3h		;6bd6
	ld (ix+00dh),a		;6bd8   ; guarda IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)
	ret			;6bdb
L_6BDC:
	pop hl			;6bdc   ; orden 0xE9 [n]: IX+14, lo que dura cada cifra de las notas del modo 0
	inc hl			;6bdd
	ld a,(hl)			;6bde
	ld (ix+014h),a		;6bdf   ; guarda el operando de la orden 0xE9
	ret			;6be2
L_6BE3:
	pop hl			;6be3   ; orden 0xEA [n]: IX+15
	inc hl			;6be4
	ld a,(hl)			;6be5
	ld (ix+015h),a		;6be6   ; guarda el operando de la orden 0xEA
	ret			;6be9
L_6BEA:
	pop hl			;6bea   ; orden 0xEB [a b][c d]: la envolvente de p04:6973
	inc hl			;6beb
	ld a,(ix+00fh)		;6bec   ; deja solo el bit 7 de IX+0F
	and 080h		;6bef
	ld (ix+00fh),a		;6bf1
	ld a,(hl)			;6bf4   ; cifra a: con 8 o mas, bit 2 de IX+0F (sin la subida)
	and 0f0h		;6bf5
	rrca			;6bf7
	rrca			;6bf8
	rrca			;6bf9
	rrca			;6bfa
	cp 008h		;6bfb
	jp nc,L_6C04		;6bfd
	set 2,(ix+00fh)		;6c00
L_6C04:
	res 3,a		;6c04   ; IX+21 = (a & 7) + 1; sin el bit 2, el bit 1
	inc a			;6c06
	bit 2,(ix+00fh)		;6c07
	jp nz,L_6C12		;6c0b
	set 1,(ix+00fh)		;6c0e
L_6C12:
	ld (ix+021h),a		;6c12
	ld a,(hl)			;6c15   ; cifra b: con 8 o mas, bit 4 de IX+0F
	and 00fh		;6c16
	cp 008h		;6c18
	jp c,L_6C21		;6c1a
	set 4,(ix+00fh)		;6c1d
L_6C21:
	res 3,a		;6c21   ; IX+22 = (b & 7) + 1
	inc a			;6c23
	ld (ix+022h),a		;6c24
	inc hl			;6c27   ; IX+23 = la cifra c e IX+24 = la d
	ld a,(hl)			;6c28
	and 0f0h		;6c29
	rrca			;6c2b
	rrca			;6c2c
	rrca			;6c2d
	rrca			;6c2e
	ld (ix+023h),a		;6c2f
	ld a,(hl)			;6c32
	and 00fh		;6c33
	ld (ix+024h),a		;6c35
	set 0,(ix+00fh)		;6c38   ; bit 0 de IX+0F: la envolvente en marcha
	ret			;6c3c
L_6C3D:
	pop hl			;6c3d   ; orden 0xEC: la apaga (bits 0 y 1 de IX+0F)
	res 0,(ix+00fh)		;6c3e
	res 1,(ix+00fh)		;6c42
	ret			;6c46
L_6C47:
	pop hl			;6c47   ; orden 0xED [n]: IX+25
	inc hl			;6c48
	ld a,(hl)			;6c49
	ld (ix+025h),a		;6c4a
	ret			;6c4d
L_6C4E:
	pop hl			;6c4e   ; orden 0xEE [n]: la afinacion IX+26, sumada al periodo (bit 1 de IX+0E)
	inc hl			;6c4f
	ld a,(hl)			;6c50
	ld (ix+026h),a		;6c51
	set 1,(ix+00eh)		;6c54   ; pone a uno el bit 1 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c58
L_6C59:
	pop hl			;6c59   ; orden 0xEF: sin afinacion
	res 1,(ix+00eh)		;6c5a   ; pone a cero el bit 1 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c5e
L_6C5F:
	pop hl			;6c5f   ; orden 0xF0: quita los bits 0, 2, 3 y 4 de IX+0E
	ld a,(ix+00eh)		;6c60   ; lee IX+0E (marcas de las ordenes 0xEE-0xF7)
	and 0e2h		;6c63
	ld (ix+00eh),a		;6c65   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c68
L_6C69:
	pop hl			;6c69   ; orden 0xF1 [a b]: el vibrato de p04:6912 (bits 2 y 4 de IX+0E)
	inc hl			;6c6a
	ld a,(ix+00eh)		;6c6b   ; lee IX+0E (marcas de las ordenes 0xEE-0xF7)
	or 014h		;6c6e
	ld (ix+00eh),a		;6c70   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ld a,(hl)			;6c73   ; IX+1C = b (cuanto se mueve el periodo) e IX+1B = a (cada cuantos cuadros)
	and 00fh		;6c74
	ld (ix+01ch),a		;6c76
	ld a,(hl)			;6c79
	and 0f0h		;6c7a
	rrca			;6c7c
	rrca			;6c7d
	rrca			;6c7e
	rrca			;6c7f
	ld (ix+01bh),a		;6c80
	ret			;6c83
L_6C84:
	pop hl			;6c84   ; orden 0xF2 [n]: IX+1A = n, la espera antes del vibrato (bits 2 y 3)
	inc hl			;6c85
	ld a,(hl)			;6c86
	ld (ix+01ah),a		;6c87
	ld a,(ix+00eh)		;6c8a   ; lee IX+0E (marcas de las ordenes 0xEE-0xF7)
	or 00ch		;6c8d
	ld (ix+00eh),a		;6c8f   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c92
L_6C93:
	pop hl			;6c93   ; orden 0xF3: quita el bit 3 de IX+0E (sin espera)
	res 3,(ix+00eh)		;6c94   ; pone a cero el bit 3 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c98
L_6C99:
	pop hl			;6c99   ; orden 0xF4: bit 6 de IX+0E (notas de un byte: el periodo bajo)
	set 6,(ix+00eh)		;6c9a   ; pone a uno el bit 6 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6c9e
L_6C9F:
	pop hl			;6c9f   ; orden 0xF5: bit 5 de IX+0E
	set 5,(ix+00eh)		;6ca0   ; pone a uno el bit 5 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6ca4
L_6CA5:
	pop hl			;6ca5   ; orden 0xF6: quita los bits 5 y 6
	ld a,(ix+00eh)		;6ca6   ; lee IX+0E (marcas de las ordenes 0xEE-0xF7)
	and 09fh		;6ca9
	ld (ix+00eh),a		;6cab   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6cae
L_6CAF:
	pop hl			;6caf   ; orden 0xF7 [n]: bit 7 de IX+0E e IX+29 = n, que p04:688D resta
	set 7,(ix+00eh)		;6cb0   ; pone a uno el bit 7 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	inc hl			;6cb4
	ld a,(hl)			;6cb5
	ld (ix+029h),a		;6cb6   ; guarda el operando de la orden 0xF7
	ret			;6cb9
L_6CBA:
	pop hl			;6cba   ; orden 0xF8 [n]: la onda n del SCC (palabra 0x70EC + 2 x n) en IX+27/28
	inc hl			;6cbb
	ld a,(hl)			;6cbc
	ld de,070ech		;6cbd
	add a,a			;6cc0
	add a,e			;6cc1
	ld e,a			;6cc2
	jr nc,L_6CC6		;6cc3
	inc d			;6cc5
L_6CC6:
	ld a,(de)			;6cc6
	ld (ix+027h),a		;6cc7
	inc de			;6cca
	ld a,(de)			;6ccb
	ld (ix+028h),a		;6ccc
	set 7,(ix+00fh)		;6ccf   ; bit 7 de IX+0F: p04:7079 la copiara al SCC
	ret			;6cd3
L_6CD4:
	pop hl			;6cd4   ; orden 0xF9 [lo hi]: llama a una subpartitura; la vuelta en IX+07/08
	call L_6CF3		;6cd5
	ld (ix+007h),e		;6cd8   ; guarda la vuelta de la subpartitura 0xF9 (bajo)
	ld (ix+008h),d		;6cdb   ; guarda la vuelta de la subpartitura 0xF9 (alto)
	ret			;6cde
L_6CDF:
	pop hl			;6cdf   ; orden 0xFA: vuelve de la subpartitura
	ld l,(ix+007h)		;6ce0   ; lee la vuelta de la subpartitura 0xF9 (bajo)
	ld h,(ix+008h)		;6ce3   ; lee la vuelta de la subpartitura 0xF9 (alto)
	ret			;6ce6
L_6CE7:
	pop hl			;6ce7   ; orden 0xFB [veces][lo hi]: repite saltando a lo hi hasta IX+05 = veces
	inc hl			;6ce8
	ld a,(ix+005h)		;6ce9   ; lee la cuenta de la repeticion 0xFB
	inc a			;6cec
	cp (hl)			;6ced
	jr z,L_6CFA		;6cee
	ld (ix+005h),a		;6cf0   ; guarda la cuenta de la repeticion 0xFB
L_6CF3:
	inc hl			;6cf3   ; HL = el destino - 1 (el interprete suma 1), DE = el ultimo byte de la orden
	ld e,(hl)			;6cf4
	inc hl			;6cf5
	ld d,(hl)			;6cf6
	ex de,hl			;6cf7
	dec hl			;6cf8
	ret			;6cf9
L_6CFA:
	inc hl			;6cfa   ; acabadas las vueltas, la cuenta a 0 y sigue detras
	inc hl			;6cfb
	ld (ix+005h),000h		;6cfc   ; la cuenta de la repeticion 0xFB = 0x00
	ret			;6d00
L_6D01:
	pop hl			;6d01   ; orden 0xFC: la otra repeticion, con IX+06
	inc hl			;6d02
	ld a,(ix+006h)		;6d03   ; lee la cuenta de la repeticion 0xFC
	inc a			;6d06
	cp (hl)			;6d07
	jr z,L_6D0F		;6d08
	ld (ix+006h),a		;6d0a   ; guarda la cuenta de la repeticion 0xFC
	jr L_6CF3		;6d0d
L_6D0F:
	inc hl			;6d0f
	inc hl			;6d10
	ld (ix+006h),000h		;6d11   ; la cuenta de la repeticion 0xFC = 0x00
	ret			;6d15
L_6D16:
	pop hl			;6d16   ; orden 0xFD [lo hi]: salta
	jr L_6CF3		;6d17
L_6D19:
	pop hl			;6d19   ; orden 0xFE [modo]: IX+09 = modo
	inc hl			;6d1a
	ld b,(ix+009h)		;6d1b   ; lee el modo del canal (orden 0xFE)
	ld a,(hl)			;6d1e
	ld (ix+009h),a		;6d1f   ; guarda el modo del canal (orden 0xFE)
	cp 001h		;6d22   ; al modo 1 desde otro, vuelve IX+0E/0F de IX+2A/2B
	ld a,b			;6d24
	jp z,L_6D3F		;6d25
	cp 001h		;6d28   ; del 1 a otro, guarda IX+0E/0F en IX+2A/2B y los pone a 0
	ret nz			;6d2a
	ld a,(ix+00eh)		;6d2b   ; lee IX+0E (marcas de las ordenes 0xEE-0xF7)
	ld (ix+02ah),a		;6d2e   ; guarda IX+0E guardado al salir del modo 1 (orden 0xFE)
	ld a,(ix+00fh)		;6d31
	ld (ix+02bh),a		;6d34   ; guarda IX+0F guardado al salir del modo 1 (orden 0xFE)
	xor a			;6d37
	ld (ix+00eh),a		;6d38   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ld (ix+00fh),a		;6d3b
	ret			;6d3e
L_6D3F:
	cp 001h		;6d3f
	ret z			;6d41
	ld a,(ix+02ah)		;6d42   ; lee IX+0E guardado al salir del modo 1 (orden 0xFE)
	ld (ix+00eh),a		;6d45   ; guarda IX+0E (marcas de las ordenes 0xEE-0xF7)
	ld a,(ix+02bh)		;6d48   ; lee IX+0F guardado al salir del modo 1 (orden 0xFE)
	ld (ix+00fh),a		;6d4b
	ret			;6d4e
orden_d:		; la orden 0xD0-0xDF de la partitura: octava, 0xDE y 0xDF
	ld a,(hl)			;6d4f
	and 00fh		;6d50
	cp 006h		;6d52
	jr nc,L_6D5D		;6d54
	ld (ix+016h),a		;6d56   ; guarda la octava (ordenes 0xD0-0xD5)
	ld (ix+02ch),a		;6d59   ; guarda la octava que eligen los guiones de bateria
	ret			;6d5c
L_6D5D:
	cp 00eh		;6d5d
	ret c			;6d5f
	jp z,L_6D68		;6d60
	res 7,(ix+00eh)		;6d63   ; pone a cero el bit 7 de IX+0E (marcas de las ordenes 0xEE-0xF7)
	ret			;6d67
L_6D68:
	inc hl			;6d68
	ld a,(hl)			;6d69
	ld (ix+001h),a		;6d6a   ; guarda la prioridad (y el operando de la orden 0xDE)
	ret			;6d6d
L_6D6E:
	call L_6D75		;6d6e   ; al final del cuadro: los registros del PSG y luego el SCC (p04:6E4E)
	call L_6E4E		;6d71
	ret			;6d74
L_6D75:
	call L_6D82		;6d75   ; periodos y volumenes, ruido, envolvente y mezclador
	call L_6DB7		;6d78
	call L_6DE0		;6d7b
	call L_6E0E		;6d7e
	ret			;6d81
L_6D82:
	ld b,000h		;6d82   ; los tres canales del PSG: registros 0-1 y 8, 2-3 y 9, 4-5 y 10
	ld c,008h		;6d84
	ld hl,0e00ah		;6d86
	call L_6D99		;6d89
	ld hl,0e037h		;6d8c
	call L_6D99		;6d8f
	ld hl,0e064h		;6d92
	call L_6D99		;6d95
	ret			;6d98
L_6D99:
	ld e,(hl)			;6d99   ; el periodo (IX+0A/0B) en los dos registros de tono
	ld a,b			;6d9a
	call 00093h		;6d9b   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;6d9e
	inc b			;6d9f
	ld e,(hl)			;6da0
	ld a,b			;6da1
	call 00093h		;6da2   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;6da5
	ld e,(hl)			;6da6   ; IX+0C en el de volumen, salvo con el bit 3 de IX+0D
	ld a,c			;6da7
	inc b			;6da8
	inc c			;6da9
	inc hl			;6daa
	bit 3,(hl)		;6dab
	ret nz			;6dad
	call 00093h		;6dae   ; BIOS WRTPSG - Writes data to PSG-register
	bit 2,(hl)		;6db1   ; con el bit 2 de IX+0D, pone el 3: el volumen solo se escribe una vez
	ret z			;6db3
	set 3,(hl)		;6db4
	ret			;6db6
L_6DB7:
	ld hl,0e1deh		;6db7   ; el registro 6 (el ruido): 0xE1DC si lo pide el bit 0 de 0xE1DE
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
	bit 1,(hl)		;6dcc   ; o 0xE1DD con el bit 2 (y el 1 sin poner)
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
	ld hl,0e1deh		;6de0   ; la envolvente: registro 11 = 0xE1E0 si lo pide el bit 7 de 0xE1DE
	bit 7,(hl)		;6de3
	ret z			;6de5
	res 7,(hl)		;6de6
	ld a,(0e1e0h)		;6de8
	ld e,a			;6deb
	ld a,00bh		;6dec
	call 00093h		;6dee   ; BIOS WRTPSG - Writes data to PSG-register
	bit 6,(hl)		;6df1   ; registro 12 = 0xE1E1 con el bit 6
	ret z			;6df3
	res 6,(hl)		;6df4
	ld a,(0e1e1h)		;6df6
	ld e,a			;6df9
	ld a,00ch		;6dfa
	call 00093h		;6dfc   ; BIOS WRTPSG - Writes data to PSG-register
	bit 5,(hl)		;6dff   ; y registro 13 = 0xE1DF (la forma) con el bit 5
	ret z			;6e01
	res 5,(hl)		;6e02
	ld a,(0e1dfh)		;6e04
	ld e,a			;6e07
	ld a,00dh		;6e08
	call 00093h		;6e0a   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6e0d
L_6E0E:
	ld hl,0e00dh		;6e0e   ; el mezclador (registro 7): IX+0D & 3 de cada canal del PSG por las tablas de 0x6E42, 0x6E46 y 0x6E4A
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
	ld a,(hl)			;6e2e   ; los tres juntos con or
	or b			;6e2f
	or c			;6e30
L_6E31:
	ld e,a			;6e31   ; guarda la copia en 0xE1DA y lo escribe con WRTPSG
	ld (0e1dah),a		;6e32   ; guarda la copia del registro 7 del PSG
	ld a,007h		;6e35
	call 00093h		;6e37   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;6e3a
L_6E3B:
	and 003h		;6e3b   ; HL = HL + (A & 3)
	ld e,a			;6e3d
	ld d,000h		;6e3e
	add hl,de			;6e40
	ret			;6e41

; ----------------------------------------------------------------------
; DATOS resto_6E42: lo apuntan con el banco puesto p04:6E12 (0x6E42), p04:6E1D
;   (0x6E46), p04:6E28 (0x6E4A); el tamano es lo que hay hasta lo siguiente,
;   no sale de recorrerlo; lo leen p04:6E12, p04:6E1D, p04:6E28 (12 bytes)
;   0x6e42..0x6e4e  (12 bytes)
DATA_resto_6E42:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 6e42  ............

; ======================================================================
; CODIGO 0x6e4e..0x70ec  (670 bytes)
; ======================================================================


L_6E4E:
	call L_6E5B		;6e4e   ; el SCC: lo que cambio, el canal que suena, los registros y las ondas
	call L_6F60		;6e51
	call L_6FB2		;6e54
	call L_7079		;6e57
	ret			;6e5a
L_6E5B:
	ld ix,0e1e2h		;6e5b   ; compara cada canal del SCC con su copia y marca en 0xE1E2/0xE1E3 lo que cambia
	ld bc,0e1eeh		;6e5f   ; BC = las copias de los volumenes (0xE1EE), DE = las de los periodos (0xE1E4)
	ld de,0e1e4h		;6e62
	ld hl,0e091h		;6e65   ; HL = el periodo (IX+0A) del canal 1 del SCC
	ld a,(de)			;6e68   ; el byte bajo: si cambia, bit 0 de 0xE1E2 y copia nueva
	res 0,(ix+000h)		;6e69
	cp (hl)			;6e6d
	jr z,L_6E76		;6e6e
	set 0,(ix+000h)		;6e70
	ld a,(hl)			;6e74
	ld (de),a			;6e75
L_6E76:
	inc de			;6e76
	inc hl			;6e77
	ld a,(de)			;6e78   ; el alto: bit 1
	res 1,(ix+000h)		;6e79
	cp (hl)			;6e7d
	jr z,L_6E86		;6e7e
	set 1,(ix+000h)		;6e80
	ld a,(hl)			;6e84
	ld (de),a			;6e85
L_6E86:
	inc de			;6e86
	inc hl			;6e87
	res 2,(ix+001h)		;6e88   ; el volumen (IX+0C): bit 2 de 0xE1E3
	ld a,(bc)			;6e8c
	cp (hl)			;6e8d
	jr z,L_6E96		;6e8e
	set 2,(ix+001h)		;6e90
	ld a,(hl)			;6e94
	ld (bc),a			;6e95
L_6E96:
	inc bc			;6e96
	ld hl,0e0beh		;6e97   ; el canal 2 del SCC: bits 2 y 3 de 0xE1E2 y el 3 de 0xE1E3
	ld a,(de)			;6e9a
	res 2,(ix+000h)		;6e9b
	cp (hl)			;6e9f
	jr z,L_6EA8		;6ea0
	set 2,(ix+000h)		;6ea2
	ld a,(hl)			;6ea6
	ld (de),a			;6ea7
L_6EA8:
	inc de			;6ea8   ; el periodo alto del canal 2: bit 3 de 0xE1E2
	inc hl			;6ea9
	ld a,(de)			;6eaa
	res 3,(ix+000h)		;6eab
	cp (hl)			;6eaf
	jr z,L_6EB8		;6eb0
	set 3,(ix+000h)		;6eb2
	ld a,(hl)			;6eb6
	ld (de),a			;6eb7
L_6EB8:
	inc de			;6eb8   ; el volumen del canal 2: bit 3 de 0xE1E3
	inc hl			;6eb9
	res 3,(ix+001h)		;6eba
	ld a,(bc)			;6ebe   ; si cambia, la copia nueva en 0xE1EF
	cp (hl)			;6ebf
	jr z,L_6EC8		;6ec0
	set 3,(ix+001h)		;6ec2
	ld a,(hl)			;6ec6
	ld (bc),a			;6ec7
L_6EC8:
	inc bc			;6ec8
	ld hl,0e0ebh		;6ec9   ; el canal 3: bits 4 y 5 y el 4
	ld a,(de)			;6ecc
	res 4,(ix+000h)		;6ecd
	cp (hl)			;6ed1
	jr z,L_6EDA		;6ed2
	set 4,(ix+000h)		;6ed4
	ld a,(hl)			;6ed8
	ld (de),a			;6ed9
L_6EDA:
	inc de			;6eda   ; el periodo alto del canal 3: bit 5 de 0xE1E2
	inc hl			;6edb
	ld a,(de)			;6edc
	res 5,(ix+000h)		;6edd
	cp (hl)			;6ee1
	jr z,L_6EEA		;6ee2
	set 5,(ix+000h)		;6ee4
	ld a,(hl)			;6ee8
	ld (de),a			;6ee9
L_6EEA:
	inc de			;6eea   ; el volumen del canal 3: bit 4 de 0xE1E3
	inc hl			;6eeb
	res 4,(ix+001h)		;6eec
	ld a,(bc)			;6ef0   ; si cambia, la copia nueva en 0xE1F0
	cp (hl)			;6ef1
	jr z,L_6EFA		;6ef2
	set 4,(ix+001h)		;6ef4
	ld a,(hl)			;6ef8
	ld (bc),a			;6ef9
L_6EFA:
	inc bc			;6efa
	ld hl,0e118h		;6efb   ; el canal 4: bits 6 y 7 y el 5
	ld a,(de)			;6efe
	res 6,(ix+000h)		;6eff
	cp (hl)			;6f03
	jr z,L_6F0C		;6f04
	set 6,(ix+000h)		;6f06
	ld a,(hl)			;6f0a
	ld (de),a			;6f0b
L_6F0C:
	inc de			;6f0c   ; el periodo alto del canal 4: bit 7 de 0xE1E2
	inc hl			;6f0d
	ld a,(de)			;6f0e
	res 7,(ix+000h)		;6f0f
	cp (hl)			;6f13
	jr z,L_6F1C		;6f14
	set 7,(ix+000h)		;6f16
	ld a,(hl)			;6f1a
	ld (de),a			;6f1b
L_6F1C:
	inc de			;6f1c   ; el volumen del canal 4: bit 5 de 0xE1E3
	inc hl			;6f1d
	res 5,(ix+001h)		;6f1e
	ld a,(bc)			;6f22   ; si cambia, la copia nueva en 0xE1F1
	cp (hl)			;6f23
	jr z,L_6F2C		;6f24
	set 5,(ix+001h)		;6f26
	ld a,(hl)			;6f2a
	ld (bc),a			;6f2b
L_6F2C:
	inc bc			;6f2c
	ld hl,0e145h		;6f2d   ; el canal 5: bits 0 y 1 de 0xE1E3 y el 6
	ld a,(de)			;6f30
	res 0,(ix+001h)		;6f31
	cp (hl)			;6f35
	jr z,L_6F3E		;6f36
	set 0,(ix+001h)		;6f38
	ld a,(hl)			;6f3c
	ld (de),a			;6f3d
L_6F3E:
	inc de			;6f3e   ; el periodo alto del canal 5: bit 1 de 0xE1E3
	inc hl			;6f3f
	ld a,(de)			;6f40
	res 1,(ix+001h)		;6f41
	cp (hl)			;6f45
	jr z,L_6F4E		;6f46
	set 1,(ix+001h)		;6f48
	ld a,(hl)			;6f4c
	ld (de),a			;6f4d
L_6F4E:
	inc de			;6f4e   ; el volumen del canal 5: bit 6 de 0xE1E3
	inc hl			;6f4f
	res 6,(ix+001h)		;6f50
	ld a,(bc)			;6f54   ; si cambia, la copia nueva en 0xE1F2
	cp (hl)			;6f55
	jr z,L_6F5E		;6f56
	set 6,(ix+001h)		;6f58
	ld a,(hl)			;6f5c
	ld (bc),a			;6f5d
L_6F5E:
	inc bc			;6f5e
	ret			;6f5f
L_6F60:
	ld e,000h		;6f60   ; E = un bit por cada canal del SCC con IX+0D distinto de 0 (los que suenan)
	ld hl,0e094h		;6f62
	ld c,001h		;6f65
	ld a,(hl)			;6f67
	or a			;6f68
	jr z,L_6F6C		;6f69
	ld a,c			;6f6b
L_6F6C:
	or e			;6f6c   ; junta el bit del canal 1
	ld e,a			;6f6d
	ld hl,0e0c1h		;6f6e   ; el canal 2 del SCC (IX+0D en 0xE0C1): bit 1
	sla c		;6f71
	ld a,(hl)			;6f73
	or a			;6f74
	jr z,L_6F78		;6f75
	ld a,c			;6f77
L_6F78:
	or e			;6f78   ; junta el bit del canal 2
	ld e,a			;6f79
	ld hl,0e0eeh		;6f7a   ; el canal 3 (0xE0EE): bit 2
	sla c		;6f7d
	ld a,(hl)			;6f7f
	or a			;6f80
	jr z,L_6F84		;6f81
	ld a,c			;6f83
L_6F84:
	or e			;6f84   ; junta el bit del canal 3
	ld e,a			;6f85
	ld hl,0e11bh		;6f86   ; el canal 4 (0xE11B): bit 3
	sla c		;6f89
	ld a,(hl)			;6f8b
	or a			;6f8c
	jr z,L_6F90		;6f8d
	ld a,c			;6f8f
L_6F90:
	or e			;6f90   ; junta el bit del canal 4
	ld e,a			;6f91
	ld hl,0e148h		;6f92   ; el canal 5 (0xE148): bit 4
	sla c		;6f95
	ld a,(hl)			;6f97
	or a			;6f98
	jr z,L_6F9C		;6f99
	ld a,c			;6f9b
L_6F9C:
	or e			;6f9c   ; junta el bit del canal 5
	ld e,a			;6f9d
	ld hl,0e1f3h		;6f9e   ; si no coincide con 0xE1F3, lo guarda y marca el bit 7 de 0xE1E3 (el registro 0x988F)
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
	ld ix,0e1e2h		;6fb2   ; escribe en el SCC (0x9880 en adelante) cada copia marcada en 0xE1E2/0xE1E3
	ld hl,0e1e4h		;6fb6
	ld de,09880h		;6fb9
	bit 0,(ix+000h)		;6fbc   ; el bit k de 0xE1E2/0xE1E3: el byte k de 0xE1E4 al registro 0x9880 + k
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
	inc hl			;705f   ; el bit 7 de 0xE1E3: el registro 0x988F (los canales que suenan)
	inc de			;7060
	bit 7,(ix+001h)		;7061
	ret z			;7065
	call L_706A		;7066
	ret			;7069
L_706A:
	ld a,(hl)			;706a   ; enciende el SCC (0x3F en 0x9000), escribe el byte y vuelve a poner el banco 5
	ld c,a			;706b
	ld a,03fh		;706c
	ld (09000h),a		;706e   ; el mapper: pone en 0x8000 el banco de A
	ld a,c			;7071
	ld (de),a			;7072
	ld a,005h		;7073
	ld (09000h),a		;7075   ; el mapper: pone en 0x8000 el banco de A
	ret			;7078
L_7079:
	ld hl,0e096h		;7079   ; las ondas: con el bit 7 de IX+0F (orden 0xF8), la de IX+27/28 a su canal
	bit 7,(hl)		;707c
	jr z,L_708F		;707e
	res 7,(hl)		;7080
	ld hl,0e0aeh		;7082   ; el canal 1 del SCC: 32 bytes a 0x9800
	ld e,(hl)			;7085
	inc hl			;7086
	ld d,(hl)			;7087
	ex de,hl			;7088
	ld de,09800h		;7089
	call L_70CD		;708c
L_708F:
	ld hl,0e0c3h		;708f   ; el canal 2: a 0x9820
	bit 7,(hl)		;7092   ; si su bit 7 de IX+0F esta puesto, lo quita y copia la onda de IX+27/28 (0xE0DB)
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
	ld hl,0e0f0h		;70a5   ; el canal 3: a 0x9840
	bit 7,(hl)		;70a8   ; igual con el canal 3: IX+0F en 0xE0F0, la onda de 0xE108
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
	ld hl,0e11dh		;70bb   ; el canal 4: a 0x9860 (el 5 del SCC comparte esta onda)
	bit 7,(hl)		;70be   ; y con el 4: IX+0F en 0xE11D, la onda de 0xE135
	ret z			;70c0
	res 7,(hl)		;70c1
	ld hl,0e135h		;70c3
	ld e,(hl)			;70c6
	inc hl			;70c7
	ld d,(hl)			;70c8
	ex de,hl			;70c9
	ld de,09860h		;70ca
L_70CD:
	ld a,03fh		;70cd   ; enciende el SCC y lo calla (0x988F = 0) mientras copia
	ld (09000h),a		;70cf   ; el mapper: pone en 0x8000 el banco de A
	xor a			;70d2
	ld (0988fh),a		;70d3
	ld b,020h		;70d6   ; los 32 bytes de la onda
L_70D8:
	ld a,(hl)			;70d8
	ld (de),a			;70d9
	inc hl			;70da
	inc de			;70db
	djnz L_70D8		;70dc
	ld hl,0988fh		;70de   ; y vuelve a poner los canales que suenan (0xE1F3) y el banco 5
	ld de,0e1f3h		;70e1
	ld a,(de)			;70e4
	ld (hl),a			;70e5
	ld a,005h		;70e6
	ld (09000h),a		;70e8   ; el mapper: pone en 0x8000 el banco de A
	ret			;70eb

; ----------------------------------------------------------------------
; DATOS ondas: 49 punteros a las formas de onda del SCC (orden 0xF8 de la
;   partitura, p04:6CBA: 0x70EC + 2 x n); apuntan a las de detras; lo leen
;   p04:6CC6 (98 bytes)
;   0x70ec..0x714e  (98 bytes)
DATA_ondas:
	defw 0714eh,0716eh,0718eh,071aeh,071ceh,071eeh,0720eh,0722eh	; 70ec
	defw 0724eh,0726eh,0728eh,072aeh,072ceh,072eeh,0730eh,0732eh	; 70fc
	defw 0732eh,0734eh,0734eh,0734eh,0736eh,0738eh,073aeh,073ceh	; 710c
	defw 073ceh,073e6h,073f6h,0740eh,0742eh,0742eh,0744eh,0746eh	; 711c
	defw 0748eh,074b2h,074aeh,074d2h,074f2h,074f2h,07512h,07532h	; 712c
	defw 07552h,07572h,07572h,07592h,075b2h,075b2h,075b2h,075b2h	; 713c
	defw 075b2h	; 714c

; ----------------------------------------------------------------------
; DATOS ondas_714E: 38 formas de onda del SCC de 32 muestras con signo, que
;   empiezan en 0x714E, 0x716E, 0x718E, 0x71AE, 0x71CE, 0x71EE, 0x720E,
;   0x722E, 0x724E, 0x726E, 0x728E, 0x72AE, 0x72CE, 0x72EE, 0x730E, 0x732E,
;   0x734E, 0x736E, 0x738E, 0x73AE, 0x73CE, 0x73E6, 0x73F6, 0x740E, 0x742E,
;   0x744E, 0x746E, 0x748E, 0x74AE, 0x74B2, 0x74D2, 0x74F2, 0x7512, 0x7532,
;   0x7552, 0x7572, 0x7592, 0x75B2; se solapan: una onda empieza dentro de
;   otra; ninguna partitura pide 0x714E, 0x73F6, 0x746E, 0x7592, 0x75B2; lo
;   leen p04:6CC6 (1156 bytes)
;   0x714e..0x75d2  (1156 bytes)
DATA_ondas_714E:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 714e  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h	; 715e  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h	; 716e  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h	; 717e  ................
	defb 000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h	; 718e  ................
	defb 080h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h	; 719e  .xph`XPH@80( ...
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h	; 71ae  .........p`P@0 .
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h	; 71be  .........p`P@0 .
	defb 000h,04eh,062h,06dh,075h,07ah,07dh,07eh,07fh,07eh,07dh,07ah,075h,06dh,062h,04eh	; 71ce  .Nbmuz}~.~}zumbN
	defb 000h,0b1h,09dh,092h,08ah,085h,082h,081h,080h,081h,082h,085h,08ah,092h,09dh,0b1h	; 71de  ................
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 71ee  ..1GZju}.}ujZG1.
	defb 000h,0e7h,0cfh,0b9h,0a6h,096h,08bh,083h,080h,083h,08bh,096h,0a6h,0b9h,0cfh,0e7h	; 71fe  ................
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; 720e  ................
	defb 000h,010h,020h,030h,040h,050h,060h,070h,07fh,070h,060h,050h,040h,030h,020h,010h	; 721e  .. 0@P`p.p`P@0 .
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 722e  ......... @`.`@
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 723e  ......... @`.`@
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 724e  ..1GZju}.}ujZG1.
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; 725e  ................
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 726e  ..1GZju}.}ujZG1.
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 727e  ......... @`.`@
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 728e  ..1GZju}.}ujZG1.
	defb 080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h,070h	; 729e  .......... 0@P`p
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 72ae  ..1GZju}.}ujZG1.
	defb 080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h	; 72be  ..... @`..... @`
	defb 001h,02ah,040h,050h,05ch,068h,070h,078h,07fh,078h,070h,068h,05ch,050h,040h,02ah	; 72ce  .*@P\hpx.xph\P@*
	defb 0ffh,0d6h,0c0h,0b0h,0a4h,098h,090h,088h,081h,088h,090h,098h,0a4h,0b0h,0c0h,0d6h	; 72de  ................
	defb 000h,040h,07fh,040h,001h,0c0h,081h,0c0h,001h,040h,07fh,040h,001h,0c0h,001h,040h	; 72ee  .@.@.....@.@...@
	defb 001h,0e0h,001h,020h,001h,0f0h,001h,010h,001h,0ffh,0ffh,0ffh,0ffh,040h,040h,040h	; 72fe  ... .........@@@
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h	; 730e  xph`XPH@80( ....
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h	; 731e  xph`XPH@80( ....
	defb 000h,040h,07fh,040h,001h,010h,020h,02dh,037h,044h,04eh,059h,063h,06ch,073h,078h	; 732e  .@.@.. -7DNYclsx
	defb 07ch,07fh,07ch,078h,073h,06ch,059h,04eh,044h,037h,02dh,020h,010h,003h,002h,001h	; 733e  |.|xslYND7- ....
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,080h,080h,080h,080h,080h,080h,080h	; 734e  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,07fh,070h,060h,050h,040h,030h,020h,010h	; 735e  .........p`P@0 .
	defb 000h,030h,050h,060h,070h,060h,050h,030h,000h,0d0h,0b0h,0a0h,090h,0a0h,0b0h,0d0h	; 736e  .0P`p`P0........
	defb 000h,040h,060h,070h,060h,040h,000h,0c0h,0a0h,090h,0a0h,0c0h,000h,070h,000h,090h	; 737e  .@`p`@.......p..
	defb 030h,050h,050h,030h,000h,000h,010h,040h,060h,070h,060h,030h,0f0h,0e0h,0e0h,000h	; 738e  0PP0...@`p`0....
	defb 020h,020h,010h,0c0h,0a0h,090h,0a0h,0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h,000h,000h	; 739e    ..............
	defb 0a0h,090h,090h,0a0h,0a0h,0b0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h	; 73ae  ................
	defb 000h,000h,010h,010h,020h,020h,030h,030h,040h,040h,050h,050h,060h,060h,060h,050h	; 73be  ....  00@@PP```P
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 73ce  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 73de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73ee  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 73fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 740e  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 741e  ................
	defb 000h,070h,050h,020h,050h,070h,030h,000h,050h,07fh,060h,010h,030h,040h,000h,0b0h	; 742e  .pP Pp0.P.`.0@..
	defb 010h,060h,000h,0e0h,0f0h,000h,0b0h,090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h,0c0h,0a0h	; 743e  .`..............
	defb 080h,088h,090h,098h,0a0h,0b0h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h,0f0h,0f8h	; 744e  ................
	defb 000h,008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,060h,068h,070h,078h	; 745e  .... (08@HPX`hpx
	defb 000h,020h,030h,040h,050h,060h,068h,070h,078h,070h,068h,060h,050h,040h,030h,020h	; 746e  . 0@P`hpxph`P@0
	defb 000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h,090h,088h,090h,098h,0a0h,0b0h,0c0h,0d0h,0e0h	; 747e  ................
	defb 000h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h,080h,000h,000h,000h,000h	; 748e  .....xx.........
	defb 078h,078h,078h,000h,080h,080h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h	; 749e  xxx.......xx....
	defb 078h,078h,078h,078h,078h,078h,078h,078h,080h,080h,080h,080h,080h,080h,080h,080h	; 74ae  xxxxxxxx........
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 74be  ................
	defb 080h,080h,080h,080h,080h,0b0h,0c0h,010h,01ah,02ah,02ch,01ah,000h,0e0h,0d0h,0e0h	; 74ce  .........*,.....
	defb 022h,053h,070h,075h,070h,031h,0eah,080h,088h,08ah,08ch,08eh,000h,07fh,075h,073h	; 74de  "Spup1........us
	defb 062h,000h,0c0h,090h,000h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h,080h	; 74ee  b........pp.....
	defb 000h,000h,000h,000h,070h,070h,070h,000h,080h,080h,000h,000h,000h,000h,070h,070h	; 74fe  ....ppp.......pp
	defb 000h,000h,080h,080h,000h,000h,000h,080h,000h,070h,070h,070h,000h,000h,000h,080h	; 750e  .........ppp....
	defb 000h,000h,000h,080h,080h,080h,080h,000h,080h,000h,000h,000h,000h,080h,080h,080h	; 751e  ................
	defb 000h,080h,080h,080h,000h,030h,0f0h,030h,040h,050h,060h,060h,070h,079h,070h,078h	; 752e  .....0.0@P``pypx
	defb 040h,000h,000h,00eh,070h,083h,060h,050h,000h,000h,000h,026h,074h,082h,084h,065h	; 753e  @...p.`P...&t..e
	defb 064h,0e4h,093h,084h,070h,070h,070h,070h,070h,070h,070h,070h,080h,080h,080h,080h	; 754e  d...pppppppp....
	defb 080h,080h,080h,080h,070h,070h,070h,080h,080h,080h,070h,070h,070h,070h,080h,080h	; 755e  ....ppp...pppp..
	defb 080h,080h,080h,080h,070h,070h,060h,080h,090h,090h,080h,080h,040h,040h,030h,080h	; 756e  ....pp`.....@@0.
	defb 090h,090h,080h,080h,020h,020h,010h,080h,090h,090h,080h,080h,000h,000h,0f0h,080h	; 757e  ....  ..........
	defb 090h,090h,080h,080h,000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h	; 758e  ................
	defb 0a0h,098h,090h,088h,080h,088h,090h,098h,0a0h,0a8h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h	; 759e  ................
	defb 0e0h,0e8h,0f0h,0f8h,000h,00ah,015h,020h,02ah,035h,040h,04ah,055h,060h,06ah,075h	; 75ae  ....... *5@JU`ju
	defb 07fh,060h,040h,020h,000h,0e0h,0c0h,0a0h,080h,08ah,095h,0a0h,0aah,0b5h,0c0h,0cah	; 75be  .`@ ............
	defb 0d5h,0e0h,0eah,0f5h	; 75ce

; ----------------------------------------------------------------------
; DATOS golpes_75D2: 10 punteros a los guiones de bateria del modo con el bit
;   2 y la octava distinta de 1 (p04:6819: la cifra alta de la nota); lo leen
;   p04:67F3 (20 bytes)
;   0x75d2..0x75e6  (20 bytes)
DATA_golpes_75D2:
	defw 075e6h,075edh,075fah,0760fh,07628h,07640h,07659h,07672h	; 75d2
	defw 0768dh,076aah	; 75e2

; ----------------------------------------------------------------------
; DATOS partitura_75E6: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de
;   golpe 0 de 0x75D2, golpe 1 de 0x75D2, golpe 2 de 0x75D2, golpe 3 de
;   0x75D2, golpe 4 de 0x75D2, golpe 5 de 0x75D2 y otros; lo leen p04:66DC
;   (211 bytes)
;   0x75e6..0x76b9  (211 bytes)
DATA_partitura_75E6:
	defb 0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah,000h,0e1h,004h,006h	; 75e6  ................
	defb 005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h,000h,0e1h,002h,0e4h	; 75f6  ...........r....
	defb 010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h	; 7606  ..............B.
	defb 0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h,002h,002h,001h,001h	; 7616  ................
	defb 000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h,0e4h,007h,006h,0e1h	; 7626  ................
	defb 001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h,0a1h,02ah,091h,04ah	; 7636  .............*.J
	defb 081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah,021h,095h,011h,0a0h	; 7646  .Uq`ajQuA.1.!...
	defb 001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h,095h,061h,0a0h,051h	; 7656  ......Z....q.a.Q
	defb 0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh,0e2h,001h,0b1h,095h	; 7666  .A.1.!..........
	defb 0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h,042h,000h,032h,00ah	; 7676  ......q.a.Q.B.2.
	defb 022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h	; 7686  ".. .0..........
	defb 025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h,065h,022h,070h,012h	; 7696  %.0r:bERPBZ2e"p.
	defb 07ah,002h,085h,0ffh,0e2h,001h,0e5h,009h,001h,0a0h,094h,050h,096h,000h,097h,000h	; 76a6  z..........P....
	defb 098h,000h,0ffh	; 76b6

; ----------------------------------------------------------------------
; DATOS golpes_76B9: 12 punteros a los guiones de bateria del modo con el bit
;   2 y la octava 1 (p04:6819: la cifra alta de la nota); lo leen p04:67F3 (24
;   bytes)
;   0x76b9..0x76d1  (24 bytes)
DATA_golpes_76B9:
	defw 076d1h,076f2h,076f2h,07713h,07713h,07734h,07734h,07734h	; 76b9
	defw 07755h,07755h,07776h,07777h	; 76c9

; ----------------------------------------------------------------------
; DATOS partitura_76D1: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de
;   golpe 0 de 0x76B9, golpe 1 de 0x76B9, golpe 10 de 0x76B9, golpe 11 de
;   0x76B9, golpe 3 de 0x76B9, golpe 5 de 0x76B9 y otros; lo leen p04:66DC
;   (199 bytes)
;   0x76d1..0x7798  (199 bytes)
DATA_partitura_76D1:
	defb 0e2h,001h,080h,050h,090h,060h,0e2h,002h,090h,069h,080h,06ah,0e2h,004h,070h,068h	; 76d1  ...P.`...i.j..ph
	defb 060h,06ah,0e2h,006h,050h,068h,040h,06ah,030h,068h,020h,06ah,010h,068h,010h,06ah	; 76e1  `j..Ph@j0h j.h.j
	defb 0ffh,0e2h,001h,080h,045h,090h,055h,0e2h,002h,090h,05eh,080h,05fh,0e2h,004h,070h	; 76f1  ....E.U...^._..p
	defb 05dh,060h,05fh,0e2h,006h,050h,05dh,040h,05fh,030h,05dh,020h,05fh,010h,05dh,010h	; 7701  ]`_..P]@_0] _.].
	defb 05fh,0ffh,0e2h,001h,080h,08fh,090h,09fh,0e2h,002h,090h,0a8h,080h,0a9h,0e2h,004h	; 7711  _...............
	defb 070h,0a7h,060h,0a9h,0e2h,006h,050h,0a7h,040h,0a9h,030h,0a7h,020h,0a9h,010h,0a7h	; 7721  p.`...P.@.0. ...
	defb 010h,0a9h,0ffh,0e2h,001h,080h,064h,090h,084h,0e2h,002h,090h,08dh,080h,08eh,0e2h	; 7731  ......d.........
	defb 004h,070h,08ch,060h,08eh,0e2h,006h,050h,08ch,040h,08eh,030h,08ch,020h,08eh,010h	; 7741  .p.`...P.@.0. ..
	defb 08ch,010h,08eh,0ffh,0e2h,001h,080h,065h,090h,075h,0e2h,002h,090h,07dh,080h,07fh	; 7751  .......e.u...}..
	defb 0e2h,004h,070h,07dh,060h,07fh,0e2h,006h,050h,07dh,040h,07fh,030h,07dh,020h,07fh	; 7761  ..p}`...P}@.0} .
	defb 010h,07dh,010h,07fh,0ffh,0ffh,0e2h,001h,080h,057h,090h,067h,0e2h,002h,090h,070h	; 7771  .}.......W.g...p
	defb 080h,071h,0e2h,004h,070h,06fh,060h,071h,0e2h,006h,050h,06fh,040h,071h,030h,06fh	; 7781  .q..po`q..Po@q0o
	defb 020h,071h,010h,06fh,010h,071h,0ffh	; 7791

; ----------------------------------------------------------------------
; DATOS golpes_7798: 12 punteros a los guiones de bateria del modo con el bit
;   3 y la octava distinta de 1 (p04:6819: la cifra alta de la nota); lo leen
;   p04:67F3 (24 bytes)
;   0x7798..0x77b0  (24 bytes)
DATA_golpes_7798:
	defw 077b0h,077c5h,077dah,077efh,07804h,07819h,0782eh,07843h	; 7798
	defw 07858h,0786dh,07882h,07897h	; 77a8

; ----------------------------------------------------------------------
; DATOS partitura_77B0: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de
;   golpe 0 de 0x7798, golpe 1 de 0x7798, golpe 10 de 0x7798, golpe 11 de
;   0x7798, golpe 2 de 0x7798, golpe 3 de 0x7798 y otros; lo leen p04:66DC
;   (252 bytes)
;   0x77b0..0x78ac  (252 bytes)
DATA_partitura_77B0:
	defb 0e2h,004h,060h,035h,050h,035h,040h,035h,0e2h,005h,030h,035h,020h,035h,010h,035h	; 77b0  ..`5P5@5..05 5.5
	defb 000h,035h,000h,035h,0ffh,0e2h,004h,070h,032h,060h,032h,050h,032h,0e2h,005h,040h	; 77c0  .5.5...p2`2P2..@
	defb 032h,030h,032h,020h,032h,010h,032h,000h,032h,0ffh,0e2h,004h,070h,02fh,060h,02fh	; 77d0  202 2.2.2...p/`/
	defb 050h,02fh,0e2h,005h,040h,02fh,030h,02fh,020h,02fh,010h,02fh,000h,02fh,0ffh,0e2h	; 77e0  P/..@/0/ /././..
	defb 004h,070h,02ch,060h,02ch,050h,02ch,0e2h,005h,040h,02ch,030h,02ch,020h,02ch,010h	; 77f0  .p,`,P,..@,0, ,.
	defb 02ch,000h,02ch,0ffh,0e2h,004h,070h,02ah,060h,02ah,050h,02ah,0e2h,005h,040h,02ah	; 7800  ,.,...p*`*P*..@*
	defb 030h,02ah,020h,02ah,010h,02ah,000h,02ah,0ffh,0e2h,004h,060h,028h,050h,028h,040h	; 7810  0* *.*.*...`(P(@
	defb 028h,0e2h,005h,030h,028h,020h,028h,010h,028h,000h,028h,000h,028h,0ffh,0e2h,004h	; 7820  (..0( (.(.(.(...
	defb 070h,025h,060h,025h,050h,025h,0e2h,005h,040h,025h,030h,025h,020h,025h,010h,025h	; 7830  p%`%P%..@%0% %.%
	defb 000h,025h,0ffh,0e2h,004h,070h,023h,060h,023h,050h,023h,0e2h,005h,040h,023h,030h	; 7840  .%...p#`#P#..@#0
	defb 023h,020h,023h,010h,023h,000h,023h,0ffh,0e2h,004h,070h,021h,060h,021h,050h,021h	; 7850  # #.#.#...p!`!P!
	defb 0e2h,005h,040h,021h,030h,021h,020h,021h,010h,021h,000h,021h,0ffh,0e2h,004h,070h	; 7860  ..@!0! !.!.!...p
	defb 01fh,060h,01fh,050h,01fh,0e2h,005h,040h,01fh,030h,01fh,020h,01fh,010h,01fh,000h	; 7870  .`.P...@.0. ....
	defb 01fh,0ffh,0e2h,004h,070h,01eh,060h,01eh,050h,01eh,0e2h,005h,040h,01eh,030h,01eh	; 7880  ....p.`.P...@.0.
	defb 020h,01eh,010h,01eh,000h,01eh,0ffh,0e2h,004h,070h,01ch,060h,01ch,050h,01ch,0e2h	; 7890   ........p.`.P..
	defb 005h,040h,01ch,030h,01ch,020h,01ch,010h,01ch,000h,01ch,0ffh	; 78a0  .@.0. ......

; ----------------------------------------------------------------------
; DATOS golpes_78AC: 12 punteros a los guiones de bateria del modo con el bit
;   3 y la octava 1 (p04:6819: la cifra alta de la nota); lo leen p04:67F3 (24
;   bytes)
;   0x78ac..0x78c4  (24 bytes)
DATA_golpes_78AC:
	defw 078c4h,078d9h,078eeh,07903h,07918h,0792dh,07942h,07957h	; 78ac
	defw 0796ch,07981h,07996h,079abh	; 78bc

; ----------------------------------------------------------------------
; DATOS partitura_78C4: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de
;   golpe 0 de 0x78AC, golpe 1 de 0x78AC, golpe 10 de 0x78AC, golpe 11 de
;   0x78AC, golpe 2 de 0x78AC, golpe 3 de 0x78AC y otros; lo leen p04:66DC
;   (252 bytes)
;   0x78c4..0x79c0  (252 bytes)
DATA_partitura_78C4:
	defb 0e2h,004h,060h,06ah,050h,06ah,040h,06ah,0e2h,005h,030h,06ah,020h,06ah,010h,06ah	; 78c4  ..`jPj@j..0j j.j
	defb 000h,06ah,000h,06ah,0ffh,0e2h,004h,070h,064h,060h,064h,050h,064h,0e2h,005h,040h	; 78d4  .j.j...pd`dPd..@
	defb 064h,030h,064h,020h,064h,010h,064h,000h,064h,0ffh,0e2h,004h,070h,05eh,060h,05eh	; 78e4  d0d d.d.d...p^`^
	defb 050h,05eh,0e2h,005h,040h,05eh,030h,05eh,020h,05eh,010h,05eh,000h,05eh,0ffh,0e2h	; 78f4  P^..@^0^ ^.^.^..
	defb 004h,070h,059h,060h,059h,050h,059h,0e2h,005h,040h,059h,030h,059h,020h,059h,010h	; 7904  .pY`YPY..@Y0Y Y.
	defb 059h,000h,059h,0ffh,0e2h,004h,070h,054h,060h,054h,050h,054h,0e2h,005h,040h,054h	; 7914  Y.Y...pT`TPT..@T
	defb 030h,054h,020h,054h,010h,054h,000h,054h,0ffh,0e2h,004h,060h,04fh,050h,04fh,040h	; 7924  0T T.T.T...`OPO@
	defb 04fh,0e2h,005h,030h,04fh,020h,04fh,010h,04fh,000h,04fh,000h,04fh,0ffh,0e2h,004h	; 7934  O..0O O.O.O.O...
	defb 070h,04ah,060h,04ah,050h,04ah,0e2h,005h,040h,04ah,030h,04ah,020h,04ah,010h,04ah	; 7944  pJ`JPJ..@J0J J.J
	defb 000h,04ah,0ffh,0e2h,004h,070h,046h,060h,046h,050h,046h,0e2h,005h,040h,046h,030h	; 7954  .J...pF`FPF..@F0
	defb 046h,020h,046h,010h,046h,000h,046h,0ffh,0e2h,004h,070h,042h,060h,042h,050h,042h	; 7964  F F.F.F...pB`BPB
	defb 0e2h,005h,040h,042h,030h,042h,020h,042h,010h,042h,000h,042h,0ffh,0e2h,004h,070h	; 7974  ..@B0B B.B.B...p
	defb 03fh,060h,03fh,050h,03fh,0e2h,005h,040h,03fh,030h,03fh,020h,03fh,010h,03fh,000h	; 7984  ?`?P?..@?0? ?.?.
	defb 03fh,0ffh,0e2h,004h,070h,03bh,060h,03bh,050h,03bh,0e2h,005h,040h,03bh,030h,03bh	; 7994  ?...p.`.P...@.0.
	defb 020h,03bh,010h,03bh,000h,03bh,0ffh,0e2h,004h,070h,038h,060h,038h,050h,038h,0e2h	; 79a4   ........p8`8P8.
	defb 005h,040h,038h,030h,038h,020h,038h,010h,038h,000h,038h,0ffh	; 79b4  .@808 8.8.8.

; ----------------------------------------------------------------------
; DATOS golpes_79C0: 12 punteros a los guiones de bateria del modo con el bit
;   4 y la octava distinta de 1 (p04:6819: la cifra alta de la nota); las
;   entradas 8, 9, 10, 11 apuntan a la tabla de 0x7A24, no a un guion; lo leen
;   p04:67F3 (24 bytes)
;   0x79c0..0x79d8  (24 bytes)
DATA_golpes_79C0:
	defw 079d8h,079ebh,079ebh,079feh,079feh,07a11h,07a11h,07a11h	; 79c0
	defw 07a24h,07a24h,07a24h,07a24h	; 79d0  -> DATA_golpes_7A24 DATA_golpes_7A24 DATA_golpes_7A24 DATA_golpes_7A24

; ----------------------------------------------------------------------
; DATOS partitura_79D8: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de
;   golpe 0 de 0x79C0, golpe 1 de 0x79C0, golpe 3 de 0x79C0, golpe 5 de
;   0x79C0; lo leen p04:66DC (76 bytes)
;   0x79d8..0x7a24  (76 bytes)
DATA_partitura_79D8:
	defb 0e2h,001h,070h,02ah,060h,02fh,0e2h,004h,060h,035h,050h,035h,040h,035h,020h,035h	; 79d8  ..p*`/..`5P5@5 5
	defb 010h,035h,0ffh,0e2h,001h,070h,026h,060h,02ah,0e2h,004h,060h,02fh,050h,02fh,040h	; 79e8  .5...p&`*..`/P/@
	defb 02fh,020h,02fh,010h,02fh,0ffh,0e2h,001h,070h,022h,060h,025h,0e2h,004h,050h,02ah	; 79f8  / /./...p"`%..P*
	defb 040h,02ah,030h,02ah,020h,02ah,010h,02ah,0ffh,0e2h,001h,060h,01ch,060h,01fh,0e2h	; 7a08  @*0* *.*...`.`..
	defb 004h,050h,023h,040h,023h,030h,023h,020h,023h,010h,023h,0ffh	; 7a18  .P#@#0# #.#.

; ----------------------------------------------------------------------
; DATOS golpes_7A24: 12 punteros a los guiones de bateria del modo con el bit
;   4 y la octava 1 (p04:6819: la cifra alta de la nota); lo leen p04:67F3 (24
;   bytes)
;   0x7a24..0x7a3c  (24 bytes)
DATA_golpes_7A24:
	defw 07a3ch,07a3ch,07a3ch,07a3ch,07a3ch,07a3ch,07a3ch,07a3ch	; 7a24
	defw 07a3ch,07a3ch,07a3ch,07a3ch	; 7a34  -> DATA_partitura_7A3C DATA_partitura_7A3C DATA_partitura_7A3C DATA_partitura_7A3C

; ----------------------------------------------------------------------
; DATOS partitura_7A3C: partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de los
;   sonidos 0x01, 0x0A, 0x0B, 0x0C, 0x02, 0x03 y otros; lo leen p04:66DC (1476
;   bytes)
;   0x7a3c..0x8000  (1476 bytes)
DATA_partitura_7A3C:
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
