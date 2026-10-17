; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 00 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l58dfh:	equ 0x058df

; ----------------------------------------------------------------------
; DATOS resto_4000: lo apuntan con el banco puesto p00:4E67 (0x4000), p00:5656
;   (0x4010), p00:5660 (0x4011), p03:A57A (0x401F), p03:A5ED (0x401F),
;   p03:A61A (0x401F); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p00:4E67, p00:5656, p00:5660, p03:A57A, p03:A5ED,
;   p03:A61A (46 bytes)
;   0x4000..0x402e  (46 bytes)
DATA_resto_4000:
	defb 041h,042h,099h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............
	defb 043h,044h,007h,059h,0b8h,000h,0e2h,004h,041h,0e2h,006h,040h,0e2h,002h,0e2h,000h	; 4010  CD.Y....A..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,0ffh,0ffh	; 4020  ..............

; ======================================================================
; CODIGO 0x402e..0x41b8  (394 bytes)
; ======================================================================


interrupcion:		; la interrupcion (H.KEYI): cuenta 0xE216, el sonido con 4-5-6 y el cuadro del juego
	call 0013eh		;402e   ; BIOS RDVDP - Reads VDP status register | lee el estado del VDP (RDVDP): asi se da por atendida la interrupcion
	ld hl,(0e216h)		;4031   ; un cuadro mas en la cuenta de 0xE216
	inc hl			;4034
	ld (0e216h),hl		;4035   ; guarda la cuenta de interrupciones (16 bits)
	call L_4441		;4038   ; el reloj de p00:4441: cada 0x3C cuadros resta 1 (BCD) a 0xE220
	di			;403b
	ld hl,0e214h		;403c   ; 0xE214 a 1 mientras suena; si ya estaba, no se repite el sonido
	ld a,(hl)			;403f
	and a			;4040
	ld (hl),001h		;4041
	jp nz,L_4080		;4043
	ld a,004h		;4046   ; los bancos 4-5-6 (sin tocar sus copias en 0xF0F1-3)
	ld (07000h),a		;4048   ; el mapper: pone en 0x6000 el banco de A
	inc a			;404b
	ld (09000h),a		;404c   ; el mapper: pone en 0x8000 el banco de A
	inc a			;404f
	ld (0b000h),a		;4050   ; el mapper: pone en 0xA000 el banco de A
	call 06006h		;4053   ; el cuadro del sonido (p04:6006)
	xor a			;4056   ; acabado el sonido, 0xE214 = 0
	ld (0e214h),a		;4057   ; guarda 1 mientras suena el sonido en la interrupcion
	di			;405a
	ld a,(0f0f1h)		;405b   ; y vuelven los bancos que habia (sus copias en 0xF0F1-3)
	ld (07000h),a		;405e   ; el mapper: pone en 0x6000 el banco de A
	ld a,(0f0f2h)		;4061   ; lee la copia del banco de 0x8000
	ld (09000h),a		;4064   ; el mapper: pone en 0x8000 el banco de A
	ld a,(0f0f3h)		;4067   ; lee la copia del banco de 0xA000
	ld (0b000h),a		;406a   ; el mapper: pone en 0xA000 el banco de A
	ld hl,0e205h		;406d   ; 0xE205 a 1 mientras corre el cuadro del juego, que asi no se pisa
	ld a,(hl)			;4070
	and a			;4071
	jr nz,L_4080		;4072
	inc (hl)			;4074
	ei			;4075   ; con las interrupciones abiertas
	call L_4E8C		;4076   ; el cuadro del juego: p00:4E8C y p00:4AD8
	call L_4AD8		;4079
	xor a			;407c
	ld (0e205h),a		;407d   ; guarda 1 mientras corre el cuadro del juego (la interrupcion no lo repite)
L_4080:
	call 0013eh		;4080   ; BIOS RDVDP - Reads VDP status register | RDVDP otra vez y vuelve
	ei			;4083
	ret			;4084
hl_mas_a:		; HL = HL + A
	add a,l			;4085
	ld l,a			;4086
	ret nc			;4087
	inc h			;4088
	ret			;4089
de_mas_a:		; DE = DE + A
	add a,e			;408a
	ld e,a			;408b
	ret nc			;408c
	inc d			;408d
	ret			;408e
despacha:		; salta a la entrada A de la tabla que va detras del call
	pop hl			;408f   ; HL = la tabla que va detras del call (su vuelta)
	add a,a			;4090   ; la palabra A de la tabla
	call hl_mas_a		;4091   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;4094
	inc hl			;4095
	ld h,(hl)			;4096
	ld l,a			;4097
	jp (hl)			;4098   ; y salta a ella
init:		; el arranque del cartucho (INIT de la cabecera AB): gancho, slots, bancos 0-1-2-3, RAM a 0 y el sonido
	di			;4099   ; el arranque: sin interrupciones, modo 1
	im 1		;409a
	ld a,0c3h		;409c   ; el gancho H.KEYI (0xFD9A) = jp interrupcion
	ld (0fd9ah),a		;409e
	ld hl,interrupcion		;40a1
	ld (0fd9bh),hl		;40a4
	ld sp,0f0f0h		;40a7   ; la pila debajo de 0xF0F0
	call mira_slots		;40aa   ; el slot de este cartucho en 0xF0F5
	ld h,080h		;40ad   ; y lo pone en 0x8000-0xBFFF (ENASLT con H = 0x80)
	call 00024h		;40af   ; BIOS ENASLT - Switches to specified slot and page definitively
	xor a			;40b2   ; los bancos 0-1-2-3 en las cuatro ventanas, con sus copias en 0xF0F0-3
	ld hl,0f0f0h		;40b3   ; apunta a la copia del banco de 0x4000 (0)
	ld (05000h),a		;40b6   ; el mapper: pone en 0x4000 el banco de A
	ld (hl),a			;40b9
	inc hl			;40ba
	inc a			;40bb
	ld (07000h),a		;40bc   ; el mapper: pone en 0x6000 el banco de A
	ld (hl),a			;40bf
	inc hl			;40c0
	inc a			;40c1
	ld (09000h),a		;40c2   ; el mapper: pone en 0x8000 el banco de A
	ld (hl),a			;40c5
	inc hl			;40c6
	inc a			;40c7
	ld (hl),a			;40c8
	ld (0b000h),a		;40c9   ; el mapper: pone en 0xA000 el banco de A
	call L_5620		;40cc   ; p00:5620
	ld hl,0e000h		;40cf   ; la RAM de 0xE000 a 0xEFFF a 0
	ld de,0e001h		;40d2
	ld bc,00fffh		;40d5
	ld (hl),000h		;40d8
	ldir		;40da
	ld a,001h		;40dc   ; 0xE205 = 1 para que la interrupcion no corra el cuadro todavia
	ld (0e205h),a		;40de   ; guarda 1 mientras corre el cuadro del juego (la interrupcion no lo repite)
	ld (0e206h),a		;40e1
	call inicia_sonido_y_vram		;40e4   ; el sonido y la VRAM
	call 0013eh		;40e7   ; BIOS RDVDP - Reads VDP status register
	xor a			;40ea   ; 0xE205 = 0: ya puede correr
	ld (0e205h),a		;40eb   ; guarda 1 mientras corre el cuadro del juego (la interrupcion no lo repite)
	ei			;40ee   ; y se queda aqui: todo lo hace la interrupcion
L_40EF:
	jr L_40EF		;40ef
mira_slots:		; guarda en 0xF0F5 el slot de este cartucho (RSLREG y EXPTBL)
	call 00138h		;40f1   ; BIOS RSLREG - Reads the primary slot register | RSLREG: el slot primario de la pagina 1 (bits 2-3)
	rrca			;40f4
	rrca			;40f5
	and 003h		;40f6
	ld c,a			;40f8
	ld b,000h		;40f9
	ld hl,0fcc1h		;40fb   ; y EXPTBL (0xFCC1 + slot): si esta expandido, el bit 7
	add hl,bc			;40fe
	ld a,(hl)			;40ff
	and 080h		;4100
	or c			;4102
	ld c,a			;4103
	inc hl			;4104   ; el subslot de la pagina 1 en SLTTBL (0xFCC5 + slot), bits 2-3
	inc hl			;4105
	inc hl			;4106
	inc hl			;4107
	ld a,(hl)			;4108
	and 00ch		;4109
	or c			;410b
	ld (0f0f5h),a		;410c   ; el slot entero, como lo pide ENASLT
	ret			;410f
bancos_1_2_3:		; pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	push af			;4110
	ld a,001h		;4111   ; A = 1
L_4113:
	di			;4113   ; sin interrupciones
	push hl			;4114
	ld hl,0f0f1h		;4115   ; apunta a la copia del banco de 0x6000
	ld (07000h),a		;4118   ; el mapper: pone en 0x6000 el banco de A
	ld (hl),a			;411b   ; y su copia
	inc hl			;411c
	inc a			;411d   ; el siguiente
L_411E:
	ld (09000h),a		;411e   ; el mapper: pone en 0x8000 el banco de A
	ld (hl),a			;4121   ; y su copia
	inc hl			;4122
	inc a			;4123   ; el siguiente
	ld (0b000h),a		;4124   ; el mapper: pone en 0xA000 el banco de A
	ld (hl),a			;4127   ; y su copia
	pop hl			;4128
	pop af			;4129
	ei			;412a   ; con interrupciones otra vez
	ret			;412b
bancos_14_15:		; pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	di			;412c
	push af			;412d
	push hl			;412e
	ld a,00eh		;412f   ; A = 14
	ld hl,0f0f2h		;4131   ; apunta a la copia del banco de 0x8000
	jr L_411E		;4134   ; en 0x8000 y 0xA000
banco_9_en_a000:		; pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	di			;4136
	push af			;4137
	ld a,009h		;4138   ; A = 9
	ld (0b000h),a		;413a   ; el mapper: pone en 0xA000 el banco de A
	ld (0f0f3h),a		;413d   ; guarda la copia del banco de 0xA000
	pop af			;4140
	ei			;4141
	ret			;4142
bancos_11_12_13:		; pone los bancos 11-12-13 (y su copia en 0xF0F1-3)
	push af			;4143
	ld a,00bh		;4144   ; A = 11
	jr L_4113		;4146
bancos_7_8_9:		; pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	push af			;4148
	ld a,007h		;4149   ; A = 7
	jr L_4113		;414b
bancos_12_13:		; pone los bancos 12-13 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	di			;414d
	push af			;414e
	ld a,00ch		;414f   ; A = 12
	ld (09000h),a		;4151   ; el mapper: pone en 0x8000 el banco de A
	ld (0f0f2h),a		;4154   ; guarda la copia del banco de 0x8000
	inc a			;4157   ; el 13 en 0xA000
L_4158:
	ld (0b000h),a		;4158   ; el mapper: pone en 0xA000 el banco de A
	ld (0f0f3h),a		;415b   ; guarda la copia del banco de 0xA000
	pop af			;415e
	ei			;415f
	ret			;4160
banco_3_en_a000:		; pone el banco 3 en 0xA000 (y su copia en 0xF0F1-3)
	di			;4161
	push af			;4162
	ld a,003h		;4163   ; A = 3
	jr L_4158		;4165
banco_13_en_a000:		; pone el banco 13 en 0xA000 (y su copia en 0xF0F1-3)
	di			;4167
	push af			;4168
	ld a,00dh		;4169   ; A = 13
	jr L_4158		;416b
L_416D:
	ld a,(0e400h)		;416d   ; sale si 0xE400 lleva el bit 7, o si 0xE345 o 0xE34F no son 0
	and a			;4170   ; tocado, nada
	ret m			;4171
	ld a,(0e345h)		;4172   ; lee 1 cuando el jefe ha caido
	and a			;4175
	ret nz			;4176
	ld a,(0e34fh)		;4177
	or a			;417a
	ret nz			;417b
	ld hl,0e302h		;417c   ; 0xE302 cuenta hacia atras antes de volver a mirar
	ld a,(hl)			;417f
	and a			;4180
	jr z,L_4185		;4181   ; a 0, mira
	dec (hl)			;4183   ; mientras, - 1
	ret			;4184
L_4185:
	ld a,(0e241h)		;4185   ; BC = la lista de la fase (0x41B6 + 2 x fase): fichas [posicion][sonido]
	ld de,041b6h		;4188
	call palabra_de_de		;418b   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld c,e			;418e   ; BC = la lista
	ld b,d			;418f
	ld hl,(0e243h)		;4190   ; HL = el scroll
L_4193:
	ld a,(bc)			;4193   ; DE = la posicion de la ficha
	ld e,a			;4194
	inc bc			;4195   ; DE = la posicion
	ld a,(bc)			;4196
	ld d,a			;4197
	inc bc			;4198
	rst 20h			;4199   ; compara el scroll con ella
	jr z,L_41AF		;419a   ; justo en la posicion: p00:41AF
	jr c,L_41A1		;419c   ; el scroll por debajo: el sonido de esa ficha
	inc bc			;419e   ; por encima: la ficha siguiente
	jr L_4193		;419f
L_41A1:
	ld a,(bc)			;41a1   ; A = el sonido de la ficha; si ya suena en el canal 5 del SCC (0xE13B), nada
	ld hl,0e13bh		;41a2
	cp (hl)			;41a5
	ret z			;41a6   ; ya suena: nada
	push af			;41a7
	call orden_80		;41a8   ; la orden 0x80 y el sonido
	pop af			;41ab
	jp pide_sonido		;41ac   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
L_41AF:
	call orden_81		;41af   ; la orden 0x81 (fundido de salida) y 0xE302 = 0x3C cuadros de espera
	ld a,03ch		;41b2
	ld (0e302h),a		;41b4   ; 0xE302 = 0x3C
	ret			;41b7

; ----------------------------------------------------------------------
; DATOS tabla_41B6: 9 punteros, uno por fase (p00:4188: 0x41B6 + 2 x fase):
;   las listas que p00:4190 va comparando con el scroll 0xE243; lo leen
;   p00:418B (18 bytes)
;   0x41b8..0x41ca  (18 bytes)
DATA_tabla_41B6:
	defw 041cah,041d9h,041e5h,041f1h,041fdh,04206h,04212h,04218h	; 41b8
	defw 0421eh	; 41c8  -> DATA_fichas_421E

; ----------------------------------------------------------------------
; DATOS fichas_41CA: fichas de 3 bytes [posicion lo hi][dato] de la fase 1
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (15 bytes)
;   0x41ca..0x41d9  (15 bytes)
DATA_fichas_41CA:
	defb 080h,000h,034h	; 41ca
	defb 000h,001h,038h	; 41cd
	defb 01dh,001h,035h	; 41d0
	defb 078h,001h,038h	; 41d3
	defb 0ffh,0ffh,036h	; 41d6

; ----------------------------------------------------------------------
; DATOS fichas_41D9: fichas de 3 bytes [posicion lo hi][dato] de la fase 2
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (12 bytes)
;   0x41d9..0x41e5  (12 bytes)
DATA_fichas_41D9:
	defb 050h,000h,034h	; 41d9
	defb 0b0h,001h,039h	; 41dc
	defb 0c0h,001h,035h	; 41df
	defb 0ffh,0ffh,036h	; 41e2

; ----------------------------------------------------------------------
; DATOS fichas_41E5: fichas de 3 bytes [posicion lo hi][dato] de la fase 3
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (12 bytes)
;   0x41e5..0x41f1  (12 bytes)
DATA_fichas_41E5:
	defb 040h,000h,034h	; 41e5
	defb 090h,001h,03ah	; 41e8
	defb 0a1h,001h,035h	; 41eb
	defb 0ffh,0ffh,036h	; 41ee

; ----------------------------------------------------------------------
; DATOS fichas_41F1: fichas de 3 bytes [posicion lo hi][dato] de la fase 4
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (12 bytes)
;   0x41f1..0x41fd  (12 bytes)
DATA_fichas_41F1:
	defb 070h,000h,034h	; 41f1
	defb 070h,001h,03bh	; 41f4
	defb 080h,001h,035h	; 41f7
	defb 0ffh,0ffh,036h	; 41fa

; ----------------------------------------------------------------------
; DATOS fichas_41FD: fichas de 3 bytes [posicion lo hi][dato] de la fase 5
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (9 bytes)
;   0x41fd..0x4206  (9 bytes)
DATA_fichas_41FD:
	defb 070h,000h,034h	; 41fd
	defb 0b0h,001h,03ch	; 4200
	defb 0ffh,0ffh,036h	; 4203

; ----------------------------------------------------------------------
; DATOS fichas_4206: fichas de 3 bytes [posicion lo hi][dato] de la fase 6
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (12 bytes)
;   0x4206..0x4212  (12 bytes)
DATA_fichas_4206:
	defb 060h,000h,034h	; 4206
	defb 0d0h,001h,03dh	; 4209
	defb 0f0h,001h,035h	; 420c
	defb 0ffh,0ffh,036h	; 420f

; ----------------------------------------------------------------------
; DATOS fichas_4212: fichas de 3 bytes [posicion lo hi][dato] de la fase 7
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (6 bytes)
;   0x4212..0x4218  (6 bytes)
DATA_fichas_4212:
	defb 020h,001h,037h	; 4212
	defb 0ffh,0ffh,036h	; 4215

; ----------------------------------------------------------------------
; DATOS fichas_4218: fichas de 3 bytes [posicion lo hi][dato] de la fase 8
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (6 bytes)
;   0x4218..0x421e  (6 bytes)
DATA_fichas_4218:
	defb 080h,001h,037h	; 4218
	defb 0ffh,0ffh,036h	; 421b

; ----------------------------------------------------------------------
; DATOS fichas_421E: fichas de 3 bytes [posicion lo hi][dato] de la fase 9
;   hasta una con la posicion 0xFFFF (p00:4190); lo leen p00:4190 (6 bytes)
;   0x421e..0x4224  (6 bytes)
DATA_fichas_421E:
	defb 0e0h,001h,037h	; 421e
	defb 0ffh,0ffh,036h	; 4221

; ======================================================================
; CODIGO 0x4224..0x4617  (1011 bytes)
; ======================================================================


sonido_01:		; pide el sonido 0x01
	ld a,001h		;4224
	jp pide_sonido		;4226   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_02:		; pide el sonido 0x02
	ld a,002h		;4229
	jp pide_sonido		;422b   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_03:		; pide el sonido 0x03
	ld a,003h		;422e
	jp pide_sonido		;4230   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_04:		; pide el sonido 0x04
	ld a,004h		;4233
	jp pide_sonido		;4235   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_05:		; pide el sonido 0x05
	ld a,005h		;4238
	jp pide_sonido		;423a   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_06:		; pide el sonido 0x06
	ld a,006h		;423d
	jp pide_sonido		;423f   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_07:		; pide el sonido 0x07
	ld a,007h		;4242
	jp pide_sonido		;4244   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_08:		; pide el sonido 0x08
	ld a,008h		;4247
	jp pide_sonido		;4249   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_09:		; pide el sonido 0x09
	ld a,009h		;424c
	jp pide_sonido		;424e   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0A:		; pide el sonido 0x0A
	ld a,00ah		;4251
	jp pide_sonido		;4253   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0B:		; pide el sonido 0x0B
	ld a,00bh		;4256
	jp pide_sonido		;4258   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0C:		; pide el sonido 0x0C
	ld a,00ch		;425b
	jp pide_sonido		;425d   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0D:		; pide el sonido 0x0D
	ld a,00dh		;4260
	jp pide_sonido		;4262   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0E:		; pide el sonido 0x0E
	ld a,00eh		;4265
	jp pide_sonido		;4267   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_0F:		; pide el sonido 0x0F
	ld a,00fh		;426a
	jp pide_sonido		;426c   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_10:		; pide el sonido 0x10
	ld a,010h		;426f
	jp pide_sonido		;4271   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_11:		; pide el sonido 0x11
	ld a,011h		;4274
	jp pide_sonido		;4276   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_12:		; pide el sonido 0x12
	ld a,012h		;4279
	jp pide_sonido		;427b   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_13:		; pide el sonido 0x13
	ld a,013h		;427e
	jp pide_sonido		;4280   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_14:		; pide el sonido 0x14
	ld a,014h		;4283
	jp pide_sonido		;4285   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_15:		; pide el sonido 0x15
	ld a,015h		;4288
	jp pide_sonido		;428a   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_16:		; pide el sonido 0x16
	ld a,016h		;428d
	jp pide_sonido		;428f   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_17:		; pide el sonido 0x17
	ld a,017h		;4292
	jp pide_sonido		;4294   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_18:		; pide el sonido 0x18
	ld a,018h		;4297
	jp pide_sonido		;4299   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_19:		; pide el sonido 0x19
	ld a,019h		;429c
	jp pide_sonido		;429e   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1A:		; pide el sonido 0x1A
	ld a,01ah		;42a1
	jp pide_sonido		;42a3   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1B:		; pide el sonido 0x1B
	ld a,01bh		;42a6
	jp pide_sonido		;42a8   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1C:		; pide el sonido 0x1C
	ld a,01ch		;42ab
	jp pide_sonido		;42ad   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1D:		; pide el sonido 0x1D
	ld a,01dh		;42b0
	jp pide_sonido		;42b2   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1E:		; pide el sonido 0x1E
	ld a,01eh		;42b5
	jp pide_sonido		;42b7   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_1F:		; pide el sonido 0x1F
	ld a,01fh		;42ba
	jp pide_sonido		;42bc   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_20:		; pide el sonido 0x20
	ld a,020h		;42bf
	jp pide_sonido		;42c1   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_21:		; pide el sonido 0x21
	ld a,021h		;42c4
	jp pide_sonido		;42c6   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_22:		; pide el sonido 0x22
	ld a,022h		;42c9
	jp pide_sonido		;42cb   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_23:		; pide el sonido 0x23
	ld a,023h		;42ce
	jp pide_sonido		;42d0   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_24:		; pide el sonido 0x24
	ld a,024h		;42d3
	jp pide_sonido		;42d5   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_25:		; pide el sonido 0x25
	ld a,025h		;42d8
	jp pide_sonido		;42da   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_26:		; pide el sonido 0x26
	ld a,026h		;42dd
	jp pide_sonido		;42df   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_27:		; pide el sonido 0x27
	ld a,027h		;42e2
	jp pide_sonido		;42e4   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_28:		; pide el sonido 0x28
	ld a,028h		;42e7
	jp pide_sonido		;42e9   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_29:		; pide el sonido 0x29
	ld a,029h		;42ec
	jp pide_sonido		;42ee   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2A:		; pide el sonido 0x2A
	ld a,02ah		;42f1
	jp pide_sonido		;42f3   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2B:		; pide el sonido 0x2B
	ld a,02bh		;42f6
	jp pide_sonido		;42f8   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2C:		; pide el sonido 0x2C
	ld a,02ch		;42fb
	jp pide_sonido		;42fd   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2D:		; pide el sonido 0x2D
	ld a,02dh		;4300
	jp pide_sonido		;4302   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2E:		; pide el sonido 0x2E
	ld a,02eh		;4305
	jp pide_sonido		;4307   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_2F:		; pide el sonido 0x2F
	ld a,02fh		;430a
	jp pide_sonido		;430c   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_30:		; pide el sonido 0x30
	ld a,030h		;430f
	jp pide_sonido		;4311   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_31:		; pide el sonido 0x31
	ld a,031h		;4314
	jp pide_sonido		;4316   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_32:		; pide el sonido 0x32
	ld a,032h		;4319
	jp pide_sonido		;431b   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_33:		; pide el sonido 0x33
	ld a,033h		;431e
	jp pide_sonido		;4320   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_35:		; pide el sonido 0x35
	ld a,035h		;4323
	jp pide_sonido		;4325   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
orden_80:		; la orden 0x80 al motor (p04:619D)
	ld a,080h		;4328
	jp pide_sonido		;432a   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
orden_81:		; la orden 0x81 al motor: fundido de salida (p04:61AF)
	ld a,081h		;432d
	jp pide_sonido		;432f   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
orden_82:		; la orden 0x82 al motor: fundido de salida (p04:61A4)
	ld a,082h		;4332
	jp pide_sonido		;4334   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
orden_87:		; la orden 0x87 al motor: devuelve los canales 3-4 (p04:61C6)
	ld a,087h		;4337
	jp pide_sonido		;4339   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
orden_88:		; la orden 0x88 al motor: guarda los canales 3-4 y calla el SCC (p04:6206)
	ld a,088h		;433c
	jp pide_sonido		;433e   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_3E:		; pide el sonido 0x3E
	ld a,03eh		;4341
	jp pide_sonido		;4343   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_3F:		; pide el sonido 0x3F
	ld a,03fh		;4346
	jp pide_sonido		;4348   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_40:		; pide el sonido 0x40
	ld a,040h		;434b
	jp pide_sonido		;434d   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_41:		; pide el sonido 0x41
	ld a,041h		;4350
	jp pide_sonido		;4352   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_42:		; pide el sonido 0x42
	ld a,042h		;4355
	jp pide_sonido		;4357   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_43:		; pide el sonido 0x43
	ld a,043h		;435a
	jp pide_sonido		;435c   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_44:		; pide el sonido 0x44
	ld a,044h		;435f
	jp pide_sonido		;4361   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_45:		; pide el sonido 0x45
	ld a,045h		;4364
	jp pide_sonido		;4366   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_46:		; pide el sonido 0x46
	ld a,046h		;4369
	jp pide_sonido		;436b   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_47:		; pide el sonido 0x47
	ld a,047h		;436e
	jp pide_sonido		;4370   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4B:		; pide el sonido 0x4B
	ld a,04bh		;4373
	jp pide_sonido		;4375   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4C:		; pide el sonido 0x4C
	ld a,04ch		;4378
	jp pide_sonido		;437a   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4D:		; pide el sonido 0x4D
	ld a,04dh		;437d
	jp pide_sonido		;437f   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4E:		; pide el sonido 0x4E
	ld a,04eh		;4382
	jp pide_sonido		;4384   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4F:		; pide el sonido 0x4F
	ld a,04fh		;4387
	jp pide_sonido		;4389   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_50:		; pide el sonido 0x50
	ld a,050h		;438c
	jp pide_sonido		;438e   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_51:		; pide el sonido 0x51
	ld a,051h		;4391
	jp pide_sonido		;4393   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_4A:		; pide el sonido 0x4A
	ld a,04ah		;4396
	jp pide_sonido		;4398   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_52:		; pide el sonido 0x52
	ld a,052h		;439b
	jp pide_sonido		;439d   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_53:		; pide el sonido 0x53
	ld a,053h		;43a0
	jp pide_sonido		;43a2   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_54:		; pide el sonido 0x54
	ld a,054h		;43a5
	jp pide_sonido		;43a7   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_55:		; pide el sonido 0x55
	ld a,055h		;43aa
	jp pide_sonido		;43ac   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
sonido_56:		; pide el sonido 0x56
	ld a,056h		;43af
	jp pide_sonido		;43b1   ; pide_sonido: pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
