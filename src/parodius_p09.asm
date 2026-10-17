; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 09 (se ejecuta en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS dibujos_A000: 0x68 bytes que p00:5708 copia a la VRAM (0x2008, 0x2808
;   y 0x3008) con LDIRVM; p00:56BE copia los 0x50 primeros a 0x3190; lo leen
;   p00:570B, p00:56BE (104 bytes)
;   0xa000..0xa068  (104 bytes)
DATA_dibujos_A000:
	defb 000h,01ch,022h,063h,063h,063h,022h,01ch	; a000  .."ccc".
	defb 000h,018h,038h,018h,018h,018h,018h,07eh	; a008  ..8....~
	defb 000h,03eh,063h,003h,00eh,03ch,070h,07fh	; a010  .>c..<p.
	defb 000h,03eh,063h,003h,00eh,003h,063h,03eh	; a018  .>c...c>
	defb 000h,00eh,01eh,036h,066h,066h,07fh,006h	; a020  ...6ff..
	defb 000h,07fh,060h,07eh,063h,003h,063h,03eh	; a028  ..`~c.c>
	defb 000h,03eh,063h,060h,07eh,063h,063h,03eh	; a030  .>c`~cc>
	defb 000h,07fh,063h,006h,00ch,018h,018h,018h	; a038  ..c.....
	defb 000h,03eh,063h,063h,03eh,063h,063h,03eh	; a040  .>cc>cc>
	defb 000h,03eh,063h,063h,03fh,003h,063h,03eh	; a048  .>cc?.c>
	defb 03ch,042h,099h,0a1h,0a1h,099h,042h,03ch	; a050  <B....B<
	defb 0c0h,060h,078h,07eh,0bfh,0bfh,07fh,0f0h	; a058  .`x~....
	defb 000h,000h,000h,000h,0e0h,0feh,080h,000h	; a060  ........

; ----------------------------------------------------------------------
; DATOS letras_A068: 23 caracteres de 8 bytes (p00:56D7: 0xA068 + 8 x n, n de
;   las listas de p00:56E7 y 56EB, que llegan al 22); se solapan 3 bloques:
;   (dibujos_A070 A070-A148) (ventana_A140 A140-A1E8); lo leen p00:56D7,
;   p00:571B, p00:54A6, p00:54C7 (384 bytes)
;   0xa068..0xa1e8  (384 bytes)
DATA_letras_A068:
	defb 000h,000h,000h,000h,07eh,000h,000h,000h	; a068  ....~...
	defb 000h,01ch,036h,063h,063h,07fh,063h,063h	; a070  ..6cc.cc
	defb 000h,07eh,063h,063h,07eh,063h,063h,07eh	; a078  .~cc~cc~
	defb 000h,03eh,063h,060h,060h,060h,063h,03eh	; a080  .>c```c>
	defb 000h,07ch,066h,063h,063h,063h,066h,07ch	; a088  .|fcccf|
	defb 000h,07fh,060h,060h,07eh,060h,060h,07fh	; a090  ..``~``.
	defb 000h,07fh,060h,060h,07eh,060h,060h,060h	; a098  ..``~```
	defb 000h,03eh,063h,060h,067h,063h,063h,03fh	; a0a0  .>c`gcc?
	defb 000h,063h,063h,063h,07fh,063h,063h,063h	; a0a8  .ccc.ccc
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; a0b0  .<.....<
	defb 000h,01fh,006h,006h,006h,006h,066h,03ch	; a0b8  ......f<
	defb 000h,063h,066h,06ch,078h,07ch,06eh,067h	; a0c0  .cflx|ng
	defb 000h,060h,060h,060h,060h,060h,060h,07fh	; a0c8  .``````.
	defb 000h,063h,077h,07fh,07fh,06bh,063h,063h	; a0d0  .cw..kcc
	defb 000h,063h,073h,07bh,07fh,06fh,067h,063h	; a0d8  .cs{.ogc
	defb 000h,03eh,063h,063h,063h,063h,063h,03eh	; a0e0  .>ccccc>
	defb 000h,07eh,063h,063h,063h,07eh,060h,060h	; a0e8  .~ccc~``
	defb 000h,03eh,063h,063h,063h,06fh,066h,03dh	; a0f0  .>cccof=
	defb 000h,07eh,063h,063h,062h,07ch,066h,063h	; a0f8  .~ccb|fc
	defb 000h,03eh,063h,060h,03eh,003h,063h,03eh	; a100  .>c`>.c>
	defb 000h,07eh,018h,018h,018h,018h,018h,018h	; a108  .~......
	defb 000h,063h,063h,063h,063h,063h,063h,03eh	; a110  .cccccc>
	defb 000h,063h,063h,063h,063h,036h,01ch,008h	; a118  .cccc6..
	defb 000h,063h,063h,06bh,06bh,07fh,077h,022h	; a120  .cckk.w"
	defb 000h,063h,076h,03ch,01ch,01eh,037h,063h	; a128  .cv<..7c
	defb 000h,066h,066h,07eh,03ch,018h,018h,018h	; a130  .ff~<...
	defb 000h,07fh,007h,00eh,01ch,038h,070h,07fh	; a138  .....8p.
	defb 0ceh,0cfh,0d0h,0d1h,000h,000h,000h,000h	; a140  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a148  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a150  ........
	defb 0e8h,0e7h,0e6h,0e5h,0d2h,0d3h,0d4h,0d5h	; a158  ........
	defb 094h,094h,094h,094h,094h,094h,094h,0d6h	; a160  ........
	defb 0d7h,0d8h,0efh,0eeh,0edh,094h,094h,094h	; a168  ........
	defb 094h,094h,094h,094h,0ech,0ebh,0eah,0e9h	; a170  ........
	defb 000h,0d9h,095h,096h,097h,0a9h,0aah,0aah	; a178  ........
	defb 0abh,0ach,0adh,0aeh,0afh,0b0h,0b1h,0b2h	; a180  ........
	defb 0b3h,0b4h,0b5h,0b0h,0aah,0aah,0b6h,098h	; a188  ........
	defb 099h,09ah,0f0h,000h,000h,000h,0dah,0dbh	; a190  ........
	defb 0dch,0ddh,09bh,0b7h,0b8h,0b9h,0bah,0bbh	; a198  ........
	defb 0bch,0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h	; a1a0  ........
	defb 0c4h,09ch,0f4h,0f3h,0f2h,0f1h,000h,000h	; a1a8  ........
	defb 000h,000h,000h,0deh,0dfh,0e0h,09dh,0cbh	; a1b0  ........
	defb 0e2h,0cch,0cch,0c5h,0c5h,0c6h,0c7h,0c8h	; a1b8  ........
	defb 0c9h,0cdh,0e4h,0cah,0e3h,09eh,0f7h,0f6h	; a1c0  ........
	defb 0f5h,000h,000h,000h,000h,000h,000h,000h	; a1c8  ........
	defb 000h,0e1h,09fh,09fh,09fh,09fh,09fh,09fh	; a1d0  ........
	defb 09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh	; a1d8  ........
	defb 09fh,09fh,0f8h,000h,000h,000h,000h,000h	; a1e0  ........

; ----------------------------------------------------------------------
; DATOS rachas_A1E8: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 147, ficha 0 de la lista de caracteres 0x5494 (p00:4925); lo leen
;   p00:5485 (450 bytes)
;   0xa1e8..0xa3aa  (450 bytes)
DATA_rachas_A1E8:
	defb 088h,000h,01ch,022h,049h,051h,049h,022h,01ch,00ah,0ffh,086h,07fh,0bfh,0dfh,0e7h	; a1e8  ..."IQI"........
	defb 0f8h,03fh,008h,0ffh,091h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh,00fh,000h,001h,003h	; a1f8  .?..............
	defb 007h,00fh,01fh,03fh,070h,082h,003h,0eeh,004h,0ffh,088h,0efh,04fh,0aeh,0edh,0fbh	; a208  ...?p.......O...
	defb 0e7h,01fh,0fch,008h,0ffh,008h,03fh,008h,0ffh,008h,03fh,008h,0ffh,003h,000h,082h	; a218  ......?...?.....
	defb 032h,04ch,004h,000h,089h,03fh,021h,061h,0dbh,00eh,00eh,038h,000h,07fh,005h,001h	; a228  2L...?!a...8....
	defb 0bbh,07fh,000h,042h,05fh,042h,042h,04eh,053h,02eh,004h,054h,05fh,0f5h,055h,056h	; a238  ...B_BBNS..T_.UV
	defb 070h,08fh,005h,0ffh,044h,055h,0eeh,044h,06eh,095h,000h,008h,07eh,010h,076h,038h	; a248  p...DU.Dn...~.v8
	defb 040h,03eh,008h,02fh,0f9h,029h,0bah,06ah,076h,0adh,000h,03eh,000h,07eh,001h,001h	; a258  @>./.).jv..>.~..
	defb 002h,01ch,000h,000h,03fh,01fh,00fh,007h,000h,080h,000h,000h,004h,0ffh,004h,000h	; a268  ....?...........
	defb 004h,0ffh,084h,043h,0c7h,000h,000h,004h,0cfh,084h,0c1h,0c3h,000h,000h,004h,0ffh	; a278  ...C............
	defb 002h,00fh,002h,000h,004h,03fh,084h,004h,00ch,000h,000h,004h,0fch,084h,03ch,07ch	; a288  .....?........<|
	defb 000h,000h,004h,0ffh,084h,010h,030h,000h,000h,004h,0f3h,002h,0f0h,002h,000h,004h	; a298  ......0.........
	defb 0ffh,08ch,043h,0c3h,000h,000h,0c1h,0c3h,0c7h,0cfh,0c1h,0c3h,000h,000h,004h,03ch	; a2a8  ..C............<
	defb 084h,004h,00ch,000h,000h,006h,03ch,002h,000h,087h,0ffh,0feh,0fch,0f8h,000h,000h	; a2b8  ......<.........
	defb 001h,007h,003h,083h,0cfh,0dfh,0feh,005h,0c0h,081h,087h,008h,00fh,004h,0ffh,003h	; a2c8  ................
	defb 00fh,083h,01ch,03dh,03fh,005h,03ch,083h,0f8h,0f0h,0e0h,005h,03ch,081h,070h,007h	; a2d8  ...=?.<.....<.p.
	defb 0f0h,081h,0f1h,007h,0f3h,008h,0c3h,081h,0c7h,007h,0cfh,081h,01ch,00fh,03ch,081h	; a2e8  ..............<.
	defb 070h,004h,0ffh,004h,000h,007h,0f0h,005h,03ch,003h,000h,081h,0f0h,004h,0ffh,003h	; a2f8  p.......<.......
	defb 000h,005h,0f3h,003h,000h,081h,0c3h,003h,0ffh,081h,0feh,003h,000h,002h,0cfh,083h	; a308  ................
	defb 08fh,00fh,00fh,004h,000h,004h,0ffh,003h,000h,005h,003h,003h,000h,005h,00fh,003h	; a318  ................
	defb 000h,081h,03ch,004h,03fh,007h,000h,083h,001h,003h,007h,004h,000h,085h,080h,0a0h	; a328  ..<.?...........
	defb 0bch,0bfh,01fh,006h,000h,082h,0c0h,0ffh,007h,000h,084h,0e0h,003h,001h,001h,005h	; a338  ................
	defb 000h,08bh,0a3h,0dch,0dfh,0efh,077h,077h,03bh,03dh,0ffh,03fh,0c0h,007h,0ffh,082h	; a348  ......ww.=.?....
	defb 01fh,0e0h,004h,0ffh,095h,080h,0f0h,0fch,0feh,00dh,0f0h,0fdh,0ffh,000h,00fh,0ffh	; a358  ................
	defb 0ffh,0f0h,00fh,0ffh,0ffh,03fh,0ffh,0ffh,0c0h,03fh,003h,0ffh,08ah,01dh,01eh,00fh	; a368  .....?...?......
	defb 007h,003h,001h,000h,000h,00fh,003h,006h,000h,088h,0dfh,09fh,06fh,06fh,077h,03bh	; a378  ............oow.
	defb 01ch,00fh,00fh,0ffh,083h,00fh,007h,001h,006h,000h,088h,0efh,0d7h,037h,037h,03bh	; a388  .............77.
	defb 01ch,00fh,007h,005h,0ffh,08bh,080h,000h,0bfh,05fh,0efh,073h,03ch,01fh,00fh,003h	; a398  ........._.s<...
	defb 000h,000h	; a3a8

; ----------------------------------------------------------------------
; DATOS rachas_A3AA: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 147, ficha 0 de la lista de caracteres 0x5494 (p00:4925); lo leen
;   p00:5485 (222 bytes)
;   0xa3aa..0xa488  (222 bytes)
DATA_rachas_A3AA:
	defb 008h,0f0h,003h,040h,09ch,000h,040h,0c0h,040h,0c0h,040h,0c0h,040h,0c0h,050h,0c0h	; a3aa  ...@..@.@.@.@.P.
	defb 050h,0c0h,040h,0c0h,040h,0c0h,050h,0c0h,050h,000h,040h,0c0h,040h,0c0h,050h,0c0h	; a3ba  P.@.@.P.P.@.@.P.
	defb 050h,003h,0c0h,0beh,040h,0c0h,050h,0c0h,050h,0c0h,040h,0c0h,040h,0c0h,050h,0c0h	; a3ca  P...@.P.P.@.@.P.
	defb 050h,000h,040h,0c0h,040h,0c0h,050h,0c0h,050h,0c0h,050h,0c0h,070h,0c0h,070h,020h	; a3da  P.@.@.P.P.P.p.p
	defb 070h,020h,050h,0c0h,070h,0c0h,070h,020h,070h,020h,070h,020h,070h,030h,070h,030h	; a3ea  p P.p.p p p p0p0
	defb 070h,030h,070h,020h,070h,030h,070h,030h,070h,030h,070h,0b0h,0f0h,000h,050h,040h	; a3fa  p0p p0p0p0p...P@
	defb 040h,000h,048h,0a0h,007h,060h,081h,0c0h,07fh,060h,07fh,060h,022h,060h,021h,040h	; a40a  @.H..`...`.`"`!@
	defb 081h,0c0h,007h,040h,087h,0c0h,040h,0c0h,040h,0c0h,040h,0c0h,003h,040h,085h,0c0h	; a41a  ...@..@.@.@..@..
	defb 040h,0c0h,040h,0c0h,003h,040h,085h,0c0h,040h,0c0h,040h,0c0h,005h,040h,083h,0c0h	; a42a  @.@..@..@.@..@..
	defb 040h,0c0h,005h,040h,083h,0c0h,040h,0c0h,005h,040h,088h,0c0h,040h,0c0h,040h,0c0h	; a43a  @..@..@..@..@.@.
	defb 040h,0c0h,050h,003h,0c0h,081h,050h,007h,0c0h,099h,050h,0c0h,070h,0c0h,070h,020h	; a44a  @.P...P...P.p.p
	defb 070h,020h,050h,0c0h,070h,0c0h,070h,020h,070h,000h,050h,0c0h,070h,0c0h,070h,020h	; a45a  p P.p.p p.P.p.p
	defb 070h,020h,070h,007h,020h,095h,070h,020h,070h,030h,070h,030h,070h,030h,070h,020h	; a46a  p p. .p p0p0p0p
	defb 070h,030h,070h,0a3h,030h,030h,070h,0b0h,0f0h,050h,050h,003h,040h,000h	; a47a  p0p.00p..PP.@.

; ----------------------------------------------------------------------
; DATOS personaje9_A488: 2 punteros del personaje 0 (0xE24E): rachas a los
;   tres tercios en 0x20D8 y 0x00D8 (p00:4648: 0xA488 + 4 x personaje); lo
;   leen p00:464C (4 bytes)
;   0xa488..0xa48c  (4 bytes)
DATA_personaje9_A488:
	defw 0a498h,0a4f4h	; a488  -> DATA_rachas_A498 DATA_rachas_A4F4

; ----------------------------------------------------------------------
; DATOS personaje9_A48C: 2 punteros del personaje 1 (0xE24E): rachas a los
;   tres tercios en 0x20D8 y 0x00D8 (p00:4648: 0xA488 + 4 x personaje); lo
;   leen p00:464C (4 bytes)
;   0xa48c..0xa490  (4 bytes)
DATA_personaje9_A48C:
	defw 0a4afh,0a505h	; a48c  -> DATA_rachas_A4AF DATA_rachas_A505

; ----------------------------------------------------------------------
; DATOS personaje9_A490: 2 punteros del personaje 2 (0xE24E): rachas a los
;   tres tercios en 0x20D8 y 0x00D8 (p00:4648: 0xA488 + 4 x personaje); lo
;   leen p00:464C (4 bytes)
;   0xa490..0xa494  (4 bytes)
DATA_personaje9_A490:
	defw 0a4c6h,0a519h	; a490  -> DATA_rachas_A4C6 DATA_rachas_A519

; ----------------------------------------------------------------------
; DATOS personaje9_A494: 2 punteros del personaje 3 (0xE24E): rachas a los
;   tres tercios en 0x20D8 y 0x00D8 (p00:4648: 0xA488 + 4 x personaje); lo
;   leen p00:464C (4 bytes)
;   0xa494..0xa498  (4 bytes)
DATA_personaje9_A494:
	defw 0a4ddh,0a52ah	; a494  -> DATA_rachas_A4DD DATA_rachas_A52A

; ----------------------------------------------------------------------
; DATOS rachas_A498: rachas (p00:4F7F) a los tres tercios desde 0x20D8
;   (p00:4F4E), personaje 0; lo leen p00:4653 (23 bytes)
;   0xa498..0xa4af  (23 bytes)
DATA_rachas_A498:
	defb 083h,00ch,0beh,00ch,007h,000h,083h,00ch,0beh,00ch,006h,000h,083h,00ch,0beh,00ch	; a498  ................
	defb 007h,000h,083h,00ch,0beh,00ch,000h	; a4a8

; ----------------------------------------------------------------------
; DATOS rachas_A4AF: rachas (p00:4F7F) a los tres tercios desde 0x20D8
;   (p00:4F4E), personaje 1; lo leen p00:4653 (23 bytes)
;   0xa4af..0xa4c6  (23 bytes)
DATA_rachas_A4AF:
	defb 083h,09ch,0fah,09ch,007h,000h,083h,09ch,0fah,09ch,006h,000h,083h,09ch,0fah,09ch	; a4af  ................
	defb 007h,000h,083h,09ch,0fah,09ch,000h	; a4bf

; ----------------------------------------------------------------------
; DATOS rachas_A4C6: rachas (p00:4F7F) a los tres tercios desde 0x20D8
;   (p00:4F4E), personaje 2; lo leen p00:4653 (23 bytes)
;   0xa4c6..0xa4dd  (23 bytes)
DATA_rachas_A4C6:
	defb 083h,0cch,0eeh,066h,007h,000h,083h,0cch,0eeh,066h,006h,000h,083h,0cch,0eeh,066h	; a4c6  ...f.....f.....f
	defb 007h,000h,083h,0cch,0eeh,066h,000h	; a4d6

; ----------------------------------------------------------------------
; DATOS rachas_A4DD: rachas (p00:4F7F) a los tres tercios desde 0x20D8
;   (p00:4F4E), personaje 3; lo leen p00:4653 (23 bytes)
;   0xa4dd..0xa4f4  (23 bytes)
DATA_rachas_A4DD:
	defb 083h,020h,0eeh,020h,007h,000h,083h,020h,0eeh,020h,006h,000h,083h,020h,0eeh,020h	; a4dd  . . ... . ... .
	defb 007h,000h,083h,020h,0eeh,020h,000h	; a4ed

; ----------------------------------------------------------------------
; DATOS rachas_A4F4: rachas (p00:4F7F) a los tres tercios desde 0x00D8
;   (p00:4F4E), personaje 0; lo leen p00:4653 (17 bytes)
;   0xa4f4..0xa505  (17 bytes)
DATA_rachas_A4F4:
	defb 081h,050h,009h,040h,081h,050h,008h,040h,081h,050h,009h,040h,083h,050h,040h,040h	; a4f4  .P.@.P.@.P.@.P@@
	defb 000h	; a504

; ----------------------------------------------------------------------
; DATOS rachas_A505: rachas (p00:4F7F) a los tres tercios desde 0x00D8
;   (p00:4F4E), personaje 1; lo leen p00:4653 (20 bytes)
;   0xa505..0xa519  (20 bytes)
DATA_rachas_A505:
	defb 082h,090h,080h,008h,060h,082h,090h,080h,007h,060h,082h,090h,080h,008h,060h,083h	; a505  ....`....`....`.
	defb 090h,080h,060h,000h	; a515

; ----------------------------------------------------------------------
; DATOS rachas_A519: rachas (p00:4F7F) a los tres tercios desde 0x00D8
;   (p00:4F4E), personaje 2; lo leen p00:4653 (17 bytes)
;   0xa519..0xa52a  (17 bytes)
DATA_rachas_A519:
	defb 081h,0f0h,009h,0a0h,081h,0f0h,008h,0a0h,081h,0f0h,009h,0a0h,083h,0f0h,0a0h,0a0h	; a519  ................
	defb 000h	; a529

; ----------------------------------------------------------------------
; DATOS rachas_A52A: rachas (p00:4F7F) a los tres tercios desde 0x00D8
;   (p00:4F4E), personaje 3; lo leen p00:4653 (17 bytes)
;   0xa52a..0xa53b  (17 bytes)
DATA_rachas_A52A:
	defb 081h,0f0h,009h,0e0h,081h,0f0h,008h,0e0h,081h,0f0h,009h,0e0h,083h,0f0h,0e0h,0e0h	; a52a  ................
	defb 000h	; a53a

; ----------------------------------------------------------------------
; DATOS tabla_A53B: 4 punteros, uno por personaje (0xE24E de 0 a 3): rachas a
;   los dibujos de sprite desde 0x18E0 (p00:4664); lo leen p00:4667 (8 bytes)
;   0xa53b..0xa543  (8 bytes)
DATA_tabla_A53B:
	defw 0a543h,0a56ah,0a589h,0a5b6h	; a53b  -> DATA_rachas_A543 DATA_rachas_A56A DATA_rachas_A589 DATA_rachas_A5B6

; ----------------------------------------------------------------------
; DATOS rachas_A543: rachas (p00:4F7F) a los dibujos de sprite desde 0x18E0,
;   personaje 0; lo leen p00:466D (39 bytes)
;   0xa543..0xa56a  (39 bytes)
DATA_rachas_A543:
	defb 08ah,0eeh,0e4h,0eeh,011h,01fh,000h,015h,0e5h,009h,032h,006h,000h,003h,0e0h,00eh	; a543  ..........2.....
	defb 000h,08ah,0eeh,0e4h,0eeh,011h,01fh,000h,015h,014h,012h,009h,006h,000h,003h,0e0h	; a553  ................
	defb 004h,000h,081h,0c0h,007h,000h,000h	; a563

; ----------------------------------------------------------------------
; DATOS rachas_A56A: rachas (p00:4F7F) a los dibujos de sprite desde 0x18E0,
;   personaje 1; lo leen p00:466D (31 bytes)
;   0xa56a..0xa589  (31 bytes)
DATA_rachas_A56A:
	defb 08ah,000h,010h,020h,018h,060h,01ch,0feh,038h,0c6h,0f7h,00fh,000h,081h,080h,006h	; a56a  ... .`..8.......
	defb 000h,08ah,010h,020h,018h,060h,01ch,0feh,010h,010h,038h,03eh,016h,000h,000h	; a57a  ... .`....8>...

; ----------------------------------------------------------------------
; DATOS rachas_A589: rachas (p00:4F7F) a los dibujos de sprite desde 0x18E0,
;   personaje 2; lo leen p00:466D (45 bytes)
;   0xa589..0xa5b6  (45 bytes)
DATA_rachas_A589:
	defb 08ah,00ch,07fh,080h,06dh,0deh,07fh,008h,008h,01ch,01fh,007h,000h,085h,080h,040h	; a589  ....m..........@
	defb 080h,0c0h,080h,00bh,000h,089h,00ch,07fh,080h,06dh,0deh,07fh,034h,0c6h,0f7h,008h	; a599  .........m..4...
	defb 000h,088h,080h,040h,080h,0c0h,080h,000h,000h,080h,006h,000h,000h	; a5a9  ...@.........

; ----------------------------------------------------------------------
; DATOS rachas_A5B6: rachas (p00:4F7F) a los dibujos de sprite desde 0x18E0,
;   personaje 3; lo leen p00:466D (40 bytes)
;   0xa5b6..0xa5de  (40 bytes)
DATA_rachas_A5B6:
	defb 089h,0a0h,051h,03fh,051h,0a0h,010h,010h,038h,03eh,008h,000h,083h,080h,0e0h,080h	; a5b6  ..Q?Q...8>......
	defb 00dh,000h,088h,0a0h,051h,03fh,051h,088h,034h,0c6h,0f7h,009h,000h,083h,080h,0e0h	; a5c6  ....Q?Q.4.......
	defb 080h,003h,000h,081h,080h,007h,000h,000h	; a5d6  ........

; ----------------------------------------------------------------------
; DATOS resto_A5DE: lo apuntan con el banco puesto p00:595B (0xA95D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:595B (897 bytes)
;   0xa5de..0xa95f  (897 bytes)
DATA_resto_A5DE:
	defb 003h,050h,010h,003h,050h,038h,003h,052h,010h,003h,052h,038h,003h,054h,010h,003h	; a5de  .P..P8.R..R8.T..
	defb 054h,038h,003h,056h,010h,003h,056h,038h,003h,056h,050h,00bh,064h,050h,00bh,064h	; a5ee  T8.V..V8.VP.dP.d
	defb 060h,002h,06ch,070h,003h,070h,080h,003h,070h,070h,003h,072h,080h,003h,072h,070h	; a5fe  `.lp.p..pp.r..rp
	defb 00bh,07ah,030h,00bh,07ah,040h,003h,090h,040h,003h,092h,040h,003h,094h,040h,003h	; a60e  .z0.z@..@..@..@.
	defb 096h,040h,00bh,09ch,040h,00bh,09eh,040h,001h,0a6h,0a0h,003h,0a6h,028h,003h,0a6h	; a61e  .@..@..@.....(..
	defb 068h,003h,0a9h,008h,003h,0a9h,030h,003h,0a9h,048h,003h,0a9h,068h,003h,0a9h,088h	; a62e  h.....0..H..h...
	defb 003h,0b6h,070h,003h,0b6h,080h,003h,0b8h,0a0h,003h,0bah,0a0h,003h,0bch,0a0h,003h	; a63e  ..p.............
	defb 0beh,0a0h,003h,0c0h,0a0h,003h,0c0h,0a0h,00ch,0c4h,060h,003h,0d0h,040h,003h,0d2h	; a64e  ..........`..@..
	defb 040h,003h,0d4h,040h,003h,0d6h,040h,00bh,0e2h,020h,00bh,0e6h,020h,003h,0e6h,090h	; a65e  @..@..@.. .. ...
	defb 00bh,0e8h,020h,003h,0eah,0a0h,00dh,0ech,028h,003h,0ech,090h,003h,0eeh,0a0h,003h	; a66e  .. .....(.......
	defb 0f2h,098h,003h,0f4h,0a0h,003h,0f6h,0a0h,003h,0fch,088h,003h,0feh,088h,003h,006h	; a67e  ................
	defb 071h,003h,006h,061h,003h,008h,071h,003h,008h,061h,003h,010h,021h,003h,010h,011h	; a68e  q..a..q..a..!...
	defb 003h,012h,021h,003h,012h,011h,003h,014h,021h,003h,014h,011h,002h,016h,041h,002h	; a69e  ..!.....!.....A.
	defb 016h,051h,00ch,01ah,061h,0ffh,0ffh,0ffh,003h,028h,030h,001h,02ah,048h,003h,02ah	; a6ae  .Q..a....(0.*H.*
	defb 020h,003h,02ch,010h,003h,034h,018h,002h,04dh,030h,003h,04eh,010h,003h,052h,010h	; a6be   .,..4..M0.N..R.
	defb 003h,054h,080h,003h,056h,010h,003h,056h,078h,003h,05ah,080h,003h,05ch,078h,003h	; a6ce  .T..V..Vx.Z..\x.
	defb 064h,010h,003h,066h,010h,009h,06ch,050h,003h,06ch,000h,003h,06eh,010h,002h,070h	; a6de  d..f..lP.l..n..p
	defb 080h,002h,072h,080h,002h,074h,080h,003h,084h,078h,003h,086h,078h,003h,086h,068h	; a6ee  ..r..t...x..x..h
	defb 003h,088h,078h,003h,088h,068h,003h,08ah,078h,003h,08ah,068h,003h,08ch,068h,003h	; a6fe  ..x..h..x..h..h.
	defb 08ch,058h,003h,08eh,058h,003h,08eh,048h,003h,090h,048h,003h,090h,038h,003h,092h	; a70e  .X..X..H..H..8..
	defb 038h,003h,092h,028h,003h,094h,038h,003h,094h,028h,003h,096h,018h,003h,098h,018h	; a71e  8..(..8..(......
	defb 003h,0abh,030h,00ah,0adh,048h,003h,0adh,020h,003h,0afh,010h,004h,0b0h,090h,004h	; a72e  ..0..H.. .......
	defb 0b0h,080h,004h,0b2h,090h,004h,0b2h,080h,003h,0c4h,000h,003h,0c6h,000h,003h,0c8h	; a73e  ................
	defb 000h,003h,0cah,000h,003h,0cch,008h,003h,0ceh,008h,003h,0d0h,008h,003h,0d2h,008h	; a74e  ................
	defb 003h,0d4h,010h,003h,0d6h,010h,003h,0d8h,010h,002h,0dah,010h,001h,0deh,000h,00bh	; a75e  ................
	defb 0e4h,050h,00bh,0e4h,060h,00bh,0e4h,070h,00bh,0e4h,080h,00ah,0f2h,088h,003h,0f4h	; a76e  .P..`..p........
	defb 028h,003h,0f6h,028h,003h,0fah,028h,003h,006h,051h,003h,008h,041h,003h,00ah,031h	; a77e  (..(..(..Q..A..1
	defb 003h,00ch,021h,003h,00dh,011h,003h,00fh,001h,003h,014h,071h,003h,016h,091h,003h	; a78e  ..!........q....
	defb 018h,091h,003h,01dh,089h,00ch,036h,041h,00ah,03ah,039h,001h,046h,001h,003h,04ah	; a79e  ......6A.:9.F..J
	defb 011h,003h,04ch,021h,003h,04eh,031h,003h,050h,041h,003h,052h,051h,002h,054h,061h	; a7ae  ..L!.N1.PA.RQ.Ta
	defb 002h,056h,061h,002h,058h,061h,003h,060h,061h,003h,062h,091h,003h,062h,041h,003h	; a7be  .Va.Xa.`a.b..bA.
	defb 06ch,031h,003h,06eh,031h,003h,070h,021h,003h,072h,021h,003h,074h,011h,00ch,076h	; a7ce  l1.n1.p!.r!.t..v
	defb 059h,00bh,078h,041h,00bh,078h,051h,00bh,078h,061h,00bh,078h,071h,0ffh,0ffh,0ffh	; a7de  Y.xA.xQ.xa.xq...
	defb 003h,054h,050h,003h,054h,060h,003h,056h,050h,003h,056h,060h,003h,058h,050h,003h	; a7ee  .TP.T`.VP.V`.XP.
	defb 058h,060h,003h,05ah,050h,003h,05ah,060h,00bh,06ch,010h,00bh,06ch,090h,00bh,06eh	; a7fe  X`.ZP.Z`.l..l..n
	defb 010h,00bh,06eh,090h,00bh,070h,010h,00bh,070h,090h,00bh,072h,010h,00bh,072h,090h	; a80e  ..n..p..p..r..r.
	defb 00bh,074h,010h,00bh,074h,090h,001h,088h,040h,003h,094h,008h,003h,096h,008h,002h	; a81e  .t..t...@.......
	defb 096h,028h,003h,098h,090h,003h,098h,010h,003h,09ah,010h,003h,09ah,090h,003h,09ch	; a82e  .(..............
	defb 018h,003h,09ch,090h,003h,0ach,090h,003h,0aeh,010h,003h,0aeh,090h,003h,0b0h,010h	; a83e  ................
	defb 003h,0b0h,090h,003h,0b2h,020h,003h,0b2h,090h,003h,0b4h,020h,003h,0b4h,090h,003h	; a84e  ..... ..... ....
	defb 0b6h,020h,003h,0b6h,090h,00ah,0c8h,088h,003h,0cah,0a0h,003h,0cch,0a0h,003h,0ceh	; a85e  . ..............
	defb 0a0h,003h,0d0h,0a0h,003h,0d4h,070h,003h,0d6h,070h,003h,0d8h,020h,003h,0dah,010h	; a86e  ......p..p.. ...
	defb 003h,0dch,000h,003h,0deh,000h,003h,0e0h,000h,003h,0e2h,000h,009h,0fah,070h,003h	; a87e  ..............p.
	defb 006h,051h,003h,008h,031h,003h,008h,081h,003h,00ch,041h,003h,00eh,041h,003h,00eh	; a88e  .Q..1.....A..A..
	defb 071h,003h,012h,021h,003h,012h,071h,003h,012h,081h,003h,014h,059h,002h,016h,031h	; a89e  q..!..q.....Y..1
	defb 003h,018h,051h,003h,01ah,041h,00bh,02eh,051h,00bh,030h,041h,00bh,032h,031h,00bh	; a8ae  ..Q..A..Q.0A.21.
	defb 034h,021h,00bh,03ch,059h,00bh,03eh,059h,00bh,040h,059h,00bh,042h,059h,003h,04eh	; a8be  4!.<Y.>Y.@Y.BY.N
	defb 071h,003h,050h,081h,003h,052h,081h,003h,054h,091h,00dh,056h,069h,003h,056h,091h	; a8ce  q.P..R..T..Vi.V.
	defb 003h,058h,091h,00ch,05ah,069h,003h,05ah,091h,003h,060h,011h,003h,066h,031h,003h	; a8de  .X..Zi.Z..`..f1.
	defb 068h,011h,003h,06ah,021h,003h,06ah,059h,003h,06eh,059h,003h,070h,019h,003h,072h	; a8ee  h..j!.jY.nY.p..r
	defb 059h,003h,074h,019h,003h,076h,039h,003h,078h,019h,00ah,078h,079h,003h,07ah,069h	; a8fe  Y.t..v9.x..xy.zi
	defb 003h,07ch,031h,003h,07eh,071h,003h,08ah,089h,003h,08ch,079h,003h,08eh,069h,003h	; a90e  .|1.~q.....y..i.
	defb 090h,059h,002h,0a0h,0a1h,003h,0a0h,071h,002h,0a2h,0a1h,003h,0a2h,071h,003h,0a4h	; a91e  .Y.....q.....q..
	defb 071h,003h,0a6h,071h,003h,0a8h,071h,003h,0aah,071h,003h,0c6h,071h,003h,0c8h,071h	; a92e  q..q..q..q..q..q
	defb 003h,0c8h,029h,003h,0cah,071h,003h,0cah,039h,003h,0cch,071h,003h,0cch,049h,003h	; a93e  ..)..q..9..q..I.
	defb 0ceh,071h,003h,0ceh,061h,003h,0d0h,061h,003h,0d2h,061h,00ch,0deh,071h,0ffh,0ffh	; a94e  .q..a..a..a..q..
	defb 0ffh	; a95e

; ----------------------------------------------------------------------
; DATOS tabla_A95D: 5 punteros, de la fase 1 a la 5 (0xE241; p00:595B: 0xA95D
;   + 2 x fase; la demo solo pasa por esas, p00:5909); la palabra 0 es 0xFFFF
;   y la que seria la de la fase 6 ya es el principio de la lista de la 1; lo
;   leen p00:595E (10 bytes)
;   0xa95f..0xa969  (10 bytes)
DATA_tabla_A95D:
	defw 0a969h,0aa4ch,0ab7fh,0ac98h,0adcbh	; a95f

; ----------------------------------------------------------------------
; DATOS parejas_A969: los mandos de la demo de la fase 1: parejas
;   [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de
;   pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una
;   cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de
;   detras; lo leen p00:5966 (227 bytes)
;   0xa969..0xaa4c  (227 bytes)
DATA_parejas_A969:
	defb 00ah,000h	; a969
	defb 02dh,008h	; a96b
	defb 014h,00ah	; a96d
	defb 047h,000h	; a96f
	defb 016h,008h	; a971
	defb 001h,000h	; a973
	defb 001h,020h	; a975
	defb 003h,025h	; a977
	defb 02ah,005h	; a979
	defb 018h,000h	; a97b
	defb 00ch,008h	; a97d
	defb 001h,000h	; a97f
	defb 001h,002h	; a981
	defb 003h,026h	; a983
	defb 00dh,006h	; a985
	defb 008h,002h	; a987
	defb 00ch,006h	; a989
	defb 01ah,000h	; a98b
	defb 00ch,008h	; a98d
	defb 00ah,001h	; a98f
	defb 00ch,005h	; a991
	defb 00ah,001h	; a993
	defb 015h,000h	; a995
	defb 006h,008h	; a997
	defb 013h,000h	; a999
	defb 011h,008h	; a99b
	defb 001h,000h	; a99d
	defb 006h,002h	; a99f
	defb 008h,006h	; a9a1
	defb 031h,000h	; a9a3
	defb 007h,004h	; a9a5
	defb 02dh,000h	; a9a7
	defb 00dh,008h	; a9a9
	defb 003h,000h	; a9ab
	defb 007h,004h	; a9ad
	defb 005h,024h	; a9af
	defb 003h,004h	; a9b1
	defb 026h,000h	; a9b3
	defb 00dh,008h	; a9b5
	defb 00ch,000h	; a9b7
	defb 010h,002h	; a9b9
	defb 025h,000h	; a9bb
	defb 010h,008h	; a9bd
	defb 0b6h,000h	; a9bf
	defb 004h,020h	; a9c1
	defb 098h,000h	; a9c3
	defb 005h,004h	; a9c5
	defb 01ah,005h	; a9c7
	defb 005h,004h	; a9c9
	defb 00ah,000h	; a9cb
	defb 00ch,008h	; a9cd
	defb 003h,00ah	; a9cf
	defb 017h,002h	; a9d1
	defb 021h,000h	; a9d3
	defb 002h,001h	; a9d5
	defb 009h,000h	; a9d7
	defb 002h,005h	; a9d9
	defb 00fh,000h	; a9db
	defb 006h,002h	; a9dd
	defb 006h,000h	; a9df
	defb 00ch,008h	; a9e1
	defb 019h,000h	; a9e3
	defb 005h,001h	; a9e5
	defb 010h,000h	; a9e7
	defb 00fh,004h	; a9e9
	defb 003h,005h	; a9eb
	defb 003h,001h	; a9ed
	defb 009h,005h	; a9ef
	defb 002h,001h	; a9f1
	defb 002h,000h	; a9f3
	defb 009h,002h	; a9f5
	defb 002h,00ah	; a9f7
	defb 004h,008h	; a9f9
	defb 009h,000h	; a9fb
	defb 005h,00ah	; a9fd
	defb 006h,002h	; a9ff
	defb 002h,000h	; aa01
	defb 003h,005h	; aa03
	defb 004h,025h	; aa05
	defb 001h,021h	; aa07
	defb 01fh,001h	; aa09
	defb 02bh,000h	; aa0b
	defb 006h,002h	; aa0d
	defb 009h,006h	; aa0f
	defb 006h,002h	; aa11
	defb 004h,00ah	; aa13
	defb 009h,008h	; aa15
	defb 013h,000h	; aa17
	defb 006h,008h	; aa19
	defb 003h,00ah	; aa1b
	defb 00ah,002h	; aa1d
	defb 009h,000h	; aa1f
	defb 010h,001h	; aa21
	defb 001h,005h	; aa23
	defb 00ch,004h	; aa25
	defb 003h,005h	; aa27
	defb 003h,001h	; aa29
	defb 032h,000h	; aa2b
	defb 005h,002h	; aa2d
	defb 08eh,000h	; aa2f
	defb 015h,002h	; aa31
	defb 01eh,000h	; aa33
	defb 004h,008h	; aa35
	defb 001h,009h	; aa37
	defb 016h,001h	; aa39
	defb 002h,005h	; aa3b
	defb 006h,025h	; aa3d
	defb 007h,005h	; aa3f
	defb 001h,001h	; aa41
	defb 038h,000h	; aa43
	defb 018h,002h	; aa45
	defb 004h,00ah	; aa47
	defb 00bh,008h	; aa49
	defb 0ffh	; aa4b

; ----------------------------------------------------------------------
; DATOS parejas_AA4C: los mandos de la demo de la fase 2: parejas
;   [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de
;   pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una
;   cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de
;   detras; lo leen p00:5966 (307 bytes)
;   0xaa4c..0xab7f  (307 bytes)
DATA_parejas_AA4C:
	defb 026h,000h	; aa4c
	defb 024h,008h	; aa4e
	defb 084h,000h	; aa50
	defb 007h,008h	; aa52
	defb 003h,000h	; aa54
	defb 002h,024h	; aa56
	defb 002h,025h	; aa58
	defb 00ah,005h	; aa5a
	defb 002h,001h	; aa5c
	defb 028h,000h	; aa5e
	defb 00fh,002h	; aa60
	defb 026h,000h	; aa62
	defb 007h,001h	; aa64
	defb 008h,005h	; aa66
	defb 026h,000h	; aa68
	defb 00fh,002h	; aa6a
	defb 025h,000h	; aa6c
	defb 012h,001h	; aa6e
	defb 036h,000h	; aa70
	defb 00ah,002h	; aa72
	defb 003h,006h	; aa74
	defb 007h,000h	; aa76
	defb 001h,004h	; aa78
	defb 00eh,005h	; aa7a
	defb 011h,000h	; aa7c
	defb 001h,008h	; aa7e
	defb 002h,009h	; aa80
	defb 004h,008h	; aa82
	defb 003h,00ah	; aa84
	defb 00fh,002h	; aa86
	defb 00fh,000h	; aa88
	defb 006h,004h	; aa8a
	defb 004h,000h	; aa8c
	defb 009h,008h	; aa8e
	defb 007h,000h	; aa90
	defb 001h,002h	; aa92
	defb 005h,022h	; aa94
	defb 00ah,002h	; aa96
	defb 004h,00ah	; aa98
	defb 003h,008h	; aa9a
	defb 00ah,009h	; aa9c
	defb 004h,001h	; aa9e
	defb 00ch,000h	; aaa0
	defb 004h,004h	; aaa2
	defb 00dh,006h	; aaa4
	defb 001h,002h	; aaa6
	defb 017h,000h	; aaa8
	defb 008h,008h	; aaaa
	defb 006h,009h	; aaac
	defb 00bh,008h	; aaae
	defb 018h,000h	; aab0
	defb 004h,004h	; aab2
	defb 014h,005h	; aab4
	defb 017h,001h	; aab6
	defb 020h,000h	; aab8
	defb 00ah,004h	; aaba
	defb 018h,000h	; aabc
	defb 001h,008h	; aabe
	defb 015h,00ah	; aac0
	defb 002h,008h	; aac2
	defb 023h,000h	; aac4
	defb 007h,001h	; aac6
	defb 026h,000h	; aac8
	defb 00dh,001h	; aaca
	defb 09eh,000h	; aacc
	defb 007h,004h	; aace
	defb 003h,000h	; aad0
	defb 010h,002h	; aad2
	defb 01bh,000h	; aad4
	defb 015h,002h	; aad6
	defb 013h,000h	; aad8
	defb 00ch,008h	; aada
	defb 005h,001h	; aadc
	defb 008h,000h	; aade
	defb 004h,020h	; aae0
	defb 00ah,000h	; aae2
	defb 020h,004h	; aae4
	defb 006h,000h	; aae6
	defb 004h,002h	; aae8
	defb 01ah,000h	; aaea
	defb 005h,008h	; aaec
	defb 003h,009h	; aaee
	defb 002h,001h	; aaf0
	defb 008h,000h	; aaf2
	defb 010h,008h	; aaf4
	defb 015h,000h	; aaf6
	defb 00bh,002h	; aaf8
	defb 032h,000h	; aafa
	defb 009h,001h	; aafc
	defb 009h,000h	; aafe
	defb 010h,001h	; ab00
	defb 003h,000h	; ab02
	defb 013h,002h	; ab04
	defb 011h,000h	; ab06
	defb 003h,020h	; ab08
	defb 00eh,000h	; ab0a
	defb 00eh,004h	; ab0c
	defb 019h,000h	; ab0e
	defb 021h,008h	; ab10
	defb 001h,00ah	; ab12
	defb 006h,002h	; ab14
	defb 037h,000h	; ab16
	defb 009h,001h	; ab18
	defb 010h,005h	; ab1a
	defb 00eh,000h	; ab1c
	defb 019h,002h	; ab1e
	defb 018h,000h	; ab20
	defb 004h,002h	; ab22
	defb 00ah,000h	; ab24
	defb 006h,004h	; ab26
	defb 005h,000h	; ab28
	defb 009h,001h	; ab2a
	defb 00dh,000h	; ab2c
	defb 009h,002h	; ab2e
	defb 032h,000h	; ab30
	defb 011h,008h	; ab32
	defb 00ch,001h	; ab34
	defb 016h,000h	; ab36
	defb 00dh,004h	; ab38
	defb 004h,001h	; ab3a
	defb 006h,005h	; ab3c
	defb 001h,001h	; ab3e
	defb 047h,000h	; ab40
	defb 00dh,004h	; ab42
	defb 014h,000h	; ab44
	defb 00ah,001h	; ab46
	defb 00ah,000h	; ab48
	defb 021h,002h	; ab4a
	defb 032h,000h	; ab4c
	defb 018h,008h	; ab4e
	defb 005h,000h	; ab50
	defb 00dh,001h	; ab52
	defb 013h,000h	; ab54
	defb 002h,001h	; ab56
	defb 006h,000h	; ab58
	defb 016h,008h	; ab5a
	defb 003h,001h	; ab5c
	defb 003h,005h	; ab5e
	defb 004h,004h	; ab60
	defb 004h,024h	; ab62
	defb 010h,004h	; ab64
	defb 019h,000h	; ab66
	defb 005h,004h	; ab68
	defb 00bh,000h	; ab6a
	defb 00eh,004h	; ab6c
	defb 01fh,000h	; ab6e
	defb 00bh,008h	; ab70
	defb 003h,009h	; ab72
	defb 018h,001h	; ab74
	defb 02bh,000h	; ab76
	defb 017h,002h	; ab78
	defb 001h,000h	; ab7a
	defb 003h,020h	; ab7c
	defb 0ffh	; ab7e

; ----------------------------------------------------------------------
; DATOS parejas_AB7F: los mandos de la demo de la fase 3: parejas
;   [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de
;   pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una
;   cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de
;   detras; lo leen p00:5966 (281 bytes)
;   0xab7f..0xac98  (281 bytes)
DATA_parejas_AB7F:
	defb 024h,000h	; ab7f
	defb 02bh,008h	; ab81
	defb 057h,000h	; ab83
	defb 011h,008h	; ab85
	defb 002h,000h	; ab87
	defb 004h,020h	; ab89
	defb 001h,001h	; ab8b
	defb 00ah,005h	; ab8d
	defb 024h,000h	; ab8f
	defb 00dh,008h	; ab91
	defb 007h,000h	; ab93
	defb 011h,006h	; ab95
	defb 013h,000h	; ab97
	defb 013h,008h	; ab99
	defb 007h,000h	; ab9b
	defb 003h,020h	; ab9d
	defb 004h,000h	; ab9f
	defb 003h,001h	; aba1
	defb 00ch,005h	; aba3
	defb 001h,001h	; aba5
	defb 0fdh,000h	; aba7
	defb 005h,008h	; aba9
	defb 00eh,00ah	; abab
	defb 00ah,002h	; abad
	defb 001h,004h	; abaf
	defb 008h,005h	; abb1
	defb 00fh,000h	; abb3
	defb 001h,004h	; abb5
	defb 003h,005h	; abb7
	defb 00ah,001h	; abb9
	defb 004h,005h	; abbb
	defb 005h,004h	; abbd
	defb 009h,000h	; abbf
	defb 00ch,008h	; abc1
	defb 003h,000h	; abc3
	defb 01ah,002h	; abc5
	defb 00fh,000h	; abc7
	defb 00bh,004h	; abc9
	defb 001h,005h	; abcb
	defb 002h,001h	; abcd
	defb 002h,009h	; abcf
	defb 004h,008h	; abd1
	defb 004h,009h	; abd3
	defb 00dh,001h	; abd5
	defb 005h,005h	; abd7
	defb 005h,001h	; abd9
	defb 001h,000h	; abdb
	defb 001h,002h	; abdd
	defb 016h,006h	; abdf
	defb 003h,000h	; abe1
	defb 001h,002h	; abe3
	defb 002h,006h	; abe5
	defb 001h,002h	; abe7
	defb 001h,000h	; abe9
	defb 001h,008h	; abeb
	defb 005h,009h	; abed
	defb 001h,001h	; abef
	defb 005h,005h	; abf1
	defb 00ch,004h	; abf3
	defb 007h,000h	; abf5
	defb 004h,004h	; abf7
	defb 013h,000h	; abf9
	defb 001h,002h	; abfb
	defb 005h,006h	; abfd
	defb 009h,002h	; abff
	defb 002h,00ah	; ac01
	defb 004h,008h	; ac03
	defb 001h,028h	; ac05
	defb 004h,029h	; ac07
	defb 01fh,001h	; ac09
	defb 001h,000h	; ac0b
	defb 001h,004h	; ac0d
	defb 008h,006h	; ac0f
	defb 005h,002h	; ac11
	defb 007h,000h	; ac13
	defb 002h,002h	; ac15
	defb 008h,006h	; ac17
	defb 002h,002h	; ac19
	defb 00bh,000h	; ac1b
	defb 006h,008h	; ac1d
	defb 008h,009h	; ac1f
	defb 015h,008h	; ac21
	defb 004h,000h	; ac23
	defb 00ah,004h	; ac25
	defb 004h,005h	; ac27
	defb 003h,001h	; ac29
	defb 001h,000h	; ac2b
	defb 003h,004h	; ac2d
	defb 001h,006h	; ac2f
	defb 003h,002h	; ac31
	defb 002h,00ah	; ac33
	defb 00ch,008h	; ac35
	defb 00ah,009h	; ac37
	defb 008h,001h	; ac39
	defb 009h,000h	; ac3b
	defb 00ah,008h	; ac3d
	defb 00ch,000h	; ac3f
	defb 015h,004h	; ac41
	defb 050h,000h	; ac43
	defb 010h,008h	; ac45
	defb 012h,00ah	; ac47
	defb 008h,008h	; ac49
	defb 044h,000h	; ac4b
	defb 01bh,004h	; ac4d
	defb 00ah,000h	; ac4f
	defb 00bh,008h	; ac51
	defb 007h,000h	; ac53
	defb 005h,004h	; ac55
	defb 00fh,005h	; ac57
	defb 007h,001h	; ac59
	defb 006h,009h	; ac5b
	defb 001h,008h	; ac5d
	defb 011h,000h	; ac5f
	defb 004h,004h	; ac61
	defb 00ah,006h	; ac63
	defb 002h,002h	; ac65
	defb 00fh,000h	; ac67
	defb 006h,004h	; ac69
	defb 015h,000h	; ac6b
	defb 009h,001h	; ac6d
	defb 010h,000h	; ac6f
	defb 00bh,008h	; ac71
	defb 005h,000h	; ac73
	defb 009h,002h	; ac75
	defb 003h,020h	; ac77
	defb 042h,000h	; ac79
	defb 008h,001h	; ac7b
	defb 038h,000h	; ac7d
	defb 005h,00ah	; ac7f
	defb 02bh,000h	; ac81
	defb 013h,004h	; ac83
	defb 01eh,000h	; ac85
	defb 005h,004h	; ac87
	defb 037h,000h	; ac89
	defb 003h,004h	; ac8b
	defb 016h,000h	; ac8d
	defb 00bh,004h	; ac8f
	defb 009h,000h	; ac91
	defb 027h,008h	; ac93
	defb 014h,00ah	; ac95
	defb 0ffh	; ac97

; ----------------------------------------------------------------------
; DATOS parejas_AC98: los mandos de la demo de la fase 4: parejas
;   [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de
;   pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una
;   cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de
;   detras; lo leen p00:5966 (307 bytes)
;   0xac98..0xadcb  (307 bytes)
DATA_parejas_AC98:
	defb 016h,000h	; ac98
	defb 014h,008h	; ac9a
	defb 09ch,000h	; ac9c
	defb 013h,008h	; ac9e
	defb 004h,020h	; aca0
	defb 001h,000h	; aca2
	defb 005h,005h	; aca4
	defb 008h,001h	; aca6
	defb 01ch,000h	; aca8
	defb 00bh,008h	; acaa
	defb 003h,000h	; acac
	defb 001h,002h	; acae
	defb 009h,006h	; acb0
	defb 007h,002h	; acb2
	defb 010h,000h	; acb4
	defb 008h,004h	; acb6
	defb 00eh,000h	; acb8
	defb 00dh,008h	; acba
	defb 004h,001h	; acbc
	defb 00bh,005h	; acbe
	defb 001h,001h	; acc0
	defb 013h,000h	; acc2
	defb 009h,008h	; acc4
	defb 001h,00ah	; acc6
	defb 004h,002h	; acc8
	defb 004h,006h	; acca
	defb 007h,002h	; accc
	defb 013h,000h	; acce
	defb 004h,004h	; acd0
	defb 007h,005h	; acd2
	defb 004h,001h	; acd4
	defb 001h,009h	; acd6
	defb 00ah,008h	; acd8
	defb 00bh,00ah	; acda
	defb 001h,008h	; acdc
	defb 012h,000h	; acde
	defb 012h,002h	; ace0
	defb 00eh,000h	; ace2
	defb 008h,008h	; ace4
	defb 002h,009h	; ace6
	defb 00dh,001h	; ace8
	defb 009h,005h	; acea
	defb 00bh,001h	; acec
	defb 002h,000h	; acee
	defb 008h,004h	; acf0
	defb 002h,006h	; acf2
	defb 004h,026h	; acf4
	defb 004h,006h	; acf6
	defb 015h,002h	; acf8
	defb 002h,006h	; acfa
	defb 002h,004h	; acfc
	defb 008h,000h	; acfe
	defb 00dh,008h	; ad00
	defb 004h,000h	; ad02
	defb 003h,001h	; ad04
	defb 00dh,005h	; ad06
	defb 010h,001h	; ad08
	defb 002h,009h	; ad0a
	defb 00bh,008h	; ad0c
	defb 008h,00ah	; ad0e
	defb 003h,002h	; ad10
	defb 077h,000h	; ad12
	defb 004h,001h	; ad14
	defb 029h,000h	; ad16
	defb 004h,020h	; ad18
	defb 002h,000h	; ad1a
	defb 00ah,008h	; ad1c
	defb 002h,000h	; ad1e
	defb 004h,002h	; ad20
	defb 00eh,000h	; ad22
	defb 006h,002h	; ad24
	defb 04ah,000h	; ad26
	defb 008h,001h	; ad28
	defb 01fh,000h	; ad2a
	defb 006h,008h	; ad2c
	defb 002h,000h	; ad2e
	defb 018h,002h	; ad30
	defb 016h,000h	; ad32
	defb 009h,008h	; ad34
	defb 083h,000h	; ad36
	defb 014h,004h	; ad38
	defb 005h,006h	; ad3a
	defb 005h,002h	; ad3c
	defb 004h,006h	; ad3e
	defb 00bh,002h	; ad40
	defb 009h,006h	; ad42
	defb 002h,002h	; ad44
	defb 001h,00ah	; ad46
	defb 010h,008h	; ad48
	defb 001h,000h	; ad4a
	defb 00dh,001h	; ad4c
	defb 006h,005h	; ad4e
	defb 002h,001h	; ad50
	defb 03dh,000h	; ad52
	defb 010h,008h	; ad54
	defb 01fh,000h	; ad56
	defb 011h,002h	; ad58
	defb 008h,006h	; ad5a
	defb 004h,002h	; ad5c
	defb 005h,00ah	; ad5e
	defb 013h,008h	; ad60
	defb 003h,009h	; ad62
	defb 009h,001h	; ad64
	defb 006h,005h	; ad66
	defb 012h,001h	; ad68
	defb 02ch,000h	; ad6a
	defb 00bh,004h	; ad6c
	defb 003h,024h	; ad6e
	defb 004h,004h	; ad70
	defb 006h,000h	; ad72
	defb 00ah,001h	; ad74
	defb 006h,005h	; ad76
	defb 003h,004h	; ad78
	defb 00ch,000h	; ad7a
	defb 00bh,004h	; ad7c
	defb 009h,000h	; ad7e
	defb 004h,002h	; ad80
	defb 015h,000h	; ad82
	defb 007h,008h	; ad84
	defb 001h,000h	; ad86
	defb 019h,001h	; ad88
	defb 017h,000h	; ad8a
	defb 004h,008h	; ad8c
	defb 002h,00ah	; ad8e
	defb 01ah,002h	; ad90
	defb 004h,000h	; ad92
	defb 013h,008h	; ad94
	defb 011h,001h	; ad96
	defb 005h,009h	; ad98
	defb 005h,001h	; ad9a
	defb 004h,005h	; ad9c
	defb 006h,001h	; ad9e
	defb 005h,005h	; ada0
	defb 004h,001h	; ada2
	defb 004h,005h	; ada4
	defb 007h,001h	; ada6
	defb 024h,000h	; ada8
	defb 00fh,008h	; adaa
	defb 00dh,000h	; adac
	defb 004h,008h	; adae
	defb 00bh,000h	; adb0
	defb 004h,002h	; adb2
	defb 006h,006h	; adb4
	defb 008h,002h	; adb6
	defb 00eh,006h	; adb8
	defb 008h,002h	; adba
	defb 012h,000h	; adbc
	defb 025h,001h	; adbe
	defb 001h,000h	; adc0
	defb 003h,006h	; adc2
	defb 005h,026h	; adc4
	defb 005h,006h	; adc6
	defb 001h,002h	; adc8
	defb 0ffh	; adca

; ----------------------------------------------------------------------
; DATOS parejas_ADCB: los mandos de la demo de la fase 5: parejas
;   [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de
;   pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una
;   cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de
;   detras; lo leen p00:5966 (375 bytes)
;   0xadcb..0xaf42  (375 bytes)
DATA_parejas_ADCB:
	defb 00ch,000h	; adcb
	defb 027h,008h	; adcd
	defb 012h,00ah	; adcf
	defb 001h,008h	; add1
	defb 042h,000h	; add3
	defb 01fh,008h	; add5
	defb 001h,020h	; add7
	defb 003h,025h	; add9
	defb 027h,005h	; addb
	defb 00fh,000h	; addd
	defb 00fh,008h	; addf
	defb 005h,000h	; ade1
	defb 003h,002h	; ade3
	defb 00bh,022h	; ade5
	defb 002h,026h	; ade7
	defb 015h,006h	; ade9
	defb 018h,000h	; adeb
	defb 00dh,008h	; aded
	defb 009h,001h	; adef
	defb 018h,005h	; adf1
	defb 002h,001h	; adf3
	defb 017h,000h	; adf5
	defb 00ah,008h	; adf7
	defb 004h,000h	; adf9
	defb 008h,002h	; adfb
	defb 00dh,006h	; adfd
	defb 00ch,002h	; adff
	defb 002h,006h	; ae01
	defb 001h,004h	; ae03
	defb 00ch,000h	; ae05
	defb 009h,008h	; ae07
	defb 002h,000h	; ae09
	defb 004h,004h	; ae0b
	defb 003h,005h	; ae0d
	defb 003h,001h	; ae0f
	defb 007h,009h	; ae11
	defb 015h,001h	; ae13
	defb 002h,005h	; ae15
	defb 011h,000h	; ae17
	defb 008h,002h	; ae19
	defb 004h,000h	; ae1b
	defb 007h,002h	; ae1d
	defb 008h,006h	; ae1f
	defb 00ch,002h	; ae21
	defb 003h,000h	; ae23
	defb 002h,008h	; ae25
	defb 019h,000h	; ae27
	defb 00fh,008h	; ae29
	defb 00eh,001h	; ae2b
	defb 007h,000h	; ae2d
	defb 013h,001h	; ae2f
	defb 001h,009h	; ae31
	defb 006h,008h	; ae33
	defb 002h,00ah	; ae35
	defb 006h,002h	; ae37
	defb 006h,022h	; ae39
	defb 017h,002h	; ae3b
	defb 00dh,000h	; ae3d
	defb 002h,004h	; ae3f
	defb 008h,005h	; ae41
	defb 020h,001h	; ae43
	defb 012h,000h	; ae45
	defb 002h,004h	; ae47
	defb 009h,006h	; ae49
	defb 00dh,002h	; ae4b
	defb 005h,00ah	; ae4d
	defb 005h,002h	; ae4f
	defb 00ah,000h	; ae51
	defb 020h,001h	; ae53
	defb 007h,008h	; ae55
	defb 002h,000h	; ae57
	defb 00dh,002h	; ae59
	defb 001h,00ah	; ae5b
	defb 00eh,008h	; ae5d
	defb 005h,000h	; ae5f
	defb 003h,020h	; ae61
	defb 00bh,000h	; ae63
	defb 008h,005h	; ae65
	defb 005h,004h	; ae67
	defb 010h,000h	; ae69
	defb 00bh,008h	; ae6b
	defb 007h,00ah	; ae6d
	defb 002h,002h	; ae6f
	defb 040h,000h	; ae71
	defb 016h,004h	; ae73
	defb 001h,005h	; ae75
	defb 009h,001h	; ae77
	defb 00ah,000h	; ae79
	defb 002h,006h	; ae7b
	defb 004h,002h	; ae7d
	defb 001h,00ah	; ae7f
	defb 003h,008h	; ae81
	defb 007h,009h	; ae83
	defb 006h,001h	; ae85
	defb 00bh,000h	; ae87
	defb 00ah,008h	; ae89
	defb 004h,00ah	; ae8b
	defb 005h,002h	; ae8d
	defb 007h,000h	; ae8f
	defb 007h,004h	; ae91
	defb 004h,000h	; ae93
	defb 008h,001h	; ae95
	defb 014h,000h	; ae97
	defb 001h,008h	; ae99
	defb 006h,00ah	; ae9b
	defb 00fh,002h	; ae9d
	defb 01ch,000h	; ae9f
	defb 00ah,004h	; aea1
	defb 00bh,000h	; aea3
	defb 012h,001h	; aea5
	defb 008h,000h	; aea7
	defb 00ah,004h	; aea9
	defb 006h,000h	; aeab
	defb 00dh,008h	; aead
	defb 001h,000h	; aeaf
	defb 003h,001h	; aeb1
	defb 008h,000h	; aeb3
	defb 006h,006h	; aeb5
	defb 005h,002h	; aeb7
	defb 007h,000h	; aeb9
	defb 002h,004h	; aebb
	defb 003h,006h	; aebd
	defb 002h,002h	; aebf
	defb 001h,000h	; aec1
	defb 006h,008h	; aec3
	defb 001h,00ah	; aec5
	defb 007h,002h	; aec7
	defb 00bh,000h	; aec9
	defb 003h,002h	; aecb
	defb 003h,006h	; aecd
	defb 001h,004h	; aecf
	defb 002h,000h	; aed1
	defb 005h,002h	; aed3
	defb 00eh,000h	; aed5
	defb 002h,004h	; aed7
	defb 005h,005h	; aed9
	defb 004h,001h	; aedb
	defb 00dh,000h	; aedd
	defb 002h,004h	; aedf
	defb 005h,000h	; aee1
	defb 005h,001h	; aee3
	defb 002h,000h	; aee5
	defb 004h,001h	; aee7
	defb 001h,000h	; aee9
	defb 002h,002h	; aeeb
	defb 00ah,000h	; aeed
	defb 00ch,008h	; aeef
	defb 006h,009h	; aef1
	defb 004h,008h	; aef3
	defb 004h,00ah	; aef5
	defb 00ch,000h	; aef7
	defb 001h,004h	; aef9
	defb 001h,006h	; aefb
	defb 006h,002h	; aefd
	defb 006h,006h	; aeff
	defb 007h,002h	; af01
	defb 018h,000h	; af03
	defb 007h,008h	; af05
	defb 006h,000h	; af07
	defb 002h,002h	; af09
	defb 00dh,000h	; af0b
	defb 001h,008h	; af0d
	defb 005h,009h	; af0f
	defb 015h,001h	; af11
	defb 006h,005h	; af13
	defb 003h,004h	; af15
	defb 005h,000h	; af17
	defb 00ah,002h	; af19
	defb 008h,00ah	; af1b
	defb 004h,002h	; af1d
	defb 010h,000h	; af1f
	defb 00dh,001h	; af21
	defb 003h,005h	; af23
	defb 001h,001h	; af25
	defb 022h,000h	; af27
	defb 004h,004h	; af29
	defb 009h,006h	; af2b
	defb 003h,004h	; af2d
	defb 010h,000h	; af2f
	defb 00ch,008h	; af31
	defb 005h,001h	; af33
	defb 008h,005h	; af35
	defb 001h,004h	; af37
	defb 005h,024h	; af39
	defb 001h,004h	; af3b
	defb 005h,006h	; af3d
	defb 012h,002h	; af3f
	defb 0ffh	; af41

; ----------------------------------------------------------------------
; DATOS tabla_AF42: 16 punteros a sprites de 64 bytes (p01:65B3: 0xAF42 + 2 x
;   A; p01:65BA los copia con outi a 0x31E0, 8 x 8 bytes); lo leen p01:65B6
;   (32 bytes)
;   0xaf42..0xaf62  (32 bytes)
DATA_tabla_AF42:
	defw 0af62h,0afa2h,0afe2h,0b022h,0b062h,0b0a2h,0b0e2h,0b122h	; af42
	defw 0b162h,0b1a2h,0b1e2h,0b222h,0b262h,0b2a2h,0b2e2h,0b322h	; af52

; ----------------------------------------------------------------------
; DATOS sprite_AF62: sprite 0: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xaf62..0xafa2  (64 bytes)
DATA_sprite_AF62:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af62  .8     .........
	defb 020h,03fh,062h,0dah,05ah,042h,042h,046h,000h,010h,078h,020h,078h,022h,022h,01ch	; af72   ?b.ZBBF..x x"".
	defb 000h,022h,071h,024h,024h,04ch,016h,00ch,000h,020h,020h,020h,021h,021h,022h,01ch	; af82  ."q$$L...   !!".
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,004h,004h,004h,01ch,000h	; af92  ................

; ----------------------------------------------------------------------
; DATOS sprite_AFA2: sprite 1: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xafa2..0xafe2  (64 bytes)
DATA_sprite_AFA2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,004h,05fh,0e4h,03fh,0ceh,055h,064h,09fh	; afa2  .8     .._.?.Ud.
	defb 000h,03ch,000h,07ch,002h,002h,004h,038h,000h,022h,071h,024h,024h,04ch,016h,00ch	; afb2  .<.|...8."q$$L..
	defb 000h,008h,010h,020h,038h,024h,045h,042h,00ah,005h,07eh,008h,010h,020h,020h,01ch	; afc2  ... 8$EB..~..  .
	defb 000h,018h,018h,018h,018h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; afd2  ................

; ----------------------------------------------------------------------
; DATOS sprite_AFE2: sprite 2: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xafe2..0xb022  (64 bytes)
DATA_sprite_AFE2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,078h,007h,038h,006h,000h,078h,007h	; afe2  .8     ..x.8..x.
	defb 000h,022h,07fh,022h,022h,002h,004h,018h,000h,003h,00ch,018h,068h,008h,008h,008h	; aff2  ."."".......h...
	defb 000h,028h,028h,028h,029h,029h,04ah,04ch,000h,024h,01fh,075h,011h,012h,008h,008h	; b002  .((())JL.$.u....
	defb 000h,018h,018h,018h,018h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b012  ................

; ----------------------------------------------------------------------
; DATOS sprite_B022: sprite 3: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb022..0xb062  (64 bytes)
DATA_sprite_B022:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,010h,010h,01eh,010h,010h,010h,0ffh	; b022  .8     .........
	defb 000h,022h,022h,05fh,0c2h,04ah,042h,046h,00ah,005h,03eh,022h,052h,00ch,008h,030h	; b032  .""_.JBF..>"R..0
	defb 002h,005h,07bh,004h,004h,004h,008h,030h,000h,028h,028h,028h,029h,029h,04ah,04ch	; b042  ..{....0.((())JL
	defb 000h,03ch,066h,066h,00ch,018h,000h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b052  .<ff............

; ----------------------------------------------------------------------
; DATOS sprite_B062: sprite 4: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb062..0xb0a2  (64 bytes)
DATA_sprite_B062:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,038h,0c8h,030h,0ceh,012h,072h,00ch,0f8h	; b062  .8     .8.0..r..
	defb 000h,000h,042h,041h,041h,041h,050h,020h,000h,03eh,022h,022h,03eh,022h,022h,03eh	; b072  ..BAAAP .>"">"">
	defb 000h,010h,078h,020h,078h,022h,022h,01ch,010h,0feh,082h,020h,0feh,068h,038h,0e4h	; b082  ..x x"".... .h8.
	defb 000h,010h,01ah,055h,050h,050h,091h,00eh,000h,004h,004h,004h,004h,004h,01ch,000h	; b092  ...UPP..........

; ----------------------------------------------------------------------
; DATOS sprite_B0A2: sprite 5: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb0a2..0xb0e2  (64 bytes)
DATA_sprite_B0A2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,018h,024h,042h,0bdh,014h,024h,048h	; b0a2  .8     ...$B..$H
	defb 010h,03ch,03dh,03eh,07ch,014h,024h,04ch,000h,000h,038h,054h,092h,092h,0a2h,044h	; b0b2  .<=>|.$L..8T...D
	defb 000h,04bh,07ch,0abh,05dh,0ebh,049h,043h,000h,012h,00fh,0bah,008h,009h,004h,004h	; b0c2  .K|.].IC........
	defb 000h,018h,098h,098h,098h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b0d2  ................

; ----------------------------------------------------------------------
; DATOS sprite_B0E2: sprite 6: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb0e2..0xb122  (64 bytes)
DATA_sprite_B0E2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,020h,03fh,062h,0dah,05ah,042h,042h,046h	; b0e2  .8     . ?b.ZBBF
	defb 000h,000h,000h,032h,04ch,000h,000h,000h,000h,024h,01fh,075h,011h,012h,008h,008h	; b0f2  ...2L....$.u....
	defb 000h,012h,014h,07fh,008h,010h,010h,00ch,000h,020h,026h,07ah,022h,022h,063h,022h	; b102  ......... &z""c"
	defb 000h,018h,018h,018h,018h,018h,000h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b112  ................

; ----------------------------------------------------------------------
; DATOS sprite_B122: sprite 7: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb122..0xb162  (64 bytes)
DATA_sprite_B122:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,00ah,005h,020h,020h,022h,041h,041h,041h	; b122  .8     ...  "AAA
	defb 000h,000h,000h,032h,04ch,000h,000h,000h,000h,022h,022h,022h,022h,002h,004h,018h	; b132  ...2L....""""...
	defb 000h,07fh,001h,00ah,00ch,008h,010h,020h,000h,000h,000h,015h,015h,001h,002h,00ch	; b142  ....... ........
	defb 000h,018h,018h,018h,018h,018h,000h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b152  ................

; ----------------------------------------------------------------------
; DATOS sprite_B162: sprite 8: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb162..0xb1a2  (64 bytes)
DATA_sprite_B162:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,044h,0feh,000h,0eah,0aah,0eah,0eah,0a6h	; b162  .8     .D.......
	defb 010h,020h,07fh,041h,05dh,055h,05dh,043h,000h,020h,020h,020h,021h,022h,02ch,030h	; b172  . .A]U]C.   !",0
	defb 000h,000h,000h,000h,07eh,000h,000h,000h,002h,045h,0ffh,044h,044h,004h,008h,030h	; b182  ....~....E.DD..0
	defb 080h,04ch,00ch,00ch,00ch,000h,00ch,00ch,000h,004h,004h,004h,004h,004h,01ch,000h	; b192  .L..............

; ----------------------------------------------------------------------
; DATOS sprite_B1A2: sprite 9: 64 bytes (cuatro de 16 x 16) que p01:65BE copia
;   a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64 bytes)
;   0xb1a2..0xb1e2  (64 bytes)
DATA_sprite_B1A2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,022h,0ffh,020h,07fh,091h,07dh,039h,0d6h	; b1a2  .8     .". ..}9.
	defb 000h,000h,000h,000h,07fh,000h,000h,000h,008h,07fh,002h,032h,014h,008h,014h,063h	; b1b2  ...........2...c
	defb 008h,07fh,041h,01ch,008h,07fh,004h,01ch,000h,024h,01fh,075h,011h,012h,008h,008h	; b1c2  ..A......$.u....
	defb 000h,018h,018h,018h,018h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b1d2  ................

; ----------------------------------------------------------------------
; DATOS sprite_B1E2: sprite 10: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb1e2..0xb222  (64 bytes)
DATA_sprite_B1E2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,004h,01fh,064h,07fh,062h,07fh,06ah,006h	; b1e2  .8     ...d.b.j.
	defb 008h,07fh,049h,05dh,055h,05dh,05dh,043h,000h,010h,00eh,008h,008h,038h,04ch,032h	; b1f2  ..I]U]]C.....8L2
	defb 000h,008h,008h,00eh,028h,028h,028h,07fh,000h,03eh,004h,03eh,004h,01ch,026h,018h	; b202  ....(((..>.>..&.
	defb 000h,020h,026h,07ah,022h,022h,063h,022h,000h,004h,004h,004h,004h,004h,01ch,000h	; b212  . &z""c"........

; ----------------------------------------------------------------------
; DATOS sprite_B222: sprite 11: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb222..0xb262  (64 bytes)
DATA_sprite_B222:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,010h,010h,01eh,010h,010h,010h,0ffh	; b222  .8     .........
	defb 010h,020h,07fh,041h,05dh,055h,05dh,043h,000h,020h,020h,020h,021h,022h,02ch,030h	; b232  . .A]U]C.   !",0
	defb 000h,000h,000h,000h,07eh,000h,000h,000h,002h,045h,0ffh,044h,044h,004h,008h,030h	; b242  ....~....E.DD..0
	defb 080h,04ch,00ch,00ch,00ch,000h,00ch,00ch,000h,004h,004h,004h,004h,004h,01ch,000h	; b252  .L..............

; ----------------------------------------------------------------------
; DATOS sprite_B262: sprite 12: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb262..0xb2a2  (64 bytes)
DATA_sprite_B262:
	defb 000h,038h,021h,021h,021h,021h,021h,000h,000h,000h,009h,004h,004h,004h,040h,081h	; b262  .8!!!!!.......@.
	defb 000h,080h,0c1h,09ch,080h,080h,0a0h,01ch,008h,054h,0f8h,021h,0e1h,0e2h,020h,0c0h	; b272  .........T.!.. .
	defb 001h,084h,044h,007h,0e4h,014h,014h,0e4h,040h,088h,008h,008h,088h,040h,001h,006h	; b282  ..D.....@....@..
	defb 000h,094h,094h,094h,094h,094h,025h,026h,000h,004h,004h,004h,084h,084h,01ch,000h	; b292  ......%&........

; ----------------------------------------------------------------------
; DATOS sprite_B2A2: sprite 13: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb2a2..0xb2e2  (64 bytes)
DATA_sprite_B2A2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,01fh,011h,029h,006h,002h,004h,018h	; b2a2  .8     ....)....
	defb 000h,03eh,000h,07fh,008h,008h,008h,010h,000h,03fh,021h,021h,001h,002h,004h,018h	; b2b2  .>.......?!!....
	defb 000h,000h,000h,000h,07fh,000h,000h,000h,002h,005h,07bh,004h,004h,004h,008h,030h	; b2c2  ..........{....0
	defb 000h,018h,018h,018h,018h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b2d2  ................

; ----------------------------------------------------------------------
; DATOS sprite_B2E2: sprite 14: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb2e2..0xb322  (64 bytes)
DATA_sprite_B2E2:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,01fh,001h,001h,01fh,001h,001h,01fh	; b2e2  .8     .........
	defb 000h,03fh,001h,001h,001h,001h,001h,03fh,000h,03fh,021h,021h,001h,002h,004h,018h	; b2f2  .?.....?.?!!....
	defb 000h,000h,000h,000h,07fh,000h,000h,000h,002h,005h,07bh,004h,004h,004h,008h,030h	; b302  ..........{....0
	defb 000h,018h,018h,018h,018h,000h,018h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b312  ................

; ----------------------------------------------------------------------
; DATOS sprite_B322: sprite 15: 64 bytes (cuatro de 16 x 16) que p01:65BE
;   copia a la tabla de dibujos de sprites desde 0x31E0; lo leen p01:65BE (64
;   bytes)
;   0xb322..0xb362  (64 bytes)
DATA_sprite_B322:
	defb 000h,038h,020h,020h,020h,020h,020h,000h,000h,0feh,010h,018h,014h,010h,010h,010h	; b322  .8     .........
	defb 000h,022h,022h,05fh,0c2h,04ah,042h,046h,00ah,005h,03eh,022h,052h,00ch,008h,030h	; b332  .""_.JBF..>"R..0
	defb 002h,005h,07bh,004h,004h,004h,008h,030h,000h,028h,028h,028h,029h,029h,04ah,04ch	; b342  ..{....0.((())JL
	defb 000h,03ch,066h,066h,00ch,018h,000h,018h,000h,004h,004h,004h,004h,004h,01ch,000h	; b352  .<ff............

; ----------------------------------------------------------------------
; DATOS tabla_B362: 50 punteros (p01:6107: 0xB362 + 2 x A) a fichas que
;   p01:610E empieza a leer por dos bytes; lo leen p01:610A (100 bytes)
;   0xb362..0xb3c6  (100 bytes)
DATA_tabla_B362:
	defw 0b3c6h,0b44ch,0b45eh,0b470h,0b482h,0b4a2h,0b4c2h,0b4e2h	; b362
	defw 0b502h,0b527h,0b54ch,0b550h,0b554h,0b579h,0b5b3h,0b60dh	; b372
	defw 0b632h,0b638h,0b642h,0b650h,0b6fah,0b720h,0b746h,0b76ch	; b382
	defw 0b7d6h,0b840h,0b8aah,0b914h,0b91eh,0b928h,0b932h,0b93ch	; b392
	defw 0b946h,0b950h,0b9a3h,0b9bdh,0b9d7h,0b9e1h,0b9ebh,0ba0dh	; b3a2
	defw 0ba2fh,0ba51h,0bab3h,0bb15h,0bb3bh,0bb61h,0bb64h,0bb67h	; b3b2
	defw 0bb6ah,0bb7bh	; b3c2  -> DATA_ficha_BB6A DATA_resto_BB7B

; ----------------------------------------------------------------------
; DATOS ficha_B3C6: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (134 bytes)
;   0xb3c6..0xb44c  (134 bytes)
DATA_ficha_B3C6:
	defb 00ch,00bh,000h,000h,069h,076h,075h,0a4h,0abh,0c1h,000h,000h,000h,000h,052h,06bh	; b3c6  ....ivu.......Rk
	defb 051h,067h,0b9h,0b8h,0b7h,0c0h,000h,000h,000h,073h,05eh,05fh,074h,0bah,0cdh,0a5h	; b3d6  Qg.......s^_t...
	defb 0c3h,000h,000h,08bh,08eh,091h,0a1h,0bdh,0cdh,0cdh,0a6h,0bfh,000h,000h,08fh,090h	; b3e6  ................
	defb 095h,09eh,0cdh,0cdh,0cdh,0cdh,0a7h,0c0h,000h,000h,094h,09dh,0beh,0cdh,0cdh,0a8h	; b3f6  ................
	defb 0cdh,0cdh,0c4h,000h,000h,060h,07ch,07ah,0bbh,0c6h,0ach,0c7h,0cdh,0c8h,000h,053h	; b406  .....`|z.......S
	defb 051h,051h,061h,077h,0cah,0b0h,0cbh,0cdh,0cch,000h,054h,051h,051h,062h,078h,0cdh	; b416  QQaw......TQQbx.
	defb 0ceh,0cdh,0cdh,0c5h,000h,055h,058h,051h,063h,079h,0cdh,0cdh,0cdh,0cdh,0a9h,0c2h	; b426  .....UXQcy......
	defb 000h,064h,065h,066h,086h,0bch,0cdh,0cdh,0cdh,0aah,0afh,093h,099h,09ah,097h,098h	; b436  .def............
	defb 09ch,09fh,0adh,0aeh,0b1h,0c9h	; b446

; ----------------------------------------------------------------------
; DATOS ficha_B44C: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (18 bytes)
;   0xb44c..0xb45e  (18 bytes)
DATA_ficha_B44C:
	defb 004h,004h,0cdh,0cfh,0d0h,0cdh,0d1h,0d2h,0b4h,0d3h,07bh,0b3h,0d8h,0cdh,078h,0cdh	; b44c  ..........{...x.
	defb 0cdh,0cdh	; b45c

; ----------------------------------------------------------------------
; DATOS ficha_B45E: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (18 bytes)
;   0xb45e..0xb470  (18 bytes)
DATA_ficha_B45E:
	defb 004h,004h,0cdh,0cdh,0a8h,0cdh,0bbh,0c6h,0ach,0c7h,077h,0cah,0b0h,0cbh,078h,0cdh	; b45e  ..........w...x.
	defb 0ceh,0cdh	; b46e

; ----------------------------------------------------------------------
; DATOS ficha_B470: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (18 bytes)
;   0xb470..0xb482  (18 bytes)
DATA_ficha_B470:
	defb 004h,004h,0cdh,0cdh,0b2h,0cdh,0bbh,0d4h,0b5h,0b6h,077h,0d7h,0d6h,0d5h,078h,0cdh	; b470  ..........w...x.
	defb 0cdh,0cdh	; b480

; ----------------------------------------------------------------------
; DATOS ficha_B482: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (32 bytes)
;   0xb482..0xb4a2  (32 bytes)
DATA_ficha_B482:
	defb 006h,005h,000h,000h,069h,076h,075h,000h,052h,06bh,051h,067h,000h,073h,05eh,05fh	; b482  ....ivu.RkQg.s^_
	defb 074h,08bh,08eh,091h,0a1h,0bdh,08fh,090h,095h,09eh,0cdh,000h,094h,09dh,0beh,0cdh	; b492  t...............

; ----------------------------------------------------------------------
; DATOS ficha_B4A2: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (32 bytes)
;   0xb4a2..0xb4c2  (32 bytes)
DATA_ficha_B4A2:
	defb 006h,005h,000h,000h,06ah,07fh,075h,000h,05ch,06ch,06dh,082h,000h,073h,080h,081h	; b4a2  ....j.u.\lm..s..
	defb 074h,08bh,08eh,091h,0a1h,0bdh,08fh,090h,095h,09eh,0cdh,000h,094h,09dh,0beh,0cdh	; b4b2  t...............

; ----------------------------------------------------------------------
; DATOS ficha_B4C2: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (32 bytes)
;   0xb4c2..0xb4e2  (32 bytes)
DATA_ficha_B4C2:
	defb 006h,005h,000h,059h,087h,07dh,075h,000h,056h,085h,057h,067h,092h,088h,089h,08ah	; b4c2  ...Y.}u.V.Wg....
	defb 074h,08ch,08dh,091h,0a1h,0bdh,0a2h,0a3h,096h,09eh,0cdh,05dh,09bh,0a0h,0beh,0cdh	; b4d2  t..........]....

; ----------------------------------------------------------------------
; DATOS ficha_B4E2: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (32 bytes)
;   0xb4e2..0xb502  (32 bytes)
DATA_ficha_B4E2:
	defb 006h,005h,000h,05bh,06eh,07dh,075h,000h,05ah,06fh,070h,068h,092h,072h,083h,084h	; b4e2  ...[n}u.Zoph.r..
	defb 074h,08ch,08dh,091h,0a1h,0bdh,0a2h,0a3h,096h,09eh,0cdh,05dh,09bh,0a0h,0beh,0cdh	; b4f2  t..........]....

; ----------------------------------------------------------------------
; DATOS ficha_B502: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (37 bytes)
;   0xb502..0xb527  (37 bytes)
DATA_ficha_B502:
	defb 005h,007h,000h,035h,060h,032h,071h,033h,05ah,000h,061h,083h,09bh,09ch,09dh,075h	; b502  ...5`2q3Z.a....u
	defb 0a1h,09eh,084h,062h,063h,085h,086h,07ch,087h,064h,093h,093h,0b2h,065h,05bh,066h	; b512  ...bc..|.d...e[f
	defb 093h,093h,093h,093h,093h	; b522

; ----------------------------------------------------------------------
; DATOS ficha_B527: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (37 bytes)
;   0xb527..0xb54c  (37 bytes)
DATA_ficha_B527:
	defb 005h,007h,000h,031h,059h,032h,071h,033h,05ah,04dh,05dh,05eh,073h,074h,092h,075h	; b527  ...1Y2q3ZM]^st.u
	defb 0a1h,077h,05fh,0adh,0adh,054h,078h,07ch,094h,0adh,057h,058h,0a2h,0a3h,05bh,0ach	; b537  .w_..Tx|..WX..[.
	defb 05ch,0a4h,0a8h,096h,097h	; b547

; ----------------------------------------------------------------------
; DATOS ficha_B54C: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (4 bytes)
;   0xb54c..0xb550  (4 bytes)
DATA_ficha_B54C:
	defb 002h,001h,041h,068h	; b54c

; ----------------------------------------------------------------------
; DATOS ficha_B550: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (4 bytes)
;   0xb550..0xb554  (4 bytes)
DATA_ficha_B550:
	defb 002h,001h,067h,082h	; b550

; ----------------------------------------------------------------------
; DATOS ficha_B554: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (37 bytes)
;   0xb554..0xb579  (37 bytes)
DATA_ficha_B554:
	defb 007h,005h,000h,000h,000h,075h,059h,05dh,059h,059h,062h,060h,052h,053h,061h,062h	; b554  .....uY]YYb`RSab
	defb 078h,05fh,059h,059h,062h,063h,051h,053h,061h,05bh,05ah,065h,059h,059h,073h,059h	; b564  x_YYbcQSa[ZeYYsY
	defb 000h,065h,059h,059h,073h	; b574

; ----------------------------------------------------------------------
; DATOS ficha_B579: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (58 bytes)
;   0xb579..0xb5b3  (58 bytes)
DATA_ficha_B579:
	defb 007h,008h,000h,000h,000h,000h,000h,000h,075h,059h,05dh,059h,05eh,059h,05eh,059h	; b579  ........uY]Y^Y^Y
	defb 062h,060h,052h,053h,054h,053h,054h,061h,062h,078h,05fh,059h,05eh,059h,05eh,072h	; b589  b`RSTSTabx_Y^Y^r
	defb 062h,063h,051h,053h,054h,053h,06fh,061h,05bh,05ah,000h,000h,000h,065h,059h,059h	; b599  bcQSTSoa[Z...eYY
	defb 073h,059h,000h,000h,000h,000h,065h,059h,059h,073h	; b5a9  sY....eYYs

; ----------------------------------------------------------------------
; DATOS ficha_B5B3: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (90 bytes)
;   0xb5b3..0xb60d  (90 bytes)
DATA_ficha_B5B3:
	defb 00bh,008h,000h,000h,000h,000h,000h,05bh,06eh,000h,000h,000h,000h,000h,000h,070h	; b5b3  .......[n......p
	defb 076h,071h,000h,000h,000h,000h,000h,000h,070h,072h,05dh,059h,05eh,059h,05eh,059h	; b5c3  vq......pr]Y^Y^Y
	defb 059h,060h,052h,053h,054h,053h,054h,061h,062h,060h,05fh,059h,05eh,059h,05eh,072h	; b5d3  Y`RSTSTab`_Y^Y^r
	defb 06fh,063h,051h,053h,054h,053h,054h,061h,05bh,05ah,065h,059h,05eh,059h,05eh,077h	; b5e3  ocQSTSTa[ZeY^Y^w
	defb 059h,059h,000h,000h,057h,066h,067h,068h,069h,069h,000h,055h,06ah,06bh,06ch,058h	; b5f3  YY..Wfghii.UjklX
	defb 000h,000h,000h,000h,056h,000h,000h,000h,000h,000h	; b603  ....V.....

; ----------------------------------------------------------------------
; DATOS ficha_B60D: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (37 bytes)
;   0xb60d..0xb632  (37 bytes)
DATA_ficha_B60D:
	defb 007h,005h,059h,074h,000h,000h,000h,060h,060h,000h,000h,000h,060h,060h,05bh,072h	; b60d  ..Yt...``...``[r
	defb 06fh,064h,064h,059h,059h,05bh,062h,072h,05eh,061h,05ah,076h,061h,062h,05ch,06fh	; b61d  oddYY[br^aZvab\o
	defb 069h,05ch,000h,000h,000h	; b62d

; ----------------------------------------------------------------------
; DATOS ficha_B632: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (6 bytes)
;   0xb632..0xb638  (6 bytes)
DATA_ficha_B632:
	defb 004h,001h,079h,07fh,079h,07fh	; b632

; ----------------------------------------------------------------------
; DATOS ficha_B638: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb638..0xb642  (10 bytes)
DATA_ficha_B638:
	defb 004h,002h,07ah,07bh,080h,081h,07ah,07bh,080h,081h	; b638  ..z{..z{..

; ----------------------------------------------------------------------
; DATOS ficha_B642: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (14 bytes)
;   0xb642..0xb650  (14 bytes)
DATA_ficha_B642:
	defb 004h,003h,07ch,07dh,07eh,082h,083h,084h,07ch,07dh,07eh,082h,083h,084h	; b642  ..|}~...|}~...

; ----------------------------------------------------------------------
; DATOS ficha_B650: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (170 bytes)
;   0xb650..0xb6fa  (170 bytes)
DATA_ficha_B650:
	defb 00eh,00ch,000h,000h,088h,087h,097h,096h,057h,058h,07ah,064h,000h,000h,000h,089h	; b650  ........WXzd....
	defb 099h,098h,050h,050h,050h,050h,050h,07bh,063h,000h,08ah,09ah,09bh,000h,000h,000h	; b660  ..PPPPP{c.......
	defb 000h,000h,000h,050h,076h,065h,08bh,09ch,050h,000h,000h,000h,000h,000h,000h,050h	; b670  ...Pve..P......P
	defb 078h,068h,08ch,09dh,050h,000h,000h,000h,000h,000h,000h,050h,077h,067h,08dh,09eh	; b680  xh..P......Pwg..
	defb 050h,050h,050h,000h,050h,050h,050h,050h,050h,069h,08eh,09fh,050h,050h,000h,000h	; b690  PPP.PPPPPi..PP..
	defb 000h,050h,050h,079h,07ch,06ch,08fh,0a0h,050h,050h,000h,000h,000h,000h,050h,055h	; b6a0  .PPy|l..PP....PU
	defb 07dh,06bh,095h,090h,0a1h,0a2h,050h,053h,072h,073h,074h,075h,062h,071h,000h,000h	; b6b0  }k....PSrstubq..
	defb 091h,0a3h,05ah,05ch,05eh,060h,06ah,066h,000h,000h,000h,000h,092h,059h,05bh,05dh	; b6c0  ..Z\^`jf.....Y[]
	defb 05fh,061h,07eh,06dh,000h,000h,000h,000h,093h,0a4h,0aah,050h,0abh,050h,07fh,06eh	; b6d0  _a~m.......P.P.n
	defb 000h,000h,000h,094h,0a5h,050h,0a9h,050h,0adh,0afh,080h,06fh,000h,000h,000h,000h	; b6e0  .....P.P...o....
	defb 0a6h,0a7h,0a8h,0ach,0aeh,081h,070h,000h,000h,000h	; b6f0  ......p...

; ----------------------------------------------------------------------
; DATOS ficha_B6FA: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (38 bytes)
;   0xb6fa..0xb720  (38 bytes)
DATA_ficha_B6FA:
	defb 006h,006h,0b0h,0b1h,050h,0b0h,0b1h,050h,0b8h,0b9h,050h,0b8h,0b9h,050h,0beh,0bfh	; b6fa  ....P..P..P..P..
	defb 056h,0beh,0bfh,050h,050h,050h,086h,050h,050h,050h,050h,050h,0b0h,0b1h,050h,050h	; b70a  V..PPP.PPPPP..PP
	defb 050h,050h,050h,050h,050h,050h	; b71a

; ----------------------------------------------------------------------
; DATOS ficha_B720: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (38 bytes)
;   0xb720..0xb746  (38 bytes)
DATA_ficha_B720:
	defb 006h,006h,0b0h,0b1h,050h,0b0h,0b1h,050h,0c0h,0c1h,051h,0c0h,0c1h,051h,050h,050h	; b720  ....P..P..Q..QPP
	defb 056h,050h,050h,050h,050h,050h,086h,050h,050h,050h,050h,0b6h,0b7h,050h,050h,050h	; b730  VPPPPP.PPPP..PPP
	defb 050h,0bah,0bbh,054h,050h,050h	; b740

; ----------------------------------------------------------------------
; DATOS ficha_B746: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (38 bytes)
;   0xb746..0xb76c  (38 bytes)
DATA_ficha_B746:
	defb 006h,006h,0b2h,0b3h,050h,0b2h,0b3h,050h,0b4h,0b5h,082h,0b4h,0b5h,082h,0bch,050h	; b746  ....P..P.......P
	defb 056h,050h,0bdh,050h,050h,050h,086h,050h,050h,050h,050h,050h,083h,084h,050h,050h	; b756  VP.PPP.PPPPP..PP
	defb 050h,050h,050h,085h,052h,050h	; b766

; ----------------------------------------------------------------------
; DATOS ficha_B76C: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (106 bytes)
;   0xb76c..0xb7d6  (106 bytes)
DATA_ficha_B76C:
	defb 00dh,008h,000h,000h,095h,094h,0e5h,000h,000h,000h,000h,095h,0ech,0f7h,0b1h,08fh	; b76c  ................
	defb 093h,03ah,000h,096h,06ch,08ch,099h,08eh,08dh,039h,000h,079h,06eh,07ah,071h,070h	; b77c  .:..l....9.ynzqp
	defb 090h,03bh,000h,06dh,06fh,073h,072h,074h,091h,038h,036h,07ch,08bh,086h,07dh,088h	; b78c  ...mosrt.86|..}.
	defb 078h,000h,037h,097h,087h,08ah,089h,084h,092h,000h,0d6h,0e8h,0fdh,0fch,0fbh,0eeh	; b79c  x.7.............
	defb 0e6h,0e5h,0dah,0b1h,0edh,0f2h,0f9h,0e1h,0d1h,0e4h,0b9h,0a8h,0f6h,0e7h,0d9h,0d8h	; b7ac  ................
	defb 0e9h,0eah,0c8h,0a7h,0f0h,0f3h,0e2h,0d7h,0f8h,000h,0a2h,0d4h,0b1h,0b3h,0e2h,0d3h	; b7bc  ................
	defb 0d2h,000h,0a5h,0b0h,0c1h,0c1h,0e0h,0ebh,0d5h,000h	; b7cc  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B7D6: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (106 bytes)
;   0xb7d6..0xb840  (106 bytes)
DATA_ficha_B7D6:
	defb 00dh,008h,000h,000h,000h,0b5h,067h,068h,000h,000h,034h,066h,062h,0e1h,0c7h,0bch	; b7d6  ......gh..4fb...
	defb 068h,000h,033h,060h,061h,06ch,05fh,099h,069h,000h,035h,063h,043h,044h,04dh,041h	; b7e6  h.3`al_.i.5cCDMA
	defb 04ch,000h,032h,064h,047h,045h,046h,042h,040h,000h,000h,04bh,05bh,058h,059h,05eh	; b7f6  L.2dGEFB@..K[XY^
	defb 04fh,030h,000h,065h,057h,05ch,05dh,05ah,06ah,031h,0b5h,0b6h,0beh,0cbh,0cch,0cdh	; b806  O0.eW\]Zj1......
	defb 0b8h,0a6h,0b4h,0a1h,0b1h,0c9h,0c2h,0bdh,0e1h,0aah,0bah,0b9h,0a8h,0a9h,0b7h,0c6h	; b816  ................
	defb 0d8h,0e9h,000h,0c8h,0a7h,0b2h,0c3h,0c0h,0d7h,0f8h,000h,0a2h,0a3h,0b2h,0b3h,0e1h	; b826  ................
	defb 0a4h,0d2h,000h,0a5h,0bbh,0b0h,0c1h,0c1h,0e0h,0d5h	; b836  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B840: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (106 bytes)
;   0xb840..0xb8aa  (106 bytes)
DATA_ficha_B840:
	defb 00dh,008h,000h,000h,095h,094h,0e5h,000h,000h,000h,000h,095h,0ech,0f7h,0b1h,08fh	; b840  ................
	defb 093h,03ah,000h,096h,06ch,08ch,099h,08eh,08dh,039h,000h,079h,077h,076h,075h,070h	; b850  .:..l....9.ywvup
	defb 090h,03bh,000h,07bh,083h,082h,098h,074h,091h,038h,036h,07ch,07fh,07eh,07dh,088h	; b860  ...{...t.86|.~}.
	defb 078h,000h,037h,097h,081h,080h,089h,084h,092h,000h,0dch,0e8h,0fdh,0fch,0fbh,0eeh	; b870  x.7.............
	defb 0e6h,0f4h,0b9h,0fah,0edh,0f2h,0f9h,0d0h,0e9h,0eah,0c8h,0a7h,0f6h,0e7h,0d9h,0d7h	; b880  ................
	defb 0f8h,000h,0a2h,0d4h,0f0h,0f3h,0e2h,0d3h,0d2h,000h,0a5h,0b0h,0c1h,0c1h,0e0h,0ebh	; b890  ................
	defb 0a4h,0deh,0dfh,0f5h,0f5h,0efh,0f5h,0efh,0f5h,0ddh	; b8a0  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B8AA: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (106 bytes)
;   0xb8aa..0xb914  (106 bytes)
DATA_ficha_B8AA:
	defb 00dh,008h,000h,000h,000h,0b5h,067h,068h,000h,000h,034h,066h,062h,0e1h,0c7h,0bch	; b8aa  ......gh..4fb...
	defb 068h,000h,033h,060h,061h,06ch,05fh,099h,069h,000h,035h,063h,043h,048h,049h,04ah	; b8ba  h.3`al_.i.5cCHIJ
	defb 04ch,000h,032h,064h,047h,06bh,055h,056h,04eh,000h,000h,04bh,05bh,050h,051h,052h	; b8ca  L.2dGkUVN..K[PQR
	defb 04fh,030h,000h,065h,057h,05ch,053h,054h,06ah,031h,0c4h,0b6h,0beh,0cbh,0cch,0cdh	; b8da  O0.eW\STj1......
	defb 0b8h,0ach,0bah,0b9h,0a0h,0c9h,0c2h,0bdh,0cah,0e9h,000h,0c8h,0a7h,0a9h,0b7h,0c6h	; b8ea  ................
	defb 0d7h,0f8h,000h,0a2h,0a3h,0b2h,0c3h,0c0h,0a4h,0d2h,0aeh,0d4h,0bbh,0b0h,0c1h,0c1h	; b8fa  ................
	defb 0e0h,0d5h,0adh,0c5h,0bfh,0c5h,0bfh,0c5h,0c5h,0afh	; b90a  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B914: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb914..0xb91e  (10 bytes)
DATA_ficha_B914:
	defb 001h,008h,0abh,0f5h,0efh,0f5h,0efh,0f5h,0dbh,000h	; b914  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B91E: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb91e..0xb928  (10 bytes)
DATA_ficha_B91E:
	defb 001h,008h,0ffh,0feh,000h,000h,0ffh,0feh,000h,000h	; b91e  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B928: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb928..0xb932  (10 bytes)
DATA_ficha_B928:
	defb 001h,008h,000h,0ffh,0feh,0ffh,0feh,000h,000h,000h	; b928  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B932: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb932..0xb93c  (10 bytes)
DATA_ficha_B932:
	defb 001h,008h,000h,000h,0ceh,0cfh,000h,000h,0ceh,0cfh	; b932  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B93C: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb93c..0xb946  (10 bytes)
DATA_ficha_B93C:
	defb 001h,008h,000h,000h,000h,0ceh,0cfh,0ceh,0cfh,000h	; b93c  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B946: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb946..0xb950  (10 bytes)
DATA_ficha_B946:
	defb 001h,008h,000h,0abh,0c5h,0bfh,0c5h,0bfh,0c5h,0dbh	; b946  ..........

; ----------------------------------------------------------------------
; DATOS ficha_B950: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (83 bytes)
;   0xb950..0xb9a3  (83 bytes)
DATA_ficha_B950:
	defb 009h,009h,000h,051h,068h,06bh,075h,0abh,0a7h,050h,000h,051h,06ah,066h,073h,073h	; b950  ...Qhku..P.Qjfss
	defb 073h,065h,062h,050h,069h,06ch,073h,073h,073h,073h,0ach,063h,061h,072h,073h,073h	; b960  sebPilssss.carss
	defb 073h,073h,073h,073h,064h,0a0h,070h,082h,083h,073h,073h,073h,073h,077h,074h,084h	; b970  ssssd.p..sssswt.
	defb 085h,086h,087h,081h,073h,076h,0a4h,060h,0a9h,073h,073h,073h,073h,073h,079h,0a3h	; b980  ....sv.`.sssssy.
	defb 0a1h,05bh,0aah,0a6h,073h,073h,0a5h,078h,0a2h,05ah,000h,05bh,0a8h,07ch,07bh,07ah	; b990  .[..ss.x.Z.[.|{z
	defb 067h,05ah,000h	; b9a0

; ----------------------------------------------------------------------
; DATOS ficha_B9A3: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (26 bytes)
;   0xb9a3..0xb9bd  (26 bytes)
DATA_ficha_B9A3:
	defb 006h,004h,08ah,093h,098h,052h,055h,08bh,099h,053h,056h,091h,089h,000h,000h,088h	; b9a3  .....RU..SV.....
	defb 092h,000h,000h,08fh,054h,000h,000h,08eh,000h,000h	; b9b3  ....T.....

; ----------------------------------------------------------------------
; DATOS ficha_B9BD: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (26 bytes)
;   0xb9bd..0xb9d7  (26 bytes)
DATA_ficha_B9BD:
	defb 006h,004h,000h,090h,08ch,059h,000h,094h,095h,000h,000h,096h,097h,057h,000h,08dh	; b9bd  .....Y.......W..
	defb 058h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9cd  X.........

; ----------------------------------------------------------------------
; DATOS ficha_B9D7: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb9d7..0xb9e1  (10 bytes)
DATA_ficha_B9D7:
	defb 002h,004h,06dh,06eh,06fh,073h,07dh,07eh,07fh,080h	; b9d7  ..mnos}~..

; ----------------------------------------------------------------------
; DATOS ficha_B9E1: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (10 bytes)
;   0xb9e1..0xb9eb  (10 bytes)
DATA_ficha_B9E1:
	defb 002h,004h,070h,082h,083h,071h,084h,085h,086h,087h	; b9e1  ..p..q....

; ----------------------------------------------------------------------
; DATOS ficha_B9EB: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (34 bytes)
;   0xb9eb..0xba0d  (34 bytes)
DATA_ficha_B9EB:
	defb 008h,004h,000h,000h,000h,0e8h,0d6h,0d7h,0d8h,0d9h,09bh,09ch,09dh,050h,0b6h,09eh	; b9eb  .............P..
	defb 09fh,050h,0bfh,096h,097h,098h,000h,000h,0b7h,0b8h,000h,000h,000h,000h,000h,000h	; b9fb  .P..............
	defb 000h,000h	; ba0b

; ----------------------------------------------------------------------
; DATOS ficha_BA0D: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (34 bytes)
;   0xba0d..0xba2f  (34 bytes)
DATA_ficha_BA0D:
	defb 008h,004h,000h,000h,000h,0e8h,000h,000h,0d8h,0d9h,000h,0e7h,0deh,050h,0d4h,0d3h	; ba0d  .............P..
	defb 0a2h,050h,092h,093h,094h,095h,0c3h,0c4h,0c0h,0c1h,000h,000h,000h,000h,000h,000h	; ba1d  .P..............
	defb 000h,000h	; ba2d

; ----------------------------------------------------------------------
; DATOS ficha_BA2F: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (34 bytes)
;   0xba2f..0xba51  (34 bytes)
DATA_ficha_BA2F:
	defb 008h,004h,000h,000h,000h,0e8h,000h,000h,0d8h,0d9h,000h,000h,051h,050h,000h,052h	; ba2f  ............QP.R
	defb 050h,050h,000h,053h,050h,0a5h,000h,054h,0adh,0ach,000h,0b0h,0b1h,000h,000h,000h	; ba3f  PP.SP..T........
	defb 000h,000h	; ba4f

; ----------------------------------------------------------------------
; DATOS ficha_BA51: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (98 bytes)
;   0xba51..0xbab3  (98 bytes)
DATA_ficha_BA51:
	defb 008h,00ch,0e9h,0eah,0ebh,0ech,0edh,07eh,07fh,080h,081h,082h,083h,084h,0dah,0dbh	; ba51  .......~........
	defb 0dch,055h,0ddh,072h,088h,088h,088h,088h,086h,085h,08eh,08fh,090h,091h,0a3h,06bh	; ba61  .U.r...........k
	defb 088h,088h,088h,088h,06dh,075h,056h,0cfh,0d0h,0d1h,050h,06ch,088h,088h,06fh,06eh	; ba71  ....muV...Pl..on
	defb 058h,0a0h,0a6h,069h,0a7h,065h,050h,000h,000h,000h,000h,000h,000h,000h,0bbh,0bch	; ba81  X..i.eP.........
	defb 0bdh,0b9h,064h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bah,0b2h,000h	; ba91  ..d.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c8h,0e3h,000h,000h,000h,000h,000h	; baa1  ................
	defb 000h,000h	; bab1

; ----------------------------------------------------------------------
; DATOS ficha_BAB3: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (98 bytes)
;   0xbab3..0xbb15  (98 bytes)
DATA_ficha_BAB3:
	defb 008h,00ch,08bh,08ch,08dh,0eeh,0edh,07eh,07fh,080h,081h,082h,083h,084h,07bh,07ch	; bab3  .......~......{|
	defb 07dh,067h,0ddh,072h,088h,088h,088h,088h,086h,085h,07ah,079h,078h,0cdh,0a4h,06bh	; bac3  }g.r......zyx..k
	defb 088h,088h,088h,088h,06dh,075h,068h,0aeh,0d2h,0ceh,050h,06ch,088h,088h,06fh,06eh	; bad3  ....muh...Pl..on
	defb 058h,0a0h,099h,0dfh,09ah,065h,050h,000h,000h,000h,000h,000h,000h,000h,0e0h,0e1h	; bae3  X....eP.........
	defb 0beh,0b9h,064h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bah,0b2h,000h	; baf3  ..d.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c8h,0e3h,000h,000h,000h,000h,000h	; bb03  ................
	defb 000h,000h	; bb13

; ----------------------------------------------------------------------
; DATOS ficha_BB15: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (38 bytes)
;   0xbb15..0xbb3b  (38 bytes)
DATA_ficha_BB15:
	defb 004h,009h,065h,050h,06ah,087h,071h,05fh,050h,062h,061h,0b9h,064h,0afh,077h,074h	; bb15  ..ePj.q_Pba.d.wt
	defb 060h,050h,0b5h,000h,0bah,0b2h,0b4h,089h,08ah,0c6h,063h,066h,000h,0c8h,0e3h,000h	; bb25  `P........cf....
	defb 000h,000h,0cch,0e2h,0e5h,000h	; bb35

; ----------------------------------------------------------------------
; DATOS ficha_BB3B: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (38 bytes)
;   0xbb3b..0xbb61  (38 bytes)
DATA_ficha_BB3B:
	defb 004h,009h,0a8h,0a9h,057h,073h,071h,070h,050h,0a1h,061h,059h,05ah,0abh,076h,074h	; bb3b  ....WsqpP.aYZ.vt
	defb 0aah,05bh,05ch,05dh,0b3h,000h,0c5h,089h,08ah,0c7h,000h,0d5h,05eh,0e4h,000h,0cbh	; bb4b  .[\]........^...
	defb 000h,0c9h,0cah,000h,000h,0e6h	; bb5b

; ----------------------------------------------------------------------
; DATOS ficha_BB61: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (3 bytes)
;   0xbb61..0xbb64  (3 bytes)
DATA_ficha_BB61:
	defb 001h,001h,0c6h	; bb61

; ----------------------------------------------------------------------
; DATOS ficha_BB64: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (3 bytes)
;   0xbb64..0xbb67  (3 bytes)
DATA_ficha_BB64:
	defb 001h,001h,096h	; bb64

; ----------------------------------------------------------------------
; DATOS ficha_BB67: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (3 bytes)
;   0xbb67..0xbb6a  (3 bytes)
DATA_ficha_BB67:
	defb 001h,001h,0c5h	; bb67

; ----------------------------------------------------------------------
; DATOS ficha_BB6A: ficha de la tabla 0xB362 (p01:610E lee los dos primeros
;   bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla; lo
;   leen p01:610E (17 bytes)
;   0xbb6a..0xbb7b  (17 bytes)
DATA_ficha_BB6A:
	defb 003h,005h,000h,000h,000h,000h,000h,000h,06eh,04eh,04fh,050h,032h,071h,033h,05ah	; bb6a  ........nNOP2q3Z
	defb 072h	; bb7a

; ----------------------------------------------------------------------
; DATOS resto_BB7B: lo apuntan con el banco puesto p00:587F (0xBB86); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:587F (17 bytes)
;   0xbb7b..0xbb8c  (17 bytes)
DATA_resto_BB7B:
	defb 003h,005h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,000h,0bah,0bbh,0bch,0bdh,000h,0beh	; bb7b  ................
	defb 072h	; bb8b

; ----------------------------------------------------------------------
; DATOS recorridos: 6 bytes por fase (0xE241 de 1 a 9): donde empieza y donde
;   acaba el mapa (palabras que p00:5885 copia a 0xE321 y 0xE323) y otra
;   palabra que va a 0xE325 (p00:587F: 0xBB86 + 6 x fase); lo leen p00:5882
;   (54 bytes)
;   0xbb8c..0xbbc2  (54 bytes)
DATA_recorridos:
	defb 040h,000h,060h,001h,01ch,001h	; bb8c
	defb 040h,000h,0e0h,001h,0bfh,001h	; bb92
	defb 040h,000h,0a0h,001h,09fh,001h	; bb98
	defb 040h,000h,080h,001h,07fh,001h	; bb9e
	defb 060h,000h,0a0h,001h,0bfh,001h	; bba4
	defb 040h,000h,0e0h,001h,0dfh,001h	; bbaa
	defb 020h,000h,020h,001h,03fh,001h	; bbb0
	defb 020h,000h,080h,001h,09fh,001h	; bbb6
	defb 020h,000h,0e0h,001h,0ffh,001h	; bbbc

; ----------------------------------------------------------------------
; DATOS relleno_BBC2: 62 bytes a 0xFF entre los recorridos y lo de detras:
;   relleno; lo leen nadie (62 bytes)
;   0xbbc2..0xbc00  (62 bytes)
DATA_relleno_BBC2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf2  ..............

; ======================================================================
; CODIGO 0xbc00..0xbc6d  (109 bytes)
; ======================================================================


L_BC00:
	ld a,(0e3e0h)		;bc00   ; al final de la fase 3 (0xE3E0, p02:8835) los caracteres del escenario caen, columna a columna
	or a			;bc03
	ret z			;bc04   ; sin 0xE3E0, nada
	ld a,(0e3e1h)		;bc05   ; 0xE3E1 = 1: en marcha (p09:BCBD); 0: lo prepara
	dec a			;bc08
	jp z,L_BCBD		;bc09
	ld ix,0ea00h		;bc0c   ; las 32 columnas de 0xEA00 (8 bytes cada una)
	ld b,020h		;bc10   ; B = 32
L_BC12:
	xor a			;bc12   ; IX+00 = 1 (esperando), IX+01 e IX+02 a 0
	ld (ix+001h),a		;bc13
	ld (ix+002h),a		;bc16
	inc a			;bc19
	ld (ix+000h),a		;bc1a
	ld a,b			;bc1d   ; IX+04 = su fila de arriba: un nibble del byte 0xBC6D + (columna - 1) / 2
	dec a			;bc1e   ; (B - 1) / 2
	srl a		;bc1f
	ld hl,0bc6dh		;bc21
	call 04085h		;bc24   ; hl_mas_a: HL = HL + A
	ld a,b			;bc27
	rra			;bc28   ; el bit 0 de la columna
	ld a,(hl)			;bc29
	jr nc,L_BC30		;bc2a
	rra			;bc2c   ; la cifra alta
	rra			;bc2d
	rra			;bc2e
	rra			;bc2f
L_BC30:
	and 00fh		;bc30   ; (el alto con la columna impar, el bajo con la par)
	ld (ix+004h),a		;bc32
	ld a,b			;bc35   ; IX+03 = su x: (columna - 1) x 8
	dec a			;bc36
	rla			;bc37   ; x 8
	rla			;bc38
	rla			;bc39
	and 0f8h		;bc3a
	ld (ix+003h),a		;bc3c
	ld de,00008h		;bc3f   ; la siguiente
	add ix,de		;bc42   ; la siguiente (8 bytes)
	djnz L_BC12		;bc44
	ld hl,0e3e4h		;bc46   ; 0xE3E4 = 0xFF y en marcha (0xE3E1 = 1)
	ld (hl),0ffh		;bc49
	ld hl,0e3e1h		;bc4b
	inc (hl)			;bc4e
L_BC4F:
	ld c,00fh		;bc4f   ; la espera hasta la siguiente: 0xE3E4 baja cada vez
	ld hl,0e3e4h		;bc51
	dec (hl)			;bc54   ; 0xE3E4 - 1
	ld a,(hl)			;bc55
	cp 0a0h		;bc56   ; 1 a 0x10 cuadros mientras 0xE3E4 >= 0xA0, 1 a 8 hasta 0x40, luego 1 a 4
	jr nc,L_BC64		;bc58
	ld c,007h		;bc5a   ; C = 7
	cp 040h		;bc5c
	jr nc,L_BC64		;bc5e
	ld c,003h		;bc60   ; C = 3 y 0xE3E4 = 2
	ld (hl),002h		;bc62
L_BC64:
	call 04540h		;bc64   ; 0xE3E3 = (azar & C) + 1
	and c			;bc67   ; & C, + 1
	inc a			;bc68
	ld (0e3e3h),a		;bc69
	ret			;bc6c

; ----------------------------------------------------------------------
; DATOS resto_BC6D: lo apuntan con el banco puesto p09:BC21 (0xBC6D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p09:BC21 (80 bytes)
;   0xbc6d..0xbcbd  (80 bytes)
DATA_resto_BC6D:
	defb 0eeh,0ddh,0ddh,0ddh,0eeh,0eeh,0deh,0eeh,0ddh,0ddh,0deh,0eeh,0eeh,0ddh,0deh,0eeh	; bc6d  ................
	defb 039h,039h,000h,000h,000h,000h,000h,000h,039h,039h,039h,039h,000h,000h,039h,039h	; bc7d  99......9999..99
	defb 000h,000h,000h,000h,000h,000h,039h,039h,039h,039h,000h,000h,000h,000h,039h,039h	; bc8d  ......9999....99
	defb 000h,000h,000h,000h,000h,000h,000h,000h,039h,039h,039h,039h,000h,000h,000h,000h	; bc9d  ........9999....
	defb 000h,000h,000h,000h,039h,039h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcad  ....99..........

; ======================================================================
; CODIGO 0xbcbd..0xbe4d  (400 bytes)
; ======================================================================


L_BCBD:
	call L_BD85		;bcbd   ; en marcha: echa a caer otra (p09:BD85) y mueve las que caen
	ld ix,0ea00h		;bcc0   ; las 32 columnas
	ld b,020h		;bcc4
L_BCC6:
	ld a,(ix+000h)		;bcc6   ; cada columna con IX+00 de 2 en adelante
	sub 002h		;bcc9
	jr c,L_BCD2		;bccb
	push bc			;bccd   ; p09:BCDA
	call L_BCDA		;bcce
	pop bc			;bcd1
L_BCD2:
	ld de,00008h		;bcd2   ; la siguiente
	add ix,de		;bcd5   ; la siguiente (8 bytes)
	djnz L_BCC6		;bcd7
	ret			;bcd9
L_BCDA:
	dec a			;bcda   ; segun IX+00: 3 parpadea, 4 cae; 2 empieza
	jr z,L_BD05		;bcdb
	dec a			;bcdd
	jr z,L_BD49		;bcde
	ld (ix+006h),a		;bce0   ; 2: IX+06 = 0xFE, la y = la fila x 8 (IX+02)
	ld a,(ix+004h)		;bce3   ; la fila x 8
	rla			;bce6
	rla			;bce7
	rla			;bce8
	and 0f8h		;bce9
	ld (ix+002h),a		;bceb
	ld l,a			;bcee   ; IX+05 = el caracter del escenario en (y, x); IX+07 = 0
	ld h,(ix+003h)		;bcef
	call 05168h		;bcf2
	ld a,(hl)			;bcf5   ; el caracter que hay
	ld (ix+005h),a		;bcf6
	ld (ix+007h),000h		;bcf9
	inc (ix+000h)		;bcfd   ; IX+00 = 3 y 0x20 cuadros (IX+01)
	ld (ix+001h),020h		;bd00   ; IX+01 = 0x20
	ret			;bd04
L_BD05:
	dec (ix+001h)		;bd05   ; 3: cada 4 cuadros el caracter y el 0 se cambian (parpadea)
	jr z,L_BD1D		;bd08   ; a 0, p09:BD1D
	ld a,(ix+001h)		;bd0a
	and 003h		;bd0d   ; cada 4
	ret nz			;bd0f
	ld a,(ix+005h)		;bd10   ; el caracter <-> el 0 de IX+07
	ld b,(ix+007h)		;bd13
	ld (ix+005h),b		;bd16
	ld (ix+007h),a		;bd19
	ret			;bd1c
L_BD1D:
	ld a,(ix+007h)		;bd1d   ; al acabar, el caracter otra vez, IX+00 = 4 y el sonido 0x1B
	or a			;bd20   ; si el caracter quedo en IX+07, vuelve a IX+05
	jr z,L_BD26		;bd21
	ld (ix+005h),a		;bd23
L_BD26:
	inc (ix+000h)		;bd26   ; IX+00 + 1
	call 042a6h		;bd29   ; sonido_1B: pide el sonido 0x1B
L_BD2C:
	ld (ix+001h),004h		;bd2c   ; IX+01 = la espera de cada paso: 4, 3 desde IX+06 = 6, 2 desde 0x0B, 1 desde 0x10
	inc (ix+006h)		;bd30   ; IX+06 + 1: cada vez mas deprisa
	ld a,(ix+006h)		;bd33
	cp 006h		;bd36   ; hasta 6, 4 cuadros
	ret c			;bd38
	dec (ix+001h)		;bd39
	cp 00bh		;bd3c   ; hasta 0x0B, 3
	ret c			;bd3e
	dec (ix+001h)		;bd3f
	cp 010h		;bd42   ; hasta 0x10, 2; luego 1
	ret c			;bd44
	dec (ix+001h)		;bd45
	ret			;bd48
L_BD49:
	dec (ix+001h)		;bd49   ; 4: cada IX+01 cuadros, 8 mas abajo
	ret nz			;bd4c
	call L_BD2C		;bd4d   ; la espera siguiente (p09:BD2C)
	ld a,(ix+002h)		;bd50
	add a,008h		;bd53   ; + 8
	ld (ix+002h),a		;bd55
	ld l,a			;bd58   ; en el sitio nuevo, un caracter que no sea 0: se para
	ld h,(ix+003h)		;bd59
	call 05168h		;bd5c   ; su sitio en el escenario (p00:5168)
	ld a,(hl)			;bd5f
	or a			;bd60
	ret z			;bd61
	dec (ix+004h)		;bd62   ; la fila de arriba una menos (IX+04); queda mas: IX+00 = 1 (otra vez esperando)
	ld a,(ix+004h)		;bd65   ; IX+04 - 1
	inc a			;bd68
	jr z,L_BD70		;bd69
	ld (ix+000h),001h		;bd6b   ; IX+00 = 1
	ret			;bd6f
L_BD70:
	ld (ix+000h),a		;bd70   ; acabada la columna, IX+00 = 0; acabadas las 0x20 (0xE3E2), 0xE3E0-0xE3E3 a 0
	ld hl,0e3e2h		;bd73   ; 0xE3E2 - 1
	dec (hl)			;bd76
	ret nz			;bd77
	ld de,0e3e1h		;bd78
	ld hl,0e3e0h		;bd7b
	ld bc,00003h		;bd7e   ; los 3 de detras a 0 tambien
	ld (hl),b			;bd81
	ldir		;bd82
	ret			;bd84
L_BD85:
	ld hl,0e3e3h		;bd85   ; al acabar la espera 0xE3E3, otra; y una columna al azar (0 a 31)
	dec (hl)			;bd88   ; 0xE3E3 - 1
	ret nz			;bd89
	call L_BC4F		;bd8a   ; la espera siguiente (p09:BC4F)
	call 04540h		;bd8d
	and 01fh		;bd90   ; & 0x1F
	rla			;bd92   ; x 8
	rla			;bd93
	rla			;bd94
	and 0f8h		;bd95
	ld hl,0ea00h		;bd97   ; HL = 0xEA00 + eso
	call 04085h		;bd9a   ; hl_mas_a: HL = HL + A
	ld b,020h		;bd9d   ; B = 32
L_BD9F:
	ld a,(hl)			;bd9f   ; desde ella, la primera que espera (IX+00 = 1), dando la vuelta en 0xEB00
	dec a			;bda0
	jr z,L_BDB5		;bda1
	ld de,00008h		;bda3   ; la siguiente (8 bytes)
	add hl,de			;bda6
	ld de,0eb00h		;bda7   ; apunta a los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)
	call 00020h		;bdaa   ; BIOS DCOMPR - Compares HL with DE
	jr nz,L_BDB2		;bdad   ; al llegar a 0xEB00, otra vez desde 0xEA00
	ld hl,0ea00h		;bdaf
L_BDB2:
	djnz L_BD9F		;bdb2   ; las 32
	ret			;bdb4
L_BDB5:
	inc (hl)			;bdb5   ; IX+00 = 2: empieza
	ret			;bdb6
L_BDB7:
	ld ix,0ea00h		;bdb7   ; las que caen, a su sitio en el escenario
	ld b,020h		;bdbb   ; B = 32
L_BDBD:
	ld a,(ix+000h)		;bdbd   ; cada columna con IX+00 de 2 en adelante
	sub 002h		;bdc0
	call nc,L_BDCD		;bdc2   ; con IX+00 de 2 en adelante
	ld de,00008h		;bdc5   ; la siguiente (8 bytes)
	add ix,de		;bdc8
	djnz L_BDBD		;bdca
	ret			;bdcc
L_BDCD:
	ld h,(ix+003h)		;bdcd   ; su caracter (IX+05) en (y, x)
	ld l,(ix+002h)		;bdd0
	call 05168h		;bdd3   ; su sitio en el escenario (p00:5168)
	ld a,(ix+005h)		;bdd6   ; su caracter
	ld (hl),a			;bdd9
	ret			;bdda
L_BDDB:
	ld ix,0ea00h		;bddb   ; las que caen, fuera del escenario
	ld b,020h		;bddf   ; B = 32
L_BDE1:
	ld a,(ix+000h)		;bde1   ; cada columna con IX+00 de 2 en adelante
	sub 002h		;bde4
	call nc,L_BDF1		;bde6   ; con IX+00 de 2 en adelante
	ld de,00008h		;bde9   ; la siguiente (8 bytes)
	add ix,de		;bdec
	djnz L_BDE1		;bdee
	ret			;bdf0
L_BDF1:
	ld h,(ix+003h)		;bdf1   ; un 0 en (y, x)
	ld l,(ix+002h)		;bdf4
	call 05168h		;bdf7   ; su sitio en el escenario
	xor a			;bdfa
	ld (hl),a			;bdfb
	ret			;bdfc
L_BDFD:
	call L_BE32		;bdfd   ; la ficha del tipo 5 de 0xE900 al crearla (p01:6332): con el scroll en uno de sus sitios, el bit 2 de IX+0B
	ld a,b			;be00   ; en el 3 o el 4 (0x190, 0x198), tambien el bit 3
	cp 003h		;be01
	jr c,L_BE09		;be03
	set 3,(ix+00bh)		;be05
L_BE09:
	call L_BEC3		;be09   ; sus pasos (IX+0E), IX+02 = 0x48, IX+0D = 0xFF, 8 x 8 caracteres
	ld (ix+002h),048h		;be0c
	ld (ix+00dh),0ffh		;be10
	ld (ix+009h),008h		;be14   ; IX+09 = 8, IX+0A = 8
	ld (ix+00ah),008h		;be18
	ld (ix+007h),015h		;be1c   ; el dibujo 0x15 y 8 hacia abajo (IX+0F); con el bit 0 de IX+0B, el 0x17 y hacia arriba
	ld (ix+00fh),008h		;be20
	ld a,(ix+00bh)		;be24   ; el bit 0 de IX+0B
	rra			;be27
	ret nc			;be28
	ld (ix+007h),017h		;be29
	ld (ix+00fh),0f8h		;be2d
	ret			;be31
L_BE32:
	ld b,008h		;be32   ; B = cual de las palabras de 0xBE4D (0xD6, 0x158, 0x190, 0x198; las 4 de despues ya son codigo) es el scroll; 0 ninguna
L_BE34:
	push bc			;be34   ; B = 8 palabras
	ld a,b			;be35
	ld hl,L_BE48+3		;be36
	call 044f3h		;be39   ; palabra_de_hl: DE = la palabra HL + 2 x A
	ld hl,(0e243h)		;be3c   ; contra el scroll (0xE243)
	call 00020h		;be3f   ; BIOS DCOMPR - Compares HL with DE
	pop bc			;be42   ; la que coincide: p09:BE48
	jr z,L_BE48		;be43
	djnz L_BE34		;be45   ; la siguiente
	ret			;be47
L_BE48:
	set 2,(ix+00bh)		;be48   ; encontrado: el bit 2 de IX+0B
	ret			;be4c

; ----------------------------------------------------------------------
; DATOS tabla_BE4D: el principio de las 8 palabras que p09:BE36 lee con B de 8
;   a 1 (0xBE4B + 2 x B); las 4 de detras ya son codigo; lo leen p09:BE39 (8
;   bytes)
;   0xbe4d..0xbe55  (8 bytes)
DATA_tabla_BE4D:
	defw 000d6h,00158h,00190h,00198h	; be4d

; ======================================================================
; CODIGO 0xbe55..0xbef8  (163 bytes)
; ======================================================================


L_BE55:
	bit 1,(ix+00bh)		;be55   ; cada cuadro (p01:6F9C); con el bit 1 de IX+0B, nada; segun su paso:
	ret nz			;be59
	ld a,(ix+001h)		;be5a   ; su paso (IX+01)
	dec a			;be5d
	jr z,L_BE86		;be5e
	dec a			;be60
	jr z,L_BEB0		;be61
	dec a			;be63
	jr z,L_BED9		;be64
	dec (ix+002h)		;be66   ; 0: IX+02 baja; a 0x10, el dibujo siguiente; a 0, el paso 1
	jr z,L_BE75		;be69
	ld a,(ix+002h)		;be6b   ; a 0x10, el dibujo siguiente
	cp 010h		;be6e
	ret nz			;be70
	inc (ix+007h)		;be71
	ret			;be74
L_BE75:
	inc (ix+001h)		;be75   ; IX+01 + 1
L_BE78:
	ld a,010h		;be78   ; IX+02 = 0x10 (8 con el bit 2 de IX+0B)
	bit 2,(ix+00bh)		;be7a   ; con el bit 2 de IX+0B, 8
	jr z,L_BE82		;be7e
	ld a,008h		;be80
L_BE82:
	ld (ix+002h),a		;be82
	ret			;be85
L_BE86:
	ld a,(ix+006h)		;be86   ; 1: con la x por debajo de 8, el paso 2 ya
	cp 008h		;be89   ; x < 8: p09:BEAB
	jr c,L_BEAB		;be8b
	dec (ix+002h)		;be8d   ; cada IX+02 cuadros un paso; acabados los de IX+0E, IX+02 = 4 y el paso 2
	ret nz			;be90
	dec (ix+00eh)		;be91   ; IX+0E - 1
	jr z,L_BEA3		;be94
	call L_BE78		;be96
L_BE99:
	ld a,(ix+004h)		;be99   ; la y + IX+0F (8 o -8)
	add a,(ix+00fh)		;be9c   ; + IX+0F
	ld (ix+004h),a		;be9f
	ret			;bea2
L_BEA3:
	ld (ix+002h),004h		;bea3
	inc (ix+001h)		;bea7   ; IX+01 + 1
	ret			;beaa
L_BEAB:
	inc (ix+001h)		;beab   ; IX+01 + 1
	jr L_BEB4		;beae
L_BEB0:
	dec (ix+002h)		;beb0   ; 2: al acabar IX+02, el paso 3
	ret nz			;beb3
L_BEB4:
	ld (ix+002h),001h		;beb4   ; IX+02 = 1 y el paso siguiente
	inc (ix+001h)		;beb8   ; IX+01 + 1
L_BEBB:
	ld a,(ix+00fh)		;bebb   ; el sentido al reves (IX+0F)
	neg		;bebe
	ld (ix+00fh),a		;bec0
L_BEC3:
	ld a,005h		;bec3   ; IX+0E = cuantos pasos: 5; 9 con el bit 2 de IX+0B; 7 con los bits 2 y 3
	bit 2,(ix+00bh)		;bec5   ; con el bit 2 de IX+0B, 9
	jr z,L_BED5		;bec9
	ld a,009h		;becb
	bit 3,(ix+00bh)		;becd   ; y con el 3, 7
	jr z,L_BED5		;bed1
	ld a,007h		;bed3
L_BED5:
	ld (ix+00eh),a		;bed5
	ret			;bed8
L_BED9:
	dec (ix+002h)		;bed9   ; 3: vuelve, un paso cada cuadro
	ret nz			;bedc
	dec (ix+00eh)		;bedd   ; IX+0E - 1
	jr z,L_BEE8		;bee0
	ld (ix+002h),001h		;bee2   ; IX+02 = 1
	jr L_BE99		;bee6
L_BEE8:
	call 042abh		;bee8   ; al acabar, el sonido 0x1C, IX+02 = 0x20, el dibujo de antes y otra vez el paso 0
	ld (ix+002h),020h		;beeb   ; IX+02 = 0x20
	dec (ix+007h)		;beef   ; el dibujo - 1
	ld (ix+001h),000h		;bef2   ; IX+01 = 0
	jr L_BEBB		;bef6

; ----------------------------------------------------------------------
; DATOS relleno_ff: 264 bytes a 0xFF hasta el final del banco: relleno; lo
;   leen nadie (264 bytes)
;   0xbef8..0xc000  (264 bytes)
DATA_relleno_ff:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf08  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf18  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf28  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf38  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf48  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf58  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf68  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf78  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf88  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf98  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff8  ........