pide_sonido:		; pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes
	di			;43b4
	push hl			;43b5
	push de			;43b6
	push bc			;43b7
	push ix		;43b8
	push af			;43ba
	ld a,004h		;43bb
	ld (07000h),a		;43bd   ; el mapper: pone en 0x6000 el banco de A
	inc a			;43c0
	ld (09000h),a		;43c1   ; el mapper: pone en 0x8000 el banco de A
	inc a			;43c4
	ld (0b000h),a		;43c5   ; el mapper: pone en 0xA000 el banco de A
	pop af			;43c8
	push af			;43c9
	call 06003h		;43ca
	ld a,(0f0f1h)		;43cd   ; lee la copia del banco de 0x6000
	ld (07000h),a		;43d0   ; el mapper: pone en 0x6000 el banco de A
	ld a,(0f0f2h)		;43d3   ; lee la copia del banco de 0x8000
	ld (09000h),a		;43d6   ; el mapper: pone en 0x8000 el banco de A
	ld a,(0f0f3h)		;43d9   ; lee la copia del banco de 0xA000
	ld (0b000h),a		;43dc   ; el mapper: pone en 0xA000 el banco de A
	pop af			;43df
	pop ix		;43e0
	pop bc			;43e2
	pop de			;43e3
	pop hl			;43e4
	ei			;43e5
	ret			;43e6
en_p09_bc00:		; con el 9 en 0xA000 llama a p09:BC00 y vuelve a 1-2-3
	call banco_9_en_a000		;43e7   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 0bc00h		;43ea
	jp bancos_1_2_3		;43ed   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p09_bdb7:		; con el 9 en 0xA000 llama a p09:BDB7 y vuelve a 1-2-3
	call banco_9_en_a000		;43f0   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 0bdb7h		;43f3
	jp bancos_1_2_3		;43f6   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p09_bddb:		; con el 9 en 0xA000 llama a p09:BDDB y vuelve a 1-2-3
	call banco_9_en_a000		;43f9   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 0bddbh		;43fc
	jp bancos_1_2_3		;43ff   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p09_bdfd:		; con el 9 en 0xA000 llama a p09:BDFD y vuelve a 1-2-3
	call banco_9_en_a000		;4402   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 0bdfdh		;4405
	jp bancos_1_2_3		;4408   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p09_be55:		; con el 9 en 0xA000 llama a p09:BE55 y vuelve a 1-2-3
	call banco_9_en_a000		;440b   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call 0be55h		;440e
	jp bancos_1_2_3		;4411   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p07_601b:		; con 7-8-9 llama a la entrada p07:601B y vuelve a 1-2-3
	call bancos_7_8_9		;4414   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 0601bh		;4417
	jp bancos_1_2_3		;441a   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p01_660f:		; con 1-2-3 llama a p01:660F y vuelve a 7-8-9
	call bancos_1_2_3		;441d   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	call 0660fh		;4420
	jp bancos_7_8_9		;4423   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
en_p07_601e:		; con 7-8-9 llama a la entrada p07:601E y vuelve a 1-2-3
	call bancos_7_8_9		;4426   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 0601eh		;4429
	jp bancos_1_2_3		;442c   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p07_6015:		; con 7-8-9 llama a la entrada p07:6015 y vuelve a 1-2-3
	call bancos_7_8_9		;442f   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 06015h		;4432
	jp bancos_1_2_3		;4435   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
en_p07_6018:		; con 7-8-9 llama a la entrada p07:6018 y vuelve a 1-2-3
	call bancos_7_8_9		;4438   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 06018h		;443b
	jp bancos_1_2_3		;443e   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_4441:
	ld a,(0e22ah)		;4441   ; con 0xE22A distinto de 0 el reloj no corre
	or a			;4444
	ret nz			;4445
	ld hl,0e21fh		;4446   ; 0xE21F cuenta 0x3C cuadros
	dec (hl)			;4449
	ret nz			;444a
	ld (hl),03ch		;444b
	inc hl			;444d   ; y entonces 0xE220 baja 1 en BCD, hasta 0
	ld a,(hl)			;444e
	and a			;444f
	ret z			;4450
	sub 001h		;4451
	daa			;4453
	ld (hl),a			;4454
	ret			;4455
L_4456:
	push ix		;4456   ; con 11-12-13, el trio de graficos de 0x62F4
	call bancos_11_12_13		;4458   ; bancos_11_12_13: pone los bancos 11-12-13 (y su copia en 0xF0F1-3)
	ld hl,062f4h		;445b
	call trio_graficos		;445e   ; trio_graficos: los tres punteros de HL: lista de caracteres y dos de copias
	call L_46E7		;4461   ; y los dibujos de sprite de la fase (p00:46E7)
	call bancos_1_2_3		;4464   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	pop ix		;4467
	jr L_449D		;4469   ; y borra 0xE500-0xE8FF
L_446B:
	ld a,(0e340h)		;446b   ; con 0xE340 = 2 no carga nada
	cp 002h		;446e
	ret z			;4470
	push ix		;4471
	cp 003h		;4473   ; con 0xE340 = 3, antes p07:6006 con 7-8-9
	jr nz,L_447D		;4475
	call bancos_7_8_9		;4477   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 06006h		;447a
L_447D:
	call bancos_11_12_13		;447d   ; el trio de 0x62C4 + 6 x 0xE340
	ld a,(0e340h)		;4480   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	ld hl,062c4h		;4483
	add a,a			;4486
	ld b,a			;4487
	add a,a			;4488
	add a,b			;4489
	call hl_mas_a		;448a   ; hl_mas_a: HL = HL + A
	call trio_graficos		;448d   ; trio_graficos: los tres punteros de HL: lista de caracteres y dos de copias
	ld a,(0e340h)		;4490   ; y, salvo con 0xE340 = 3, los dibujos de sprite de la fase
	cp 003h		;4493
	call nz,L_46E7		;4495
	call bancos_1_2_3		;4498   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	pop ix		;449b
L_449D:
	ld hl,0e500h		;449d   ; 0xE500-0xE8FF a 0 (0x400 bytes)
	ld de,0e501h		;44a0
	ld bc,003ffh		;44a3
	ld (hl),000h		;44a6
	ldir		;44a8
	ret			;44aa
trio_graficos:		; los tres punteros de HL: lista de caracteres y dos de copias
	ld e,(hl)			;44ab   ; IX = la lista de caracteres (primera palabra)
	inc hl			;44ac
	ld d,(hl)			;44ad
	inc hl			;44ae
	push de			;44af
	pop ix		;44b0
	push hl			;44b2
	call caracteres		;44b3   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	pop hl			;44b6
	xor a			;44b7   ; la segunda: copias con 0xF000 = 0
	ld (0f000h),a		;44b8
	ld e,(hl)			;44bb
	inc hl			;44bc
	ld d,(hl)			;44bd
	inc hl			;44be
	push de			;44bf
	pop ix		;44c0
	push hl			;44c2
	call copias_volteadas		;44c3   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	pop hl			;44c6
	ld a,001h		;44c7   ; la tercera: copias con 0xF000 = 1
	ld (0f000h),a		;44c9
	ld e,(hl)			;44cc
	inc hl			;44cd
	ld d,(hl)			;44ce
	push de			;44cf
	pop ix		;44d0
	jp copias_volteadas		;44d2   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
L_44D5:
	push hl			;44d5   ; copia B filas de C bytes de HL a la VRAM DE (LDIRVM), una fila cada 0x20
	push de			;44d6
	push bc			;44d7
	ld b,000h		;44d8
	call 0005ch		;44da   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop bc			;44dd
	pop de			;44de
	pop hl			;44df
	ld a,c			;44e0   ; HL avanza C bytes y DE 0x20
	call hl_mas_a		;44e1   ; hl_mas_a: HL = HL + A
	ld a,020h		;44e4
	call de_mas_a		;44e6   ; de_mas_a: DE = DE + A
	djnz L_44D5		;44e9
	ret			;44eb
palabra_de_de:		; DE = la palabra DE + 2 x A
	ld l,a			;44ec   ; HL = DE + 2 x A
	ld h,000h		;44ed
	add hl,hl			;44ef
	add hl,de			;44f0
	jr L_44F8		;44f1
palabra_de_hl:		; DE = la palabra HL + 2 x A
	add a,a			;44f3   ; HL = HL + 2 x A
	ld e,a			;44f4
	ld d,000h		;44f5
	add hl,de			;44f7
L_44F8:
	ld e,(hl)			;44f8   ; DE = la palabra que hay en HL
	inc hl			;44f9
	ld d,(hl)			;44fa
	ret			;44fb
byte_de_hl:		; A = el byte HL + A
	call hl_mas_a		;44fc   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;44ff
	ret			;4500
L_4501:
	call bancos_11_12_13		;4501   ; con 11-12-13, las rachas de 0xBCB5 a los dibujos de sprite (0x1800)
	ld de,0bcb5h		;4504
	ld hl,01800h		;4507
	call rachas		;450a   ; rachas: descomprime las rachas de DE en la VRAM HL
	call bancos_1_2_3		;450d   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ret			;4510
L_4511:
	call bancos_11_12_13		;4511   ; con 11-12-13, las rachas del personaje (0xB96D + 2 x 0xE24E) a 0x1800
	ld a,(0e24eh)		;4514   ; lee el personaje (de 0 a 4; se elige en p01:64C7)
	ld de,0b96dh		;4517
	call palabra_de_de		;451a   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,01800h		;451d
	call rachas		;4520   ; rachas: descomprime las rachas de DE en la VRAM HL
	call bancos_1_2_3		;4523   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld a,(0e400h)		;4526   ; y con 0xE400 = 2, p00:46C3
	cp 002h		;4529
	ret nz			;452b
	jp L_46C3		;452c
L_452F:
	ld a,b			;452f   ; BC = -BC
	cpl			;4530
	ld b,a			;4531
	ld a,c			;4532
	cpl			;4533
	ld c,a			;4534
	inc bc			;4535
	ret			;4536
L_4537:
	ld a,(0e404h)		;4537   ; E = 0xE404 y D = 0xE406
	ld e,a			;453a
	ld a,(0e406h)		;453b   ; lee la x del jugador
	ld d,a			;453e
	ret			;453f
L_4540:
	ld a,r		;4540   ; el azar: A = R
	jr L_4547		;4542
L_4544:
	ld a,(0e203h)		;4544   ; o A = la cuenta de cuadros 0xE203
L_4547:
	ld b,a			;4547   ; 0xE331 = 0xE331 + 3 x A
	add a,a			;4548
	add a,b			;4549
	ld b,a			;454a
	ld a,(0e331h)		;454b   ; lee el azar (p00:4547 le suma 3 x A)
	add a,b			;454e
	ld (0e331h),a		;454f   ; guarda el azar (p00:4547 le suma 3 x A)
	ret			;4552
L_4553:
	ld hl,0e500h		;4553   ; NZ si hay algo en 0xE500 (12 fichas de 0x40 bytes) que no sea 0, 0x1F ni 0x0F
	ld de,00040h		;4556
	ld b,00ch		;4559
L_455B:
	ld a,(hl)			;455b   ; cada ficha: 0, 0x1F y 0x0F cuentan como vacias
	and a			;455c
	jr z,L_4569		;455d
	cp 01fh		;455f
	jr z,L_4569		;4561
	sub 00fh		;4563
	jr z,L_4569		;4565
	or a			;4567   ; con otra cosa, NZ
	ret			;4568
L_4569:
	add hl,de			;4569
	djnz L_455B		;456a
	ld hl,0e800h		;456c   ; o en 0xE800 (9 fichas de 0x10) un valor entre 1 y 0x7F
	ld de,00010h		;456f
	ld b,009h		;4572
L_4574:
	ld a,(hl)			;4574
	and a			;4575
	jp m,L_457A		;4576
	ret nz			;4579
L_457A:
	add hl,de			;457a
	djnz L_4574		;457b
	xor a			;457d   ; Z: no queda nada
	ret			;457e
L_457F:
	push af			;457f   ; DE = la tabla de la fase (DE + 2 x 0xE241)
	ld a,(0e241h)		;4580   ; lee la fase (de 1 a 9)
	call palabra_de_de		;4583   ; palabra_de_de: DE = la palabra DE + 2 x A
	pop af			;4586
	ld c,a			;4587   ; + 3 x A: la ficha A de 3 bytes
	add a,a			;4588
	add a,c			;4589
	call de_mas_a		;458a   ; de_mas_a: DE = DE + A
	ex de,hl			;458d
	ld e,(hl)			;458e   ; DE = su posicion y C = su dato
	inc hl			;458f
	ld d,(hl)			;4590
	inc hl			;4591
	ld c,(hl)			;4592
	ld hl,(0e243h)		;4593   ; y la compara con el scroll (rst 20h)
	rst 20h			;4596
	ret			;4597
L_4598:
	ld de,00100h		;4598   ; 0xE267 sube 0x100 (0x80 con 0xE22C) hasta 0x0F00 como mucho
	ld a,(0e22ch)		;459b
	and a			;459e
	jr z,L_45A4		;459f
	ld de,00080h		;45a1
L_45A4:
	ld hl,(0e267h)		;45a4   ; HL = 0xE267 + DE, sin pasar de 0x0F00
	add hl,de			;45a7
	ld a,h			;45a8
	cp 010h		;45a9
	jr c,L_45B0		;45ab
	ld hl,00f00h		;45ad
L_45B0:
	ld (0e267h),hl		;45b0   ; guarda la dificultad (16 bits; el byte alto en 0xE268): sube con cada fase y con algunas casillas, hasta 0x0F00
	ret			;45b3
L_45B4:
	ld e,000h		;45b4   ; o sube C x 0x100 (la mitad con 0xE22C)
	ld d,c			;45b6
	ld a,(0e22ch)		;45b7
	and a			;45ba
	jr z,L_45A4		;45bb
	srl d		;45bd
	rr e		;45bf
	jr L_45A4		;45c1
L_45C3:
	push ix		;45c3   ; recorre las 12 fichas de 0xE500 (IX, 0x40 bytes)
	push iy		;45c5
	ld ix,0e500h		;45c7   ; apunta a los enemigos: 12 fichas de 0x40 bytes (p02:8B28 los crea)
	ld b,00ch		;45cb
L_45CD:
	push bc			;45cd
	ld a,(ix+000h)		;45ce   ; salta las de valor 0, 0x0F, 0x15 y de 0x20 a 0x28
	and a			;45d1
	jr z,L_45E5		;45d2
	cp 00fh		;45d4
	jr z,L_45E5		;45d6
	cp 015h		;45d8
	jr z,L_45E5		;45da
	sub 020h		;45dc
	cp 009h		;45de
	jr c,L_45E5		;45e0
	call 0a706h		;45e2   ; a las demas, p03:A706
L_45E5:
	pop bc			;45e5
	ld de,00040h		;45e6
	add ix,de		;45e9
	djnz L_45CD		;45eb
	call sonido_25		;45ed   ; y el sonido 0x25
	pop iy		;45f0
	pop ix		;45f2
	ret			;45f4
L_45F5:
	ld hl,0e382h		;45f5   ; 0xE382 cuenta de 0 a 7
	inc (hl)			;45f8
	ld a,(hl)			;45f9
	cp 008h		;45fa
	ret c			;45fc
	ld (hl),000h		;45fd   ; al dar la vuelta, 0xE383 sube de 0 a 9
	inc hl			;45ff
	ld a,(hl)			;4600
	inc a			;4601
	cp 00ah		;4602
	jr c,L_4607		;4604
	xor a			;4606
L_4607:
	ld (hl),a			;4607
	ld hl,04617h		;4608   ; A = el byte 0x4617 + 0xE383
	call byte_de_hl		;460b   ; byte_de_hl: A = el byte HL + A
	ld hl,00d08h		;460e   ; y FILVRM llena con el 0x40 bytes de la VRAM desde 0x0D08
	ld bc,00040h		;4611
	jp 00056h		;4614   ; BIOS FILVRM - Fills VRAM with value

; ----------------------------------------------------------------------
; DATOS resto_4617: lo apuntan con el banco puesto p00:4608 (0x4617); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4608 (10 bytes)
;   0x4617..0x4621  (10 bytes)
DATA_resto_4617:
	defb 040h,050h,070h,0e0h,0f0h,0b0h,0f0h,0e0h,070h,050h	; 4617  @Pp.....pP

; ======================================================================
; CODIGO 0x4621..0x471e  (253 bytes)
; ======================================================================


L_4621:
	call banco_9_en_a000		;4621   ; con el 9 en 0xA000, p00:56AD
	call L_56AD		;4624
	call bancos_11_12_13		;4627   ; con 11-12-13, los graficos del personaje (p00:4639)
	call L_4639		;462a
	call banco_9_en_a000		;462d   ; con el 9, los de p00:4642
	call L_4642		;4630
	call bancos_1_2_3		;4633   ; y con 1-2-3, p00:5863
	jp L_5863		;4636
L_4639:
	call L_47FD		;4639   ; caracteres y rachas del personaje, sus dibujos de sprite y las copias volteadas
	call L_4670		;463c
	jp L_473F		;463f
L_4642:
	ld a,(0e24eh)		;4642   ; solo en los personajes 0 a 3
	cp 004h		;4645
	ret nc			;4647
	ld de,0a488h		;4648   ; HL = la ficha 0xA488 + 4 x personaje: dos punteros
	add a,a			;464b
	call palabra_de_de		;464c   ; palabra_de_de: DE = la palabra DE + 2 x A
	push hl			;464f
	ld hl,020d8h		;4650   ; las primeras rachas a los tres tercios desde 0x20D8
	call rachas_3		;4653   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;4656
	inc hl			;4657
	ld e,(hl)			;4658
	inc hl			;4659
	ld d,(hl)			;465a
	ld hl,000d8h		;465b   ; las segundas desde 0x00D8
	call rachas_3		;465e   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld a,(0e24eh)		;4661   ; y las de 0xA53B + 2 x personaje a los dibujos de sprite desde 0x18E0
	ld de,0a53bh		;4664
	call palabra_de_de		;4667   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,018e0h		;466a
	jp rachas		;466d   ; rachas: descomprime las rachas de DE en la VRAM HL
L_4670:
	call L_4688		;4670   ; los dibujos de sprite del personaje y las rachas de 0x86B7 (0x18C0)
	jp L_46DE		;4673
L_4676:
	call bancos_11_12_13		;4676   ; lo mismo con 11-12-13
	call L_4688		;4679
	jp bancos_1_2_3		;467c   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_467F:
	call bancos_11_12_13		;467f   ; las rachas del personaje (p00:469E) con 11-12-13
	call L_469E		;4682
	jp bancos_1_2_3		;4685   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_4688:
	ld a,(0e436h)		;4688   ; con 0xE436 = 5: las rachas de 0xBCB5 y la lista del personaje
	cp 005h		;468b
	jr nz,L_4697		;468d
	call L_4501		;468f
	call bancos_11_12_13		;4692   ; bancos_11_12_13: pone los bancos 11-12-13 (y su copia en 0xF0F1-3)
	jr L_46AD		;4695
L_4697:
	ld a,(0e400h)		;4697   ; con 0xE400 = 2, p00:46BA
	cp 002h		;469a
	jr z,L_46BA		;469c
L_469E:
	ld a,(0e24eh)		;469e   ; las rachas de 0xB96D + 2 x personaje a los dibujos de sprite (0x1800)
	ld de,0b96dh		;46a1
	call palabra_de_de		;46a4   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,01800h		;46a7
	call rachas		;46aa   ; rachas: descomprime las rachas de DE en la VRAM HL
L_46AD:
	ld a,(0e24eh)		;46ad   ; la lista de 0x8941 + 2 x personaje: rachas a los dibujos de sprite
	ld de,08941h		;46b0
	call palabra_de_de		;46b3   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;46b6
	jp nombres_por_rachas		;46b7   ; nombres_por_rachas: la lista de HL: [n][rachas] a los dibujos de sprite desde 0x1800 + 8 x n, hasta un 0
L_46BA:
	call L_46AD		;46ba   ; la lista y las rachas de 0xBD2D + 2 x personaje
	call L_46C3		;46bd
	jp bancos_11_12_13		;46c0   ; bancos_11_12_13: pone los bancos 11-12-13 (y su copia en 0xF0F1-3)
L_46C3:
	ld a,(0e436h)		;46c3   ; salvo con 0xE436 = 5
	cp 005h		;46c6
	ret z			;46c8
	call bancos_11_12_13		;46c9   ; bancos_11_12_13: pone los bancos 11-12-13 (y su copia en 0xF0F1-3)
	ld a,(0e24eh)		;46cc   ; las rachas de 0xBD2D + 2 x personaje a 0x1800
	ld de,0bd2dh		;46cf
	call palabra_de_de		;46d2   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,01800h		;46d5
	call rachas		;46d8   ; rachas: descomprime las rachas de DE en la VRAM HL
	jp bancos_1_2_3		;46db   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_46DE:
	ld de,086b7h		;46de   ; las rachas de 0x86B7 a los dibujos de sprite desde 0x18C0
	ld hl,018c0h		;46e1
	jp rachas		;46e4   ; rachas: descomprime las rachas de DE en la VRAM HL
L_46E7:
	ld a,(0e241h)		;46e7   ; la lista de 0x8613 + 2 x fase: rachas a los dibujos de sprite
	ld de,08613h		;46ea
	call palabra_de_de		;46ed   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;46f0
	call nombres_por_rachas		;46f1   ; nombres_por_rachas: la lista de HL: [n][rachas] a los dibujos de sprite desde 0x1800 + 8 x n, hasta un 0
	ld ix,086b6h		;46f4   ; y las copias de filas de 0x86B6
	jp copia_filas		;46f8   ; copia_filas: la lista de IX: fichas [tipo][cuantos][de][a] que copian dibujos de sprite de 16 x 16 (0x20 bytes) volteados, hasta un tipo 0
L_46FB:
	ld a,(0e241h)		;46fb   ; la lista de 0x85C1 + 2 x fase
	ld de,085c1h		;46fe
	call palabra_de_de		;4701   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;4704
nombres_por_rachas:		; la lista de HL: [n][rachas] a los dibujos de sprite desde 0x1800 + 8 x n, hasta un 0
	ld a,(hl)			;4705   ; cada ficha: [n][rachas]; un 0 acaba
	or a			;4706   ; un 0 acaba
	ret z			;4707
	inc hl			;4708
	ld e,(hl)			;4709   ; DE = las rachas
	inc hl			;470a
	ld d,(hl)			;470b
	inc hl			;470c
	push hl			;470d   ; la siguiente, a la pila
	ld l,a			;470e   ; HL = 0x1800 + 8 x n
	ld h,000h		;470f
	add hl,hl			;4711   ; x 8
	add hl,hl			;4712
	add hl,hl			;4713
	ld bc,01800h		;4714   ; + 0x1800
	add hl,bc			;4717
	call rachas		;4718   ; las rachas y la ficha siguiente
	pop hl			;471b
	jr nombres_por_rachas		;471c

; ----------------------------------------------------------------------
; DATOS filas_471E: lista de copias de filas (p00:4755) de p00:473F; lo leen
;   p00:473F (33 bytes)
;   0x471e..0x473f  (33 bytes)
DATA_filas_471E:
	defb 002h,003h,050h,05ch,001h,003h,050h,068h,002h,003h,068h,074h,001h,001h,080h,084h	; 471e  ..P\..Ph..ht....
	defb 002h,001h,088h,08ch,001h,001h,088h,090h,002h,001h,090h,094h,002h,002h,0b0h,0b8h	; 472e  ................
	defb 000h	; 473e

; ======================================================================
; CODIGO 0x473f..0x4aec  (941 bytes)
; ======================================================================


L_473F:
	ld ix,0471eh		;473f   ; las filas de 0x471E, la lista de la fase (0x85C1) y las filas de 0x8682 + 2 x fase
	call copia_filas		;4743   ; copia_filas: la lista de IX: fichas [tipo][cuantos][de][a] que copian dibujos de sprite de 16 x 16 (0x20 bytes) volteados, hasta un tipo 0
	call L_46FB		;4746   ; y la lista de la fase (p00:46FB)
	ld de,08682h		;4749   ; la de 0x8682 + 2 x fase
	ld a,(0e241h)		;474c   ; lee la fase (de 1 a 9)
	call palabra_de_de		;474f   ; palabra_de_de: DE = la palabra DE + 2 x A
	push de			;4752   ; IX = esa lista
	pop ix		;4753
copia_filas:		; la lista de IX: fichas [tipo][cuantos][de][a] que copian dibujos de sprite de 16 x 16 (0x20 bytes) volteados, hasta un tipo 0
	ld a,(ix+000h)		;4755   ; cada ficha: [tipo][filas][de][a]; tipo 0 (o mas de 0x80) acaba
	dec a			;4758
	ret m			;4759   ; tipo 0 o de 0x80 en adelante: acaba
	push af			;475a
	call z,L_4769		;475b   ; tipo 1: p00:4769 (filas dadas la vuelta); otro: p00:47D9
	pop af			;475e
	call nz,L_47D9		;475f
	ld bc,00004h		;4762   ; la ficha siguiente
	add ix,bc		;4765   ; 4 bytes
	jr copia_filas		;4767
L_4769:
	ld a,(ix+001h)		;4769   ; 0xF010 = cuantas filas
	or a			;476c
	ret z			;476d   ; sin filas, nada
	ld (0f010h),a		;476e
	ld l,(ix+002h)		;4771   ; 0xF012 = 0x1800 + 8 x de: el dibujo de sprite de origen (16 x 16, 0x20 bytes)
	ld h,000h		;4774   ; x 8
	add hl,hl			;4776
	add hl,hl			;4777
	add hl,hl			;4778
	ld bc,01800h		;4779   ; + 0x1800
	add hl,bc			;477c
	ld (0f012h),hl		;477d
	ld l,(ix+003h)		;4780   ; 0xF014 = 0x1800 + 8 x a: el de destino
	ld h,000h		;4783   ; x 8
	add hl,hl			;4785
	add hl,hl			;4786
	add hl,hl			;4787
	add hl,bc			;4788   ; + 0x1800
	ld (0f014h),hl		;4789
L_478C:
	ld hl,(0f012h)		;478c   ; lee el dibujo (0x20 bytes) a 0xE500 (LDIRMV)
	ld de,0e500h		;478f   ; a 0xE500 (de paso)
	ld bc,00020h		;4792
	call 00059h		;4795   ; BIOS LDIRMV - Block transfers to memory from VRAM
	call L_47BF		;4798   ; le da la vuelta en 0xE520
	ld hl,(0f014h)		;479b   ; y la escribe en el destino
	ld de,0e520h		;479e   ; desde 0xE520 (dada la vuelta)
	ld bc,00020h		;47a1
	call copia_a_vram		;47a4   ; copia_a_vram: copia BC bytes de DE a la VRAM HL (LDIRVM)
	ld bc,00020h		;47a7   ; los dos 0x20 bytes mas alla: el dibujo siguiente
	ld hl,(0f012h)		;47aa   ; + 0x20
	add hl,bc			;47ad
	ld (0f012h),hl		;47ae
	ld hl,(0f014h)		;47b1
	add hl,bc			;47b4   ; + 0x20
	ld (0f014h),hl		;47b5
	ld hl,0f010h		;47b8   ; hasta acabar los dibujos
	dec (hl)			;47bb
	jr nz,L_478C		;47bc
	ret			;47be
L_47BF:
	ld hl,0e500h		;47bf   ; 0xE500-0xE50F al reves en 0xE520-0xE52F, y 0xE510-0xE51F en 0xE530-0xE53F
	ld de,0e52fh		;47c2
	ld b,010h		;47c5   ; 16 bytes
	call L_47D2		;47c7
	ld hl,0e510h		;47ca   ; y los otros 16
	ld de,0e53fh		;47cd
	ld b,010h		;47d0
L_47D2:
	ld a,(hl)			;47d2   ; B bytes de HL hacia atras desde DE
	ld (de),a			;47d3   ; (DE) = (HL)
	inc hl			;47d4
	dec de			;47d5
	djnz L_47D2		;47d6
	ret			;47d8
L_47D9:
	ld a,(ix+001h)		;47d9   ; otro tipo: HL = 0x1800 + 8 x de, DE = 0x1810 + 8 x a, C = filas
	or a			;47dc
	ret z			;47dd   ; sin filas, nada
	ld l,(ix+003h)		;47de
	ld h,000h		;47e1
	add hl,hl			;47e3   ; x 8
	add hl,hl			;47e4
	add hl,hl			;47e5
	ld bc,01810h		;47e6   ; + 0x1810
	add hl,bc			;47e9
	ex de,hl			;47ea
	ld l,(ix+002h)		;47eb
	ld h,000h		;47ee
	add hl,hl			;47f0   ; x 8
	add hl,hl			;47f1
	add hl,hl			;47f2
	ld bc,01800h		;47f3   ; + 0x1800
	add hl,bc			;47f6
	ld c,(ix+001h)		;47f7   ; C = las filas
	jp L_4FA4		;47fa   ; y p00:4FA4
L_47FD:
	call L_488E		;47fd   ; los graficos de la fase y la lista comun de 0x6036
	ld ix,06036h		;4800   ; IX = 0x6036
	call caracteres		;4804   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	ld a,(0e24eh)		;4807   ; HL = la ficha del personaje: 0x65CB + 12 x 0xE24E
	add a,a			;480a   ; x 12
	add a,a			;480b
	ld b,a			;480c
	add a,a			;480d
	add a,b			;480e
	ld hl,065cbh		;480f
	call hl_mas_a		;4812   ; hl_mas_a: HL = HL + A
	ld e,(hl)			;4815   ; la primera rachas a los tres tercios desde 0x20B8 (y guardada en 0xF000)
	inc hl			;4816
	ld d,(hl)			;4817
	ld (0f000h),de		;4818   ; 0xF000 = la primera
	push hl			;481c
	ld hl,020b8h		;481d   ; en 0x20B8 (los colores)
	call rachas_3		;4820   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;4823
	inc hl			;4824   ; la segunda desde 0x00B8
	ld e,(hl)			;4825   ; la segunda
	inc hl			;4826
	ld d,(hl)			;4827
	push hl			;4828
	ld hl,000b8h		;4829   ; en 0x00B8 (los dibujos)
	call rachas_3		;482c   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;482f
	ld a,(0e241h)		;4830   ; en las fases 7 a 9 ademas:
	cp 007h		;4833   ; por debajo de la fase 7, nada mas
	ret c			;4835
	push hl			;4836   ; la primera otra vez en 0x2220, 0x2240, 0x2260 y 0x2280
	ld de,(0f000h)		;4837
	ld hl,02220h		;483b
	call rachas_3		;483e   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld de,(0f000h)		;4841
	ld hl,02240h		;4845
	call rachas_3		;4848   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld de,(0f000h)		;484b   ; en 0x2260
	ld hl,02260h		;484f
	call rachas_3		;4852   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	ld de,(0f000h)		;4855   ; en 0x2280
	ld hl,02280h		;4859
	call rachas_3		;485c   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;485f
	inc hl			;4860   ; y las otras cuatro en 0x0220, 0x0240, 0x0260 y 0x0280
	ld e,(hl)			;4861   ; la tercera
	inc hl			;4862
	ld d,(hl)			;4863
	push hl			;4864
	ld hl,00220h		;4865
	call rachas_3		;4868   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;486b
	inc hl			;486c
	ld e,(hl)			;486d   ; la cuarta
	inc hl			;486e
	ld d,(hl)			;486f
	push hl			;4870
	ld hl,00240h		;4871
	call rachas_3		;4874   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;4877
	inc hl			;4878
	ld e,(hl)			;4879   ; la quinta
	inc hl			;487a
	ld d,(hl)			;487b
	push hl			;487c
	ld hl,00260h		;487d
	call rachas_3		;4880   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
	pop hl			;4883
	inc hl			;4884
	ld e,(hl)			;4885   ; la sexta
	inc hl			;4886
	ld d,(hl)			;4887
	ld hl,00280h		;4888
	jp rachas_3		;488b   ; rachas_3: las rachas de DE en la VRAM HL, en los tres tercios
L_488E:
	ld a,(0e241h)		;488e   ; la lista de caracteres de la fase (0x5FFE + 2 x fase)
	ld de,05ffeh		;4891   ; 0x5FFE
	call palabra_de_de		;4894   ; palabra_de_de: DE = la palabra DE + 2 x A
	push de			;4897   ; IX = esa lista
	pop ix		;4898
	call caracteres		;489a   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	xor a			;489d   ; las copias de 0x6010 + 2 x fase dadas la vuelta en horizontal
	ld (0f000h),a		;489e   ; 0xF000 = 0: en horizontal
	ld de,06010h		;48a1   ; 0x6010
	call L_48AE		;48a4
	ld hl,0f000h		;48a7   ; y las de 0x6022 + 2 x fase en vertical
	inc (hl)			;48aa   ; 0xF000 = 1: en vertical
	ld de,06022h		;48ab   ; 0x6022
L_48AE:
	ld a,(0e241h)		;48ae   ; IX = la palabra DE + 2 x fase
	call palabra_de_de		;48b1   ; palabra_de_de: DE = la palabra DE + 2 x A
	push de			;48b4
	pop ix		;48b5
copias_volteadas:		; la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	ld a,(ix+000h)		;48b7   ; cada ficha: [de][a][marcas][cuantos]; un 0 acaba
	and a			;48ba
	ret z			;48bb   ; un 0 acaba
	ld a,(ix+002h)		;48bc   ; con los bits 6-7 de las marcas distintos de 0, son ellos los cuantos y la ficha es de 3 bytes
	rlca			;48bf
	rlca			;48c0
	and 003h		;48c1
	jr nz,L_48D6		;48c3
	ld l,(ix+003h)		;48c5   ; si no, el cuarto byte
	ld a,l			;48c8
	ld (0f003h),a		;48c9   ; 0xF003 = cuantos
	call L_48E4		;48cc   ; p00:48E4
	ld de,00004h		;48cf   ; la ficha siguiente (4 bytes)
	add ix,de		;48d2
	jr copias_volteadas		;48d4
L_48D6:
	ld l,a			;48d6   ; L = cuantos (los bits 6-7 de las marcas)
	ld (0f003h),a		;48d7   ; 0xF003 = cuantos
	call L_48E4		;48da   ; p00:48E4
	ld de,00003h		;48dd   ; y la ficha siguiente, de 3 bytes
	add ix,de		;48e0
	jr copias_volteadas		;48e2
L_48E4:
	ld h,000h		;48e4   ; 0xF001 = cuantos x 8 bytes
	add hl,hl			;48e6   ; x 8
	add hl,hl			;48e7
	add hl,hl			;48e8
	ld (0f001h),hl		;48e9
	call L_4A11		;48ec   ; los lee de la VRAM: lo de 0x2000 a 0xE500 y lo de 0x0000 a 0xE700
	ld a,(0f000h)		;48ef   ; con 0xF000 = 0 les da la vuelta en horizontal; si no, en vertical
	and a			;48f2
	push af			;48f3
	call z,L_4998		;48f4   ; en horizontal (p00:4998)
	pop af			;48f7
	call nz,L_4953		;48f8   ; en vertical (p00:4953)
	jp L_49B7		;48fb   ; y los escribe donde dice la ficha
caracteres:		; la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	ld a,(ix+000h)		;48fe   ; cada ficha: [tercios][rachas a 0x2000][caracter][rachas a 0x0000]; un 0 acaba
	and a			;4901
	ret z			;4902   ; un 0 acaba
	rra			;4903   ; bit 0: el tercio de abajo (0x1000)
	ld de,01000h		;4904
	call c,L_4925		;4907
	bit 1,(ix+000h)		;490a   ; bit 1: el del medio (0x0800)
	ld de,00800h		;490e
	call nz,L_4925		;4911
	bit 2,(ix+000h)		;4914   ; bit 2: el de arriba (0x0000)
	ld de,00000h		;4918
	call nz,L_4925		;491b
	ld de,00006h		;491e   ; la ficha siguiente
	add ix,de		;4921
	jr caracteres		;4923
L_4925:
	ld l,(ix+003h)		;4925   ; HL = 8 x caracter + el tercio
	ld h,000h		;4928   ; x 8
	add hl,hl			;492a
	add hl,hl			;492b
	add hl,hl			;492c
	add hl,de			;492d
	push hl			;492e
	ld de,02000h		;492f   ; las rachas de IX+01 a 0x2000 + HL
	add hl,de			;4932
	ld e,(ix+001h)		;4933   ; DE = las rachas de los colores
	ld d,(ix+002h)		;4936
	push ix		;4939
	call rachas		;493b   ; rachas: descomprime las rachas de DE en la VRAM HL
	pop ix		;493e
	pop hl			;4940
	ld de,00000h		;4941   ; y las de IX+04 a HL
	add hl,de			;4944
	ld e,(ix+004h)		;4945   ; DE = las de los dibujos
	ld d,(ix+005h)		;4948
	push ix		;494b
	call rachas		;494d   ; rachas: descomprime las rachas de DE en la VRAM HL
	pop ix		;4950
	ret			;4952
L_4953:
	ld hl,0e500h		;4953   ; en vertical: las 8 filas de cada caracter al reves, en 0xE500 y en 0xE700
	ld de,0e507h		;4956
	ld a,(0e221h)		;4959   ; con 0xE221 = 1, en 0xEC00 y 0xEC80
	or a			;495c
	jr z,L_4965		;495d   ; sin 0xE221, 0xE500
	ld hl,0ec00h		;495f
	ld de,0ec07h		;4962
L_4965:
	call L_497A		;4965   ; lo mismo con lo de 0xE700 (0xEC80 con 0xE221)
	ld hl,0e700h		;4968
	ld de,0e707h		;496b
	ld a,(0e221h)		;496e   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;4971
	jr z,L_497A		;4972   ; sin 0xE221, 0xE700
	ld hl,0ec80h		;4974
	ld de,0ec87h		;4977
L_497A:
	exx			;497a   ; B = cuantos caracteres
	ld a,(0f003h)		;497b
	ld b,a			;497e
L_497F:
	exx			;497f
	ld b,004h		;4980   ; intercambia los 4 primeros bytes con los 4 ultimos
L_4982:
	ld c,(hl)			;4982   ; cambia el byte de arriba por el de abajo, 4 veces
	ld a,(de)			;4983   ; (HL) <-> (DE)
	ld (hl),a			;4984
	ld a,c			;4985
	ld (de),a			;4986
	inc hl			;4987
	dec de			;4988
	djnz L_4982		;4989
	inc hl			;498b   ; y el caracter siguiente (8 bytes mas alla en los dos)
	inc hl			;498c
	inc hl			;498d
	inc hl			;498e
	ld a,00ch		;498f   ; el siguiente: DE + 0x0C
	call de_mas_a		;4991   ; de_mas_a: DE = DE + A
	exx			;4994
	djnz L_497F		;4995   ; los B
	ret			;4997
L_4998:
	ld hl,0e500h		;4998   ; en horizontal: los bits de cada byte al reves (0xE500, o 0xEC00 con 0xE221)
	ld a,(0e221h)		;499b   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;499e
	jr z,L_49A4		;499f   ; sin 0xE221, 0xE500
	ld hl,0ec00h		;49a1
L_49A4:
	ld de,(0f001h)		;49a4   ; DE = los bytes (0xF001)
L_49A8:
	ld b,008h		;49a8   ; 8 bits
L_49AA:
	rr (hl)		;49aa   ; rr / adc: el bit 0 pasa al 7
	adc a,a			;49ac
	djnz L_49AA		;49ad
	ld (hl),a			;49af   ; el byte al reves
	inc hl			;49b0
	dec de			;49b1   ; los DE
	ld a,d			;49b2
	or e			;49b3
	jr nz,L_49A8		;49b4
	ret			;49b6
L_49B7:
	bit 3,(ix+002h)		;49b7   ; escribe los caracteres en el destino: bit 3 de las marcas, el tercio de abajo
	ld de,01000h		;49bb
	call nz,L_49D3		;49be
	bit 4,(ix+002h)		;49c1   ; bit 4, el del medio
	ld de,00800h		;49c5
	call nz,L_49D3		;49c8
	bit 5,(ix+002h)		;49cb   ; bit 5, el de arriba
	ld de,00000h		;49cf
	ret z			;49d2   ; sin el bit 5, nada
L_49D3:
	push ix		;49d3   ; HL = 8 x a + el tercio
	ld l,(ix+001h)		;49d5
	ld h,000h		;49d8
	add hl,hl			;49da   ; x 8
	add hl,hl			;49db
	add hl,hl			;49dc
	add hl,de			;49dd
	push hl			;49de
	ld de,02000h		;49df   ; lo de 0xE500 a 0x2000 + HL
	add hl,de			;49e2
	ld de,0e500h		;49e3   ; desde 0xE500 (de paso)
	ld a,(0e221h)		;49e6   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;49e9
	jr z,L_49EF		;49ea
	ld de,0ec00h		;49ec
L_49EF:
	ld bc,(0f001h)		;49ef   ; BC = los bytes
	call copia_a_vram		;49f3   ; copia_a_vram: copia BC bytes de DE a la VRAM HL (LDIRVM)
	pop hl			;49f6   ; y lo de 0xE700 a HL
	ld de,00000h		;49f7
	add hl,de			;49fa
	ld de,0e700h		;49fb
	ld a,(0e221h)		;49fe   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;4a01
	jr z,L_4A07		;4a02
	ld de,0ec80h		;4a04
L_4A07:
	ld bc,(0f001h)		;4a07
	call copia_a_vram		;4a0b   ; copia_a_vram: copia BC bytes de DE a la VRAM HL (LDIRVM)
	pop ix		;4a0e
	ret			;4a10
L_4A11:
	ld bc,(0f001h)		;4a11   ; lee de la VRAM: HL = 8 x de
	ld l,(ix+000h)		;4a15
	ld h,000h		;4a18
	add hl,hl			;4a1a
	add hl,hl			;4a1b
	add hl,hl			;4a1c
	push hl			;4a1d
	ld de,02000h		;4a1e   ; del tercio de las marcas: bit 2 el de arriba, bit 1 el del medio, si no el de abajo
	bit 2,(ix+002h)		;4a21
	jr nz,L_4A31		;4a25
	ld d,028h		;4a27
	bit 1,(ix+002h)		;4a29
	jr nz,L_4A31		;4a2d
	ld d,030h		;4a2f
L_4A31:
	add hl,de			;4a31
	ld de,0e500h		;4a32   ; a 0xE500 (0xEC00 con 0xE221)
	ld a,(0e221h)		;4a35   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;4a38
	jr z,L_4A3E		;4a39
	ld de,0ec00h		;4a3b
L_4A3E:
	push ix		;4a3e
	call 00059h		;4a40   ; BIOS LDIRMV - Block transfers to memory from VRAM
	pop ix		;4a43
	pop hl			;4a45
	ld de,00000h		;4a46   ; y lo mismo con los de 0x0000 a 0xE700 (0xEC80)
	bit 2,(ix+002h)		;4a49
	jr nz,L_4A59		;4a4d
	ld d,008h		;4a4f
	bit 1,(ix+002h)		;4a51
	jr nz,L_4A59		;4a55
	ld d,010h		;4a57
L_4A59:
	add hl,de			;4a59   ; HL = 8 x caracter + el tercio, en la tabla de 0x0000
	ld de,0e700h		;4a5a
	ld a,(0e221h)		;4a5d   ; lee 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	or a			;4a60
	jr z,L_4A66		;4a61
	ld de,0ec80h		;4a63
L_4A66:
	ld bc,(0f001h)		;4a66
	push ix		;4a6a
	call 00059h		;4a6c   ; BIOS LDIRMV - Block transfers to memory from VRAM
	pop ix		;4a6f
	ret			;4a71
L_4A72:
	ld de,00100h		;4a72   ; el trio de 0xB947 cuando el scroll llega a 0x100 en la fase 1
	ld bc,0b947h		;4a75
	ld a,(0e241h)		;4a78   ; lee la fase (de 1 a 9)
	dec a			;4a7b
	jr z,L_4A87		;4a7c
	cp 005h		;4a7e   ; y el de 0xB94D a 0x1D6 en la fase 6
	ret nz			;4a80
	ld de,001d6h		;4a81
	ld bc,0b94dh		;4a84
L_4A87:
	ld a,(0e320h)		;4a87   ; solo con 0xE320 distinto de 0
	or a			;4a8a
	ret z			;4a8b
	ld hl,(0e243h)		;4a8c   ; lee la posicion del scroll (16 bits)
	rst 20h			;4a8f
	ret nz			;4a90
	ld h,b			;4a91
	ld l,c			;4a92
L_4A93:
	call bancos_11_12_13		;4a93   ; con 11-12-13 y 0xE221 = 1 (en 0xEC00): el trio de HL
	ld a,001h		;4a96
	ld (0e221h),a		;4a98   ; guarda 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	call trio_graficos_hl		;4a9b   ; trio_graficos_hl: los tres punteros de HL con 11-12-13: caracteres y dos de copias
	xor a			;4a9e
	ld (0e221h),a		;4a9f   ; guarda 1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700
	jp bancos_1_2_3		;4aa2   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_4AA5:
	ld hl,0b947h		;4aa5   ; el trio de 0xB947 sin esperar
	jr L_4A93		;4aa8
L_4AAA:
	ld hl,0b94dh		;4aaa   ; el de 0xB94D
	jr L_4A93		;4aad
trio_graficos_hl:		; los tres punteros de HL con 11-12-13: caracteres y dos de copias
	ld e,(hl)			;4aaf   ; IX = la lista de caracteres
	inc hl			;4ab0
	ld d,(hl)			;4ab1
	push hl			;4ab2
	push de			;4ab3
	pop ix		;4ab4
	call caracteres		;4ab6   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	pop hl			;4ab9
	inc hl			;4aba   ; la de copias en horizontal
	ld e,(hl)			;4abb
	inc hl			;4abc
	ld d,(hl)			;4abd
	push hl			;4abe
	push de			;4abf
	pop ix		;4ac0
	xor a			;4ac2
	ld (0f000h),a		;4ac3
	call copias_volteadas		;4ac6   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	pop hl			;4ac9
	inc hl			;4aca   ; y la de copias en vertical
	ld e,(hl)			;4acb
	inc hl			;4acc
	ld d,(hl)			;4acd
	push de			;4ace
	pop ix		;4acf
	ld hl,0f000h		;4ad1
	inc (hl)			;4ad4
	jp copias_volteadas		;4ad5   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
L_4AD8:
	ld hl,0e203h		;4ad8   ; el cuadro del juego: un cuadro mas en 0xE203
	inc (hl)			;4adb
	ld hl,04dceh		;4adc   ; BC = 0xE200/0xE201: el paso del juego por la tabla de 0x4AEC
	ld bc,(0e200h)		;4adf   ; lee el paso del juego (p00:4AE9 lo despacha) y el byte siguiente (16 bits)
	ld a,c			;4ae3   ; con 0xE200 menor que 3, vuelve a p00:4DCE al acabar
	cp 003h		;4ae4
	jr nc,L_4AE9		;4ae6
	push hl			;4ae8
L_4AE9:
	call despacha		;4ae9   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_4AEC: 9 destinos del despachador p00:408F (call en p00:4AE9, el
;   indice en A): 4AFE, 4B28, 4B35, 4B8B, 4C5E, 4CA9, 4CC9, 4D1F, 4D92; lo
;   leen p00:4AE9 (18 bytes)
;   0x4aec..0x4afe  (18 bytes)
DATA_tabla_4AEC:
	defw 04afeh,04b28h,04b35h,04b8bh,04c5eh,04ca9h,04cc9h,04d1fh	; 4aec
	defw 04d92h	; 4afc  -> L_4D92

; ======================================================================
; CODIGO 0x4afe..0x4b39  (59 bytes)
; ======================================================================


L_4AFE:
	djnz L_4B0C		;4afe   ; B = 0xE201: el subpaso, uno por cada djnz
	ld a,(0e203h)		;4b00   ; subpaso 0: cada dos cuadros p00:59B1; al acabar, 0xE201 = 0
	rra			;4b03
	ret nc			;4b04
	call L_59B1		;4b05
	ret nz			;4b08
	xor a			;4b09
	jr $+121		;4b0a
L_4B0C:
	djnz L_4B1A		;4b0c   ; subpaso 1: 0xE204 cuenta cuadros y entonces p00:54A0
	ld hl,0e204h		;4b0e   ; apunta a la cuenta de cuadros del paso en curso
	dec (hl)			;4b11
	ret nz			;4b12
	call L_54A0		;4b13
	xor a			;4b16
	jp L_4C7A		;4b17
L_4B1A:
	call L_4E6E		;4b1a   ; subpaso 2: borra la tabla de nombres, p00:5677 y p00:597D
	call borra_nombres		;4b1d   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_5677		;4b20
	call L_597D		;4b23
	jr $+96		;4b26
L_4B28:
	call L_45F5		;4b28   ; p00:45F5 mientras 0xE204 cuente; al acabar, el paso siguiente
	ld hl,0e204h		;4b2b   ; apunta a la cuenta de cuadros del paso en curso
	dec (hl)			;4b2e
	jp nz,L_54D6		;4b2f
	jp L_4C78		;4b32
L_4B35:
	ld a,b			;4b35   ; los subpasos de la tabla de detras
	call despacha		;4b36   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_4B39: 4 destinos del despachador p00:408F (call en p00:4B36, el
;   indice en A): 4B41, 4B50, 4B61, 4B6D; lo leen p00:4B36 (8 bytes)
;   0x4b39..0x4b41  (8 bytes)
DATA_tabla_4B39:
	defw 04b41h,04b50h,04b61h,04b6dh	; 4b39  -> L_4B41 L_4B50 L_4B61 L_4B6D

; ======================================================================
; CODIGO 0x4b41..0x4b8f  (78 bytes)
; ======================================================================


L_4B41:
	call L_5026		;4b41   ; cuando p00:5026 da negativo, la entrada p07:6000 con 7-8-9
	ret p			;4b44
	call bancos_7_8_9		;4b45   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 06000h		;4b48
	call bancos_1_2_3		;4b4b   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	jr L_4B86		;4b4e
L_4B50:
	call bancos_7_8_9		;4b50   ; la entrada p07:6003, hasta que 0xE222 vuelva a 0
	call 06003h		;4b53
	call bancos_1_2_3		;4b56   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld a,(0e222h)		;4b59
	and a			;4b5c
	ret nz			;4b5d
	jp L_4B81		;4b5e
L_4B61:
	call L_5026		;4b61   ; cuando p00:5026 da negativo, p00:4FD7 y p00:58FB
	ret p			;4b64
	call L_4FD7		;4b65
	call L_58FB		;4b68
	jr L_4B86		;4b6b
L_4B6D:
	call L_593D		;4b6d   ; p00:593D hasta que 0xE213 vuelva a 0
	ld a,(0e213h)		;4b70
	or a			;4b73
	ret nz			;4b74
L_4B75:
	xor a			;4b75   ; 0xE200 = A, 0xE204 = 0x20 cuadros y el subpaso a 0
L_4B76:
	ld (0e200h),a		;4b76   ; guarda el paso del juego (p00:4AE9 lo despacha)
	ld a,020h		;4b79
	ld (0e204h),a		;4b7b   ; guarda la cuenta de cuadros del paso en curso
	jp L_4C81		;4b7e
L_4B81:
	ld a,020h		;4b81   ; 0xE204 = 0x20 y el subpaso siguiente
L_4B83:
	ld (0e204h),a		;4b83   ; guarda la cuenta de cuadros del paso en curso
L_4B86:
	ld hl,0e201h		;4b86   ; 0xE201 + 1
	inc (hl)			;4b89
	ret			;4b8a
L_4B8B:
	ld a,b			;4b8b
	call despacha		;4b8c   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_4B8F: 7 destinos del despachador p00:408F (call en p00:4B8C, el
;   indice en A): 4B9D, 4BC3, 4BE5, 4C02, 4C2E, 4C37, 4C49; lo leen p00:4B8C
;   (14 bytes)
;   0x4b8f..0x4b9d  (14 bytes)
DATA_tabla_4B8F:
	defw 04b9dh,04bc3h,04be5h,04c02h,04c2eh,04c37h,04c49h	; 4b8f

; ======================================================================
; CODIGO 0x4b9d..0x4bdd  (64 bytes)
; ======================================================================


L_4B9D:
	call sonido_2F		;4b9d   ; el sonido 0x2F y 0xE21D, 0xE229 y 0xE22B a 0
	xor a			;4ba0
	ld (0e21dh),a		;4ba1   ; guarda 1 si elige el segundo jugador
	ld (0e229h),a		;4ba4
	xor a			;4ba7
	ld (0e22bh),a		;4ba8
	ld a,(0f0f4h)		;4bab   ; con un cartucho en la otra ranura (0xF0F4) y la fila 1 del teclado sin el bit 5 (SNSMAT), 0xE22B = 1
	inc a			;4bae
	jr z,L_4BBF		;4baf
	ld a,001h		;4bb1
	call 00141h		;4bb3   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4bb6
	jr nz,L_4BBF		;4bb8
	ld a,001h		;4bba
	ld (0e22bh),a		;4bbc
L_4BBF:
	ld a,050h		;4bbf   ; 0xE204 = 0x50
	jr $-62		;4bc1
L_4BC3:
	ld hl,0e204h		;4bc3   ; mientras 0xE204 cuente, la lista de 0x4BDD + 2 x 0xE212
	dec (hl)			;4bc6
	jr z,$-70		;4bc7
	ld de,04bddh		;4bc9
	ld a,(0e212h)		;4bcc
	call palabra_de_de		;4bcf   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld a,(0e204h)		;4bd2   ; se pinta o se borra segun el bit 2 de la cuenta: parpadea
	bit 2,a		;4bd5
	jp z,lista_a_vram		;4bd7   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	jp borra_lista		;4bda   ; borra_lista: borra lo que pintaria la lista de DE (C = 0)

; ----------------------------------------------------------------------
; DATOS resto_4BDD: lo apuntan con el banco puesto p00:4BC9 (0x4BDD); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4BC9 (8 bytes)
;   0x4bdd..0x4be5  (8 bytes)
DATA_resto_4BDD:
	defb 065h,069h,076h,069h,084h,069h,095h,069h	; 4bdd  eivi.i.i

; ======================================================================
; CODIGO 0x4be5..0x4d16  (305 bytes)
; ======================================================================


L_4BE5:
	call L_5026		;4be5   ; cuando p00:5026 da negativo: sin 0xE22B, el sonido 0x30 y p01:6375
	ret p			;4be8
	ld a,(0e22bh)		;4be9
	and a			;4bec
	jr nz,L_4BF8		;4bed
	call sonido_30		;4bef   ; sonido_30: pide el sonido 0x30
	call 06375h		;4bf2
	jp L_4B86		;4bf5
L_4BF8:
	xor a			;4bf8   ; con 0xE22B: lo quita y el subpaso 4
	ld (0e22bh),a		;4bf9
	ld a,004h		;4bfc
	ld (0e201h),a		;4bfe   ; guarda el subpaso del paso en curso
	ret			;4c01
L_4C02:
	call 064a8h		;4c02   ; p01:64A8; si da NZ:
	ret z			;4c05
	ld a,(0e202h)		;4c06   ; con el bit 5 de 0xE202 y 0xE21D a 0, 0xE21D = 1 y el subpaso 2
	and 020h		;4c09
	jr z,L_4C20		;4c0b
	ld hl,0e21dh		;4c0d   ; apunta a 1 si elige el segundo jugador
	ld a,(hl)			;4c10
	and a			;4c11
	jr nz,L_4C20		;4c12
	inc (hl)			;4c14
	ld a,002h		;4c15
	ld (0e201h),a		;4c17   ; guarda el subpaso del paso en curso
	ld a,020h		;4c1a
	ld (0e204h),a		;4c1c   ; guarda la cuenta de cuadros del paso en curso
	ret			;4c1f
L_4C20:
	call orden_81		;4c20   ; si no, el fundido de salida, 0xE204 = 0x3C y el subpaso 6
	ld a,03ch		;4c23
	ld (0e204h),a		;4c25   ; guarda la cuenta de cuadros del paso en curso
	ld a,006h		;4c28
	ld (0e201h),a		;4c2a   ; guarda el subpaso del paso en curso
	ret			;4c2d
L_4C2E:
	ld de,068d6h		;4c2e   ; la lista de 0x68D6 a la VRAM y el subpaso siguiente
	call lista_a_vram		;4c31   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	jp L_4B86		;4c34
L_4C37:
	ld a,(0e208h)		;4c37   ; con los bits 4-5 de 0xE208, el sonido 0x30, p01:6375 y el subpaso 3
	and 030h		;4c3a
	ret z			;4c3c
	call sonido_30		;4c3d   ; sonido_30: pide el sonido 0x30
	call 06375h		;4c40
	ld a,003h		;4c43
	ld (0e201h),a		;4c45   ; guarda el subpaso del paso en curso
	ret			;4c48
L_4C49:
	ld hl,0e204h		;4c49   ; al acabar 0xE204, 0x80 bytes de 0x3B00 a 0xE0 (FILVRM) y p00:4FDF
	dec (hl)			;4c4c
	ret nz			;4c4d
	ld a,0e0h		;4c4e
	ld bc,00080h		;4c50
	ld hl,03b00h		;4c53
	call 00056h		;4c56   ; BIOS FILVRM - Fills VRAM with value
	call L_4FDF		;4c59
	jr L_4C78		;4c5c
L_4C5E:
	djnz L_4C86		;4c5e   ; al acabar 0xE204 espera a que p00:5026 de negativo
	ld hl,0e204h		;4c60   ; apunta a la cuenta de cuadros del paso en curso
	dec (hl)			;4c63
	ret nz			;4c64
	ld a,020h		;4c65
	ld (0e204h),a		;4c67   ; guarda la cuenta de cuadros del paso en curso
L_4C6A:
	call L_5026		;4c6a
	jp p,L_4C6A		;4c6d
	call L_5727		;4c70   ; p00:5727 y 0xE213 = 1
	ld hl,0e213h		;4c73
	ld (hl),001h		;4c76
L_4C78:
	ld a,020h		;4c78   ; 0xE204 = 0x20
L_4C7A:
	ld (0e204h),a		;4c7a   ; guarda la cuenta de cuadros del paso en curso
	ld hl,0e200h		;4c7d   ; el paso siguiente (0xE200 + 1) y el subpaso 0
	inc (hl)			;4c80
L_4C81:
	xor a			;4c81
	ld (0e201h),a		;4c82   ; guarda el subpaso del paso en curso
	ret			;4c85
L_4C86:
	call L_5026		;4c86   ; cuando p00:5026 da negativo, p00:5686
	ret p			;4c89
	call L_5686		;4c8a
	ld hl,0e240h		;4c8d   ; 0xE240 baja 1 en BCD
	ld a,(hl)			;4c90
	sub 001h		;4c91
	daa			;4c93
	ld (hl),a			;4c94
	call L_4E2F		;4c95
	ld a,(0e202h)		;4c98   ; 0xE204 = 0x78 con el bit 5 de 0xE202, o 1 sin el
	bit 5,a		;4c9b
	ld a,078h		;4c9d
	jr nz,L_4CA3		;4c9f
	ld a,001h		;4ca1
L_4CA3:
	ld (0e204h),a		;4ca3   ; guarda la cuenta de cuadros del paso en curso
	jp L_4B86		;4ca6
L_4CA9:
	call 06702h		;4ca9   ; p01:6702; con 0xE215 a 0 espera a que 0xE213 vuelva a 0
	ld a,(0e215h)		;4cac
	and a			;4caf
	jr nz,L_4CB9		;4cb0
	ld a,(0e213h)		;4cb2
	or a			;4cb5
	ret nz			;4cb6
	jr L_4C78		;4cb7
L_4CB9:
	xor a			;4cb9   ; con 0xE215: lo quita, 0xE200/0xE201 = 8/0 y 0xE204 = 0x78
	ld (0e215h),a		;4cba
	ld hl,00008h		;4cbd
	ld (0e200h),hl		;4cc0   ; guarda el paso del juego (p00:4AE9 lo despacha) y el byte siguiente (16 bits)
	ld a,078h		;4cc3
	ld (0e204h),a		;4cc5   ; guarda la cuenta de cuadros del paso en curso
	ret			;4cc8
L_4CC9:
	ld a,(0e240h)		;4cc9   ; con 0xE240 y 0xE280 distintos de 0:
	or a			;4ccc
	jr z,$+76		;4ccd
	ld a,(0e280h)		;4ccf
	or a			;4cd2
	jr z,L_4CE7		;4cd3
L_4CD5:
	ld hl,0e240h		;4cd5   ; intercambia los 0x40 bytes de 0xE240 con los de 0xE280 y cambia el bit 7 de 0xE202
	ld de,0e280h		;4cd8
	ld b,040h		;4cdb
	call L_515E		;4cdd
	ld hl,0e202h		;4ce0   ; apunta a las marcas de la partida: bit 7 el segundo jugador, bit 5 partida de dos
	ld a,(hl)			;4ce3
	xor 080h		;4ce4
	ld (hl),a			;4ce6
L_4CE7:
	ld a,(0e241h)		;4ce7   ; de la fase 7 en adelante, la fase y el scroll de p00:4D01
	sub 007h		;4cea
	call nc,L_4D01		;4cec
	xor a			;4cef   ; 0xE436 = 0, p01:69FB, p01:655C y p00:50EA
	ld (0e436h),a		;4cf0   ; guarda el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	call 069fbh		;4cf3
	call 0655ch		;4cf6
	call L_50EA		;4cf9
	ld a,004h		;4cfc   ; y el paso 4
	jp L_4B76		;4cfe
L_4D01:
	ld hl,04d16h		;4d01   ; la fase = el byte 0x4D16 + A
	call hl_mas_a		;4d04   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;4d07
	ld (0e241h),a		;4d08   ; guarda la fase (de 1 a 9)
	ld hl,058e7h		;4d0b   ; y el scroll de la palabra 0x58E7 + 2 x fase
	call palabra_de_hl		;4d0e   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld (0e243h),de		;4d11   ; guarda la posicion del scroll (16 bits)
	ret			;4d15

; ----------------------------------------------------------------------
; DATOS resto_4D16: lo apuntan con el banco puesto p00:4D01 (0x4D16); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4D01 (3 bytes)
;   0x4d16..0x4d19  (3 bytes)
DATA_resto_4D16:
	defb 001h,004h,005h	; 4d16

; ======================================================================
; CODIGO 0x4d19..0x4dce  (181 bytes)
; ======================================================================


L_4D19:
	call sonido_33		;4d19   ; el sonido 0x33 y 0xE204 = 0x20, el paso siguiente
	jp L_4C78		;4d1c
L_4D1F:
	djnz L_4D66		;4d1f   ; subpaso 0: p00:4D7F y cada dos cuadros la cuenta de 0xE204
	call L_4D7F		;4d21
	ld a,(0e203h)		;4d24   ; lee la cuenta de cuadros del juego
	rra			;4d27
	ret c			;4d28
	ld hl,0e204h		;4d29   ; apunta a la cuenta de cuadros del paso en curso
	dec (hl)			;4d2c
	ret nz			;4d2d
	ld a,(0e24ch)		;4d2e   ; con 0xE24C, cinco bytes a 0 en 0xE23A (o 0xE235 con el bit 7 de 0xE202) y 0xE240 = 3
	and a			;4d31
	jr z,L_4D4F		;4d32
	ld hl,0e23ah		;4d34
	ld a,(0e202h)		;4d37   ; lee las marcas de la partida: bit 7 el segundo jugador, bit 5 partida de dos
	and 080h		;4d3a
	jr z,L_4D40		;4d3c
	ld l,035h		;4d3e
L_4D40:
	xor a			;4d40   ; los 5 bytes a 0
	ld (hl),a			;4d41
	inc l			;4d42
	ld (hl),a			;4d43
	inc l			;4d44
	ld (hl),a			;4d45
	inc l			;4d46
	ld (hl),a			;4d47
	inc l			;4d48
	ld (hl),a			;4d49
	ld a,003h		;4d4a   ; y las vidas a 3
	ld (0e240h),a		;4d4c   ; guarda las vidas (BCD)
L_4D4F:
	ld a,(0e280h)		;4d4f   ; con 0xE280 distinto de 0, p00:4CD5
	or a			;4d52
	jp nz,L_4CD5		;4d53
	ld a,(0e24ch)		;4d56   ; con 0xE24C a 0: quita el bit 6 de 0xE202 y el paso 0
	and a			;4d59
	jr nz,$-115		;4d5a
	ld hl,0e202h		;4d5c   ; apunta a las marcas de la partida: bit 7 el segundo jugador, bit 5 partida de dos
	ld a,(hl)			;4d5f
	and 0bfh		;4d60
	ld (hl),a			;4d62
	jp L_4B75		;4d63
L_4D66:
	call L_5026		;4d66   ; cuando p00:5026 da negativo: p00:5686, la lista de 0x69B7 y 0xE24C = 0
	ret p			;4d69
	call L_5686		;4d6a
	ld de,069b7h		;4d6d
	call lista_a_vram		;4d70   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	xor a			;4d73
	ld (0e24ch),a		;4d74
	call L_50EA		;4d77   ; p00:50EA y 0xE204 = 0xB4
	ld a,0b4h		;4d7a
	jp L_4B83		;4d7c
L_4D7F:
	ld a,007h		;4d7f   ; la fila 7 del teclado (SNSMAT): con el bit 1 a 0, 0xE24C = 1 y borra la lista de 0x69C3
	call 00141h		;4d81   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;4d84
	ret nz			;4d86
	ld a,001h		;4d87
	ld (0e24ch),a		;4d89
	ld de,069c3h		;4d8c
	jp borra_lista		;4d8f   ; borra_lista: borra lo que pintaria la lista de DE (C = 0)
L_4D92:
	dec b			;4d92   ; subpaso 1: al acabar 0xE204, borra la tabla de nombres y la entrada p07:6009
	jr z,L_4DA9		;4d93
	ld hl,0e204h		;4d95   ; apunta a la cuenta de cuadros del paso en curso
	dec (hl)			;4d98
	ret nz			;4d99
	call borra_nombres		;4d9a   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call bancos_7_8_9		;4d9d   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
	call 06009h		;4da0
	call bancos_1_2_3		;4da3   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	jp L_4B86		;4da6
L_4DA9:
	call bancos_7_8_9		;4da9   ; subpaso 2: la entrada p07:600C hasta que 0xE222 vuelva a 0
	call 0600ch		;4dac
	call bancos_1_2_3		;4daf   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld a,(0e222h)		;4db2
	and a			;4db5
	ret nz			;4db6
	call borra_nombres		;4db7   ; entonces borra la tabla de nombres, fase 1, p00:5828, p00:50EA, p00:57C8 y el paso 5
	ld a,001h		;4dba
	ld (0e241h),a		;4dbc   ; guarda la fase (de 1 a 9)
	call L_5828		;4dbf
	call L_50EA		;4dc2
	call L_57C8		;4dc5
	ld a,005h		;4dc8
	ld (0e200h),a		;4dca   ; guarda el paso del juego (p00:4AE9 lo despacha)
	ret			;4dcd

; ----------------------------------------------------------------------
; DATOS resto_4DCE: lo apuntan con el banco puesto p00:4ADC (0x4DCE); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4ADC (97 bytes)
;   0x4dce..0x4e2f  (97 bytes)
DATA_resto_4DCE:
	defb 0cdh,0c5h,04eh,021h,011h,0e2h,0cdh,09dh,04eh,0b7h,0c8h,021h,004h,0e2h,036h,000h	; 4dce  ..N!....N..!..6.
	defb 06eh,011h,012h,0e2h,046h,010h,022h,0e6h,030h,028h,029h,01ah,00eh,040h,0feh,002h	; 4dde  n...F.".0()..@..
	defb 038h,002h,0cbh,0e9h,0e6h,001h,0eeh,001h,032h,02ch,0e2h,079h,032h,002h,0e2h,036h	; 4dee  8.......2,.y2..6
	defb 003h,023h,00eh,000h,071h,00dh,0c3h,0e0h,054h,03eh,001h,032h,000h,0e2h,0cdh,024h	; 4dfe  .#..q...T>.2...$
	defb 042h,0c3h,0a0h,054h,03ah,010h,0e2h,0e6h,003h,0e8h,0e6h,001h,020h,009h,01ah,03ch	; 4e0e  B..T:....... ..<
	defb 0feh,004h,038h,001h,0afh,012h,0c9h,01ah,03dh,0feh,004h,038h,002h,03eh,003h,012h	; 4e1e  ..8.....=..8.>..
	defb 0c9h	; 4e2e

; ======================================================================
; CODIGO 0x4e2f..0x4e7f  (80 bytes)
; ======================================================================


L_4E2F:
	ld a,(0e202h)		;4e2f   ; con el bit 5 de 0xE202, la lista de 0x69AB (o 0x69B1 con el bit 7)
	bit 5,a		;4e32
	ret z			;4e34
	ld de,069abh		;4e35
	and 080h		;4e38
	jr z,L_4E3F		;4e3a
	ld de,069b1h		;4e3c
L_4E3F:
	jp lista_a_vram		;4e3f   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
inicia_sonido_y_vram:		; con los bancos 4-5-6 inicia el sonido (p04:6000), devuelve los de antes y borra los 16 KB de la VRAM (FILVRM)
	ld a,004h		;4e42   ; los bancos 4-5-6 para el arranque del sonido (p04:6000)
	ld (07000h),a		;4e44   ; el mapper: pone en 0x6000 el banco de A
	inc a			;4e47
	ld (09000h),a		;4e48   ; el mapper: pone en 0x8000 el banco de A
	inc a			;4e4b
	ld (0b000h),a		;4e4c   ; el mapper: pone en 0xA000 el banco de A
	call 06000h		;4e4f
	ld a,(0f0f1h)		;4e52   ; vuelven los bancos que habia
	ld (07000h),a		;4e55   ; el mapper: pone en 0x6000 el banco de A
	ld a,(0f0f2h)		;4e58   ; lee la copia del banco de 0x8000
	ld (09000h),a		;4e5b   ; el mapper: pone en 0x8000 el banco de A
	ld a,(0f0f3h)		;4e5e   ; lee la copia del banco de 0xA000
	ld (0b000h),a		;4e61   ; el mapper: pone en 0xA000 el banco de A
	ld hl,00000h		;4e64   ; los 16 KB de la VRAM a 0 (FILVRM)
	ld bc,04000h		;4e67
	xor a			;4e6a
	call 00056h		;4e6b   ; BIOS FILVRM - Fills VRAM with value
L_4E6E:
	ld hl,04e7fh		;4e6e   ; los 8 registros del VDP de la tabla de 0x4E7F (WRTVDP)
	ld d,008h		;4e71
	ld c,000h		;4e73
L_4E75:
	ld b,(hl)			;4e75
	call 00047h		;4e76   ; BIOS WRTVDP - Writes data in the VDP-register
	inc hl			;4e79
	inc c			;4e7a
	dec d			;4e7b
	jr nz,L_4E75		;4e7c
	ret			;4e7e

; ----------------------------------------------------------------------
; DATOS resto_4E7F: lo apuntan con el banco puesto p00:4E6E (0x4E7F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4E6E (8 bytes)
;   0x4e7f..0x4e87  (8 bytes)
DATA_resto_4E7F:
	defb 002h,0e2h,00eh,07fh,007h,076h,003h,0efh	; 4e7f  .....v..

; ======================================================================
; CODIGO 0x4e87..0x5024  (413 bytes)
; ======================================================================


L_4E87:
	ld c,007h		;4e87   ; el registro 7 del VDP = B (WRTVDP)
	jp 00047h		;4e89   ; BIOS WRTVDP - Writes data in the VDP-register
L_4E8C:
	call L_4EC5		;4e8c   ; los mandos: el joystick y las filas 4 y 8 del teclado
	call L_4E9A		;4e8f   ; A = mandos, y 0xE209 / 0xE208 (los recien pulsados)
	call L_4EAD		;4e92   ; las filas 6 y 7 en 0xE228 / 0xE227
	ld hl,0e228h		;4e95
	jr L_4E9D		;4e98
L_4E9A:
	ld hl,0e209h		;4e9a   ; apunta a los mandos (el joystick 1 y las filas 4 y 8 del teclado)
L_4E9D:
	ld c,(hl)			;4e9d   ; C = lo de antes; (HL) = lo de ahora
	ld (hl),a			;4e9e
	xor c			;4e9f   ; (HL - 1) = lo que esta ahora y no antes
	and (hl)			;4ea0
	dec hl			;4ea1
	ld (hl),a			;4ea2
	ret			;4ea3
L_4EA4:
	ld e,08fh		;4ea4   ; lo mismo que p00:4EC5 (E = 0x8F, el puerto del joystick 1)
	call L_4EF7		;4ea6
	and 03fh		;4ea9
	jr L_4ECC		;4eab
L_4EAD:
	ld a,006h		;4ead   ; las filas 6 y 7 del teclado (SNSMAT), juntas en 5 bits
	call 00141h		;4eaf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;4eb2
	and 0e0h		;4eb3
	ld e,a			;4eb5
	ld a,007h		;4eb6
	call 00141h		;4eb8   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;4ebb
	and 003h		;4ebc
	or e			;4ebe
	rlca			;4ebf
	rlca			;4ec0
	rlca			;4ec1
	and 01fh		;4ec2
	ret			;4ec4
L_4EC5:
	ld e,08fh		;4ec5   ; E = 0x8F y el registro 14 del PSG: el joystick, 6 bits
	call L_4EF7		;4ec7
	and 03fh		;4eca
L_4ECC:
	push af			;4ecc   ; la fila 4 del teclado: los bits 2-3 cuentan como el bit 5
	ld a,004h		;4ecd
	call 00141h		;4ecf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;4ed2
	and 00ch		;4ed3
	ld e,a			;4ed5
	jr z,L_4EDA		;4ed6
	ld e,020h		;4ed8
L_4EDA:
	ld a,008h		;4eda   ; la fila 8: los bits del espacio y los cursores, colocados como los del joystick
	call 00141h		;4edc   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;4edf
	rrca			;4ee0
	rrca			;4ee1
	ld b,a			;4ee2
	and 004h		;4ee3
	or e			;4ee5
	ld c,a			;4ee6
	ld a,b			;4ee7
	rrca			;4ee8
	rrca			;4ee9
	ld b,a			;4eea
	and 018h		;4eeb
	or c			;4eed
	ld c,a			;4eee
	ld a,b			;4eef
	rrca			;4ef0
	and 003h		;4ef1
	or c			;4ef3
	pop bc			;4ef4   ; y junta los dos
	or b			;4ef5
	ret			;4ef6
L_4EF7:
	ld a,00fh		;4ef7   ; registro 15 del PSG = E (que puerto de joystick) y lee el 14 (RDPSG)
	call 00093h		;4ef9   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;4efc
	di			;4efe
	call 00096h		;4eff   ; BIOS RDPSG - Reads value from PSG-register
	ei			;4f02
	cpl			;4f03   ; los bits a 1 cuando se pulsa
	ret			;4f04
L_4F05:
	call L_5046		;4f05   ; los sprites fuera y 0x2C0 bytes de la tabla de nombres a 0
	ld bc,002c0h		;4f08
	jr L_4F13		;4f0b
borra_nombres:		; borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_5046		;4f0d   ; los sprites fuera y la tabla de nombres entera (0x300) a 0
	ld bc,00300h		;4f10
L_4F13:
	ld hl,03800h		;4f13
	xor a			;4f16
	jp 00056h		;4f17   ; BIOS FILVRM - Fills VRAM with value
puerto_vdp:		; C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	ex af,af'			;4f1a   ; fija la direccion HL de la VRAM (SETWRT)
	call 00053h		;4f1b   ; BIOS SETWRT - Enables VDP to write
	exx			;4f1e
	ld a,(00007h)		;4f1f   ; y C' = el puerto de datos del VDP (el byte 0x0007 de la BIOS)
	ld c,a			;4f22
	exx			;4f23
	ex af,af'			;4f24
	ret			;4f25
copia_a_vram:		; copia BC bytes de DE a la VRAM HL (LDIRVM)
	ex de,hl			;4f26   ; DE es el destino en la VRAM y HL el origen
	jp 0005ch		;4f27   ; BIOS LDIRVM - Block transfers to VRAM from memory
L_4F2A:
	exx			;4f2a   ; copia BC bytes de DE a la VRAM HL en los tres tercios (+0x800)
	ld b,003h		;4f2b
L_4F2D:
	exx			;4f2d   ; cada tercio: BC bytes de DE en HL
	push bc			;4f2e
	push de			;4f2f
	call copia_a_vram		;4f30   ; copia_a_vram: copia BC bytes de DE a la VRAM HL (LDIRVM)
	ld de,00800h		;4f33   ; y HL 0x800 mas alla
	add hl,de			;4f36
	pop de			;4f37
	pop bc			;4f38
	exx			;4f39
	djnz L_4F2D		;4f3a
	ret			;4f3c
L_4F3D:
	ld d,003h		;4f3d   ; llena BC bytes de la VRAM HL con A en los tres tercios
L_4F3F:
	push bc			;4f3f
	push de			;4f40
	call 00056h		;4f41   ; BIOS FILVRM - Fills VRAM with value
	ld de,00800h		;4f44
	add hl,de			;4f47
	pop de			;4f48
	pop bc			;4f49
	dec d			;4f4a
	jr nz,L_4F3F		;4f4b
	ret			;4f4d
rachas_3:		; las rachas de DE en la VRAM HL, en los tres tercios
	ld b,003h		;4f4e   ; las rachas de DE en HL, HL + 0x800 y HL + 0x1000
L_4F50:
	push bc			;4f50
	push de			;4f51
	call rachas		;4f52   ; rachas: descomprime las rachas de DE en la VRAM HL
	ld de,00800h		;4f55
	add hl,de			;4f58
	pop de			;4f59
	pop bc			;4f5a
	djnz L_4F50		;4f5b
	ret			;4f5d
lista_a_vram:		; la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	ld c,0ffh		;4f5e   ; C = 0xFF: la lista se escribe tal cual
L_4F60:
	ex de,hl			;4f60   ; HL = el destino (los dos bytes de delante)
	ld e,(hl)			;4f61
	inc hl			;4f62
	ld d,(hl)			;4f63
	ex de,hl			;4f64
	inc de			;4f65
lista_a_vram_aqui:		; la lista de DE en la VRAM HL (sin destino delante)
	ld a,(de)			;4f66   ; cada byte de la lista: 0xFF acaba
	inc de			;4f67
	ld b,a			;4f68
	inc b			;4f69
	ret z			;4f6a
	inc b			;4f6b   ; 0xFE: otro destino
	jr z,L_4F60		;4f6c
	and c			;4f6e   ; y los demas se escriben (and C) en la VRAM con WRTVRM
	call 0004dh		;4f6f   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;4f72
	jr lista_a_vram_aqui		;4f73
borra_lista:		; borra lo que pintaria la lista de DE (C = 0)
	ld c,000h		;4f75   ; C = 0: escribe ceros donde la lista escribiria
	jr L_4F60		;4f77
rachas_con_destino:		; [destino] y rachas de DE a la VRAM
	ex de,hl			;4f79   ; HL = el destino (los dos bytes de delante)
	ld e,(hl)			;4f7a
	inc hl			;4f7b
	ld d,(hl)			;4f7c
	ex de,hl			;4f7d
	inc de			;4f7e
rachas:		; descomprime las rachas de DE en la VRAM HL
	call puerto_vdp		;4f7f   ; la direccion y el puerto del VDP
L_4F82:
	ld a,(de)			;4f82   ; n = 0 acaba
	and a			;4f83
	ret z			;4f84
	inc de			;4f85
	ld b,a			;4f86
	and 07fh		;4f87   ; n < 0x80: repite el byte siguiente n veces
	cp b			;4f89
	jr z,L_4F9A		;4f8a
	and a			;4f8c   ; n = 0x80: otro destino
	jr z,rachas_con_destino		;4f8d
	ld b,a			;4f8f   ; n > 0x80: copia n & 0x7F bytes
L_4F90:
	ld a,(de)			;4f90   ; copia: los bytes de detras, uno a uno al VDP
	inc de			;4f91
	exx			;4f92
	out (c),a		;4f93
	exx			;4f95
	djnz L_4F90		;4f96   ; hasta acabar los n
	jr L_4F82		;4f98
L_4F9A:
	ld a,(de)			;4f9a   ; la repeticion
	inc de			;4f9b
L_4F9C:
	exx			;4f9c
	out (c),a		;4f9d
	exx			;4f9f
	djnz L_4F9C		;4fa0
	jr L_4F82		;4fa2
L_4FA4:
	call L_4FB0		;4fa4   ; copia C filas de la tabla de nombres de HL a DE dandoles la vuelta, una fila cada 0x20
	ld a,020h		;4fa7
	call de_mas_a		;4fa9   ; de_mas_a: DE = DE + A
	dec c			;4fac
	jr nz,L_4FA4		;4fad
	ret			;4faf
L_4FB0:
	push de			;4fb0
L_4FB1:
	ld b,010h		;4fb1   ; 16 bytes por fila: los lee (RDVRM), les da la vuelta y los escribe (WRTVRM)
L_4FB3:
	call 0004ah		;4fb3   ; BIOS RDVRM - Reads the content of VRAM
	call L_4FCC		;4fb6
	ex de,hl			;4fb9
	call 0004dh		;4fba   ; BIOS WRTVRM - Writes data in VRAM
	ex de,hl			;4fbd
	inc e			;4fbe
	inc hl			;4fbf
	djnz L_4FB3		;4fc0
	ld a,e			;4fc2
	sub 020h		;4fc3
	ld e,a			;4fc5
	bit 4,e		;4fc6   ; hasta dos filas (el bit 4 de E)
	jr z,L_4FB1		;4fc8
	pop de			;4fca
	ret			;4fcb
L_4FCC:
	push bc			;4fcc   ; A = los bits de A al reves
	ld c,a			;4fcd
	ld b,008h		;4fce
L_4FD0:
	rr c		;4fd0
	rla			;4fd2
	djnz L_4FD0		;4fd3
	pop bc			;4fd5
	ret			;4fd6
L_4FD7:
	ld hl,0e240h		;4fd7   ; una partida nueva: 0xE240-0xF01F a 0
	ld bc,00de0h		;4fda
	jr L_4FE5		;4fdd
L_4FDF:
	ld hl,0e235h		;4fdf   ; o 0xE235-0xF01F (sin tocar los puntos del primero)
	ld bc,00debh		;4fe2
L_4FE5:
	ld e,l			;4fe5
	ld d,h			;4fe6
	inc de			;4fe7
	ld (hl),000h		;4fe8
	ldir		;4fea
	xor a			;4fec   ; 0xE215 = 0
	ld (0e215h),a		;4fed
	ld hl,05024h		;4ff0   ; 0xE240/0xE241 = los dos bytes de 0x5024
	ld de,0e240h		;4ff3   ; apunta a las vidas (BCD)
	ld bc,00002h		;4ff6
	ldir		;4ff9
	ld hl,00010h		;4ffb   ; la siguiente vida a los 0x0010 (BCD) de 0xE247
	ld (0e247h),hl		;4ffe   ; guarda los puntos de la siguiente vida (BCD, hasta 0xE249) y el byte siguiente (16 bits)
	xor a			;5001
	ld (0e249h),a		;5002   ; 0xE249 = 0
	ld a,(0e202h)		;5005   ; en partida de dos, el personaje de 0xE226 y los 0x40 bytes de 0xE240 copiados a 0xE280
	and 020h		;5008   ; sin partida de dos (bit 5), p00:501D
	jr z,L_501D		;500a
	ld a,(0e226h)		;500c   ; lee el personaje del segundo jugador
	ld (0e24eh),a		;500f   ; guarda el personaje (de 0 a 4; se elige en p01:64C7)
	ld hl,0e240h		;5012   ; apunta a las vidas (BCD)
	ld de,0e280h		;5015   ; a 0xE280, 0x40 bytes
	ld bc,00040h		;5018
	ldir		;501b
L_501D:
	ld a,(0e225h)		;501d   ; el personaje = 0xE225
	ld (0e24eh),a		;5020   ; guarda el personaje (de 0 a 4; se elige en p01:64C7)
	ret			;5023

; ----------------------------------------------------------------------
; DATOS resto_5024: lo apuntan con el banco puesto p00:4FF0 (0x5024); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:4FF0 (2 bytes)
;   0x5024..0x5026  (2 bytes)
DATA_resto_5024:
	defb 003h,001h	; 5024

; ======================================================================
; CODIGO 0x5026..0x5339  (787 bytes)
; ======================================================================


L_5026:
	ld hl,0e204h		;5026   ; una franja de la tabla de nombres a 0 por cada cuadro de 0xE204
	dec (hl)			;5029
	ret m			;502a   ; Z/positivo mientras quede cuenta; negativo al acabar
	ld a,(hl)			;502b   ; HL = 0x3800 + (cuenta xor 0x1F): la columna
	ld h,038h		;502c   ; H = 0x38
	xor 01fh		;502e
	ld l,a			;5030
	ld b,016h		;5031   ; 0x16 filas (0x18 en los pasos 0 a 3)
	ld a,(0e200h)		;5033   ; lee el paso del juego (p00:4AE9 lo despacha)
	cp 004h		;5036
	jr nc,L_503C		;5038
	ld b,018h		;503a
L_503C:
	xor a			;503c   ; A = 0
	ld de,00020h		;503d
L_5040:
	call 0004dh		;5040   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;5043   ; + 0x20: la fila siguiente
	djnz L_5040		;5044
L_5046:
	ld hl,03b00h		;5046   ; los 32 sprites fuera de la pantalla: 0xE0 en 0x3B00-0x3B7F
	ld a,0e0h		;5049   ; y = 0xE0
	ld bc,00080h		;504b
	call 00056h		;504e   ; BIOS FILVRM - Fills VRAM with value
	xor a			;5051   ; A = 0
	ret			;5052
L_5053:
	ld a,(0e202h)		;5053   ; suma DE (BCD) a los puntos, solo con el bit 6 de 0xE202 puesto
	add a,a			;5056
	ret p			;5057   ; sin el bit 6, nada
	call L_505E		;5058   ; y pinta los puntos y el record
	jp L_5105		;505b
L_505E:
	ld hl,0e23bh		;505e   ; HL = los puntos del primero (0xE23B) o del segundo (0xE236)
	jr nc,L_5065		;5061   ; con el bit 7 (el segundo), 0xE236
	ld l,036h		;5063
L_5065:
	ld a,(hl)			;5065   ; suma en BCD byte a byte
	add a,e			;5066   ; + E
	daa			;5067
	ld (hl),a			;5068
	inc l			;5069   ; el byte siguiente con el acarreo
	ld a,(hl)			;506a
	adc a,d			;506b   ; + D
	daa			;506c
	ld (hl),a			;506d
	inc hl			;506e   ; y los dos de arriba
	ld a,(hl)			;506f
	adc a,000h		;5070
	daa			;5072
	ld (hl),a			;5073
	inc hl			;5074
	ld a,(hl)			;5075
	adc a,000h		;5076
	daa			;5078
	ld (hl),a			;5079
	jr nc,L_508F		;507a   ; se pasa de 99999999: todo a 99, y el record tambien
	ld a,099h		;507c
	ld (hl),a			;507e
	dec l			;507f
	ld (hl),a			;5080
	dec l			;5081
	ld (hl),a			;5082
	dec l			;5083
	ld (hl),a			;5084
	ld hl,09999h		;5085
	ld (0e231h),hl		;5088   ; guarda el record (4 bytes BCD, hasta 0xE234) y el byte siguiente (16 bits)
	ld (0e233h),hl		;508b   ; 0xE233 = 0x9999
	ret			;508e
L_508F:
	ex de,hl			;508f   ; compara con la siguiente vida (0xE249 hacia abajo)
	ld hl,0e249h		;5090
	ld a,(de)			;5093
	cp (hl)			;5094
	jr c,L_50B7		;5095
	dec e			;5097   ; el byte de antes
	dec l			;5098
	ld a,(de)			;5099
	cp (hl)			;509a
	jr c,L_50B7		;509b
	dec e			;509d
	dec l			;509e
	ld a,(de)			;509f
	cp (hl)			;50a0
	jr c,L_50B7		;50a1
	ld a,(hl)			;50a3   ; la pasa: la siguiente, 0x10 (BCD) mas arriba
	add a,010h		;50a4   ; + 0x10
	daa			;50a6
	ld (hl),a			;50a7
	inc l			;50a8
	ld a,(hl)			;50a9
	adc a,000h		;50aa   ; con el acarreo
	daa			;50ac
	ld (hl),a			;50ad
	inc l			;50ae
	ld a,(hl)			;50af
	adc a,000h		;50b0
	daa			;50b2
	ld (hl),a			;50b3
	call L_50DB		;50b4   ; y una vida mas
L_50B7:
	ld a,(0e202h)		;50b7   ; si los puntos pasan del record (0xE234 hacia abajo), los copia
	add a,a			;50ba
	ld hl,0e23eh		;50bb   ; los puntos del primero (0xE23E) o del segundo (0xE239)
	jr nc,L_50C2		;50be
	ld l,039h		;50c0
L_50C2:
	ld b,004h		;50c2   ; 4 bytes
	ld de,0e234h		;50c4   ; DE = el record
	ld c,l			;50c7
L_50C8:
	ld a,(de)			;50c8   ; de arriba abajo: si el record es menor, se copian los puntos
	sub (hl)			;50c9
	jr c,L_50D2		;50ca   ; menor: se copian (p00:50D2)
	ret nz			;50cc   ; si es mayor, se queda
	dec l			;50cd   ; igual: el siguiente
	dec e			;50ce
	djnz L_50C8		;50cf
	ret			;50d1
L_50D2:
	ld l,c			;50d2   ; los 4 bytes de los puntos al record
	ld bc,00004h		;50d3
	ld e,034h		;50d6
	lddr		;50d8
	ret			;50da
L_50DB:
	ld hl,0e240h		;50db   ; las vidas + 1 en BCD (hasta 99), el sonido 0x23 y se pintan
	ld a,(hl)			;50de
	add a,001h		;50df   ; + 1
	daa			;50e1
	ret c			;50e2   ; en 99, nada
	ld (hl),a			;50e3
	call sonido_23		;50e4   ; sonido_23: pide el sonido 0x23
	jp L_5127		;50e7   ; y se pintan (p00:5127)
L_50EA:
	ld de,0691ch		;50ea   ; el marcador: las listas de 0x691C y 0x692F (0x6934 con el segundo jugador)
	call lista_a_vram		;50ed   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	ld a,(0e202h)		;50f0   ; lee las marcas de la partida: bit 7 el segundo jugador, bit 5 partida de dos
	ld de,0692fh		;50f3
	add a,a			;50f6
	jr nc,L_50FC		;50f7   ; con el bit 7 (el segundo), 0x6934
	ld de,06934h		;50f9
L_50FC:
	call lista_a_vram		;50fc   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	call 06578h		;50ff   ; p01:6578 y las vidas
	call L_5127		;5102   ; las vidas (p00:5127)
L_5105:
	ld de,0e234h		;5105   ; el record (0xE234) en 0x3AF6
	ld hl,03af6h		;5108   ; en 0x3AF6
	call L_511C		;510b
	ld a,(0e202h)		;510e   ; y los puntos (0xE23E o 0xE239) en 0x3AE9
	ld hl,03ae9h		;5111   ; en 0x3AE9
	ld de,0e23eh		;5114
	add a,a			;5117
	jr nc,L_511C		;5118   ; el segundo (0xE239)
	ld e,039h		;511a
L_511C:
	ld b,005h		;511c   ; B = 5 bytes BCD, dos cifras por byte
	call puerto_vdp		;511e   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;5121
	ld a,c			;5122   ; C = el puerto
	exx			;5123
	ld c,a			;5124
	jr L_5153		;5125
L_5127:
	ld hl,03ae3h		;5127   ; las vidas en 0x3AE3: una o dos cifras
	ld de,0e240h		;512a   ; apunta a las vidas (BCD)
	ld a,(de)			;512d
	ld b,001h		;512e   ; B = 1
	and 0f0h		;5130   ; con una cifra, el caracter 0 delante
	jr nz,L_5141		;5132   ; dos cifras: p00:5141
	call puerto_vdp		;5134   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;5137
	ld a,c			;5138
	exx			;5139
	ld c,a			;513a
	xor a			;513b   ; 0
	out (c),a		;513c
	inc hl			;513e   ; la siguiente
	jr L_5153		;513f
L_5141:
	call puerto_vdp		;5141   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;5144
	ld a,c			;5145
	exx			;5146
	ld c,a			;5147
L_5148:
	ld a,(de)			;5148   ; la cifra alta: el caracter 0x32 + cifra
	rra			;5149   ; / 16
	rra			;514a
	rra			;514b
	rra			;514c
	and 00fh		;514d
	add a,032h		;514f
	out (c),a		;5151   ; al VDP
L_5153:
	ld a,(de)			;5153   ; la baja
	and 00fh		;5154
	add a,032h		;5156   ; + 0x32
	out (c),a		;5158
	dec de			;515a   ; el byte de antes
	djnz L_5148		;515b
	ret			;515d
L_515E:
	ld c,(hl)			;515e   ; intercambia B bytes de HL y DE
	ld a,(de)			;515f
	ld (hl),a			;5160   ; (HL) = (DE)
	ld a,c			;5161
	ld (de),a			;5162   ; (DE) = el de HL
	inc hl			;5163
	inc de			;5164
	djnz L_515E		;5165
	ret			;5167
L_5168:
	ld a,l			;5168   ; A = (L / 16) con los 3 bits bajos de H
	rra			;5169   ; / 16
	rra			;516a
	rra			;516b
	rra			;516c
	rr h		;516d   ; con los 3 bits bajos de H
	rra			;516f
	rr h		;5170
	rra			;5172
	rr h		;5173
	ld l,h			;5175   ; L = H / 8 (la columna) y H = 0xED + (A & 3): la fila
	and 003h		;5176   ; & 3
	add a,0edh		;5178   ; + 0xED
	ld h,a			;517a
	ret			;517b
menos_de:		; DE = -DE
	ld a,e			;517c   ; DE = 0 - DE (complemento a uno + 1)
	cpl			;517d
	ld e,a			;517e
	ld a,d			;517f
	cpl			;5180
	ld d,a			;5181
	inc de			;5182
	ret			;5183
menos_hl:		; HL = -HL
	ld a,l			;5184   ; HL = 0 - HL (complemento a uno + 1)
	cpl			;5185
	ld l,a			;5186
	ld a,h			;5187
	cpl			;5188
	ld h,a			;5189
	inc hl			;518a
	ret			;518b
L_518C:
	xor a			;518c   ; pinta de golpe las 0x20 columnas del mapa que caen en la pantalla
	ld (0f004h),a		;518d   ; el scroll 0x1F columnas atras
	ld hl,(0e243h)		;5190   ; lee la posicion del scroll (16 bits)
	ld de,0001fh		;5193   ; DE = 0x1F
	sbc hl,de		;5196
	ld (0e243h),hl		;5198   ; guarda la posicion del scroll (16 bits)
	ld hl,0ed00h		;519b   ; 0xF000 = 0xED00: donde va cada columna
	ld (0f000h),hl		;519e
	ld b,020h		;51a1   ; B = 0x20 columnas
L_51A3:
	push bc			;51a3   ; cada columna: el mapa (con 14-15) y p00:5F3F, p01:6296, p01:6CCA, p01:621F
	call bancos_14_15		;51a4   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	call pinta_mapa		;51a7   ; pinta_mapa: las columnas del mapa de la fase (p14:7FFE) que caen en el scroll, bloque a bloque
	call bancos_1_2_3		;51aa   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	call L_5F3F		;51ad   ; lo que aparece (p00:5F3F)
	call 06296h		;51b0   ; p01:6296
	call 06ccah		;51b3   ; p01:6CCA
	call 0621fh		;51b6   ; p01:621F
	ld hl,(0f000h)		;51b9   ; la columna siguiente
	inc hl			;51bc
	ld (0f000h),hl		;51bd
	ld hl,0f004h		;51c0   ; 0xF004 + 8 (la x)
	ld a,(hl)			;51c3
	add a,008h		;51c4
	ld (hl),a			;51c6
	ld hl,(0e243h)		;51c7   ; y el scroll uno mas
	inc hl			;51ca
	ld (0e243h),hl		;51cb   ; guarda la posicion del scroll (16 bits)
	pop bc			;51ce
	djnz L_51A3		;51cf
	ld hl,(0e243h)		;51d1   ; y vuelve al scroll de antes
	dec hl			;51d4
	ld (0e243h),hl		;51d5   ; guarda la posicion del scroll (16 bits)
	ret			;51d8
L_51D9:
	call bancos_14_15		;51d9   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	call L_51E2		;51dc
	jp bancos_1_2_3		;51df   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_51E2:
	xor a			;51e2   ; 0xE320 y 0xE327 a 0
	ld (0e320h),a		;51e3   ; guarda 1 si el scroll avanzo este cuadro
	ld (0e327h),a		;51e6   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld a,(0e436h)		;51e9   ; con 0xE436 = 3 nada
	cp 003h		;51ec   ; con el efecto 3, nada
	ret z			;51ee
	ld de,(0e325h)		;51ef   ; con el scroll en 0xE325 o mas alla, 0xE327 = 1
	ld hl,(0e243h)		;51f3   ; lee la posicion del scroll (16 bits)
	rst 20h			;51f6
	jr c,L_51FF		;51f7
	ld a,001h		;51f9
	ld (0e327h),a		;51fb   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ret			;51fe
L_51FF:
	ld de,0e242h		;51ff   ; 0xE242 da una vuelta a la izquierda; solo con su bit que sale a 1 avanza
	ld a,(de)			;5202
	rlca			;5203
	ld (de),a			;5204
	and 001h		;5205   ; el bit que sale
	ret z			;5207
	inc hl			;5208   ; el scroll uno mas y 0xE320 = 1
	ld (0e243h),hl		;5209   ; guarda la posicion del scroll (16 bits)
	ld a,001h		;520c
	ld (0e320h),a		;520e   ; guarda 1 si el scroll avanzo este cuadro
	ld hl,0ed01h		;5211   ; 0xED00: corre una columna a la izquierda las 0x16 filas (0x1F bytes cada una)
	ld de,0ed00h		;5214   ; apunta a el escenario en la RAM: 0x16 filas de 0x20 caracteres
	ld b,016h		;5217   ; B = 0x16 filas
L_5219:
	push bc			;5219
	ld bc,0001fh		;521a   ; 0x1F bytes
	ldir		;521d
	pop bc			;521f
	inc hl			;5220   ; la fila siguiente
	inc de			;5221
	djnz L_5219		;5222
	ld hl,0ed1fh		;5224   ; y la columna nueva va a 0xED1F
	ld (0f000h),hl		;5227
pinta_mapa:		; las columnas del mapa de la fase (p14:7FFE) que caen en el scroll, bloque a bloque
	ld hl,(0e243h)		;522a   ; fuera del recorrido (0xE321-0xE323), p00:52AF
	ld de,(0e323h)		;522d   ; lee el final del recorrido del mapa (16 bits)
	rst 20h			;5231
	ccf			;5232   ; pasado el final: p00:52AF
	jp c,L_52AF		;5233
	ld de,(0e321h)		;5236   ; lee el principio del recorrido del mapa (16 bits)
	and a			;523a
	sbc hl,de		;523b
	jp c,L_52AF		;523d   ; antes del principio: p00:52AF
	push hl			;5240   ; DE = el mapa de la fase (0x7FFE + 2 x fase)
	ld de,07ffeh		;5241
	ld a,(0e241h)		;5244   ; lee la fase (de 1 a 9)
	call palabra_de_de		;5247   ; palabra_de_de: DE = la palabra DE + 2 x A
	pop hl			;524a
	ld a,l			;524b   ; la columna del mapa: (scroll - inicio) / 4, por 6 bytes
	srl h		;524c   ; / 2 (16 bits)
	rra			;524e
	and 0feh		;524f   ; par
	ld l,a			;5251
	ld c,l			;5252
	ld b,h			;5253
	add hl,hl			;5254   ; x 3
	add hl,bc			;5255
	add hl,de			;5256   ; + el mapa
	ld (0f002h),hl		;5257   ; 0xF002 = la columna
	ld hl,(0f000h)		;525a   ; HL = donde se escribe (0xF000); 6 bloques de alto
	ld b,006h		;525d   ; B = 6
L_525F:
	push bc			;525f
	push hl			;5260
	ld a,(0e241h)		;5261   ; DE = los bloques de la fase (0x92A0 + 2 x fase)
	ld de,092a0h		;5264
	call palabra_de_de		;5267   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,(0f002h)		;526a   ; A = el bloque que toca
	ld a,(hl)			;526d
	inc hl			;526e   ; el siguiente
	ld (0f002h),hl		;526f
	sub 004h		;5272   ; del 0 al 3, los comunes de 0x92B4
	jr nc,L_527B		;5274   ; del 4 en adelante, los de la fase
	add a,004h		;5276
	ld de,092b4h		;5278
L_527B:
	ld l,a			;527b   ; DE = el bloque x 16
	ld h,000h		;527c
	add hl,hl			;527e   ; x 16
	add hl,hl			;527f
	add hl,hl			;5280
	add hl,hl			;5281
	add hl,de			;5282
	ex de,hl			;5283
	ld a,(0e243h)		;5284   ; + (scroll & 3): la columna del bloque (de 4)
	and 003h		;5287   ; & 3
	call de_mas_a		;5289   ; de_mas_a: DE = DE + A
	pop hl			;528c
	dec b			;528d   ; el ultimo bloque solo pone dos filas (0x16 = 5 x 4 + 2)
	ld bc,00020h		;528e   ; BC = 0x20
	jr z,L_52A1		;5291
	ld a,(de)			;5293   ; cuatro filas: un byte cada 4 del bloque, una fila cada 0x20
	ld (hl),a			;5294   ; a su sitio
	add hl,bc			;5295
	inc de			;5296   ; 4 bytes mas alla
	inc de			;5297
	inc de			;5298
	inc de			;5299
	ld a,(de)			;529a
	ld (hl),a			;529b
	add hl,bc			;529c
	inc de			;529d
	inc de			;529e
	inc de			;529f
	inc de			;52a0
L_52A1:
	ld a,(de)			;52a1   ; las dos ultimas filas del bloque
	ld (hl),a			;52a2
	add hl,bc			;52a3
	inc de			;52a4
	inc de			;52a5
	inc de			;52a6
	inc de			;52a7
	ld a,(de)			;52a8
	ld (hl),a			;52a9
	add hl,bc			;52aa
	pop bc			;52ab   ; el bloque siguiente (6 en total)
	djnz L_525F		;52ac   ; los 6
	ret			;52ae
L_52AF:
	ld a,(0e243h)		;52af   ; fuera del recorrido: una columna de la tabla de 0x5341 (scroll & 0x1F)
	and 01fh		;52b2   ; & 0x1F
	ld hl,05341h		;52b4
	call hl_mas_a		;52b7   ; hl_mas_a: HL = HL + A
	ld c,(hl)			;52ba   ; C = la fila
	ld a,c			;52bb
	ex af,af'			;52bc
	ld b,016h		;52bd   ; C = la fila donde va la marca; las demas a 0
	ld de,00020h		;52bf   ; DE = 0x20
	ld hl,(0f000h)		;52c2   ; HL = 0xF000
L_52C5:
	xor a			;52c5
	dec c			;52c6   ; en la fila C
	jr nz,L_52CE		;52c7
	ex af,af'			;52c9   ; la marca: 0x24 o 0x25 segun el bit 0
	and 001h		;52ca   ; el bit 0 de la tabla
	add a,024h		;52cc
L_52CE:
	ld (hl),a			;52ce   ; a su sitio
	add hl,de			;52cf
	djnz L_52C5		;52d0   ; las 0x16
	ret			;52d2
L_52D3:
	ld a,(0e203h)		;52d3   ; cada dos cuadros, dos bytes de la tabla de 0x5339
	and 006h		;52d6   ; & 6: de 2 en 2
	ld hl,05339h		;52d8
	ld e,a			;52db
	ld d,000h		;52dc
	add hl,de			;52de
	ld c,(hl)			;52df   ; C = el primero
	inc hl			;52e0
	ld b,(hl)			;52e1   ; B = el segundo
	ld hl,02122h		;52e2   ; y con ellos (and 0xE242) en 0x2122 y 0x212B de los tres tercios
	call L_52EC		;52e5
	ld c,b			;52e8   ; C = B
	ld hl,0212bh		;52e9   ; en 0x212B
L_52EC:
	ld a,(0e242h)		;52ec   ; el mismo byte en HL, HL + 0x800 y HL + 0x1000 (WRTVRM)
	and c			;52ef   ; and C
	call 0004dh		;52f0   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00800h		;52f3   ; + 0x800
	add hl,de			;52f6
	call 0004dh		;52f7   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;52fa
	jp 0004dh		;52fb   ; BIOS WRTVRM - Writes data in VRAM
L_52FE:
	ld ix,05341h		;52fe   ; llena 0xED00 de marcas 0x24/0x25 segun la tabla de 0x5341
	ld a,(0e243h)		;5302   ; lee la posicion del scroll (16 bits)
	sub 01fh		;5305   ; - 0x1F: la columna de la izquierda
	and 01fh		;5307   ; & 0x1F
	ld e,a			;5309
	ld d,000h		;530a
	add ix,de		;530c   ; IX = la tabla + eso
	sub 020h		;530e   ; C = 0x20 - eso: lo que queda de la tabla
	neg		;5310
	ld c,a			;5312
	ld de,0ed00h		;5313   ; 0x20 columnas
	ld b,020h		;5316   ; B = 0x20
L_5318:
	push de			;5318
	ld a,(ix+000h)		;5319   ; la fila de esa columna: (byte - 1) x 32
	ld l,a			;531c
	dec l			;531d   ; byte - 1
	ld h,000h		;531e
	add hl,hl			;5320   ; x 32
	add hl,hl			;5321
	add hl,hl			;5322
	add hl,hl			;5323
	add hl,hl			;5324
	add hl,de			;5325   ; + la columna
	and 001h		;5326   ; el bit 0: 0x24 o 0x25
	add a,024h		;5328
	ld (hl),a			;532a   ; en su sitio
	dec c			;532b   ; cuando se acaba la tabla vuelve a empezar
	jr nz,L_5332		;532c
	ld ix,05341h		;532e
L_5332:
	pop de			;5332
	inc de			;5333   ; la columna siguiente
	inc ix		;5334   ; y el byte siguiente
	djnz L_5318		;5336
	ret			;5338

; ----------------------------------------------------------------------
; DATOS resto_5339: lo apuntan con el banco puesto p00:52D8 (0x5339), p00:52B4
;   (0x5341), p00:52FE (0x5341), p00:532E (0x5341); el tamano es lo que hay
;   hasta lo siguiente, no sale de recorrerlo; lo leen p00:52D8, p00:52B4,
;   p00:52FE, p00:532E (40 bytes)
;   0x5339..0x5361  (40 bytes)
DATA_resto_5339:
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,002h,00fh,005h,013h,00ah,001h,00dh,006h	; 5339  ................
	defb 011h,008h,00bh,002h,010h,007h,00dh,005h,012h,00ch,002h,012h,009h,00eh,014h,011h	; 5349  ................
	defb 002h,005h,00dh,00ah,013h,006h,00fh,009h	; 5359  ........

; ======================================================================
; CODIGO 0x5361..0x53a1  (64 bytes)
; ======================================================================


L_5361:
	ld a,(0e400h)		;5361   ; sale con 0xE400 a 0 (o con el bit 7)
	dec a			;5364
	ret m			;5365
	ld a,(0e208h)		;5366   ; solo con el bit 5 de los recien pulsados
	and 020h		;5369
	ret z			;536b
	ld hl,0e274h		;536c   ; D = 0xE274 (y lo pone a 0)
	ld d,(hl)			;536f
	ld (hl),000h		;5370   ; 0xE274 = 0
	ld a,(0e24dh)		;5372   ; C = 0xE24D: sin nada, sale
	or a			;5375
	ret z			;5376
	ld c,a			;5377
	ld b,000h		;5378   ; BC = C
	ld hl,0e24fh		;537a   ; el byte 0xE24F + C: si no es 0, el sonido 0x4E (si D era 1)
	add hl,bc			;537d   ; + C
	ld a,(hl)			;537e
	and a			;537f
	jr z,L_5387		;5380   ; con 0, se usa (p00:5387)
	dec d			;5382   ; si D era 1, el sonido 0x4E
	ret nz			;5383
	jp sonido_4E		;5384
L_5387:
	xor a			;5387   ; 0xE24D = 0 y vuelve por p01:6578
	ld (0e24dh),a		;5388   ; guarda la casilla encendida de la barra de 7 (0 ninguna)
	ld hl,06578h		;538b   ; vuelve por p01:6578 (la barra)
	push hl			;538e
	ld a,c			;538f   ; el sonido 0x43 con C = 6, el 0x24 con los demas
	cp 006h		;5390   ; la 6: el sonido 0x43
	jr z,L_5399		;5392
	call sonido_24		;5394   ; sonido_24: pide el sonido 0x24
	jr L_539C		;5397   ; p00:539C
L_5399:
	call sonido_43		;5399   ; sonido_43: pide el sonido 0x43
L_539C:
	ld a,c			;539c   ; y la entrada C - 1 de la tabla de detras
	dec a			;539d   ; C - 1
	call despacha		;539e   ; despacha: salta a la entrada A de la tabla que va detras del call

; ----------------------------------------------------------------------
; DATOS tabla_53A1: 7 destinos del despachador p00:408F (call en p00:539E, el
;   indice en A): 53AF, 53BC, 53CC, 53DE, 53F8, 542F, 540B; lo leen p00:539E
;   (14 bytes)
;   0x53a1..0x53af  (14 bytes)
DATA_tabla_53A1:
	defw 053afh,053bch,053cch,053deh,053f8h,0542fh,0540bh	; 53a1

; ======================================================================
; CODIGO 0x53af..0x5494  (229 bytes)
; ======================================================================


L_53AF:
	ld hl,0e402h		;53af   ; 0xE402 + 1; al llegar a 7, la marca 0 de 0xE250
	ld a,(hl)			;53b2
	inc a			;53b3   ; + 1
	ld (hl),a			;53b4
	cp 007h		;53b5   ; hasta 7
	ret c			;53b7
	ld c,000h		;53b8   ; la marca 0 (p00:5426)
	jr L_5426		;53ba
L_53BC:
	call L_4598		;53bc   ; p00:4598 y 0xE433 + 1; al llegar a 2, la marca 1
	ld hl,0e433h		;53bf
	ld a,(hl)			;53c2   ; 0xE433 + 1
	inc a			;53c3
	ld (hl),a			;53c4
	cp 002h		;53c5   ; hasta 2
	ret c			;53c7
	ld c,001h		;53c8   ; la marca 1
	jr L_5426		;53ca
L_53CC:
	xor a			;53cc   ; 0xE432 y 0xE253 a 0, 0xE430 y 0xE431 a 1, y la marca 2
	ld (0e432h),a		;53cd   ; 0xE432 = 0
	ld (0e253h),a		;53d0   ; 0xE253 = 0
	inc a			;53d3
	ld (0e430h),a		;53d4   ; 0xE430 = 1
	ld (0e431h),a		;53d7   ; 0xE431 = 1
	ld c,002h		;53da   ; la marca 2
	jr L_5426		;53dc
L_53DE:
	call L_4598		;53de   ; p00:4598, 0xE430/0xE431/0xE252 a 0 y 0xE432 + 1; al llegar a 2, la marca 3
	xor a			;53e1   ; A = 0
	ld (0e430h),a		;53e2   ; 0xE430 = 0
	ld (0e431h),a		;53e5   ; 0xE431 = 0
	ld (0e252h),a		;53e8   ; 0xE252 = 0
	ld hl,0e432h		;53eb   ; 0xE432 + 1
	ld a,(hl)			;53ee
	inc a			;53ef
	ld (hl),a			;53f0
	cp 002h		;53f1   ; hasta 2
	ret c			;53f3
	ld c,003h		;53f4   ; la marca 3
	jr L_5426		;53f6
L_53F8:
	call 08610h		;53f8   ; p02:8610, p00:4598 y 0xE40B + 1; al llegar a 2, la marca 4
	call L_4598		;53fb   ; p00:4598
	ld hl,0e40bh		;53fe
	ld a,(hl)			;5401
	inc a			;5402
	ld (hl),a			;5403
	cp 002h		;5404
	ret c			;5406
	ld c,004h		;5407
	jr L_5426		;5409
L_540B:
	ld hl,0e400h		;540b   ; 0xE400 = 2 y 0xE401 = 0x0A (0x14 con 0xE26F)
	ld (hl),002h		;540e
	inc l			;5410
	ld a,(0e26fh)		;5411
	and a			;5414
	ld c,00ah		;5415
	jr z,L_541B		;5417
	ld c,014h		;5419
L_541B:
	ld (hl),c			;541b
	ld c,002h		;541c   ; p00:45B4 con C = 2, p00:46C3 y la marca 6
	call L_45B4		;541e
	call L_46C3		;5421
	ld c,006h		;5424
L_5426:
	ld hl,0e250h		;5426   ; 0xE250 + C = 0xFF
	ld b,000h		;5429
	add hl,bc			;542b
	ld (hl),0ffh		;542c
	ret			;542e
L_542F:
	ld hl,0e400h		;542f   ; 0xE400 = 1
	ld c,(hl)			;5432
	ld (hl),001h		;5433
	ld a,(0e436h)		;5435   ; si era 2 (y 0xE436 no es 5), p00:4676
	cp 005h		;5438
	jr z,L_5444		;543a
	ld a,c			;543c
	cp 002h		;543d
	jr nz,L_5444		;543f
	call L_4676		;5441
L_5444:
	call L_5756		;5444   ; p00:5756, 0xE430 = 2 y p00:58B1
	ld a,002h		;5447
	ld (0e430h),a		;5449
	jp L_58B1		;544c
L_544F:
	call L_540B		;544f   ; p00:540B y las cinco de detras
	call L_5455		;5452
L_5455:
	call L_53AF		;5455   ; p00:53AF, 53BC, 53DE, 53F8 y p01:6578
	call L_53BC		;5458
	call L_53DE		;545b
	call L_53F8		;545e
	jp 06578h		;5461
L_5464:
	ld b,0e0h		;5464   ; el registro 7 del VDP a 0xE0, borra la tabla de nombres, p00:5677 y los graficos de p00:5481
	call L_4E87		;5466
	call borra_nombres		;5469   ; borra_nombres: borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM
	call L_5677		;546c
	call banco_9_en_a000		;546f   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call L_5481		;5472
	jp bancos_1_2_3		;5475   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5478:
	call banco_9_en_a000		;5478   ; los de p00:5481 con el 9 en 0xA000 y vuelve a 7-8-9
	call L_5481		;547b
	jp bancos_7_8_9		;547e   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
L_5481:
	ld ix,05494h		;5481   ; la lista de caracteres de 0x5494 y la de copias de 0x549B
	call caracteres		;5485   ; caracteres: la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)
	xor a			;5488
	ld (0f000h),a		;5489
	ld ix,0549bh		;548c
	call copias_volteadas		;5490   ; copias_volteadas: la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1
	ret			;5493

; ----------------------------------------------------------------------
; DATOS caracteres_5494: lista de caracteres (p00:5481 -> 48FE, con el 9 en
;   0xA000); lo leen p00:5481 (7 bytes)
;   0x5494..0x549b  (7 bytes)
DATA_caracteres_5494:
	defb 006h,0e8h,0a1h,093h,0aah,0a3h,000h	; 5494

; ----------------------------------------------------------------------
; DATOS copias_549B: lista de copias (p00:548C -> 48B7); lo leen p00:548C (5
;   bytes)
;   0x549b..0x54a0  (5 bytes)
DATA_copias_549B:
	defb 0cbh,0e2h,036h,017h	; 549b
	defb 000h	; 549f

; ======================================================================
; CODIGO 0x54a0..0x5568  (200 bytes)
; ======================================================================


L_54A0:
	call L_5464		;54a0   ; p00:5464 y las 6 filas de 28 de 0xA140 en 0x3882
	call banco_9_en_a000		;54a3   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	ld hl,0a140h		;54a6
	ld de,03882h		;54a9
	ld bc,0061ch		;54ac
	call L_44D5		;54af
	call bancos_1_2_3		;54b2   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld de,06939h		;54b5   ; y cuatro listas seguidas desde 0x6939
	call lista_a_vram		;54b8   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	call lista_a_vram		;54bb   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	call lista_a_vram		;54be   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
	jp lista_a_vram		;54c1   ; lista_a_vram: la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)
L_54C4:
	call banco_9_en_a000		;54c4   ; las 6 filas de 0xA140 en 0x3882 y vuelve a 7-8-9
	ld hl,0a140h		;54c7
	ld de,03882h		;54ca
	ld bc,0061ch		;54cd
	call L_44D5		;54d0
	jp bancos_7_8_9		;54d3   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
L_54D6:
	ld hl,0e204h		;54d6   ; el bit 3 de 0xE204: parpadeo
	bit 3,(hl)		;54d9
	ld c,0ffh		;54db
	jr nz,L_54E0		;54dd
	inc c			;54df
L_54E0:
	ld hl,03a07h		;54e0   ; las cuatro lineas de 0x3A07, 0x3A47, 0x3A87 y 0x3AC7 con la lista de 0x69A8
	ld c,000h		;54e3
	call L_54FD		;54e5
	ld hl,03a47h		;54e8   ; la segunda linea
	ld c,001h		;54eb
	call L_54FD		;54ed
	ld hl,03a87h		;54f0
	ld c,002h		;54f3
	call L_54FD		;54f5
	ld hl,03ac7h		;54f8
	ld c,003h		;54fb
L_54FD:
	ld a,(0e212h)		;54fd   ; la de la opcion 0xE212 se pinta (C = 0xFF) o no (C = 0) segun el parpadeo
	cp c			;5500
	ld c,0ffh		;5501
	jr z,L_5506		;5503
	inc c			;5505
L_5506:
	ld de,069a8h		;5506
	jp lista_a_vram_aqui		;5509   ; lista_a_vram_aqui: la lista de DE en la VRAM HL (sin destino delante)
L_550C:
	call en_p07_6018		;550c   ; la entrada p07:6018 y p02:86C0; sin cartucho en la otra ranura, nada mas
	call 086c0h		;550f
	ld a,(0f0f4h)		;5512   ; lee el slot del cartucho vecino (0xFF si no hay)
	inc a			;5515
	ret z			;5516
	ld hl,0e306h		;5517   ; 0xE306 cuenta cuadros de espera
	ld a,(hl)			;551a
	and a			;551b
	jr z,L_5520		;551c
	dec (hl)			;551e
	ret			;551f
L_5520:
	ld a,005h		;5520   ; la fila 5 del teclado con el bit 0 a 0: p00:5532
	call 00141h		;5522   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	rra			;5525
	jr nc,L_5532		;5526
	ld a,004h		;5528   ; o la fila 4 con el bit 1 a 0: p00:555E
	call 00141h		;552a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;552d
	jr z,L_555E		;552f
	ret			;5531
L_5532:
	call vecino_c0a		;5532   ; llama a la otra ranura (p00:55AC); C = 0, o 1 si vuelve con acarreo
	ld c,000h		;5535
	jr nc,L_553A		;5537
	inc c			;5539
L_553A:
	push bc			;553a   ; 0x20 bytes de 0x3AE0 a 0 y p00:5695
	ld hl,03ae0h		;553b
	ld bc,00020h		;553e
	xor a			;5541
	call 00056h		;5542   ; BIOS FILVRM - Fills VRAM with value
	call L_5695		;5545
	pop bc			;5548
	ld a,c			;5549   ; la lista 0x5568 + 2 x C en 0x3AE8
	ld de,05568h		;554a
	call palabra_de_de		;554d   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,03ae8h		;5550
	ld c,0ffh		;5553
	call lista_a_vram_aqui		;5555   ; lista_a_vram_aqui: la lista de DE en la VRAM HL (sin destino delante)
	ld a,001h		;5558   ; 0xE305 = 1
	ld (0e305h),a		;555a
	ret			;555d
L_555E:
	call L_578A		;555e   ; p00:578A; C = 2, o 3 si vuelve con acarreo
	ld c,002h		;5561
	jr nc,L_5566		;5563
	inc c			;5565
L_5566:
	jr L_553A		;5566

; ----------------------------------------------------------------------
; DATOS resto_5568: lo apuntan con el banco puesto p00:554A (0x5568); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:554A (68 bytes)
;   0x5568..0x55ac  (68 bytes)
DATA_resto_5568:
	defb 070h,055h,07fh,055h,08eh,055h,09dh,055h,030h,031h,032h,033h,000h,02fh,034h,035h	; 5568  pU.U.U.U0123./45
	defb 036h,037h,033h,038h,033h,039h,0ffh,030h,031h,032h,033h,000h,03ah,031h,03bh,037h	; 5578  673839.0123.:1.7
	defb 033h,039h,000h,000h,000h,0ffh,037h,034h,031h,039h,000h,02fh,034h,035h,036h,037h	; 5588  39....7419./4567
	defb 033h,038h,033h,039h,0ffh,037h,034h,031h,039h,000h,03ah,031h,03bh,037h,033h,039h	; 5598  3839.7419.:1.739
	defb 000h,000h,000h,0ffh	; 55a8

; ======================================================================
; CODIGO 0x55ac..0x560f  (99 bytes)
; ======================================================================


vecino_c0a:		; llama al 0x8000 del cartucho de la otra ranura (0xF0F4) con BC = 0x010A y la cabecera PARO en 0xF000
	ld a,(0f0f4h)		;55ac   ; sin cartucho en la otra ranura (0xF0F4 = 0xFF), nada
	cp 0ffh		;55af
	ret z			;55b1
	ld h,080h		;55b2   ; pone su slot en 0x8000-0xBFFF (ENASLT)
	call 00024h		;55b4   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,004h		;55b7   ; 4 en su 0x8000 (su registro de banco)
	ld (08000h),a		;55b9
	call L_5603		;55bc   ; los 17 bytes de 0x560F (PARO...) en 0xF000
	ld bc,0010ah		;55bf   ; y llama a su 0x8000 con BC = 0x010A y DE = 0xF000
	ld de,0f000h		;55c2
	call 08000h		;55c5
	push af			;55c8
	ld a,002h		;55c9   ; 2 en su 0x8000 y vuelve el slot de este cartucho (0xF0F5)
	ld (08000h),a		;55cb
	ld a,(0f0f5h)		;55ce   ; lee el slot de este cartucho
	ld h,080h		;55d1
	call 00024h		;55d3   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;55d6
	ret			;55d7
vecino_c0b:		; llama al 0x8000 del cartucho de la otra ranura (0xF0F4) con C = 0x0B y la cabecera PARO en 0xF000
	ld a,(0f0f4h)		;55d8   ; lo mismo con C = 0x0B
	cp 0ffh		;55db
	ret z			;55dd
	ld h,080h		;55de
	call 00024h		;55e0   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,004h		;55e3
	ld (08000h),a		;55e5
	call L_5603		;55e8
	ld c,00bh		;55eb
	ld de,0f000h		;55ed
	call 08000h		;55f0
	push af			;55f3
	ld a,002h		;55f4
	ld (08000h),a		;55f6
	ld a,(0f0f5h)		;55f9   ; lee el slot de este cartucho
	ld h,080h		;55fc
	call 00024h		;55fe   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;5601
	ret			;5602
L_5603:
	ld hl,0560fh		;5603   ; la cabecera de 0x560F (17 bytes) en 0xF000
	ld de,0f000h		;5606
	ld bc,00011h		;5609
	ldir		;560c
	ret			;560e

; ----------------------------------------------------------------------
; DATOS resto_560F: lo apuntan con el banco puesto p00:5603 (0x560F); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:5603 (17 bytes)
;   0x560f..0x5620  (17 bytes)
DATA_resto_560F:
	defb 050h,041h,052h,04fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,000h	; 560f  PARO............
	defb 010h	; 561f

; ======================================================================
; CODIGO 0x5620..0x56e7  (199 bytes)
; ======================================================================


L_5620:
	ld bc,00400h		;5620   ; busca en los 4 slots un cartucho con 0x59 0x5A en 0x4010-0x4011
	ld hl,0fcc1h		;5623
L_5626:
	push bc			;5626
	push hl			;5627
	ld a,(hl)			;5628   ; slot sin expandir: se mira tal cual; expandido: sus 4 subslots (p00:5643)
	bit 7,a		;5629
	jr nz,L_5633		;562b
	ld a,c			;562d
	call L_5653		;562e
	jr L_5636		;5631
L_5633:
	call L_5643		;5633
L_5636:
	pop hl			;5636
	pop bc			;5637
	ret c			;5638   ; lo encuentra: acarreo, y su slot queda en 0xF0F4
	inc hl			;5639
	inc c			;563a
	djnz L_5626		;563b
	ld a,0ffh		;563d   ; no hay: 0xF0F4 = 0xFF
	ld (0f0f4h),a		;563f   ; guarda el slot del cartucho vecino (0xFF si no hay)
	ret			;5642
L_5643:
	and 080h		;5643
	or c			;5645
	ld b,004h		;5646
L_5648:
	push bc			;5648   ; cada subslot: lo mira y suma 4 (los bits 2-3)
	call L_5653		;5649
	pop bc			;564c
	ret c			;564d
	add a,004h		;564e
	djnz L_5648		;5650
	ret			;5652
L_5653:
	ld (0f0f4h),a		;5653   ; lee su 0x4010 con RDSLT (0x000C)
	ld hl,04010h		;5656
	call 0000ch		;5659   ; BIOS RDSLT - Reads the value of an address in another slot
	cp 059h		;565c
	jr nz,L_5672		;565e
	ld hl,04011h		;5660   ; y su 0x4011
	ld a,(0f0f4h)		;5663   ; lee el slot del cartucho vecino (0xFF si no hay)
	call 0000ch		;5666   ; BIOS RDSLT - Reads the value of an address in another slot
	cp 05ah		;5669
	jr nz,L_5672		;566b
	ld a,(0f0f4h)		;566d   ; lee el slot del cartucho vecino (0xFF si no hay)
	scf			;5670
	ret			;5671
L_5672:
	ld a,(0f0f4h)		;5672   ; lee el slot del cartucho vecino (0xFF si no hay)
	and a			;5675
	ret			;5676
L_5677:
	call bancos_7_8_9		;5677   ; la entrada p07:6021 y los caracteres de 0xA000/0xA070 en los tres tercios de 0x2008
	call 06021h		;567a
	call banco_9_en_a000		;567d   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call L_56F9		;5680
	jp bancos_1_2_3		;5683   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5686:
	call bancos_7_8_9		;5686   ; la entrada p07:6024 y esos caracteres en 0x2808
	call 06024h		;5689
	ld de,02808h		;568c
	call L_5708		;568f
	jp bancos_1_2_3		;5692   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5695:
	call banco_9_en_a000		;5695   ; con el 9 en 0xA000, las letras de la lista 0x56EB en 0x3178
	ld de,056ebh		;5698
	ld hl,03178h		;569b
	call L_56CA		;569e
	jp bancos_1_2_3		;56a1   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_56A4:
	call banco_9_en_a000		;56a4   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	call L_56AD		;56a7
	jp bancos_1_2_3		;56aa   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_56AD:
	ld hl,01178h		;56ad   ; 0x68 bytes de 0x1178 a 0xF0 y los 0x50 de 0xA000 en 0x3190
	ld bc,00068h		;56b0
	ld a,0f0h		;56b3
	call 00056h		;56b5   ; BIOS FILVRM - Fills VRAM with value
	ld hl,03190h		;56b8
	ld bc,00050h		;56bb
	ld de,0a000h		;56be
	call copia_a_vram		;56c1   ; copia_a_vram: copia BC bytes de DE a la VRAM HL (LDIRVM)
	ld de,056e7h		;56c4   ; y las letras de la lista 0x56E7 en 0x3178
	ld hl,03178h		;56c7
L_56CA:
	push de			;56ca   ; cada byte de la lista (hasta uno con el bit 7) es una letra de 0xA068 + 8 x n
	call puerto_vdp		;56cb   ; puerto_vdp: C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)
	exx			;56ce
	pop hl			;56cf
L_56D0:
	ld a,(hl)			;56d0
	inc hl			;56d1
	and a			;56d2
	ret m			;56d3
	add a,a			;56d4
	add a,a			;56d5
	add a,a			;56d6
	ld de,0a068h		;56d7
	call de_mas_a		;56da   ; de_mas_a: DE = DE + A
	ld b,008h		;56dd
L_56DF:
	ld a,(de)			;56df   ; sus 8 bytes, seguidos en la VRAM
	inc de			;56e0
	out (c),a		;56e1
	djnz L_56DF		;56e3
	jr L_56D0		;56e5

; ----------------------------------------------------------------------
; DATOS letras_56E7: lista de caracteres de 0xA068 (8 bytes cada uno) que
;   p00:56CA escribe seguidos en la VRAM, hasta uno con el bit 7 (p00:56D3);
;   lo leen p00:56C4 (4 bytes)
;   0x56e7..0x56eb  (4 bytes)
DATA_letras_56E7:
	defb 010h,008h,009h,0ffh	; 56e7

; ----------------------------------------------------------------------
; DATOS letras_56EB: lista de caracteres de 0xA068 (8 bytes cada uno) que
;   p00:56CA escribe seguidos en la VRAM, hasta uno con el bit 7 (p00:56D3);
;   lo leen p00:5698 (14 bytes)
;   0x56eb..0x56f9  (14 bytes)
DATA_letras_56EB:
	defb 003h,013h,001h,016h,005h,00fh,00dh,010h,00ch,014h,004h,006h,009h,0ffh	; 56eb  ..............

; ======================================================================
; CODIGO 0x56f9..0x58e0  (487 bytes)
; ======================================================================


L_56F9:
	ld de,02008h		;56f9   ; los caracteres de 0xA000 en 0x2008, 0x2808 y 0x3008
	call L_5708		;56fc
	ld de,02808h		;56ff
	call L_5708		;5702
L_5705:
	ld de,03008h		;5705
L_5708:
	call banco_9_en_a000		;5708   ; 0x68 bytes de 0xA000 en DE
	ld hl,0a000h		;570b
	ld bc,00068h		;570e
	push de			;5711
	call 0005ch		;5712   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;5715
	ld hl,00050h		;5716   ; y los 0xD8 de 0xA070 0x50 mas alla
	add hl,de			;5719
	ex de,hl			;571a
	ld hl,0a070h		;571b
	ld bc,000d8h		;571e
	call 0005ch		;5721   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp bancos_7_8_9		;5724   ; bancos_7_8_9: pone los bancos 7-8-9 (y su copia en 0xF0F1-3)
L_5727:
	call L_582E		;5727   ; la fase a punto: p00:582E y p00:58B1
	call L_58B1		;572a
	ld hl,0eb00h		;572d   ; los 0x80 bytes de 0xEB00 a 0xE0
	ld b,080h		;5730
L_5732:
	ld (hl),0e0h		;5732
	inc hl			;5734
	djnz L_5732		;5735
	call L_5756		;5737   ; p00:5756; 0xE436 y el reloj 0xE220 a 0
	ld (0e436h),a		;573a   ; guarda el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	ld (0e220h),a		;573d   ; guarda el reloj (BCD), que baja cada 0x3C cuadros
	ld hl,0e24dh		;5740   ; 0xE24D: si no era 0, vuelve a 1
	ld a,(hl)			;5743
	ld (hl),000h		;5744
	and a			;5746
	jr z,L_574A		;5747
	inc (hl)			;5749
L_574A:
	call 084a1h		;574a   ; p02:84A1, p01:69FB, p01:655C y el marcador
	call 069fbh		;574d
	call 0655ch		;5750
	jp L_50EA		;5753
L_5756:
	ld hl,0e430h		;5756   ; 0xE430-0xE433 y 0xE250-0xE256 a 0, y 0xE401, 0xE402, 0xE40B, 0xE410 y 0xE420
	ld b,004h		;5759
	call L_5776		;575b
	ld hl,0e250h		;575e   ; apunta a las 7 casillas de la barra (0xFF la que ya no se puede pedir)
	ld b,007h		;5761
	call L_5776		;5763
	ld (0e401h),a		;5766   ; y 0xE401, 0xE402, 0xE40B, 0xE410 y 0xE420 a 0
	ld (0e402h),a		;5769   ; guarda la velocidad del jugador (0 a 6; la sube p00:53AF)
	ld (0e40bh),a		;576c
	ld (0e410h),a		;576f   ; guarda la segunda ficha que dispara como el jugador
	ld (0e420h),a		;5772   ; guarda la tercera ficha que dispara como el jugador
	ret			;5775
L_5776:
	xor a			;5776   ; B bytes de HL a 0
L_5777:
	ld (hl),a			;5777
	inc hl			;5778
	djnz L_5777		;5779
	ret			;577b
L_577C:
	xor a			;577c   ; 0xE300-0xE3FF a 0
	ld hl,0e300h		;577d   ; apunta a la cuenta de cuadros del jugador tocado
	ld de,0e301h		;5780
	ld bc,000ffh		;5783
	ld (hl),a			;5786
	ldir		;5787
	ret			;5789
L_578A:
	call vecino_c0b		;578a   ; llama a la otra ranura con C = 0x0B; si no vuelve 0, acarreo
	and a			;578d
	jr nz,L_57C6		;578e
	call L_4676		;5790   ; y luego repinta toda la fase: graficos, mapa, marcador y lo de cada banco
	call L_57D3		;5793
	call vecino_c0b		;5796   ; vecino_c0b: llama al 0x8000 del cartucho de la otra ranura (0xF0F4) con C = 0x0B y la cabecera PARO en 0xF000
	call L_518C		;5799
	call L_57C8		;579c
	call L_50EA		;579f
	call 069d9h		;57a2
	call L_4A72		;57a5
	call 067d4h		;57a8
	call 060a3h		;57ab
	call en_p09_bdb7		;57ae   ; en_p09_bdb7: con el 9 en 0xA000 llama a p09:BDB7 y vuelve a 1-2-3
	call L_5B63		;57b1
	call 0664ah		;57b4
	call L_5A49		;57b7
	call vecino_c0b		;57ba   ; otra vez la otra ranura
	ld a,(0e3e0h)		;57bd
	and a			;57c0
	call nz,0664ah		;57c1
	and a			;57c4   ; sin acarreo
	ret			;57c5
L_57C6:
	scf			;57c6
	ret			;57c7
L_57C8:
	call 0655ch		;57c8   ; p01:655C y, con 0xE436, p01:6542
	ld a,(0e436h)		;57cb   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	and a			;57ce
	ret z			;57cf
	jp 06542h		;57d0
L_57D3:
	call L_467F		;57d3   ; los graficos del personaje, de 0xE340 y los trios de p00:4A72 si ya toca
	ld a,(0e436h)		;57d6   ; lee el efecto en marcha (1 a 8): dura lo que el reloj 0xE220
	cp 005h		;57d9
	call z,L_4501		;57db
	call L_4621		;57de
	ld a,(0e340h)		;57e1   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	and a			;57e4
	call nz,L_446B		;57e5
	call L_5811		;57e8
	ld a,(0e340h)		;57eb   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 003h		;57ee
	jr z,L_57F8		;57f0
	ld a,(0e241h)		;57f2   ; lee la fase (de 1 a 9)
	dec a			;57f5
	jr z,L_5801		;57f6
L_57F8:
	ld a,(0e341h)		;57f8   ; con 0xE341 de 5 en adelante, el trio de 0x62F4
	cp 005h		;57fb
	ret c			;57fd
	jp L_4456		;57fe
L_5801:
	ld a,(0e340h)		;5801   ; en la fase 1, el trio de 0xB947 si el scroll ya paso de 0x100
	dec a			;5804
	ret z			;5805
	ld hl,(0e243h)		;5806   ; lee la posicion del scroll (16 bits)
	ld de,00100h		;5809
	rst 20h			;580c
	ret c			;580d
	jp L_4AA5		;580e
L_5811:
	ld a,(0e241h)		;5811   ; en la fase 6, el de 0xB94D si ya paso de 0x1D6
	cp 006h		;5814
	ret nz			;5816
	ld a,(0e340h)		;5817   ; lee el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)
	cp 007h		;581a
	ret z			;581c
	ld hl,(0e243h)		;581d   ; lee la posicion del scroll (16 bits)
	ld de,001d6h		;5820
	rst 20h			;5823
	ret c			;5824
	jp L_4AAA		;5825
L_5828:
	call sonido_01		;5828   ; el sonido 1
	call bancos_1_2_3		;582b   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_582E:
	ld a,(0e202h)		;582e   ; salvo con el bit 6 de 0xE202, la cuenta de cuadros a 0
	bit 6,a		;5831
	jr nz,L_5839		;5833
	xor a			;5835
	ld (0e203h),a		;5836   ; guarda la cuenta de cuadros del juego
L_5839:
	ld hl,0e390h		;5839   ; 0xE390-0xE39F y 0xE300-0xE3FF a 0
	ld b,010h		;583c
	call L_5776		;583e
	call L_577C		;5841
	xor a			;5844
	ld (0e381h),a		;5845
	ld (0e245h),a		;5848   ; guarda el paso del final de la fase
	ld a,(0e241h)		;584b   ; 0xE330 = el byte 0x58DF + fase
	ld hl,l58dfh		;584e
	call byte_de_hl		;5851   ; byte_de_hl: A = el byte HL + A
	ld (0e330h),a		;5854   ; guarda el primer caracter del escenario que choca (el byte 0x58DF + fase)
	call L_4621		;5857   ; graficos de la fase, 0xE470-0xF01F a 0, el recorrido y el mapa entero
	call L_5863		;585a
	call recorrido_fase		;585d   ; recorrido_fase: copia el recorrido de la fase (p09:BB86 + 6 x fase) a 0xE321
	jp L_518C		;5860
L_5863:
	ld hl,0e470h		;5863   ; 0xE470-0xF01F a 0
	ld de,0e471h		;5866
	ld bc,00bafh		;5869
	ld (hl),000h		;586c
	ldir		;586e
	ret			;5870
recorrido_fase:		; copia el recorrido de la fase (p09:BB86 + 6 x fase) a 0xE321
	call banco_9_en_a000		;5871   ; con el 9 en 0xA000, 0xE327 = 0
	xor a			;5874
	ld (0e327h),a		;5875   ; guarda 1 cuando el scroll llega a 0xE325 (el final de la fase)
	ld a,(0e241h)		;5878   ; los 6 bytes de 0xBB86 + 6 x fase en 0xE321
	add a,a			;587b
	ld c,a			;587c
	add a,a			;587d
	add a,c			;587e
	ld hl,0bb86h		;587f
	call hl_mas_a		;5882   ; hl_mas_a: HL = HL + A
	ld de,0e321h		;5885   ; apunta a el principio del recorrido del mapa (16 bits)
	ld bc,00006h		;5888
	ldir		;588b
	call bancos_1_2_3		;588d   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld a,(0e241h)		;5890   ; el scroll de la fase (0x58E7 + 2 x fase) si es mayor que el de ahora; si no, 0x20
	ld de,058e7h		;5893
	call palabra_de_de		;5896   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld hl,(0e243h)		;5899   ; lee la posicion del scroll (16 bits)
	rst 20h			;589c
	jr nc,L_58A2		;589d
	ld de,00020h		;589f
L_58A2:
	ld (0e243h),de		;58a2   ; guarda la posicion del scroll (16 bits)
	ld a,001h		;58a6   ; 0xE242 = 1 y 0xE8C6 = 0x40
	ld (0e242h),a		;58a8
	ld a,040h		;58ab
	ld (0e8c6h),a		;58ad
	ret			;58b0
L_58B1:
	ld a,(0e241h)		;58b1   ; 0xE267 = (fase - 1, + 5 con 0xE24A, hasta 0x0F) x 0x100; las 7-9 cuentan como 1-3
	ld h,a			;58b4
	cp 007h		;58b5
	jr c,L_58BC		;58b7
	sub 006h		;58b9
	ld h,a			;58bb
L_58BC:
	ld a,(0e24ah)		;58bc   ; lee sube cada vez que se acaba la fase 6
	and a			;58bf
	ld b,000h		;58c0
	jr z,L_58C6		;58c2
	ld b,005h		;58c4
L_58C6:
	ld a,h			;58c6   ; A = fase - 1 + B, sin pasar de 0x0F
	dec a			;58c7
	add a,b			;58c8
	cp 010h		;58c9
	jr c,L_58CF		;58cb
	ld a,00fh		;58cd
L_58CF:
	ld h,a			;58cf
	ld l,000h		;58d0
	ld a,(0e22ch)		;58d2   ; la mitad con 0xE22C
	and a			;58d5
	jr z,L_58DC		;58d6
	srl h		;58d8
	rr l		;58da
L_58DC:
	ld (0e267h),hl		;58dc   ; guarda la dificultad (16 bits; el byte alto en 0xE268): sube con cada fase y con algunas casillas, hasta 0x0F00
L_58DF:
	ret			;58df

; ----------------------------------------------------------------------
; DATOS resto_58E0: lo apuntan con el banco puesto p00:4D0B (0x58E7), p00:5893
;   (0x58E7); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p00:4D0B, p00:5893 (27 bytes)
;   0x58e0..0x58fb  (27 bytes)
DATA_resto_58E0:
	defb 026h,051h,026h,053h,070h,04dh,060h,060h,060h,0c0h,000h,000h,001h,014h,001h,010h	; 58e0  &Q&SpM```.......
	defb 001h,0f4h,000h,01ch,001h,0ffh,00fh,0ffh,00fh,0ffh,00fh	; 58f0  ...........

; ======================================================================
; CODIGO 0x58fb..0x5a11  (278 bytes)
; ======================================================================


L_58FB:
	xor a			;58fb   ; la demo: mandos a 0, 0xE213 = 1
	ld (0e209h),a		;58fc   ; guarda los mandos (el joystick 1 y las filas 4 y 8 del teclado)
	ld (0e207h),a		;58ff
	ld (0e22ch),a		;5902
	inc a			;5905
	ld (0e213h),a		;5906
	ld hl,0e206h		;5909   ; la fase de 0xE206, que va de la 1 a la 5 y vuelve a la 1
	ld a,(hl)			;590c
	ld (0e241h),a		;590d   ; guarda la fase (de 1 a 9)
	ld b,a			;5910
	inc a			;5911
	cp 006h		;5912
	jr c,L_5918		;5914
	ld a,001h		;5916
L_5918:
	ld (hl),a			;5918
	ld a,b			;5919   ; el personaje = fase - 1
	dec a			;591a
	ld (0e24eh),a		;591b   ; guarda el personaje (de 0 a 4; se elige en p01:64C7)
	ld hl,00001h		;591e   ; 0xE20B = 1: la primera pareja enseguida
	ld (0e20bh),hl		;5921
	xor a			;5924
	ld (0e203h),a		;5925   ; guarda la cuenta de cuadros del juego
	ld (0e20dh),a		;5928
	ld (0e24ah),a		;592b   ; guarda sube cada vez que se acaba la fase 6
	ld (0e24dh),a		;592e   ; guarda la casilla encendida de la barra de 7 (0 ninguna)
	ld hl,00020h		;5931   ; el scroll en 0x20 y la fase a punto
	ld (0e243h),hl		;5934   ; guarda la posicion del scroll (16 bits)
	call L_5727		;5937
	jp L_50EA		;593a
L_593D:
	ld hl,0e20bh		;593d   ; la demo, cada cuadro: 0xE20B cuenta los cuadros de la pareja
	dec (hl)			;5940
	jr z,L_5951		;5941
L_5943:
	ld a,(0e20ch)		;5943   ; los mandos de la demo (0xE20C, con el bit 4) en 0xE209 y 0xE208
	or 010h		;5946
	ld (0e209h),a		;5948   ; guarda los mandos (el joystick 1 y las filas 4 y 8 del teclado)
	ld (0e208h),a		;594b   ; guarda los mandos recien pulsados
	jp 06702h		;594e   ; y p01:6702
L_5951:
	inc hl			;5951   ; la pareja siguiente de 0xA95D + 2 x fase (0xE20D es su numero)
	inc hl			;5952
	ld c,(hl)			;5953
	inc (hl)			;5954
	call banco_9_en_a000		;5955   ; banco_9_en_a000: pone el banco 9 en 0xA000 (y su copia en 0xF0F1-3)
	ld a,(0e241h)		;5958   ; lee la fase (de 1 a 9)
	ld de,0a95dh		;595b
	call palabra_de_de		;595e   ; palabra_de_de: DE = la palabra DE + 2 x A
	ld l,c			;5961
	ld h,000h		;5962
	add hl,hl			;5964
	add hl,de			;5965
	ld a,(hl)			;5966   ; [cuenta][mandos]
	ld c,a			;5967
	ld (0e20bh),a		;5968
	inc hl			;596b
	ld a,(hl)			;596c
	ld (0e20ch),a		;596d
	call bancos_1_2_3		;5970   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	inc c			;5973   ; una cuenta 0xFF acaba la demo: 0xE213 = 0 y el sonido 1
	jr nz,L_5943		;5974
	xor a			;5976
	ld (0e213h),a		;5977
	jp sonido_01		;597a   ; sonido_01: pide el sonido 0x01
L_597D:
	call bancos_14_15		;597d   ; con 14-15, las rachas de 0xB094 (con su destino) y 0x3F0 bytes de 0x0A00 a 0
	ld hl,00000h		;5980
	ld (0e20eh),hl		;5983
	ld de,0b094h		;5986
	call rachas_con_destino		;5989   ; rachas_con_destino: [destino] y rachas de DE a la VRAM
	ld hl,00a00h		;598c
	ld bc,003f0h		;598f
	xor a			;5992
	call 00056h		;5993   ; BIOS FILVRM - Fills VRAM with value
	call bancos_1_2_3		;5996   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ld hl,03907h		;5999   ; los caracteres 0x40 a 0xBD en 6 filas de 0x15 desde 0x3907
	ld a,040h		;599c
	ld c,006h		;599e
	ld de,0000bh		;59a0
L_59A3:
	ld b,015h		;59a3
L_59A5:
	call 0004dh		;59a5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;59a8
	inc a			;59a9
	djnz L_59A5		;59aa
	add hl,de			;59ac
	dec c			;59ad
	jr nz,L_59A3		;59ae
	ret			;59b0
L_59B1:
	ld a,(0e20fh)		;59b1   ; hasta que 0xE20F llegue a 6
	cp 006h		;59b4
	ld c,a			;59b6
	ret z			;59b7
	call bancos_14_15		;59b8   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	ld a,(0e20eh)		;59bb   ; cada 8 cuadros p00:59FE
	and 007h		;59be
	ld a,c			;59c0
	push af			;59c1
	call z,L_59FE		;59c2
	pop af			;59c5
	call L_5A0B		;59c6   ; y p00:5A0B
	ld hl,0e20eh		;59c9   ; 0xE20E cuenta de 0 a 7 y, al dar la vuelta, 0xE20F + 1
	ld a,(hl)			;59cc
	and 007h		;59cd
	ld c,a			;59cf
	cp 007h		;59d0
	jr nz,L_59D6		;59d2
	inc hl			;59d4
	inc (hl)			;59d5
L_59D6:
	inc a			;59d6
	and 007h		;59d7
	ld (0e20eh),a		;59d9
	ld a,c			;59dc
	call de_mas_a		;59dd   ; de_mas_a: DE = DE + A
	ld a,c			;59e0
	ld hl,0ed00h		;59e1   ; 0x15 bytes, uno cada 8, de DE a la VRAM desde 0xED00 + cuenta
	call hl_mas_a		;59e4   ; hl_mas_a: HL = HL + A
	ex de,hl			;59e7
	ld b,015h		;59e8
L_59EA:
	ld a,(de)			;59ea
	call 0004dh		;59eb   ; BIOS WRTVRM - Writes data in VRAM
	ld a,008h		;59ee
	call de_mas_a		;59f0   ; de_mas_a: DE = DE + A
	ld a,008h		;59f3
	call hl_mas_a		;59f5   ; hl_mas_a: HL = HL + A
	djnz L_59EA		;59f8
	inc b			;59fa
	jp bancos_1_2_3		;59fb   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_59FE:
	ld hl,05a11h		;59fe   ; las rachas de la palabra 0x5A11 + 2 x A a la RAM desde 0xED00
	call palabra_de_hl		;5a01   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ex de,hl			;5a04
	ld de,0ed00h		;5a05   ; apunta a el escenario en la RAM: 0x16 filas de 0x20 caracteres
	jp L_5A2D		;5a08
L_5A0B:
	ld hl,05a1dh		;5a0b   ; DE = la palabra 0x5A1D + 2 x A
	jp palabra_de_hl		;5a0e   ; palabra_de_hl: DE = la palabra HL + 2 x A

; ----------------------------------------------------------------------
; DATOS resto_5A11: lo apuntan con el banco puesto p00:59FE (0x5A11), p00:5A0B
;   (0x5A1D); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p00:59FE, p00:5A0B (24 bytes)
;   0x5a11..0x5a29  (24 bytes)
DATA_resto_5A11:
	defb 013h,0b2h,018h,0b2h,01dh,0b2h,024h,0b2h,02bh,0b2h,030h,0b2h,000h,00ah,0a8h,00ah	; 5a11  ......$.+.0.....
	defb 050h,00bh,0f8h,00bh,0a0h,00ch,048h,00dh	; 5a21  P.....H.

; ======================================================================
; CODIGO 0x5a29..0x5ce1  (696 bytes)
; ======================================================================


L_5A29:
	ld e,(hl)			;5a29   ; DE = otro destino (los dos bytes de detras)
	inc hl			;5a2a
	ld d,(hl)			;5a2b
	inc hl			;5a2c
L_5A2D:
	ld a,(hl)			;5a2d   ; las rachas a la RAM: 0 acaba, < 0x80 repite, 0x80 otro destino, > 0x80 copia
	and a			;5a2e
	ret z			;5a2f
	inc hl			;5a30
	ld b,a			;5a31
	and 07fh		;5a32
	cp b			;5a34
	jr z,L_5A41		;5a35
	and a			;5a37
	jr z,L_5A29		;5a38
	ld c,a			;5a3a   ; copia n & 0x7F bytes con ldir
	ld b,000h		;5a3b
	ldir		;5a3d
	jr L_5A2D		;5a3f
L_5A41:
	ld a,(hl)			;5a41   ; repite el byte n veces
	inc hl			;5a42
L_5A43:
	ld (de),a			;5a43
	inc de			;5a44
	djnz L_5A43		;5a45
	jr L_5A2D		;5a47
L_5A49:
	ld a,(0e340h)		;5a49   ; la animacion de caracteres, salvo con 0xE340 o 0xE360 distintos de 0
	or a			;5a4c
	ret nz			;5a4d
	ld a,(0e360h)		;5a4e
	and a			;5a51
	ret nz			;5a52
	call bancos_14_15		;5a53   ; en la fase 6, solo hasta que el scroll llega a 0x1D6
	ld a,(0e241h)		;5a56   ; lee la fase (de 1 a 9)
	cp 006h		;5a59
	jr nz,L_5A67		;5a5b
	ld hl,(0e243h)		;5a5d   ; lee la posicion del scroll (16 bits)
	ld de,001d6h		;5a60
	rst 20h			;5a63
	jp nc,bancos_1_2_3		;5a64   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5A67:
	ld hl,0b234h		;5a67   ; A = cada cuantos cuadros (el byte 0xB234 + fase); 0: nada
	call byte_de_hl		;5a6a   ; byte_de_hl: A = el byte HL + A
	call bancos_1_2_3		;5a6d   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	or a			;5a70
	ret z			;5a71
	ld b,a			;5a72   ; 0xE383 cuenta cuadros hasta A
	ld hl,0e383h		;5a73
	inc (hl)			;5a76
	ld a,(hl)			;5a77
	cp b			;5a78
	ret c			;5a79
	ld (hl),000h		;5a7a
	call bancos_14_15		;5a7c   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	call L_5A85		;5a7f
	jp bancos_1_2_3		;5a82   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5A85:
	ld a,(0e241h)		;5a85   ; la ficha de la fase: 0xB23C + 2 x fase, con la cuenta de pasos delante
	ld de,0b23ch		;5a88
	call palabra_de_de		;5a8b   ; palabra_de_de: DE = la palabra DE + 2 x A
	ex de,hl			;5a8e
	ld c,(hl)			;5a8f
	inc hl			;5a90
	ld a,(0e382h)		;5a91   ; 0xE382 = el paso siguiente (de 0 a cuenta - 1)
	inc a			;5a94
	cp c			;5a95
	jr c,L_5A99		;5a96
	xor a			;5a98
L_5A99:
	ld (0e382h),a		;5a99
	push hl			;5a9c
	ld l,a			;5a9d   ; HL = la ficha del paso: 10 bytes cada una
	ld h,000h		;5a9e
	add hl,hl			;5aa0
	ld c,l			;5aa1
	ld b,h			;5aa2
	add hl,hl			;5aa3
	add hl,hl			;5aa4
	add hl,bc			;5aa5
	ld c,l			;5aa6
	ld b,h			;5aa7
	pop hl			;5aa8
	add hl,bc			;5aa9
	ld a,(hl)			;5aaa   ; [caracter][marcas]: el bit 3 de las marcas elige 0x2000 (sin el) o 0x0000
	inc hl			;5aab
	ld c,(hl)			;5aac
	ex de,hl			;5aad
	ld l,a			;5aae   ; L = el caracter; el bit 3 de las marcas (C) elige la tabla
	bit 3,c		;5aaf
	ld h,004h		;5ab1
	jr z,L_5AB7		;5ab3
	ld h,000h		;5ab5
L_5AB7:
	add hl,hl			;5ab7   ; HL = 8 x caracter + esa tabla
	add hl,hl			;5ab8
	add hl,hl			;5ab9
	ld a,(00007h)		;5aba   ; C = el puerto del VDP; los 8 bytes de detras, en cada tercio marcado
	ld c,a			;5abd
	ld a,(de)			;5abe
	inc de			;5abf
	exx			;5ac0
	ld b,003h		;5ac1
	ld e,a			;5ac3
L_5AC4:
	rr e		;5ac4   ; bits 0, 1 y 2 de las marcas: los tercios de arriba, del medio y de abajo
	exx			;5ac6
	jr nc,L_5AD8		;5ac7
	call 00053h		;5ac9   ; BIOS SETWRT - Enables VDP to write
	push de			;5acc
	push hl			;5acd
	ex de,hl			;5ace
	ld b,008h		;5acf
L_5AD1:
	outi		;5ad1   ; los 8 bytes con outi
	jp nz,L_5AD1		;5ad3
	pop hl			;5ad6
	pop de			;5ad7
L_5AD8:
	ld a,008h		;5ad8   ; el tercio siguiente: 0x800 mas alla
	add a,h			;5ada
	ld h,a			;5adb
	exx			;5adc
	djnz L_5AC4		;5add
	ret			;5adf
L_5AE0:
	call bancos_14_15		;5ae0   ; con 14-15, los objetos de 0xE900 en el bufer (p00:5AE9)
	call L_5AE9		;5ae3
	jp bancos_1_2_3		;5ae6   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5AE9:
	ld ix,0e900h		;5ae9   ; las 8 fichas de 0xE900 (0x10 bytes); 0xF000 = 0
	ld b,008h		;5aed
L_5AEF:
	xor a			;5aef   ; 0xF000 = 0 y cada ficha con algo dentro
	ld (0f000h),a		;5af0
	ld a,(ix+000h)		;5af3   ; lee el tipo de la ficha (0: libre)
	or a			;5af6
	call nz,L_5B02		;5af7
	ld de,00010h		;5afa   ; la ficha siguiente (0x10 bytes)
	add ix,de		;5afd
	djnz L_5AEF		;5aff
	ret			;5b01
L_5B02:
	cp 009h		;5b02   ; segun el tipo (IX+00): 9 nada; 2, 4, 6-8 p00:5BA3; 0xD p00:5DD2; 0xE p00:5E50
	ret z			;5b04   ; el 9: nada
	cp 002h		;5b05
	jr z,L_5B31		;5b07   ; 2 y 4: p00:5BA3
	cp 004h		;5b09
	jr z,L_5B31		;5b0b
	cp 005h		;5b0d   ; tipos 5 y 0xB: p00:5B43
	jr z,L_5B43		;5b0f
	cp 00bh		;5b11
	jr z,L_5B43		;5b13   ; el 0x0B
	cp 00ch		;5b15   ; tipo 0xC: p00:5B50
	jr z,L_5B50		;5b17
	cp 00dh		;5b19   ; el 0x0D: p00:5DD2
	jr z,L_5B37		;5b1b
	cp 00eh		;5b1d   ; el 0x0E: p00:5E50
	jr z,L_5B3D		;5b1f
	sub 006h		;5b21   ; los de tipo 10 llaman antes a p00:5C97; los demas sin IX+06 no se pintan
	cp 003h		;5b23   ; 6 a 8: p00:5BA3
	jr c,L_5B31		;5b25
	cp 004h		;5b27   ; el 0x0A: antes p00:5C97
	call z,L_5C97		;5b29
	ld a,(ix+006h)		;5b2c   ; sin x (IX+06), nada
	or a			;5b2f
	ret z			;5b30
L_5B31:
	push bc			;5b31
	call L_5BA3		;5b32   ; su dibujo (p00:5BA3)
	pop bc			;5b35
	ret			;5b36
L_5B37:
	push bc			;5b37
	call L_5DD2		;5b38   ; p00:5DD2
	pop bc			;5b3b
	ret			;5b3c
L_5B3D:
	push bc			;5b3d
	call L_5E50		;5b3e   ; p00:5E50
	pop bc			;5b41
	ret			;5b42
L_5B43:
	ld a,(ix+006h)		;5b43   ; tipos 5 y 0xB: con IX+06, o sin el bit 7 de 0xE242
	or a			;5b46
	jr nz,L_5B31		;5b47   ; con x, se pinta
L_5B49:
	ld a,(0e242h)		;5b49   ; sin x: solo sin el bit 7 de 0xE242
	rla			;5b4c
	jr nc,L_5B31		;5b4d
	ret			;5b4f
L_5B50:
	ld a,001h		;5b50   ; tipo 0xC: 0xF000 = 1 y el dibujo 0x1F
	ld (0f000h),a		;5b52
	ld a,(ix+006h)		;5b55   ; sin x: p00:5B49
	or a			;5b58
	jr z,L_5B49		;5b59
	push bc			;5b5b
	ld a,01fh		;5b5c   ; el dibujo 0x1F (p00:5BB3)
	call L_5BB3		;5b5e
	pop bc			;5b61
	ret			;5b62
L_5B63:
	call bancos_14_15		;5b63   ; con 14-15, los objetos otra vez con 0xF000 = 0xFF (p00:5B6C)
	call L_5B6C		;5b66
	jp bancos_1_2_3		;5b69   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5B6C:
	ld ix,0e900h		;5b6c   ; apunta a las 8 fichas de 0x10 bytes que se pintan en el escenario
	ld b,008h		;5b70   ; B = 8
	ld a,0ffh		;5b72   ; 0xF000 = 0xFF: pintar
	ld (0f000h),a		;5b74
L_5B77:
	ld a,(ix+000h)		;5b77   ; cada ficha con algo dentro
	or a			;5b7a
	call nz,L_5B86		;5b7b   ; con algo dentro, p00:5B86
	ld de,00010h		;5b7e   ; 0x10 bytes
	add ix,de		;5b81
	djnz L_5B77		;5b83
	ret			;5b85
L_5B86:
	cp 009h		;5b86   ; tipos 6, 0xD y 0xE con su rutina; el 0xA llama antes a p00:5C97
	ret z			;5b88
	cp 006h		;5b89   ; tipo 6: p00:5C70
	jp z,L_5C70		;5b8b
	cp 00dh		;5b8e   ; el 0x0D: p00:5D1F
	jp z,L_5D1F		;5b90
	cp 00eh		;5b93   ; el 0x0E: p00:5D25
	jp z,L_5D25		;5b95
	cp 00ah		;5b98   ; el 0x0A: antes p00:5C97
	call z,L_5C97		;5b9a
	push bc			;5b9d
	call L_5BA3		;5b9e   ; su dibujo (p00:5BA3)
	pop bc			;5ba1
	ret			;5ba2
L_5BA3:
	ld a,(ix+000h)		;5ba3   ; tipo 2: p00:5BEB; tipo 8: p00:5C1E; los demas, su dibujo IX+07
	cp 002h		;5ba6
	jp z,L_5BEB		;5ba8   ; el 2: p00:5BEB
	cp 008h		;5bab
	jp z,L_5C1E		;5bad   ; el 8: p00:5C1E
	ld a,(ix+007h)		;5bb0   ; A = su dibujo (IX+07)
L_5BB3:
	ld hl,0b3edh		;5bb3   ; DE = el dibujo A (palabra 0xB3ED + 2 x A); B, C = ancho y alto (IX+09/0A)
	call palabra_de_hl		;5bb6   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld b,(ix+009h)		;5bb9   ; B = el ancho, C = el alto
	ld c,(ix+00ah)		;5bbc
	ld l,(ix+004h)		;5bbf   ; HL = la posicion (IX+04, IX+06)
	ld h,(ix+006h)		;5bc2
	ld a,(0f000h)		;5bc5   ; con 0xF000 = 0, p00:5D01
	or a			;5bc8
	jp z,L_5D01		;5bc9
	ld a,(ix+006h)		;5bcc   ; por debajo de 0xB8, p01:66C3
	cp 0b8h		;5bcf
	jp nc,066c3h		;5bd1   ; de 0xB8 en adelante, recortado (p01:66C3)
	call L_5168		;5bd4   ; HL = su sitio en el bufer de 0xED00
	ex de,hl			;5bd7   ; DE = su sitio
	ld a,c			;5bd8   ; A = las filas
L_5BD9:
	push de			;5bd9   ; copia el dibujo fila a fila (0x20 por fila)
	ld c,(ix+009h)		;5bda   ; el ancho
	ld b,000h		;5bdd
	ldir		;5bdf
	pop de			;5be1
	ld c,020h		;5be2   ; la fila siguiente del escenario
	ex de,hl			;5be4
	add hl,bc			;5be5
	ex de,hl			;5be6
	dec a			;5be7   ; las filas
	jr nz,L_5BD9		;5be8
	ret			;5bea
L_5BEB:
	ld l,(ix+004h)		;5beb   ; tipo 2: un rectangulo de IX+09 x IX+0A con un solo caracter
	ld h,(ix+006h)		;5bee
	ld b,(ix+009h)		;5bf1   ; B = el ancho, C = el alto
	ld c,(ix+00ah)		;5bf4
	call L_5168		;5bf7   ; HL = su sitio en el bufer
	ld a,(0f000h)		;5bfa   ; sin 0xF000 = 0xFF (al borrar), el caracter 0
	inc a			;5bfd
	ld a,000h		;5bfe
	jr nz,L_5C0D		;5c00
	ld a,(0e203h)		;5c02   ; si no, IX+07 o IX+07 + 1 segun el bit 1 de la cuenta de cuadros
	rra			;5c05   ; con el bit 1 de la cuenta
	rra			;5c06
	ld a,(ix+007h)		;5c07
	jr nc,L_5C0D		;5c0a
	inc a			;5c0c   ; + 1
L_5C0D:
	ld b,(ix+009h)		;5c0d   ; llena la fila y pasa a la siguiente
	push hl			;5c10
L_5C11:
	ld (hl),a			;5c11   ; B veces el mismo caracter en la fila
	inc hl			;5c12
	djnz L_5C11		;5c13
	pop hl			;5c15
	ld de,00020h		;5c16   ; + 0x20
	add hl,de			;5c19
	dec c			;5c1a   ; C filas
	jr nz,L_5C0D		;5c1b
	ret			;5c1d
L_5C1E:
	ld l,(ix+004h)		;5c1e   ; tipo 8: una linea de IX+0A caracteres en la direccion IX+0B (1, 2 o 3)
	ld h,(ix+006h)		;5c21   ; H = la x
	ld a,(ix+00bh)		;5c24   ; con la direccion 2, empieza a la derecha: la x + 8 x (largo - 1)
	cp 002h		;5c27
	jr nz,L_5C34		;5c29
	ld a,(ix+00ah)		;5c2b   ; (el largo - 1) x 8
	dec a			;5c2e
	add a,a			;5c2f
	add a,a			;5c30
	add a,a			;5c31
	add a,h			;5c32
	ld h,a			;5c33
L_5C34:
	call L_5168		;5c34
	ld a,(0f000h)		;5c37   ; con 0xF000 = 0xFF, IX+07; al borrar, el caracter 0
	inc a			;5c3a
	ld c,(ix+007h)		;5c3b   ; C = el caracter IX+07
	jr z,L_5C42		;5c3e
	ld c,000h		;5c40
L_5C42:
	ld b,(ix+00ah)		;5c42   ; B = el largo
	ld a,(ix+00bh)		;5c45   ; el paso: +1 (direccion 1), +0x1F (2) o +0x21 (3)
	ld de,00001h		;5c48
	dec a			;5c4b   ; la direccion 1: + 1
	jr z,L_5C57		;5c4c
	ld de,0001fh		;5c4e
	dec a			;5c51   ; la 2: + 0x1F
	jr z,L_5C57		;5c52
	ld de,00021h		;5c54   ; la 3: + 0x21
L_5C57:
	call L_5C5E		;5c57
	add hl,de			;5c5a   ; el siguiente
	djnz L_5C57		;5c5b
	ret			;5c5d
L_5C5E:
	ld (hl),c			;5c5e   ; el caracter y, en diagonal, el de al lado (uno menos)
	ld a,(ix+00bh)		;5c5f   ; con la direccion 1, solo ese
	dec a			;5c62
	ret z			;5c63
	inc hl			;5c64
	ld a,c			;5c65
	and a			;5c66
	jr z,L_5C6A		;5c67
	dec c			;5c69
L_5C6A:
	ld (hl),c			;5c6a   ; el caracter de al lado, uno menos (sin bajar de 0)
	dec hl			;5c6b
	and a			;5c6c
	ret z			;5c6d
	inc c			;5c6e
	ret			;5c6f
L_5C70:
	push bc			;5c70   ; tipo 6: una columna de IX+0A: 0x9A arriba, 0x9B en medio y 0x9C abajo
	ld b,(ix+00ah)		;5c71   ; B = el alto
	ld l,(ix+004h)		;5c74
	ld h,(ix+006h)		;5c77
	call L_5168		;5c7a   ; su sitio (p00:5168)
	ld (hl),09ah		;5c7d   ; 0x9A arriba
	ld de,00020h		;5c7f
	add hl,de			;5c82
	ld a,b			;5c83   ; alto - 2 de 0x9B
	sub 002h		;5c84
	ld b,a			;5c86
	call nz,L_5C8E		;5c87
	ld (hl),09ch		;5c8a   ; y 0x9C abajo
	pop bc			;5c8c
	ret			;5c8d
L_5C8E:
	ld (hl),09bh		;5c8e
	ld de,00020h		;5c90
	add hl,de			;5c93
	djnz L_5C8E		;5c94
	ret			;5c96
L_5C97:
	push bc			;5c97   ; las 4 piezas de 0xE3EB por la tabla de 0x5CE1
	ld b,004h		;5c98   ; B = 4
	ld hl,0e3ebh		;5c9a   ; 0xE3EB
	call L_5CA2		;5c9d
	pop bc			;5ca0
	ret			;5ca1
L_5CA2:
	push bc			;5ca2   ; cada una: la cifra baja de su byte elige 4 bytes de 0x5CE1
	push hl			;5ca3
	ld a,(hl)			;5ca4
	and 00fh		;5ca5
	ld hl,05ce1h		;5ca7
	add a,a			;5caa
	add a,a			;5cab
	call hl_mas_a		;5cac   ; hl_mas_a: HL = HL + A
	push hl			;5caf
	ld c,000h		;5cb0   ; dos dibujos: uno a la altura 0 y otro a 0x60
	call L_5CC3		;5cb2
	pop hl			;5cb5
	inc hl			;5cb6
	inc hl			;5cb7
	ld c,060h		;5cb8   ; C = 0x60
	call L_5CC3		;5cba
	pop hl			;5cbd
	inc hl			;5cbe   ; la siguiente
	pop bc			;5cbf
	djnz L_5CA2		;5cc0
	ret			;5cc2
L_5CC3:
	ld a,(hl)			;5cc3   ; el dibujo A (palabra 0xB3ED + 2 x A) en la posicion IX+06 + el byte de detras
	push hl			;5cc4
	ld hl,0b3edh		;5cc5
	call palabra_de_hl		;5cc8   ; palabra_de_hl: DE = la palabra HL + 2 x A
	pop hl			;5ccb
	inc hl			;5ccc
	ld a,(hl)			;5ccd
	add a,(ix+006h)		;5cce   ; + IX+06 (la x); si se sale, nada
	ret c			;5cd1
	ld h,a			;5cd2   ; H = esa x, L = C
	ld l,c			;5cd3
	ld bc,0010ch		;5cd4   ; BC = 0x010C; p01:66C3 con 0xF000 = 0xFF, p01:66A8 si no
	ld a,(0f000h)		;5cd7
	inc a			;5cda
	jp z,066c3h		;5cdb   ; con 0xFF, lo copia (p01:66C3)
	jp 066a8h		;5cde   ; si no, lo borra (p01:66A8)

; ----------------------------------------------------------------------
; DATOS resto_5CE1: lo apuntan con el banco puesto p00:5CA7 (0x5CE1); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:5CA7 (32 bytes)
;   0x5ce1..0x5d01  (32 bytes)
DATA_resto_5CE1:
	defb 01ch,008h,024h,008h,01ah,008h,01ch,008h,023h,018h,023h,020h,021h,018h,021h,020h	; 5ce1  ..$.....#.# !.!
	defb 024h,020h,021h,028h,01bh,020h,023h,028h,021h,038h,022h,038h,023h,038h,020h,038h	; 5cf1  $ !(. #(!8"8#8 8

; ======================================================================
; CODIGO 0x5d01..0x5d6f  (110 bytes)
; ======================================================================


L_5D01:
	ld a,(ix+006h)		;5d01   ; borra el objeto: por debajo de 0xB8, p01:66A8
	cp 0b8h		;5d04
	jp nc,066a8h		;5d06   ; de 0xB8 en adelante, recortado (p01:66A8)
	call L_5168		;5d09   ; su sitio
L_5D0C:
	ld b,(ix+009h)		;5d0c   ; IX+09 caracteres a 0 por fila, IX+0A filas
	push hl			;5d0f
	xor a			;5d10   ; 0
L_5D11:
	ld (hl),a			;5d11
	inc hl			;5d12
	djnz L_5D11		;5d13
	pop hl			;5d15
	ld a,020h		;5d16   ; + 0x20
	call hl_mas_a		;5d18   ; hl_mas_a: HL = HL + A
	dec c			;5d1b   ; C filas
	jr nz,L_5D0C		;5d1c
	ret			;5d1e
L_5D1F:
	push bc			;5d1f
	call L_5D83		;5d20   ; p00:5D83
	pop bc			;5d23
	ret			;5d24
L_5D25:
	push bc			;5d25
	call L_5E38		;5d26   ; p00:5E38
	pop bc			;5d29
	ret			;5d2a
L_5D2B:
	ld (ix+00dh),0ffh		;5d2b   ; IX+0D = 0xFF, IX+0C = 4 y la y de 0xE387
	ld (ix+00ch),004h		;5d2f   ; IX+0C = 4
	ld a,(0e387h)		;5d33   ; la y de 0xE387
	ld (ix+004h),a		;5d36
	ret			;5d39
L_5D3A:
	ld a,(ix+001h)		;5d3a   ; segun IX+01: con 0 la x (IX+06) baja 8 cada cuadro y IX+0C crece, hasta x = 0x40
	dec a			;5d3d
	jr z,L_5D5B		;5d3e   ; 1: p00:5D5B
	dec a			;5d40
	jr z,L_5D66		;5d41   ; 2: p00:5D66
	ld a,(0e387h)		;5d43   ; la y de 0xE387 e IX+0C + 1
	ld (ix+004h),a		;5d46
	inc (ix+00ch)		;5d49   ; IX+0C + 1
	ld a,(ix+006h)		;5d4c   ; x - 8
	sub 008h		;5d4f
	ld (ix+006h),a		;5d51
	cp 041h		;5d54   ; hasta 0x41
	ret nc			;5d56
L_5D57:
	inc (ix+001h)		;5d57   ; IX+01 + 1
	ret			;5d5a
L_5D5B:
	ld a,(ix+006h)		;5d5b   ; 1: la x baja 8 hasta 0
	sub 008h		;5d5e
	ld (ix+006h),a		;5d60   ; a 0, el paso siguiente
	ret nz			;5d63
	jr L_5D57		;5d64
L_5D66:
	dec (ix+00ch)		;5d66   ; 2: IX+0C baja y al llegar a 0 la ficha se libera
	ret nz			;5d69
	ld (ix+000h),000h		;5d6a   ; se libera
	ret			;5d6e

; ----------------------------------------------------------------------
; DATOS resto_5D6F: lo apuntan con el banco puesto p00:5DA1 (0x5D6F), p00:5DBC
;   (0x5D7F); el tamano es lo que hay hasta lo siguiente, no sale de
;   recorrerlo; lo leen p00:5DA1, p00:5DBC (20 bytes)
;   0x5d6f..0x5d83  (20 bytes)
DATA_resto_5D6F:
	defb 076h,077h,078h,079h,07ah,07bh,07ch,07dh,084h,085h,086h,087h,080h,081h,082h,083h	; 5d6f  vwxyz{|}........
	defb 07eh,07fh,089h,088h	; 5d7f

; ======================================================================
; CODIGO 0x5d83..0x6000  (637 bytes)
; ======================================================================


L_5D83:
	ld l,(ix+004h)		;5d83   ; la columna de caracteres de 0x5D7F de IX+0C de alto
	ld h,(ix+006h)		;5d86   ; L = la y, H = la x
	call L_5168		;5d89
	ld a,(ix+001h)		;5d8c   ; con IX+01, p00:5DB6
	or a			;5d8f
	jr nz,L_5DB6		;5d90
	ld b,(ix+00ch)		;5d92   ; B = IX+0C
	call L_5DB9		;5d95
	ld l,(ix+004h)		;5d98   ; y con IX+01 = 0, los 4 x 4 de 0x5D6F en x = 0xD0
	ld h,0d0h		;5d9b   ; x = 0xD0
	call L_5168		;5d9d
	ex de,hl			;5da0
	ld hl,05d6fh		;5da1   ; HL = 0x5D6F
	exx			;5da4
	ld b,004h		;5da5   ; 4 filas de 4
L_5DA7:
	exx			;5da7
	ld bc,00004h		;5da8
	ldir		;5dab
	ld a,01ch		;5dad
	call de_mas_a		;5daf   ; de_mas_a: DE = DE + A
	exx			;5db2
	djnz L_5DA7		;5db3   ; las 4
	ret			;5db5
L_5DB6:
	ld b,(ix+00ch)		;5db6
L_5DB9:
	ld c,004h		;5db9   ; 4 filas, cada una de un caracter de 0x5D7F repetido B veces
	ex de,hl			;5dbb
	ld hl,05d7fh		;5dbc   ; HL = 0x5D7F
L_5DBF:
	push de			;5dbf
	push bc			;5dc0
	ld a,(hl)			;5dc1   ; su caracter
L_5DC2:
	ld (de),a			;5dc2
	inc de			;5dc3
	djnz L_5DC2		;5dc4   ; B veces
	inc hl			;5dc6
	pop bc			;5dc7
	pop de			;5dc8
	ld a,020h		;5dc9   ; la fila siguiente del escenario (0x20)
	call de_mas_a		;5dcb   ; de_mas_a: DE = DE + A
	dec c			;5dce   ; las 4
	jr nz,L_5DBF		;5dcf
	ret			;5dd1
L_5DD2:
	ld l,(ix+004h)		;5dd2   ; 0x80 bytes del escenario (4 filas) a 0 desde x = 0 a la altura IX+04
	ld h,000h		;5dd5   ; x = 0
	call L_5168		;5dd7
	ld d,h			;5dda   ; DE = HL + 1
	ld e,l			;5ddb
	inc de			;5ddc
	ld bc,0007fh		;5ddd   ; 0x80 bytes
	ld (hl),000h		;5de0
	ldir		;5de2
	ret			;5de4
L_5DE5:
	ld (ix+00dh),0ffh		;5de5   ; IX+0D = 0xFF, IX+0C = 2
	ld (ix+00ch),002h		;5de9   ; IX+0C = 2
L_5DED:
	ld a,(ix+00bh)		;5ded   ; la y = 0xE387 + 16 x IX+0B
	add a,a			;5df0   ; x 16
	add a,a			;5df1
	add a,a			;5df2
	add a,a			;5df3
	ld b,a			;5df4
	ld a,(0e387h)		;5df5   ; + 0xE387
	add a,b			;5df8
	ld (ix+004h),a		;5df9
	ret			;5dfc
L_5DFD:
	ld a,(ix+001h)		;5dfd   ; segun IX+01: con 0 la x baja 16 cada cuadro e IX+0C + 2, hasta x = 0x90
	dec a			;5e00
	jr z,L_5E22		;5e01   ; 1: p00:5E22
	dec a			;5e03
	jr z,L_5E2C		;5e04   ; 2: p00:5E2C
	call L_5DED		;5e06   ; la y de 0xE387 + 16 x IX+0B
	inc (ix+00ch)		;5e09   ; IX+0C + 2
	inc (ix+00ch)		;5e0c
	call L_5E19		;5e0f   ; x - 0x10
	cp 091h		;5e12   ; hasta 0x91
	ret nc			;5e14
L_5E15:
	inc (ix+001h)		;5e15   ; IX+01 + 1
	ret			;5e18
L_5E19:
	ld a,(ix+006h)		;5e19   ; x - 0x10; acarreo al pasar de 0
	sub 010h		;5e1c
	ld (ix+006h),a		;5e1e
	ret			;5e21
L_5E22:
	call L_5E19		;5e22   ; 1: la x baja hasta 0
	ret nc			;5e25
	ld (ix+006h),000h		;5e26   ; x = 0
	jr L_5E15		;5e2a
L_5E2C:
	dec (ix+00ch)		;5e2c   ; 2: IX+0C baja de 2 en 2 y la ficha se libera
	dec (ix+00ch)		;5e2f
	ret nz			;5e32
	ld (ix+000h),000h		;5e33   ; se libera
	ret			;5e37
L_5E38:
	ld l,(ix+004h)		;5e38   ; una fila de IX+0C caracteres 0x74/0x75 (cambia cada cuadro)
	ld h,(ix+006h)		;5e3b
	call L_5168		;5e3e
	ld a,(0e203h)		;5e41   ; lee la cuenta de cuadros del juego
	and 001h		;5e44   ; 0x74 o 0x75
	add a,074h		;5e46
	ld b,(ix+00ch)		;5e48   ; B = IX+0C
L_5E4B:
	ld (hl),a			;5e4b
	inc hl			;5e4c
	djnz L_5E4B		;5e4d
	ret			;5e4f
L_5E50:
	ld l,(ix+004h)		;5e50   ; una fila del escenario (0x20 bytes) a 0 desde x = 0 a la altura IX+04
	ld h,000h		;5e53   ; x = 0
	call L_5168		;5e55
	ld d,h			;5e58
	ld e,l			;5e59
	inc de			;5e5a
	ld bc,0001fh		;5e5b   ; 0x20 bytes
	ld (hl),000h		;5e5e
	ldir		;5e60
	ret			;5e62
L_5E63:
	ld de,00010h		;5e63   ; las 9 fichas de 0xE800 a los sprites de 0xEB58
	exx			;5e66
	ld de,0eb58h		;5e67   ; DE = 0xEB58
	ld b,009h		;5e6a   ; B = 9
	ld ix,0e800h		;5e6c   ; apunta a los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)
L_5E70:
	ld a,(ix+000h)		;5e70   ; vacia: 0xE0 (fuera); con el bit 7, se deja como esta
	and a			;5e73
	jr z,L_5E94		;5e74   ; libre: fuera
	jp m,L_5E97		;5e76   ; con el bit 7, se deja
	ld a,(ix+004h)		;5e79   ; [y][x][dibujo][color] de IX+04, IX+06, IX+0B, IX+0C
	ld (de),a			;5e7c
	inc e			;5e7d
	ld a,(ix+006h)		;5e7e   ; la x
	ld (de),a			;5e81
	inc e			;5e82
	ld a,(ix+00bh)		;5e83   ; el dibujo IX+0B
	ld (de),a			;5e86
	inc e			;5e87
	ld a,(ix+00ch)		;5e88   ; el color IX+0C
	ld (de),a			;5e8b
	inc e			;5e8c
L_5E8D:
	exx			;5e8d
	add ix,de		;5e8e   ; la siguiente (0x10 bytes)
	exx			;5e90
	djnz L_5E70		;5e91
	ret			;5e93
L_5E94:
	ld a,0e0h		;5e94   ; y = 0xE0
	ld (de),a			;5e96
L_5E97:
	inc e			;5e97   ; 4 bytes mas alla
	inc e			;5e98
	inc e			;5e99
	inc e			;5e9a
	jp L_5E8D		;5e9b
L_5E9E:
	call bancos_14_15		;5e9e   ; bancos_14_15: pone los bancos 14-15 en 0x8000-0xA000 (y su copia en 0xF0F1-3)
	call L_5EA7		;5ea1
	jp bancos_1_2_3		;5ea4   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
L_5EA7:
	ld de,0eb28h		;5ea7   ; las 12 fichas de 0xE500 a los sprites de 0xEB28 (todos fuera antes)
	ld b,00ch		;5eaa   ; B = 12
	ld a,0e0h		;5eac   ; y = 0xE0 en los 12
L_5EAE:
	ld (de),a			;5eae
	inc e			;5eaf
	inc e			;5eb0
	inc e			;5eb1
	inc e			;5eb2
	djnz L_5EAE		;5eb3
	ld ix,0e500h		;5eb5   ; apunta a los enemigos: 12 fichas de 0x40 bytes (p02:8B28 los crea)
	ld de,0eb28h		;5eb9   ; DE = 0xEB28
	ld b,00ch		;5ebc   ; B = 12
L_5EBE:
	push bc			;5ebe
	bit 7,(ix+00bh)		;5ebf   ; solo las que llevan el bit 7 de IX+0B
	jr z,L_5ED0		;5ec3
	ld a,(ix+00bh)		;5ec5   ; con el bit 0, en el escenario (p00:5EF0); sin el, un sprite
	rra			;5ec8
	jr nc,L_5ED9		;5ec9   ; sin el bit 0: un sprite (p00:5ED9)
	exx			;5ecb
	call L_5EF0		;5ecc   ; en el escenario (p00:5EF0)
	exx			;5ecf
L_5ED0:
	ld bc,00040h		;5ed0   ; la siguiente (0x40 bytes)
	add ix,bc		;5ed3
	pop bc			;5ed5
	djnz L_5EBE		;5ed6
	ret			;5ed8
L_5ED9:
	ld a,(ix+004h)		;5ed9   ; [y][x][dibujo][color] de IX+04, IX+06, IX+1C, IX+1D
	ld (de),a			;5edc
	inc e			;5edd
	ld a,(ix+006h)		;5ede   ; la x
	ld (de),a			;5ee1
	inc e			;5ee2
	ld a,(ix+01ch)		;5ee3   ; el dibujo IX+1C
	ld (de),a			;5ee6
	inc e			;5ee7
	ld a,(ix+01dh)		;5ee8   ; el color IX+1D
	ld (de),a			;5eeb
	inc e			;5eec
	jp L_5ED0		;5eed   ; la ficha siguiente
L_5EF0:
	ld a,(ix+004h)		;5ef0   ; fuera de la pantalla (y >= 0xB8 o x >= 0xF8) no se pinta
	ld l,a			;5ef3   ; L = la y
	cp 0b8h		;5ef4
	ret nc			;5ef6
	ld a,(ix+006h)		;5ef7
	ld h,a			;5efa   ; H = la x
	cp 0f8h		;5efb
	ret nc			;5efd
	call L_5168		;5efe   ; su sitio (p00:5168)
	ex de,hl			;5f01
	push de			;5f02
	ld hl,0b72fh		;5f03   ; el dibujo IX+1C de la tabla de 0xB72F: 2 x 2 caracteres
	ld a,(ix+01ch)		;5f06
	call palabra_de_hl		;5f09   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ex de,hl			;5f0c
	ld bc,00202h		;5f0d   ; BC = 0x0202: 2 x 2
	pop de			;5f10
	xor a			;5f11   ; recortado por la izquierda si la x no llega a 2 columnas
	sub (ix+006h)		;5f12   ; 0 - x
	jr nz,L_5F19		;5f15   ; con x = 0, 0xF8
	ld a,0f8h		;5f17
L_5F19:
	rra			;5f19   ; C = las columnas que caben (x / 8), hasta 2
	rra			;5f1a
	rra			;5f1b
	and 01fh		;5f1c
	cp c			;5f1e   ; como mucho C
	jr nc,L_5F22		;5f1f
	ld c,a			;5f21
L_5F22:
	push bc			;5f22   ; cada fila: C caracteres y la siguiente, 0x20 mas alla
	ld a,c			;5f23
	ld b,000h		;5f24   ; C caracteres
	ldir		;5f26
	sub 002h		;5f28   ; si se recorto, el dibujo salta lo que no se pinta
	jr z,L_5F33		;5f2a
	neg		;5f2c   ; lo que no cabe
	add a,l			;5f2e
	ld l,a			;5f2f
	jr nc,L_5F33		;5f30
	inc h			;5f32
L_5F33:
	pop bc			;5f33   ; DE = la fila siguiente del escenario
	ld a,020h		;5f34   ; 0x20 - C
	sub c			;5f36
	add a,e			;5f37
	ld e,a			;5f38
	jr nc,L_5F3C		;5f39
	inc d			;5f3b
L_5F3C:
	djnz L_5F22		;5f3c   ; las 2 filas
	ret			;5f3e
L_5F3F:
	call L_5F5B		;5f3f   ; todas las fichas que ya tocan por el scroll (p00:5F5B), una tras otra
	jr z,L_5F3F		;5f42   ; creada: la siguiente
	ret c			;5f44   ; aun no llega: para
	ld hl,0e8e7h		;5f45   ; pasada: la salta (0xE8E7 + 1)
	inc (hl)			;5f48
	jr L_5F3F		;5f49
L_5F4B:
	ld a,(0e320h)		;5f4b   ; con 0xE320, lo mismo con 0xF004 = 0xF8
	and a			;5f4e
	ret z			;5f4f   ; sin scroll, nada
	ld a,0f8h		;5f50   ; 0xF004 = 0xF8 (la x)
	ld (0f004h),a		;5f52
L_5F55:
	call L_5F5B		;5f55   ; cada una que toca
	jr z,L_5F55		;5f58
	ret			;5f5a
L_5F5B:
	call bancos_14_15		;5f5b   ; con 14-15, la ficha 0xE8E7 de la lista de la fase (0xB7C3)
	ld a,(0e8e7h)		;5f5e
	ld de,0b7c3h		;5f61   ; 0xB7C3
	call L_457F		;5f64   ; p00:457F
	call bancos_1_2_3		;5f67   ; bancos_1_2_3: pone los bancos 1-2-3 (y su copia en 0xF0F1-3)
	ret nz			;5f6a   ; no ha llegado su posicion: NZ
	ld hl,0e8e7h		;5f6b   ; llega: 0xE8E7 + 1 y p01:6B66
	inc (hl)			;5f6e
	ex af,af'			;5f6f
	call 06b66h		;5f70   ; p01:6B66: con acarreo, nada
	ret nc			;5f73
	ex af,af'			;5f74
	ld b,c			;5f75   ; el dato: los 5 bits bajos x 8 son la y, los dos altos el tipo
	ld a,c			;5f76
	and 01fh		;5f77   ; & 0x1F
	add a,a			;5f79   ; x 8
	add a,a			;5f7a
	add a,a			;5f7b
	ld e,a			;5f7c
	ld a,(0f004h)		;5f7d   ; D = 0xF004
	ld d,a			;5f80
	ld a,c			;5f81
	rlca			;5f82   ; los bits 6-7: C
	rlca			;5f83
	and 003h		;5f84
	ld c,a			;5f86
	ld a,002h		;5f87   ; y p02:8B28 con A = 2: crea lo que toca
	call 08b28h		;5f89
	xor a			;5f8c   ; Z
	ret			;5f8d
L_5F8E:
	ld (ix+028h),000h		;5f8e   ; IX+28 = 0, p01:6020 y la cuenta de IX+0E
	call 06020h		;5f92   ; p01:6020
	sra a		;5f95   ; / 2
	ld c,a			;5f97
	ld a,(0e8e7h)		;5f98   ; 0xE8E7 & 3
	and 003h		;5f9b
	add a,c			;5f9d
	ld (ix+00eh),a		;5f9e   ; IX+0E = A
	ld c,(ix+00fh)		;5fa1   ; IX+29 = 0, 1, 2 o 3 segun los bits 5 y 6-7 de IX+0F
	ld b,000h		;5fa4
	bit 5,c		;5fa6   ; con el bit 5, B = 2
	jr z,L_5FAC		;5fa8
	ld b,002h		;5faa
L_5FAC:
	ld a,c			;5fac
	and 0c0h		;5fad   ; sin los bits 6-7, B + 1
	jr nz,L_5FB2		;5faf
	inc b			;5fb1
L_5FB2:
	ld a,b			;5fb2
	ld (ix+029h),a		;5fb3   ; IX+29 = B
	ld (ix+010h),00bh		;5fb6   ; IX+10 = 0x0B y el dibujo
	ld c,000h		;5fba   ; C = 0
	jr L_5FDC		;5fbc
L_5FBE:
	ld e,(ix+004h)		;5fbe   ; la direccion hacia el jugador (p02:8FAB) en 0xE8DA
	ld d,(ix+006h)		;5fc1   ; E = la y, D = la x
	call 08fabh		;5fc4   ; p02:8FAB
	ld a,(0e8dah)		;5fc7   ; lee la direccion hacia el jugador (0-0xFF)
	cp 080h		;5fca   ; de 0x80 en adelante, en positivo
	jr c,L_5FD0		;5fcc
	neg		;5fce
L_5FD0:
	ld c,002h		;5fd0   ; C = 2 si |0xE8DA| < 0x30, 1 si < 0x50 y 0 si no: el dibujo segun la direccion
	sub 030h		;5fd2   ; - 0x30
	jr c,L_5FDC		;5fd4
	dec c			;5fd6
	sub 020h		;5fd7   ; - 0x20
	jr c,L_5FDC		;5fd9
	dec c			;5fdb
L_5FDC:
	ld hl,06089h		;5fdc   ; IX+1C = el byte 0x6089 + IX+29, + C
	ld a,(ix+029h)		;5fdf
	call hl_mas_a		;5fe2   ; hl_mas_a: HL = HL + A
	ld a,(hl)			;5fe5
	add a,c			;5fe6
	ld (ix+01ch),a		;5fe7
	ret			;5fea
L_5FEB:
	dec (ix+00eh)		;5feb   ; cada 4 cuadros de IX+0E vuelve a calcular el dibujo (p00:5FBE)
	ld a,(ix+00eh)		;5fee
	and 003h		;5ff1
	ret nz			;5ff3
	call L_5FBE		;5ff4   ; p00:5FBE
	ld a,(0e8dah)		;5ff7   ; lee la direccion hacia el jugador (0-0xFF)
	bit 1,(ix+029h)		;5ffa
	jr nz,$+9		;5ffe
