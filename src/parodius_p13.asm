; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 13 (se ejecuta en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS rachas_9FDB_cola: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter
;   desde el 80, ficha 0 de la lista de caracteres 0x634C (p00:4925) (sigue
;   del banco 12); lo leen p00:44B3 (23 bytes)
;   0xa000..0xa017  (23 bytes)
DATA_rachas_9FDB_cola:
	defb 001h,005h,003h,002h,001h,002h,000h,08ah,040h,060h,0e0h,0c0h,080h,000h,03eh,078h	; a000  ........@`....>x
	defb 0e0h,080h,008h,000h,004h,080h,000h	; a010

; ----------------------------------------------------------------------
; DATOS rachas_A017: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 96, ficha 1 de la lista de caracteres 0x634C (p00:4925); lo leen
;   p00:44B3 (438 bytes)
;   0xa017..0xa1cd  (438 bytes)
DATA_rachas_A017:
	defb 083h,000h,040h,040h,004h,0feh,0aeh,0fch,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0fch	; a017  ..@@............
	defb 0f0h,0f8h,0fch,0feh,060h,030h,000h,000h,00ch,086h,086h,080h,043h,0c3h,041h,0c1h	; a027  ....`0......C.A.
	defb 0e1h,0e0h,0a0h,0e0h,060h,0c0h,0e0h,0a0h,000h,0c0h,0f0h,068h,0fch,0dah,0ffh,0fdh	; a037  ....`......h....
	defb 0f8h,0e7h,09fh,0bfh,07fh,003h,0ffh,086h,0f8h,0e0h,080h,0fch,0f0h,080h,004h,000h	; a047  ................
	defb 092h,001h,00fh,03fh,0cfh,0bfh,0ffh,007h,007h,00fh,00fh,01fh,01fh,03fh,03fh,00fh	; a057  ...?.........??.
	defb 01fh,03fh,07fh,004h,0ffh,090h,000h,01fh,001h,01fh,07fh,0f0h,08fh,03fh,0fbh,0ffh	; a067  .?...........?..
	defb 0dfh,0f7h,0ffh,0bfh,0ffh,07fh,006h,0ffh,082h,0feh,0fdh,005h,0ffh,083h,07fh,0abh	; a077  ................
	defb 055h,005h,0ffh,08bh,0feh,06bh,056h,0ffh,0ffh,0feh,0ffh,0feh,0fdh,0fah,0f8h,004h	; a087  U....kV.........
	defb 0ffh,085h,0bfh,077h,04fh,01bh,03fh,004h,07fh,00bh,0ffh,006h,020h,004h,000h,084h	; a097  ...wO.?..... ...
	defb 05eh,0ffh,0dbh,0a6h,004h,0ffh,096h,0fdh,0ffh,0fdh,0fdh,0fch,0f8h,0e0h,0f0h,0d0h	; a0a7  ^...............
	defb 0e0h,0f0h,0d0h,0f0h,0a0h,0f0h,070h,0f0h,0e0h,000h,001h,007h,01ch,003h,0f8h,002h	; a0b7  ......p.........
	defb 0f0h,002h,0e0h,0b9h,0c0h,000h,001h,00fh,0fch,0c0h,000h,0f8h,000h,0f0h,000h,000h	; a0c7  ................
	defb 0a1h,0ffh,0feh,000h,0e8h,00fh,0c0h,0f0h,0fah,0ffh,0ffh,01fh,00bh,0fdh,0feh,0a8h	; a0d7  ................
	defb 0fdh,0c0h,07eh,07fh,03fh,02ah,015h,05fh,0b2h,04fh,0d0h,0b5h,02dh,0a8h,0f6h,05eh	; a0e7  ..~.?*._.O..-..^
	defb 0f1h,005h,02eh,0b7h,0beh,0bfh,04fh,07fh,09fh,07fh,0e9h,040h,0edh,003h,0ffh,0e9h	; a0f7  ......O....@....
	defb 01fh,0a5h,01bh,006h,0d3h,0f5h,0aah,080h,0e0h,05bh,024h,080h,03fh,05fh,0abh,006h	; a107  .........[$.?_..
	defb 00fh,064h,009h,000h,040h,0fch,0fah,0a8h,0fah,0c0h,07fh,07fh,03fh,04ch,0cch,0c4h	; a117  .d..@.......?L..
	defb 060h,038h,08fh,060h,0d5h,08ch,00fh,0deh,03eh,079h,0c6h,02bh,0bfh,007h,01fh,01fh	; a127  `8.`....>y.+....
	defb 06fh,0bfh,0e9h,040h,0edh,079h,007h,00fh,00fh,01fh,03eh,07ch,0f0h,038h,0c8h,0f4h	; a137  o..@.y....>|.8..
	defb 0f8h,0fch,0bch,07ch,0fah,000h,001h,007h,00fh,00eh,00eh,00fh,00fh,0ffh,0feh,0fch	; a147  ...|............
	defb 0f3h,08fh,07fh,0feh,0feh,064h,0feh,0bch,0d3h,06dh,09dh,03dh,0fbh,03fh,03eh,039h	; a157  .....d...m.=.?>9
	defb 077h,077h,066h,026h,002h,01eh,01eh,01ch,01ch,003h,00ch,082h,008h,0f0h,003h,0e1h	; a167  wwf&............
	defb 0d4h,061h,043h,003h,00fh,00eh,03fh,0a0h,0ech,0f3h,0f7h,0fah,07dh,0f0h,0cfh,007h	; a177  .aC...?.....}...
	defb 038h,0ffh,01fh,003h,0feh,0fah,0f4h,0ech,0dch,0b8h,078h,0f8h,0f0h,038h,070h,0ffh	; a187  8.........x..8p.
	defb 05eh,0a6h,078h,063h,01fh,07bh,03fh,01fh,01ch,013h,03fh,07fh,0f8h,0e5h,0deh,02eh	; a197  ^.xc.{?...?.....
	defb 0f4h,0e0h,0f0h,0b0h,0ffh,0f8h,006h,07fh,07fh,07eh,079h,037h,00fh,0feh,0f0h,0cfh	; a1a7  .........~y7....
	defb 09fh,07eh,0fch,0f8h,0e0h,0cch,0feh,003h,0cfh,0b7h,07ah,0fch,0b9h,005h,079h,03eh	; a1b7  .~........z...y>
	defb 09fh,0efh,0e6h,0f0h,0f0h,000h	; a1c7

; ----------------------------------------------------------------------
; DATOS rachas_A1CD: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 154, ficha 2 de la lista de caracteres 0x634C (p00:4925); lo leen
;   p00:44B3 (9 bytes)
;   0xa1cd..0xa1d6  (9 bytes)
DATA_rachas_A1CD:
	defb 083h,010h,028h,028h,003h,044h,00ah,082h,000h	; a1cd  ..((.D...

; ----------------------------------------------------------------------
; DATOS rachas_A1D6: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x634C (p00:4925); lo leen
;   p00:44B3 (24 bytes)
;   0xa1d6..0xa1ee  (24 bytes)
DATA_rachas_A1D6:
	defb 00eh,071h,006h,0f1h,00ch,0b1h,005h,0a1h,003h,091h,003h,0a1h,004h,091h,084h,0b1h	; a1d6  .q..............
	defb 0f1h,0f1h,0b1h,003h,0a1h,01ah,091h,000h	; a1e6  ........

; ----------------------------------------------------------------------
; DATOS rachas_A1EE: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 96, ficha 1 de la lista de caracteres 0x634C (p00:4925); lo leen
;   p00:44B3 (219 bytes)
;   0xa1ee..0xa2c9  (219 bytes)
DATA_rachas_A1EE:
	defb 003h,0f7h,011h,071h,027h,0f7h,009h,071h,083h,0f1h,0f7h,0f7h,012h,0f1h,081h,071h	; a1ee  ...q'..q.......q
	defb 013h,0f7h,018h,0fdh,01bh,0f1h,008h,0f7h,081h,0f1h,00ah,0f7h,081h,0ffh,022h,0f7h	; a1fe  ..............".
	defb 002h,071h,007h,0f7h,081h,091h,006h,0f7h,08ch,0f1h,091h,0f1h,0f1h,0f9h,0f1h,0f8h	; a20e  .q..............
	defb 081h,091h,0f1h,0fdh,0fdh,003h,0d1h,002h,0e1h,082h,0f1h,0fdh,003h,0d1h,002h,091h	; a21e  ................
	defb 081h,0e1h,003h,0f1h,084h,091h,0f1h,081h,098h,00ah,0f9h,003h,0fdh,004h,0d1h,081h	; a22e  ................
	defb 041h,003h,0fdh,004h,0d1h,08eh,041h,0f1h,0f1h,0f9h,0f1h,0f8h,081h,091h,0f1h,0f1h	; a23e  A.....A.........
	defb 074h,0f4h,0f5h,0f1h,003h,0e1h,091h,071h,075h,071h,0f1h,0f1h,0e1h,091h,0e1h,0f1h	; a24e  t......quq......
	defb 0f1h,091h,0f1h,081h,098h,0f9h,0f9h,091h,009h,0a1h,008h,0b1h,081h,0f1h,008h,0b1h	; a25e  ................
	defb 002h,091h,088h,0a1h,0b1h,0bah,0a1h,091h,0a9h,091h,091h,006h,0a1h,006h,091h,00eh	; a26e  ................
	defb 0a1h,085h,091h,0a1h,0b1h,0fbh,0a1h,006h,0b1h,002h,0fbh,003h,0bah,082h,091h,0b1h	; a27e  ................
	defb 004h,0a1h,004h,0b1h,09bh,0fbh,0b1h,0a1h,091h,0a1h,0a1h,0b1h,0b1h,0a1h,0a1h,091h	; a28e  ................
	defb 0a1h,0a1h,0b1h,0b9h,0a1h,0a9h,091h,091h,0a1h,0a1h,091h,011h,0b1h,0fbh,0bah,0a9h	; a29e  ................
	defb 003h,091h,085h,0a1h,0b1h,0fbh,0b9h,0a1h,004h,0a9h,088h,0a1h,0b1h,0fbh,0a1h,091h	; a2ae  ................
	defb 091h,0b1h,0b1h,003h,0a1h,003h,091h,082h,0b1h,0a1h,000h	; a2be  ...........

; ----------------------------------------------------------------------
; DATOS rachas_A2C9: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 154, ficha 2 de la lista de caracteres 0x634C (p00:4925); lo leen
;   p00:44B3 (7 bytes)
;   0xa2c9..0xa2d0  (7 bytes)
DATA_rachas_A2C9:
	defb 081h,051h,003h,071h,00ch,0f1h,000h	; a2c9

; ----------------------------------------------------------------------
; DATOS rachas_A2D0: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x635F (p00:4925); lo leen
;   p00:44B3 (1149 bytes)
;   0xa2d0..0xa74d  (1149 bytes)
DATA_rachas_A2D0:
	defb 008h,0ffh,08ah,00fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,001h,001h,003h,003h,004h	; a2d0  .....??.........
	defb 007h,005h,00fh,009h,01fh,08bh,03fh,0ech,0ffh,0f7h,0ffh,0feh,0fdh,03eh,09fh,0c1h	; a2e0  ......?......>..
	defb 0f8h,00ah,0ffh,084h,0f7h,0ffh,0efh,0efh,006h,0ffh,084h,0dfh,0ffh,01fh,01fh,003h	; a2f0  ................
	defb 03fh,003h,07fh,003h,0ffh,085h,0feh,0fch,0f0h,0e0h,080h,005h,0ffh,084h,07fh,01fh	; a300  ?...............
	defb 007h,0feh,006h,0ffh,084h,0fdh,000h,000h,0c0h,003h,0e0h,003h,0f0h,004h,0f8h,003h	; a310  ................
	defb 0fch,002h,080h,082h,07fh,0ffh,004h,07fh,003h,03fh,087h,09fh,08fh,08fh,0cfh,0c7h	; a320  .........?......
	defb 0e0h,0e0h,003h,0c0h,003h,080h,081h,0efh,004h,0e7h,003h,0c7h,002h,0ffh,086h,03fh	; a330  ...............?
	defb 01fh,00fh,00fh,007h,087h,005h,0ffh,003h,07fh,002h,0cfh,002h,0dfh,085h,097h,017h	; a340  ................
	defb 037h,033h,0f0h,003h,0f8h,089h,0f0h,0d0h,0e0h,0e0h,06ch,03fh,037h,03fh,03eh,003h	; a350  73........l?7?>.
	defb 03fh,081h,0feh,003h,0ffh,086h,0fch,0f8h,0f0h,0f0h,081h,081h,004h,001h,083h,003h	; a360  ?...............
	defb 083h,001h,003h,0ffh,003h,0feh,082h,0fch,00fh,005h,007h,006h,003h,004h,001h,004h	; a370  ................
	defb 0ffh,002h,0feh,085h,0f8h,0e0h,0ffh,0f0h,080h,005h,000h,003h,0ffh,08dh,0feh,0fch	; a380  ................
	defb 0f0h,0e0h,0c0h,0c0h,080h,080h,000h,000h,0bfh,0bfh,09fh,006h,0ffh,002h,0feh,081h	; a390  ................
	defb 03fh,003h,01fh,004h,00fh,005h,0ffh,003h,07fh,007h,0feh,081h,0ffh,004h,080h,004h	; a3a0  ?...............
	defb 0c0h,007h,07fh,083h,000h,0bfh,03fh,005h,07fh,09dh,080h,0ech,0f2h,07ch,0bch,0b8h	; a3b0  ......?......|..
	defb 0d0h,0c1h,003h,0fah,0dbh,0dbh,0e7h,0fbh,0f5h,0f6h,0f7h,037h,036h,036h,019h,01bh	; a3c0  ...........766..
	defb 009h,006h,001h,069h,06fh,077h,078h,004h,07fh,002h,0bfh,08eh,07fh,0feh,0ffh,0ffh	; a3d0  ...iowx.........
	defb 0bfh,0bbh,0beh,0beh,0deh,0deh,03ah,0deh,0deh,09eh,003h,000h,087h,007h,0ffh,0ffh	; a3e0  ......:.........
	defb 07fh,07fh,000h,00fh,003h,0ffh,083h,0f0h,0ffh,000h,004h,0ffh,081h,080h,003h,000h	; a3f0  ................
	defb 081h,0feh,003h,0ffh,005h,000h,097h,0c0h,0f8h,0feh,0ffh,01fh,000h,0ffh,008h,006h	; a400  ................
	defb 003h,001h,001h,0c0h,0e0h,0f0h,080h,060h,030h,098h,0dch,0ceh,0eeh,0e7h,003h,077h	; a410  .......`0......w
	defb 082h,072h,020h,003h,000h,085h,0f8h,0fch,0fch,0feh,0feh,00ah,0ffh,081h,0bfh,00ah	; a420  .r .............
	defb 0ffh,081h,01fh,005h,000h,004h,0ffh,006h,000h,0beh,003h,00fh,0d8h,097h,0afh,029h	; a430  ...............)
	defb 000h,0ffh,001h,00fh,03fh,07fh,0bfh,0bfh,07fh,01fh,0c3h,0f1h,0f8h,0f8h,0fch,0fch	; a440  ....?...........
	defb 0dch,099h,092h,094h,001h,003h,007h,00ch,0c0h,019h,07fh,0ffh,0feh,0e0h,00fh,07fh	; a450  ................
	defb 0f8h,03fh,0ffh,0ffh,000h,0feh,000h,000h,027h,009h,0c0h,0e0h,0f0h,018h,0c0h,03fh	; a460  .?......'......?
	defb 0bfh,0bfh,09fh,09fh,0cfh,04fh,06fh,037h,005h,0ffh,081h,003h,008h,0ffh,002h,000h	; a470  .....Oo7........
	defb 004h,0ffh,090h,0fch,080h,000h,000h,001h,000h,000h,07fh,01fh,00fh,003h,000h,0ffh	; a480  ................
	defb 07fh,01fh,003h,008h,0ffh,081h,00fh,003h,000h,084h,0f6h,0e1h,0e0h,0e0h,003h,0c0h	; a490  ................
	defb 082h,080h,00fh,005h,007h,08eh,00fh,00eh,09fh,09fh,0bfh,0bfh,06fh,047h,001h,07fh	; a4a0  ............oG..
	defb 0f8h,0fch,0fch,0feh,004h,0ffh,092h,00fh,007h,033h,089h,0edh,0e4h,0f6h,0fbh,07fh	; a4b0  .........3......
	defb 07fh,03fh,01fh,01fh,00fh,007h,003h,080h,0e1h,006h,0ffh,081h,0c0h,007h,0e0h,085h	; a4c0  .?..............
	defb 0feh,0fdh,0fdh,0fch,0fch,003h,0feh,083h,0dfh,0c0h,0fch,005h,0ffh,08bh,080h,0c0h	; a4d0  ................
	defb 0f9h,07fh,01fh,03fh,0ffh,0ffh,080h,0c0h,0f9h,00ah,0ffh,08bh,0feh,0fch,0f0h,0ffh	; a4e0  ...?............
	defb 0ffh,0f0h,0c0h,0feh,0fdh,0f9h,0f0h,005h,0ffh,08dh,0fch,0e0h,0feh,0cfh,0cfh,0d8h	; a4f0  ................
	defb 0c1h,083h,007h,00fh,00fh,01fh,00bh,006h,0ffh,098h,0dfh,0cfh,0e7h,063h,0f1h,098h	; a500  .............c..
	defb 0c0h,0f0h,0cfh,08fh,00fh,01fh,01fh,03fh,07fh,0ffh,0e0h,0c0h,080h,0fch,0f0h,0e0h	; a510  .......?........
	defb 0c0h,080h,005h,0ffh,086h,0feh,0fch,0f8h,000h,080h,0ffh,003h,000h,085h,002h,008h	; a520  ................
	defb 0fch,0f9h,0f4h,003h,0f0h,082h,0e0h,0e1h,005h,03fh,08bh,030h,01ch,007h,0f0h,0c0h	; a530  .........?.0....
	defb 0feh,0feh,0fch,0bch,018h,0e0h,003h,0ffh,002h,0fbh,090h,077h,007h,01fh,0feh,0feh	; a540  ...........w....
	defb 0efh,01fh,03fh,01fh,07fh,07eh,0c3h,0c0h,080h,000h,000h,003h,080h,092h,08fh,08bh	; a550  ..?..~..........
	defb 092h,080h,080h,0c0h,0c0h,0e0h,07fh,03fh,03fh,01fh,00fh,00fh,007h,003h,01fh,003h	; a560  .......??.......
	defb 006h,000h,002h,0ffh,081h,03fh,005h,000h,087h,0f3h,039h,08ch,000h,080h,0e0h,060h	; a570  .....?....9....`
	defb 003h,070h,002h,078h,097h,030h,000h,010h,018h,0e0h,0c0h,000h,001h,001h,003h,000h	; a580  .p.x.0..........
	defb 000h,087h,08fh,09fh,03eh,0f8h,0e0h,000h,000h,0fch,0f0h,080h,005h,000h,084h,00ch	; a590  ....>...........
	defb 008h,098h,098h,003h,050h,083h,020h,003h,001h,006h,000h,002h,0ffh,081h,00fh,005h	; a5a0  ....P. .........
	defb 000h,003h,0ffh,005h,000h,002h,0e0h,004h,0c0h,002h,080h,082h,01fh,001h,006h,000h	; a5b0  ................
	defb 002h,0ffh,006h,000h,0b8h,00fh,080h,0c0h,0f0h,0f8h,07ch,07ch,076h,0e3h,0e0h,0f0h	; a5c0  ..........||v...
	defb 080h,004h,002h,003h,003h,0ffh,0feh,0f0h,080h,001h,003h,01fh,07eh,018h,038h,030h	; a5d0  ............~.80
	defb 030h,071h,001h,0c2h,0a3h,000h,000h,001h,001h,003h,000h,003h,006h,0feh,0fch,0f8h	; a5e0  0q..............
	defb 0e0h,080h,060h,040h,000h,026h,00eh,01ch,01ch,00ah,004h,00ch,008h,003h,001h,086h	; a5f0  ..`@.&..........
	defb 003h,007h,008h,00ch,01ah,03fh,003h,07fh,002h,0ffh,096h,0b7h,037h,06fh,0cfh,09fh	; a600  .....?......7o..
	defb 03fh,0ffh,0ffh,0efh,0efh,018h,002h,0eah,0cfh,0c7h,0c3h,0c3h,081h,01bh,0a9h,056h	; a610  ?..............V
	defb 055h,004h,0ffh,083h,015h,04fh,0bfh,003h,0ffh,002h,0efh,08dh,007h,0e0h,087h,0fch	; a620  U....O..........
	defb 03fh,01fh,00fh,00fh,003h,01fh,03fh,0e0h,080h,007h,000h,08ch,007h,07fh,0f0h,010h	; a630  ?.....?.........
	defb 080h,03bh,007h,007h,003h,003h,001h,001h,003h,000h,085h,00eh,013h,023h,047h,04fh	; a640  .............#GO
	defb 005h,000h,083h,080h,0c0h,0e0h,003h,000h,089h,001h,003h,007h,007h,00fh,03fh,07fh	; a650  ..............?.
	defb 0f8h,0c0h,004h,000h,088h,0fch,0f9h,0f3h,0e7h,0e7h,0efh,0cfh,0deh,004h,0ffh,084h	; a660  ................
	defb 0f0h,0c7h,01fh,070h,004h,0ffh,099h,007h,0c0h,0fch,003h,00ch,0c6h,0e6h,0cch,038h	; a670  ...p...........8
	defb 0e1h,003h,08fh,01fh,03fh,07fh,08fh,07fh,0c0h,0f8h,07fh,015h,03eh,06eh,06eh,0deh	; a680  ....?.......>nn.
	defb 003h,0beh,0a8h,080h,001h,001h,003h,03eh,061h,05fh,03fh,0bch,07ch,07ch,078h,0f8h	; a690  .......>a_?.||x.
	defb 0f8h,0f0h,0c0h,007h,087h,007h,08fh,00fh,010h,036h,02dh,03fh,07fh,0ffh,0ffh,0fch	; a6a0  .........6-?....
	defb 0e2h,00ch,068h,07eh,07dh,07dh,03bh,034h,006h,018h,00ch,003h,0f0h,08ch,0e0h,080h	; a6b0  ..h~}}.4........
	defb 060h,0c0h,080h,0f8h,0fah,072h,004h,032h,018h,004h,006h,000h,083h,001h,003h,004h	; a6c0  `....r.2........
	defb 005h,000h,093h,003h,007h,01fh,000h,000h,00fh,03fh,0e0h,0ffh,0ffh,0feh,007h,0ffh	; a6d0  .........?......
	defb 0fch,0ffh,0ffh,0f0h,087h,03fh,005h,0ffh,0b4h,06fh,0ffh,0ffh,000h,0fch,03fh,000h	; a6e0  .....?...o....?.
	defb 0ffh,0feh,0f9h,0f6h,000h,000h,0c0h,0fch,001h,00fh,0e3h,019h,000h,0fch,0c0h,080h	; a6f0  ................
	defb 0ffh,0feh,079h,076h,000h,01bh,0b6h,0b6h,06dh,06dh,0d8h,000h,000h,01bh,0b6h,0b6h	; a700  ..yv....mm......
	defb 06dh,06dh,0d8h,000h,030h,036h,066h,06ch,06dh,06dh,0cdh,0d9h,019h,005h,001h,002h	; a710  mm..06flmm......
	defb 000h,083h,030h,036h,066h,003h,06dh,083h,0cdh,0d9h,019h,005h,001h,002h,000h,08ah	; a720  ..06f.m.........
	defb 0d9h,0cdh,06dh,06dh,06ch,066h,036h,030h,000h,000h,005h,001h,083h,019h,0d9h,0cdh	; a730  ..mmlf60........
	defb 003h,06dh,085h,066h,036h,030h,000h,000h,005h,001h,081h,019h,000h	; a740  .m.f60.......

; ----------------------------------------------------------------------
; DATOS rachas_A74D: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x635F (p00:4925); lo leen
;   p00:44B3 (569 bytes)
;   0xa74d..0xa986  (569 bytes)
DATA_rachas_A74D:
	defb 02bh,080h,081h,088h,04ch,080h,002h,0e8h,056h,080h,081h,0e8h,007h,080h,02dh,0e8h	; a74d  +...L...V.....-.
	defb 003h,080h,008h,0e8h,081h,0e9h,015h,0e8h,085h,0e6h,0e8h,0e0h,080h,0e0h,005h,080h	; a75d  ................
	defb 005h,0e8h,002h,0e6h,081h,065h,004h,0e0h,002h,0e8h,082h,0e6h,065h,006h,0e0h,002h	; a76d  .....e......e...
	defb 080h,088h,0f8h,0e0h,0e8h,0e8h,0e6h,0e0h,0e6h,0e8h,004h,0f8h,004h,0e8h,004h,0f0h	; a77d  ................
	defb 004h,0f8h,003h,0f0h,081h,0f6h,004h,0f8h,006h,0f0h,002h,0e0h,006h,0f0h,084h,0f9h	; a78d  ................
	defb 0e9h,0f0h,0f0h,003h,0f8h,082h,0feh,0e8h,009h,0feh,004h,0f0h,004h,0feh,005h,0f0h	; a79d  ................
	defb 002h,0feh,081h,0eeh,005h,0a0h,002h,0f0h,081h,0e0h,007h,0a0h,002h,0b0h,081h,0a0h	; a7ad  ................
	defb 006h,0b0h,018h,0e0h,00ch,050h,00eh,070h,003h,0f7h,003h,0f0h,002h,0a0h,006h,0f0h	; a7bd  .....P.p........
	defb 004h,080h,002h,0f0h,002h,0e0h,08ah,090h,070h,070h,0f0h,0f0h,0e0h,060h,050h,070h	; a7cd  ........pp...`Pp
	defb 0f7h,003h,0f0h,085h,060h,065h,065h,080h,080h,003h,0f0h,083h,0e0h,060h,050h,004h	; a7dd  ....`ee......`P.
	defb 080h,004h,060h,006h,086h,002h,066h,013h,086h,005h,060h,004h,086h,004h,066h,008h	; a7ed  ..`...f...`...f.
	defb 086h,004h,080h,004h,060h,005h,080h,003h,060h,004h,080h,003h,086h,083h,060h,080h	; a7fd  ....`...`.....`.
	defb 080h,006h,086h,003h,080h,005h,060h,010h,086h,006h,080h,083h,060h,080h,086h,007h	; a80d  ......`.....`...
	defb 080h,081h,060h,00ah,086h,005h,080h,014h,086h,004h,060h,007h,086h,084h,060h,080h	; a81d  ..`.......`...`.
	defb 060h,060h,005h,080h,008h,086h,005h,080h,003h,060h,004h,080h,004h,060h,003h,086h	; a82d  ``.......`...`..
	defb 005h,060h,008h,086h,006h,080h,002h,060h,007h,080h,081h,060h,003h,080h,005h,060h	; a83d  .`.....`...`...`
	defb 002h,086h,006h,060h,004h,080h,002h,060h,003h,080h,081h,086h,003h,080h,086h,086h	; a84d  ...`...`........
	defb 080h,080h,060h,080h,060h,005h,080h,003h,060h,005h,080h,053h,060h,005h,000h,02bh	; a85d  ..`.`...`..S`..+
	defb 060h,081h,050h,007h,060h,081h,050h,009h,060h,003h,090h,006h,060h,002h,090h,005h	; a86d  `.P.`.P.`...`...
	defb 060h,003h,090h,005h,060h,003h,090h,006h,060h,002h,090h,004h,080h,008h,085h,004h	; a87d  `...`...`.......
	defb 080h,083h,050h,085h,085h,005h,080h,081h,050h,00ah,085h,081h,088h,004h,080h,085h	; a88d  ..P.....P.......
	defb 050h,065h,085h,085h,050h,003h,080h,083h,060h,080h,080h,005h,098h,006h,090h,003h	; a89d  Pe..P...`.......
	defb 098h,007h,080h,006h,090h,002h,080h,007h,090h,081h,080h,005h,090h,003h,080h,002h	; a8ad  ................
	defb 090h,006h,098h,081h,090h,00dh,080h,002h,090h,006h,080h,004h,090h,004h,080h,002h	; a8bd  ................
	defb 060h,004h,080h,084h,060h,096h,086h,080h,003h,060h,094h,080h,090h,080h,090h,080h	; a8cd  `...`....`......
	defb 060h,080h,090h,080h,090h,080h,090h,080h,090h,080h,090h,080h,090h,080h,090h,005h	; a8dd  `...............
	defb 080h,081h,090h,003h,0a0h,004h,080h,002h,090h,002h,0a0h,003h,080h,002h,090h,003h	; a8ed  ................
	defb 0a0h,003h,080h,002h,090h,003h,0a0h,083h,080h,090h,090h,009h,0a0h,004h,090h,006h	; a8fd  ................
	defb 0a0h,002h,090h,004h,0a0h,081h,0a9h,003h,090h,002h,0a0h,081h,0a9h,003h,090h,002h	; a90d  ................
	defb 080h,002h,0a0h,003h,090h,003h,080h,002h,0a0h,002h,0a9h,084h,099h,090h,080h,080h	; a91d  ................
	defb 004h,0a0h,081h,0e9h,003h,090h,002h,0a0h,084h,0fah,0f9h,090h,090h,004h,080h,09ah	; a92d  ................
	defb 090h,0a4h,090h,080h,060h,060h,050h,050h,070h,0f8h,070h,050h,040h,040h,060h,080h	; a93d  ....``PPp.pP@@`.
	defb 090h,0a4h,090h,090h,080h,060h,060h,080h,060h,080h,004h,060h,08ch,040h,050h,070h	; a94d  .....``.`..`.@Pp
	defb 0f8h,070h,050h,050h,040h,040h,050h,040h,050h,004h,040h,087h,060h,080h,090h,090h	; a95d  .pPP@@P@P.@.`...
	defb 0a4h,090h,080h,005h,060h,08bh,080h,060h,080h,060h,040h,050h,050h,070h,0f8h,070h	; a96d  ....`..`.`@PPp.p
	defb 050h,005h,040h,084h,050h,040h,050h,040h,000h	; a97d  P.@.P@P@.

; ----------------------------------------------------------------------
; DATOS rachas_A986: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 74, ficha 0 de la lista de caracteres 0xB960 (p00:4925); lo leen
;   p00:4AB6 (50 bytes)
;   0xa986..0xa9b8  (50 bytes)
DATA_rachas_A986:
	defb 0b0h,080h,051h,0ach,0b7h,035h,07ch,017h,0ddh,024h,0d1h,04ch,022h,0c0h,0b0h,078h	; a986  ..Q..5|..$.L"..x
	defb 0bch,06dh,051h,0d6h,0b9h,03bh,006h,081h,070h,0fah,0bah,0d3h,06eh,053h,034h,04dh	; a996  .mQ.....p...nS4M
	defb 0deh,00fh,077h,034h,07ch,001h,0bah,0f3h,081h,0f3h,0e7h,09bh,06fh,014h,058h,0fch	; a9a6  ..w4|.......o.X.
	defb 0f0h,000h	; a9b6

; ----------------------------------------------------------------------
; DATOS rachas_A9B8: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 156, ficha 1 de la lista de caracteres 0xB960 (p00:4925); lo leen
;   p00:4AB6 (804 bytes)
;   0xa9b8..0xacdc  (804 bytes)
DATA_rachas_A9B8:
	defb 0ffh,038h,098h,098h,0b0h,0a0h,008h,006h,022h,049h,016h,02fh,003h,006h,009h,03eh	; a9b8  .8......"I./...>
	defb 0d4h,0a1h,0bah,073h,075h,066h,0afh,0efh,0f7h,0e4h,04eh,08ch,0f7h,077h,0dah,0edh	; a9c8  ...suf....N..w..
	defb 0e2h,018h,03ch,03ch,07ch,07ch,074h,020h,028h,014h,00ch,01ch,030h,034h,024h,038h	; a9d8  ..<<||t (...04$8
	defb 010h,030h,024h,06eh,066h,06ch,028h,018h,040h,030h,07ch,07eh,0feh,014h,05ch,07eh	; a9e8  .0$nfl(.@0|~..\~
	defb 038h,028h,07eh,07fh,006h,002h,02eh,0fdh,06eh,066h,033h,007h,01ch,031h,026h,01ch	; a9f8  8(~.....nf3..1&.
	defb 00fh,006h,030h,07eh,0f0h,0c4h,09eh,072h,004h,00ch,01ch,01ch,038h,038h,030h,010h	; aa08  ..0~...r....880.
	defb 010h,000h,01eh,039h,03ah,01dh,007h,00eh,00ch,018h,030h,030h,034h,03eh,01ah,002h	; aa18  ...9:.....004>..
	defb 002h,000h,000h,008h,000h,004h,048h,048h,088h,006h,00ch,085h,021h,098h,094h,0c9h	; aa28  ......HH....!...
	defb 0fdh,04ch,020h,001h,00ah,002h,083h,061h,09ch,086h,000h,000h,010h,020h,022h,0c0h	; aa38  .L ....a..... ".
	defb 0e4h,06ch,030h,030h,018h,008h,010h,020h,010h,028h,004h,020h,045h,044h,042h,060h	; aa48  .l00... .(. EDB`
	defb 038h,00ah,003h,037h,064h,0e4h,0c0h,0a0h,001h,01bh,0a2h,013h,01ah,080h,000h,036h	; aa58  8..7d..........6
	defb 0c0h,000h,021h,033h,032h,039h,015h,008h,080h,000h,046h,00eh,05ch,0d0h,001h,046h	; aa68  ..!329....F.\..F
	defb 08ch,030h,058h,080h,000h,07ah,08fh,002h,030h,09ch,041h,088h,024h,034h,082h,0c2h	; aa78  .0X..z..0.A.$4..
	defb 044h,010h,000h,084h,090h,044h,040h,0e0h,0c9h,0e1h,014h,040h,001h,022h,006h,01ch	; aa88  D....D@....@."..
	defb 070h,080h,020h,0c0h,002h,018h,030h,060h,001h,008h,00ah,000h,080h,038h,01eh,007h	; aa98  p. ...0`.....8..
	defb 001h,008h,022h,084h,0c0h,010h,00ch,002h,081h,081h,000h,001h,002h,002h,004h,004h	; aaa8  ..".............
	defb 0b0h,080h,00fh,03bh,066h,0cch,099h,012h,020h,0c2h,0f8h,03ch,072h,0c1h,020h,032h	; aab8  ....f... ..<r. 2
	defb 022h,000h,010h,020h,020h,041h,082h,0ach,0d9h,080h,040h,040h,000h,020h,020h,010h	; aac8  "..  A....@@.  .
	defb 010h,006h,002h,004h,000h,004h,008h,018h,010h,0e6h,050h,0ach,052h,020h,050h,0a0h	; aad8  ..........P.R P.
	defb 0a4h,003h,010h,0a1h,020h,000h,020h,060h,040h,030h,020h,020h,030h,030h,010h,001h	; aae8  .... . `@0  00..
	defb 018h,07ah,0ach,012h,0f8h,005h,02ah,015h,002h,0edh,0c7h,05ah,0bch,0fah,0a8h,050h	; aaf8  .z....*....Z...P
	defb 080h,040h,0c0h,0c0h,060h,003h,020h,081h,040h,004h,008h,087h,000h,004h,002h,001h	; ab08  .@..`. .@.......
	defb 002h,003h,003h,003h,001h,0ffh,068h,084h,000h,040h,020h,010h,030h,010h,030h,020h	; ab18  ......h..@ .0.0
	defb 001h,002h,002h,006h,004h,008h,000h,003h,040h,020h,060h,020h,040h,0c0h,080h,080h	; ab28  ........@ ` @...
	defb 001h,030h,018h,00ch,002h,000h,008h,001h,000h,0c0h,0e0h,038h,000h,0c0h,001h,018h	; ab38  .0.........8....
	defb 038h,000h,080h,030h,008h,002h,001h,037h,004h,040h,020h,008h,018h,071h,0c0h,004h	; ab48  8..0...7.@ ..q..
	defb 000h,024h,009h,008h,002h,012h,000h,003h,006h,013h,038h,033h,066h,04ch,0c8h,011h	; ab58  .$........83fL..
	defb 000h,080h,07fh,001h,008h,070h,085h,0cdh,010h,048h,004h,0b9h,0e0h,000h,01ah,09bh	; ab68  .....p...H......
	defb 004h,018h,010h,087h,030h,000h,01ch,0a7h,0c0h,001h,0a3h,008h,007h,003h,0e3h,032h	; ab78  ....0..........2
	defb 060h,080h,000h,078h,038h,00dh,004h,026h,000h,000h,0c4h,0e0h,060h,038h,004h,040h	; ab88  `..x8..&....`8.@
	defb 001h,02bh,043h,00eh,030h,0a8h,021h,042h,002h,0cah,0deh,099h,021h,004h,023h,041h	; ab98  .+C.0.!B....!.#A
	defb 008h,066h,00dh,030h,0c8h,07eh,038h,0f2h,017h,0c3h,023h,0b9h,019h,04dh,04dh,0c9h	; aba8  .f.0.~8...#..MM.
	defb 010h,002h,09bh,099h,08ch,082h,095h,020h,001h,042h,001h,0c0h,020h,010h,003h,000h	; abb8  ....... .B.. ...
	defb 002h,001h,0ffh,006h,008h,008h,006h,004h,01ch,00fh,01eh,00ch,00eh,007h,01dh,03ah	; abc8  ...............:
	defb 039h,008h,008h,006h,006h,00bh,007h,01eh,03ch,080h,0f0h,07eh,01ah,006h,01ch,030h	; abd8  9.......<..~...0
	defb 020h,004h,000h,012h,083h,009h,04ah,030h,007h,00ah,030h,000h,01ch,0cfh,01fh,07fh	; abe8   .....J0..0.....
	defb 003h,080h,009h,008h,009h,090h,082h,0c6h,0dch,006h,000h,000h,014h,020h,040h,004h	; abf8  ............. @.
	defb 008h,020h,001h,010h,00dh,006h,049h,03dh,00bh,090h,027h,09fh,07fh,00fh,033h,04fh	; ac08  . ....I=..'...3O
	defb 03bh,0bfh,037h,00ah,00ah,0a9h,02dh,0d2h,07ch,0b9h,064h,09ah,0e4h,0f1h,0dch,0e8h	; ac18  ..7...-.|.d.....
	defb 0e8h,003h,0b5h,003h,017h,00bh,011h,06bh,081h,067h,04fh,09ch,091h,0b3h,022h,004h	; ac28  .......k.gO...".
	defb 06eh,0c2h,001h,0f0h,086h,038h,0e6h,0cdh,09bh,0b2h,0c1h,049h,086h,084h,08ah,0c0h	; ac38  n....8.....I....
	defb 0c2h,009h,0ffh,0abh,053h,057h,037h,0c7h,0a7h,067h,00dh,00eh,012h,043h,006h,004h	; ac48  ....SW7..g...C..
	defb 008h,011h,077h,03fh,0aeh,012h,04dh,082h,020h,087h,016h,035h,02ah,0bfh,0c6h,059h	; ac58  ..w?..M. ..5*..Y
	defb 022h,0f0h,0a1h,0f8h,0c4h,0fdh,000h,09fh,025h,04ah,0d7h,033h,00bh,0cch,0e2h,0e4h	; ac68  ".......%J.3....
	defb 0b0h,0d0h,040h,088h,004h,042h,030h,001h,008h,002h,003h,046h,006h,04dh,09dh,099h	; ac78  ..@..B0....F.M..
	defb 01bh,01dh,03fh,01ch,038h,050h,0feh,0f9h,0ebh,0f5h,0feh,034h,018h,07ah,07dh,09dh	; ac88  ..?.8P.....4.z}.
	defb 0f9h,0fbh,005h,01eh,07fh,034h,07eh,068h,0c0h,0f6h,0a2h,005h,081h,0f8h,0bch,0beh	; ac98  .....4~h........
	defb 0beh,05eh,00bh,04fh,007h,080h,080h,002h,040h,040h,077h,0cfh,0bbh,07eh,05ch,038h	; aca8  .^.O....@@w..~\8
	defb 07eh,01dh,0f5h,0cbh,017h,07fh,020h,058h,07eh,034h,050h,024h,0feh,0feh,0f5h,0f9h	; acb8  ~..... X~4P$....
	defb 0f2h,0c7h,090h,076h,0feh,038h,050h,0fah,07ch,0fch,0fah,0feh,070h,083h,0e0h,076h	; acc8  ...v.8P.|...p..v
	defb 06dh,03eh,00fh,000h	; acd8

; ----------------------------------------------------------------------
; DATOS rachas_ACDC: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 74, ficha 0 de la lista de caracteres 0xB960 (p00:4925); lo leen
;   p00:4AB6 (48 bytes)
;   0xacdc..0xad0c  (48 bytes)
DATA_rachas_ACDC:
	defb 002h,060h,08bh,080h,086h,096h,0a6h,0fbh,0b8h,040h,050h,050h,070h,090h,003h,0a0h	; acdc  .`.......@PPp...
	defb 095h,0a8h,0cah,0a6h,092h,090h,080h,060h,060h,0b0h,0b6h,0a2h,0a6h,0cah,0c9h,0c9h	; acec  .......``.......
	defb 090h,080h,080h,098h,060h,080h,003h,060h,004h,080h,084h,098h,096h,080h,060h,000h	; acfc  ....`..`......`.

; ----------------------------------------------------------------------
; DATOS rachas_AD0C: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 156, ficha 1 de la lista de caracteres 0xB960 (p00:4925); lo leen
;   p00:4AB6 (659 bytes)
;   0xad0c..0xaf9f  (659 bytes)
DATA_rachas_AD0C:
	defb 003h,060h,002h,080h,09dh,060h,090h,060h,064h,064h,065h,060h,060h,040h,060h,064h	; ad0c  .`...`.`dde``@`d
	defb 065h,094h,094h,085h,084h,085h,084h,085h,064h,065h,064h,064h,065h,080h,080h,060h	; ad1c  e.......dedde..`
	defb 050h,050h,004h,040h,002h,050h,082h,070h,050h,005h,040h,081h,070h,004h,050h,003h	; ad2c  PP.@.P.pP.@.p.P.
	defb 040h,002h,050h,002h,040h,083h,050h,075h,054h,004h,040h,084h,050h,075h,075h,054h	; ad3c  @.P.@.PuT.@.PuuT
	defb 004h,040h,002h,050h,003h,040h,003h,050h,002h,040h,081h,050h,004h,040h,081h,050h	; ad4c  .@.P.@.P.@.P.@.P
	defb 005h,040h,088h,050h,070h,070h,050h,050h,040h,070h,050h,004h,040h,002h,050h,003h	; ad5c  .@.PppPP@pP.@.P.
	defb 040h,006h,050h,002h,040h,083h,050h,040h,040h,003h,050h,002h,040h,081h,070h,006h	; ad6c  @.P.@.P@@.P.@.p.
	defb 050h,007h,040h,002h,050h,002h,040h,003h,050h,003h,040h,003h,050h,082h,040h,050h	; ad7c  P.@.P.@.P.@.P.@P
	defb 004h,040h,002h,050h,002h,040h,081h,060h,003h,050h,005h,040h,003h,050h,004h,040h	; ad8c  .@.P.@.`.P.@.P.@
	defb 081h,060h,003h,050h,002h,040h,08fh,060h,070h,050h,040h,050h,040h,060h,060h,050h	; ad9c  .`.P.@.`pP@P@``P
	defb 040h,040h,070h,0e0h,050h,050h,004h,040h,004h,050h,088h,040h,050h,050h,040h,050h	; adac  @@p.PP.@.P.@PP@P
	defb 040h,060h,070h,006h,040h,089h,070h,040h,0f0h,070h,0f0h,050h,090h,090h,050h,003h	; adbc  @`p.@.p@.p.P..P.
	defb 070h,002h,0e0h,08ch,050h,090h,060h,070h,040h,050h,040h,050h,050h,040h,050h,050h	; adcc  p...P.`p@P@PP@PP
	defb 003h,040h,002h,050h,085h,040h,060h,040h,050h,050h,004h,040h,002h,060h,083h,050h	; addc  .@.P.@`@PP.@.`.P
	defb 054h,054h,003h,064h,002h,070h,002h,050h,082h,040h,050h,00ah,040h,004h,050h,088h	; adec  TT.d.p.P.@P.@.P.
	defb 070h,050h,050h,040h,040h,050h,040h,050h,003h,060h,08ch,080h,040h,050h,050h,070h	; adfc  pPP@@P@P.`..@PPp
	defb 070h,050h,050h,040h,050h,040h,050h,003h,040h,082h,060h,040h,003h,086h,087h,060h	; ae0c  pPP@P@P.@.`@...`
	defb 040h,040h,050h,050h,064h,064h,003h,040h,003h,050h,004h,040h,005h,050h,081h,040h	; ae1c  @@PPdd.@.P.@.P.@
	defb 005h,050h,002h,070h,003h,0f0h,002h,050h,084h,060h,090h,050h,050h,003h,040h,084h	; ae2c  .P.p...P.`.PP.@.
	defb 050h,040h,070h,070h,003h,0f0h,006h,050h,005h,040h,089h,050h,070h,040h,050h,050h	; ae3c  P@pp...P.@.Pp@PP
	defb 070h,050h,060h,050h,003h,0e0h,003h,050h,083h,060h,040h,080h,003h,060h,089h,090h	; ae4c  pP`P...P.`@..`..
	defb 060h,040h,050h,050h,060h,090h,070h,050h,006h,040h,083h,050h,070h,040h,004h,050h	; ae5c  `@PP`.pP.@.Pp@.P
	defb 003h,040h,002h,050h,08dh,040h,070h,070h,040h,040h,060h,040h,060h,050h,060h,060h	; ae6c  .@.P.@pp@@`@`P``
	defb 070h,050h,004h,040h,002h,060h,081h,090h,003h,040h,08ah,060h,040h,060h,040h,050h	; ae7c  pP.@.`...@.`@`@P
	defb 060h,040h,050h,040h,050h,005h,040h,082h,050h,040h,004h,050h,085h,040h,050h,050h	; ae8c  `@P@P.@.P@.P.@PP
	defb 070h,040h,006h,050h,084h,040h,070h,040h,040h,007h,050h,081h,054h,003h,050h,002h	; ae9c  p@.P.@p@@.P.T.P.
	defb 040h,083h,050h,040h,050h,003h,040h,002h,050h,082h,070h,040h,003h,050h,081h,040h	; aeac  @.P@P.@.P.p@.P.@
	defb 004h,050h,083h,070h,050h,040h,004h,050h,004h,040h,083h,050h,040h,050h,004h,040h	; aebc  .P.pP@.P.@.P@P.@
	defb 083h,050h,070h,040h,003h,050h,004h,040h,002h,050h,004h,040h,002h,050h,002h,040h	; aecc  .Pp@.P.@.P.@.P.@
	defb 086h,050h,080h,080h,090h,060h,090h,003h,060h,081h,090h,006h,060h,086h,096h,050h	; aedc  .P...`..`...`..P
	defb 090h,060h,060h,090h,003h,060h,003h,050h,081h,090h,004h,080h,082h,090h,080h,003h	; aeec  .``..`.P........
	defb 060h,084h,080h,060h,060h,080h,003h,060h,004h,096h,086h,060h,096h,098h,0b9h,098h	; aefc  `..``..`...`....
	defb 0a9h,003h,098h,087h,0b8h,098h,096h,096h,084h,084h,080h,005h,060h,084h,080h,060h	; af0c  ............`..`
	defb 080h,096h,006h,098h,081h,086h,008h,098h,081h,060h,003h,080h,081h,060h,004h,080h	; af1c  .........`...`..
	defb 082h,060h,080h,007h,060h,09eh,080h,060h,060h,080h,060h,060h,080h,060h,060h,080h	; af2c  .`..`..``.``.``.
	defb 060h,080h,080h,060h,098h,098h,096h,060h,060h,080h,060h,060h,080h,080h,086h,060h	; af3c  `..`...``.``...`
	defb 086h,060h,060h,080h,003h,060h,002h,080h,083h,060h,080h,060h,003h,080h,085h,090h	; af4c  .``..`...`.`....
	defb 060h,070h,090h,070h,008h,060h,084h,080h,096h,098h,098h,004h,080h,083h,060h,098h	; af5c  `p.p.`........`.
	defb 098h,005h,080h,002h,060h,086h,080h,098h,098h,0a9h,0b9h,098h,007h,060h,081h,080h	; af6c  ....`........`..
	defb 003h,060h,002h,040h,08bh,060h,040h,040h,080h,060h,060h,080h,096h,098h,060h,060h	; af7c  .`.@.`@@.``...``
	defb 004h,080h,006h,098h,004h,080h,081h,060h,003h,080h,002h,098h,004h,080h,006h,060h	; af8c  .......`.......`
	defb 002h,080h,000h	; af9c

; ----------------------------------------------------------------------
; DATOS rachas_AF9F: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 160, ficha 2 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (78 bytes)
;   0xaf9f..0xafed  (78 bytes)
DATA_rachas_AF9F:
	defb 082h,007h,017h,004h,02fh,084h,051h,055h,0e0h,0e8h,003h,0f4h,083h,0f6h,08ah,0aah	; af9f  ..../.QU........
	defb 003h,05fh,0a6h,05ch,03eh,01fh,01eh,00fh,0fah,07ah,07ah,03ah,07ch,0f8h,078h,0f0h	; afaf  ._.\>....zz:|.x.
	defb 000h,001h,003h,006h,00fh,001h,004h,01dh,0fch,0f6h,06fh,0dfh,0cfh,0a6h,03ah,07ch	; afbf  ..........o...:|
	defb 03eh,07eh,03dh,02dh,01dh,07dh,07eh,03fh,0fch,003h,0f8h,002h,0f0h,084h,0ffh,0f0h	; afcf  >~=-.}~?........
	defb 007h,017h,004h,02fh,081h,04fh,005h,05fh,084h,03fh,017h,018h,00fh,000h	; afdf  .../.O._.?....

; ----------------------------------------------------------------------
; DATOS rachas_AFED: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 176, ficha 3 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (70 bytes)
;   0xafed..0xb033  (70 bytes)
DATA_rachas_AFED:
	defb 002h,000h,085h,007h,008h,01fh,010h,03fh,003h,000h,099h,0deh,041h,0beh,041h,07eh	; afed  .......?....A.A~
	defb 000h,015h,01fh,011h,011h,01fh,011h,011h,01fh,055h,0ffh,01fh,010h,0f7h,017h,017h	; affd  .........U......
	defb 0f7h,000h,0aah,000h,004h,0aah,084h,0ffh,083h,03bh,003h,004h,0b8h,081h,0ffh,003h	; b00d  ................
	defb 000h,084h,0f0h,078h,03eh,03fh,005h,000h,08ch,0e0h,07bh,07dh,000h,055h,0ffh,0f8h	; b01d  ...x>?....{}.U..
	defb 008h,0efh,0e8h,0e8h,0afh,000h	; b02d

; ----------------------------------------------------------------------
; DATOS rachas_B033: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 210, ficha 4 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (23 bytes)
;   0xb033..0xb04a  (23 bytes)
DATA_rachas_B033:
	defb 003h,000h,085h,060h,038h,03dh,01eh,09eh,005h,000h,08bh,0c0h,0f0h,0f8h,000h,000h	; b033  ...`8=..........
	defb 001h,007h,00fh,018h,007h,01fh,000h	; b043

; ----------------------------------------------------------------------
; DATOS rachas_B04A: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 216, ficha 5 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (26 bytes)
;   0xb04a..0xb064  (26 bytes)
DATA_rachas_B04A:
	defb 098h,04eh,07ch,01dh,042h,07fh,07fh,0ffh,0ffh,098h,09ch,0fch,0f8h,002h,026h,08eh	; b04a  .N|.B.........&.
	defb 05eh,03fh,037h,067h,07fh,07fh,038h,0c0h,0fdh,000h	; b05a  ^?7g..8...

; ----------------------------------------------------------------------
; DATOS sin_lector_B064: 26 bytes entre dos bloques de graficos que no apunta
;   nadie: SIN LECTOR a la vista; lo leen nadie (26 bytes)
;   0xb064..0xb07e  (26 bytes)
DATA_sin_lector_B064:
	defb 098h,04eh,07ch,01dh,042h,07fh,07fh,0ffh,0ffh,098h,09ch,0fch,0f8h,002h,026h,08eh	; b064  .N|.B.........&.
	defb 05eh,03fh,037h,067h,07fh,07fh,038h,0c0h,0fdh,000h	; b074  ^?7g..8...

; ----------------------------------------------------------------------
; DATOS rachas_B07E: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 246, ficha 10 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (34 bytes)
;   0xb07e..0xb0a0  (34 bytes)
DATA_rachas_B07E:
	defb 0a0h,062h,05ah,046h,018h,062h,05ah,046h,018h,062h,05ah,046h,018h,062h,05ah,046h	; b07e  .bZF.bZF.bZF.bZF
	defb 018h,0ffh,077h,011h,0aah,0aah,044h,077h,0ffh,0ffh,077h,011h,0aah,0aah,044h,077h	; b08e  ..w...Dw..w...Dw
	defb 0ffh,000h	; b09e

; ----------------------------------------------------------------------
; DATOS rachas_B0A0: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 96, ficha 2 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (34 bytes)
;   0xb0a0..0xb0c2  (34 bytes)
DATA_rachas_B0A0:
	defb 002h,000h,098h,080h,0e0h,038h,0cch,096h,0ebh,000h,000h,001h,007h,01ch,040h,034h	; b0a0  .....8........@4
	defb 03ah,080h,0c0h,060h,0b0h,050h,0d8h,0ach,0ech,080h,060h,003h,070h,083h,0d0h,000h	; b0b0  :..`.P....`.p...
	defb 0fch,000h	; b0c0

; ----------------------------------------------------------------------
; DATOS rachas_B0C2: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 146, ficha 3 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (98 bytes)
;   0xb0c2..0xb124  (98 bytes)
DATA_rachas_B0C2:
	defb 0bbh,0f6h,07dh,0eah,07bh,0f5h,0fah,0b5h,0eah,0f6h,0d6h,0e6h,0fbh,0f3h,07bh,0f3h	; b0c2  ..}.{.........{.
	defb 07bh,0ebh,0fbh,073h,06bh,0f3h,0ebh,0f3h,0fbh,0ebh,0b9h,0ebh,079h,0d2h,0a9h,052h	; b0d2  {..sk.......y..R
	defb 089h,0eah,0fbh,0f1h,033h,0fah,079h,09ch,0c4h,0ddh,0e3h,09eh,04fh,0dfh,03eh,0ffh	; b0e2  ....3.y.....O.>.
	defb 0fch,001h,02fh,0f0h,00fh,007h,0f8h,0c7h,00bh,07ch,002h,0f8h,003h,0fch,0a2h,0d8h	; b0f2  ../......|......
	defb 000h,07ch,002h,0f8h,0fch,0f7h,0e3h,0c5h,0beh,000h,0fch,00bh,001h,0bah,0feh,003h	; b102  .|..............
	defb 0fch,091h,03eh,063h,06bh,03eh,0d6h,043h,025h,0c2h,030h,037h,005h,067h,060h,00ah	; b112  ..>ck>.C%.07.g`.
	defb 0a0h,000h	; b122

; ----------------------------------------------------------------------
; DATOS rachas_B124: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 190, ficha 4 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (146 bytes)
;   0xb124..0xb1b6  (146 bytes)
DATA_rachas_B124:
	defb 0e8h,000h,0ffh,056h,0a5h,0beh,055h,000h,0ffh,075h,079h,033h,043h,073h,079h,03ah	; b124  ...V..U..uy3Csy:
	defb 032h,07dh,0aah,0ddh,0d7h,04fh,0e5h,0e7h,0abh,0ebh,0aah,0ebh,0c9h,0d3h,0d3h,0a1h	; b134  2}...O..........
	defb 009h,052h,047h,04fh,06fh,07eh,07eh,036h,04dh,0c0h,080h,040h,03eh,00fh,053h,03fh	; b144  .RGOo~~6M..@>.S?
	defb 003h,0ffh,077h,0ddh,0b7h,0feh,0fbh,0ffh,0deh,0f8h,092h,066h,086h,065h,0cch,0bbh	; b154  ..w........f.e..
	defb 001h,007h,0d0h,05fh,06fh,078h,06fh,070h,03fh,0e0h,00bh,0fah,0f6h,01eh,0feh,0e0h	; b164  ..._oxop?.......
	defb 01ch,07dh,0bbh,087h,08fh,04fh,08fh,04fh,09fh,03ch,07eh,006h,06fh,0feh,05eh,086h	; b174  .}...O.O.<~.o.^.
	defb 072h,03eh,013h,0ech,0f3h,0f4h,0f7h,0fbh,0fch,003h,07eh,0a5h,02ch,07eh,07eh,001h	; b184  r>........~.,~~.
	defb 074h,0a2h,09ch,00eh,0e1h,0ffh,0c0h,0e0h,01fh,045h,039h,070h,087h,0ffh,003h,007h	; b194  t........E9p....
	defb 0f8h,0c0h,0cbh,0dah,086h,01eh,0feh,0e0h,01ch,006h,0d6h,056h,063h,078h,06fh,070h	; b1a4  ...........Vcxop
	defb 03fh,000h	; b1b4

; ----------------------------------------------------------------------
; DATOS rachas_B1B6: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 250, ficha 11 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (34 bytes)
;   0xb1b6..0xb1d8  (34 bytes)
DATA_rachas_B1B6:
	defb 0a0h,002h,012h,024h,020h,011h,011h,006h,00fh,000h,080h,0c0h,040h,0c0h,0b0h,060h	; b1b6  ...$ .......@..`
	defb 0cch,003h,01ch,01fh,067h,0f8h,00fh,07fh,00fh,094h,028h,0f3h,0e2h,015h,0eah,0d4h	; b1c6  ....g.....(.....
	defb 0e0h,000h	; b1d6

; ----------------------------------------------------------------------
; DATOS rachas_B1D8: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 160, ficha 2 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (30 bytes)
;   0xb1d8..0xb1f6  (30 bytes)
DATA_rachas_B1D8:
	defb 007h,050h,006h,040h,002h,050h,002h,040h,007h,050h,009h,040h,007h,050h,006h,040h	; b1d8  .P.@.P.@.P.@.P.@
	defb 082h,050h,040h,007h,050h,007h,040h,083h,000h,040h,050h,00fh,040h,000h	; b1e8  .P@.P.@..@P.@.

; ----------------------------------------------------------------------
; DATOS rachas_B1F6: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 176, ficha 3 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (57 bytes)
;   0xb1f6..0xb22f  (57 bytes)
DATA_rachas_B1F6:
	defb 003h,080h,083h,090h,080h,090h,005h,080h,087h,090h,080h,090h,080h,080h,040h,050h	; b1f6  ..............@P
	defb 006h,0e0h,082h,040h,050h,006h,0e0h,003h,080h,08dh,090h,0a0h,090h,0a0h,040h,0e0h	; b206  ...@P.........@.
	defb 050h,040h,090h,0a0h,090h,0a0h,040h,004h,080h,084h,090h,080h,060h,060h,005h,090h	; b216  P@....@.....``..
	defb 085h,080h,060h,0e0h,040h,050h,006h,0e0h,000h	; b226  ..`.@P...

; ----------------------------------------------------------------------
; DATOS rachas_B22F: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 210, ficha 4 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (15 bytes)
;   0xb22f..0xb23e  (15 bytes)
DATA_rachas_B22F:
	defb 005h,0b0h,003h,0a0h,008h,0f0h,003h,0b0h,085h,0a0h,090h,090h,0f0h,0f0h,000h	; b22f  ...............

; ----------------------------------------------------------------------
; DATOS rachas_B23E: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 216, ficha 5 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (23 bytes)
;   0xb23e..0xb255  (23 bytes)
DATA_rachas_B23E:
	defb 002h,0a0h,081h,090h,005h,040h,085h,0e0h,0f0h,0e0h,0e0h,040h,003h,054h,003h,0f0h	; b23e  .....@.....@.T..
	defb 002h,0e0h,083h,0e4h,054h,054h,000h	; b24e

; ----------------------------------------------------------------------
; DATOS rachas_B255: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 222, ficha 6 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (23 bytes)
;   0xb255..0xb26c  (23 bytes)
DATA_rachas_B255:
	defb 002h,0a0h,081h,090h,005h,060h,085h,0e0h,0f0h,0e0h,0e0h,060h,003h,0d6h,003h,0f0h	; b255  .....`.....`....
	defb 002h,0e0h,083h,0e6h,0d6h,0d6h,000h	; b265

; ----------------------------------------------------------------------
; DATOS rachas_B26C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 71, ficha 4 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (56 bytes)
;   0xb26c..0xb2a4  (56 bytes)
DATA_rachas_B26C:
	defb 088h,003h,007h,007h,00eh,00ch,007h,007h,003h,004h,000h,092h,001h,003h,007h,00fh	; b26c  ................
	defb 000h,080h,0c0h,0e0h,0e0h,0f0h,0fch,0feh,000h,000h,018h,03ch,024h,018h,007h,000h	; b27c  ...........<$...
	defb 086h,066h,03ch,018h,07eh,03ch,07eh,005h,000h,002h,003h,082h,000h,001h,004h,000h	; b28c  .f<.~<~.........
	defb 084h,0f0h,0e0h,0c0h,080h,004h,000h,000h	; b29c  ........

; ----------------------------------------------------------------------
; DATOS rachas_B2A4: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 176, ficha 5 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (114 bytes)
;   0xb2a4..0xb316  (114 bytes)
DATA_rachas_B2A4:
	defb 0d4h,024h,07eh,0e7h,0c3h,099h,03ch,07eh,03ch,0ffh,0c3h,03ch,03ch,0c3h,026h,060h	; b2a4  .$~...<~<..<<.&`
	defb 09fh,000h,000h,066h,07eh,0ffh,018h,03ch,07eh,018h,0e7h,03eh,000h,099h,001h,0a2h	; b2b4  ...f~..<~..>....
	defb 0f0h,0c3h,03fh,03ch,018h,07eh,07eh,000h,000h,01fh,01eh,03dh,03bh,033h,031h,01ch	; b2c4  ..?<.~~....=.31.
	defb 009h,0f8h,078h,0bch,0dch,0cch,08ch,038h,0f8h,0feh,0fch,0a3h,09fh,0dfh,0cfh,06ch	; b2d4  ..x....8.......l
	defb 070h,0e7h,0ffh,0ffh,018h,018h,001h,001h,0c6h,07eh,03fh,0c5h,0f9h,0fbh,0f3h,0f6h	; b2e4  p........~?.....
	defb 08eh,0e0h,0c1h,03fh,042h,003h,03ch,099h,000h,042h,0e7h,0ffh,07eh,018h,03ch,0ffh	; b2f4  ...?B.<..B..~.<.
	defb 018h,024h,01bh,037h,02eh,06eh,07eh,07eh,03ch,07ch,0fch,0f8h,0f8h,0f0h,0f0h,0c0h	; b304  .$.7.n~~<|......
	defb 000h,000h	; b314

; ----------------------------------------------------------------------
; DATOS rachas_B316: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 71, ficha 4 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (29 bytes)
;   0xb316..0xb333  (29 bytes)
DATA_rachas_B316:
	defb 002h,061h,004h,081h,011h,061h,006h,081h,009h,061h,084h,086h,098h,096h,086h,006h	; b316  .a...a...a......
	defb 061h,084h,0d1h,081h,061h,061h,004h,011h,004h,061h,004h,011h,000h	; b326  a...aa...a...

; ----------------------------------------------------------------------
; DATOS rachas_B333: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 176, ficha 5 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (92 bytes)
;   0xb333..0xb38f  (92 bytes)
DATA_rachas_B333:
	defb 002h,081h,08eh,086h,081h,081h,096h,081h,061h,081h,081h,0e1h,0feh,061h,061h,0d1h	; b333  ........a....aa.
	defb 081h,003h,061h,002h,086h,087h,0a8h,096h,086h,081h,0e1h,0feh,086h,003h,061h,086h	; b343  ..a...........a.
	defb 0d1h,081h,081h,098h,0a8h,086h,004h,061h,081h,081h,004h,061h,002h,081h,082h,061h	; b353  .......a...a...a
	defb 081h,004h,061h,083h,081h,061h,081h,006h,061h,084h,081h,0e1h,0f1h,066h,005h,061h	; b363  ..a..a..a....f.a
	defb 081h,081h,006h,061h,088h,081h,0d1h,081h,081h,098h,098h,0a8h,086h,004h,081h,083h	; b373  ...a............
	defb 086h,0a8h,098h,003h,081h,006h,0d1h,004h,081h,005h,061h,000h	; b383  ..........a.

; ----------------------------------------------------------------------
; DATOS rachas_B38F: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 246, ficha 10 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (34 bytes)
;   0xb38f..0xb3b1  (34 bytes)
DATA_rachas_B38F:
	defb 0a0h,020h,030h,0c0h,0a0h,020h,030h,0c0h,0a0h,0a0h,090h,060h,040h,0a0h,090h,060h	; b38f  . 0.. 0....`@..`
	defb 040h,000h,030h,020h,0a0h,090h,0c0h,020h,000h,000h,080h,060h,040h,050h,090h,0a0h	; b39f  @.0 ... ...`@P..
	defb 000h,000h	; b3af

; ----------------------------------------------------------------------
; DATOS rachas_B3B1: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 96, ficha 2 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (22 bytes)
;   0xb3b1..0xb3c7  (22 bytes)
DATA_rachas_B3B1:
	defb 007h,0f1h,081h,0e1h,005h,0f1h,003h,081h,003h,0f1h,005h,0e1h,002h,0f1h,082h,0e1h	; b3b1  ................
	defb 0f1h,003h,0e1h,081h,0f1h,000h	; b3c1

; ----------------------------------------------------------------------
; DATOS rachas_B3C7: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 146, ficha 3 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (53 bytes)
;   0xb3c7..0xb3fc  (53 bytes)
DATA_rachas_B3C7:
	defb 081h,0f1h,024h,0e1h,003h,0f1h,002h,0e1h,002h,0feh,002h,0e1h,08ah,0eeh,0e1h,0feh	; b3c7  ..$.............
	defb 0f1h,0f1h,0e1h,0feh,0f1h,0e1h,0f1h,00dh,0feh,086h,0e1h,0f1h,0f1h,021h,0f1h,0feh	; b3d7  .............!..
	defb 004h,0e1h,091h,0f1h,021h,071h,051h,041h,041h,0c1h,0c1h,0f1h,021h,0a1h,0b1h,0b1h	; b3e7  ....!qQAA...!...
	defb 0a1h,0a1h,021h,0f1h,000h	; b3f7

; ----------------------------------------------------------------------
; DATOS rachas_B3FC: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 190, ficha 4 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (94 bytes)
;   0xb3fc..0xb45a  (94 bytes)
DATA_rachas_B3FC:
	defb 002h,0f1h,002h,0feh,003h,0e1h,002h,0f1h,01ah,0e1h,002h,0f1h,004h,0e1h,007h,0feh	; b3fc  ................
	defb 081h,0ffh,005h,0e1h,083h,0eeh,0e1h,0f1h,008h,0e1h,002h,061h,003h,081h,002h,061h	; b40c  ...........a...a
	defb 083h,0e1h,061h,061h,003h,081h,083h,061h,0f1h,0f1h,007h,0e1h,002h,0f1h,081h,0feh	; b41c  ..aa...a........
	defb 004h,0e1h,003h,0f1h,002h,0e1h,003h,0f1h,09ah,0e1h,081h,081h,091h,0a1h,0f1h,0e1h	; b42c  ................
	defb 0e1h,0f1h,0f1h,0e1h,0feh,0f1h,011h,061h,0d1h,0edh,0f1h,0e1h,0feh,0f1h,011h,061h	; b43c  .......a.......a
	defb 0d1h,0edh,0d1h,005h,081h,083h,061h,0f1h,0d1h,005h,081h,002h,061h,000h	; b44c  ......a.....a.

; ----------------------------------------------------------------------
; DATOS rachas_B45A: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 250, ficha 11 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (25 bytes)
;   0xb45a..0xb473  (25 bytes)
DATA_rachas_B45A:
	defb 003h,0e0h,08bh,0a0h,090h,080h,090h,080h,090h,090h,080h,060h,060h,080h,003h,060h	; b45a  ...........``..`
	defb 081h,090h,003h,080h,081h,086h,00ah,060h,000h	; b46a  .......`.

; ----------------------------------------------------------------------
; DATOS rachas_B473: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 160, ficha 9 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (34 bytes)
;   0xb473..0xb495  (34 bytes)
DATA_rachas_B473:
	defb 0a0h,000h,02ah,06ah,06ah,06ah,02ah,000h,04bh,050h,0afh,0a9h,0aeh,029h,055h,015h	; b473  ..*jjj*.KP...)U.
	defb 000h,040h,03ah,03ah,01ch,01ch,008h,008h,000h,04bh,07fh,03ah,03ah,01ch,01ch,008h	; b483  .@::.....K.::...
	defb 008h,000h	; b493

; ----------------------------------------------------------------------
; DATOS rachas_B495: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 168, ficha 8 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (26 bytes)
;   0xb495..0xb4af  (26 bytes)
DATA_rachas_B495:
	defb 098h,001h,013h,013h,000h,013h,013h,018h,022h,0f0h,013h,003h,0fch,013h,013h,030h	; b495  ........"......0
	defb 085h,05fh,02fh,02fh,05bh,05bh,053h,037h,037h,000h	; b4a5  ._//[[S77.

; ----------------------------------------------------------------------
; DATOS rachas_B4AF: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 68, ficha 7 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0xb4af..0xb4c1  (18 bytes)
DATA_rachas_B4AF:
	defb 090h,001h,002h,004h,003h,001h,002h,004h,003h,0c0h,020h,0c0h,040h,0c0h,020h,0c0h	; b4af  .......... .@. .
	defb 040h,000h	; b4bf

; ----------------------------------------------------------------------
; DATOS rachas_B4C1: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 160, ficha 9 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (32 bytes)
;   0xb4c1..0xb4e1  (32 bytes)
DATA_rachas_B4C1:
	defb 084h,051h,051h,0f1h,071h,003h,041h,08dh,075h,054h,0f5h,0f4h,075h,075h,051h,041h	; b4c1  .QQ.q.A.uT..uuQA
	defb 041h,054h,091h,0a1h,0b1h,004h,0f1h,085h,075h,041h,091h,0a1h,0b1h,003h,0f1h,000h	; b4d1  AT......uA......

; ----------------------------------------------------------------------
; DATOS rachas_B4E1: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 168, ficha 8 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (26 bytes)
;   0xb4e1..0xb4fb  (26 bytes)
DATA_rachas_B4E1:
	defb 098h,051h,074h,054h,071h,054h,054h,041h,061h,071h,0f7h,071h,071h,0f7h,0f7h,071h	; b4e1  .QtTqTTAaq.qq..q
	defb 081h,075h,041h,054h,075h,0f5h,041h,0f1h,051h,000h	; b4f1  .uATu.A.Q.

; ----------------------------------------------------------------------
; DATOS rachas_B4FB: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 68, ficha 7 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0xb4fb..0xb50d  (18 bytes)
DATA_rachas_B4FB:
	defb 090h,041h,071h,071h,0f1h,041h,071h,071h,0f1h,051h,051h,041h,041h,051h,051h,041h	; b4fb  .Aqq.Aqq.QQAAQQA
	defb 041h,000h	; b50b

; ----------------------------------------------------------------------
; DATOS rachas_B50D: rachas completas (el formato de p00:4F7F, recorrido:
;   acaba justo en 0xB57C) que no apunta ninguna lista ni instruccion: SIN
;   LECTOR a la vista; lo leen nadie (111 bytes)
;   0xb50d..0xb57c  (111 bytes)
DATA_rachas_B50D:
	defb 006h,000h,083h,001h,01fh,001h,00bh,000h,087h,001h,00eh,0f0h,000h,0f0h,00eh,001h	; b50d  ................
	defb 00ah,000h,085h,001h,00ch,0c0h,00ch,001h,00bh,000h,085h,080h,030h,003h,030h,080h	; b51d  ............0.0.
	defb 00ch,000h,083h,003h,03fh,003h,00dh,000h,083h,0c0h,0fch,0c0h,00dh,000h,083h,007h	; b52d  ....?...........
	defb 03fh,007h,009h,000h,08bh,003h,01ch,030h,0e0h,080h,000h,080h,0e0h,030h,01ch,003h	; b53d  ?......0.....0..
	defb 006h,000h,089h,003h,00eh,018h,070h,0e0h,070h,018h,00eh,003h,007h,000h,089h,0c0h	; b54d  ......p.p.......
	defb 070h,018h,00eh,007h,00eh,018h,070h,0c0h,008h,000h,087h,001h,007h,00fh,01fh,00fh	; b55d  p.....p.........
	defb 007h,001h,009h,000h,087h,080h,0e0h,0f0h,0f8h,0f0h,0e0h,080h,005h,000h,000h	; b56d  ...............

; ----------------------------------------------------------------------
; DATOS rachas_B57C: rachas completas (el formato de p00:4F7F, recorrido:
;   acaba justo en 0xB5CF) que no apunta ninguna lista ni instruccion: SIN
;   LECTOR a la vista; lo leen nadie (83 bytes)
;   0xb57c..0xb5cf  (83 bytes)
DATA_rachas_B57C:
	defb 005h,000h,085h,001h,002h,078h,002h,001h,009h,000h,002h,080h,087h,040h,020h,00fh	; b57c  .....x.......@ .
	defb 020h,040h,080h,080h,00ah,000h,083h,001h,006h,001h,00ch,000h,085h,080h,040h,030h	; b58c   @............@0
	defb 040h,080h,00dh,000h,081h,001h,00eh,000h,083h,080h,0c0h,080h,00bh,000h,087h,080h	; b59c  @...............
	defb 070h,00fh,000h,00fh,070h,080h,00bh,000h,083h,080h,0f8h,080h,009h,000h,08bh,0c0h	; b5ac  p...p...........
	defb 038h,00ch,007h,001h,000h,001h,007h,00ch,038h,0c0h,009h,000h,083h,0e0h,0fch,0e0h	; b5bc  8.......8.......
	defb 007h,000h,000h	; b5cc

; ----------------------------------------------------------------------
; DATOS rachas_B5CF: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 64, de la lista 0x894B (p00:4705); lo leen p00:46B0, p00:46EA (34
;   bytes)
;   0xb5cf..0xb5f1  (34 bytes)
DATA_rachas_B5CF:
	defb 0a0h,006h,003h,003h,07fh,03ah,002h,003h,006h,01eh,036h,027h,063h,067h,07bh,030h	; b5cf  .....:....6'cg{0
	defb 001h,000h,030h,0f8h,080h,000h,040h,0f0h,07ch,04eh,086h,087h,007h,007h,00eh,03ch	; b5df  ..0...@.|N.....<
	defb 0e0h,000h	; b5ef

; ----------------------------------------------------------------------
; DATOS rachas_B5F1: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 68, de la lista 0x894B (p00:4705); lo leen p00:46B0, p00:46EA (33
;   bytes)
;   0xb5f1..0xb612  (33 bytes)
DATA_rachas_B5F1:
	defb 081h,004h,003h,003h,090h,007h,006h,00eh,00ch,01dh,01eh,038h,030h,0f0h,0e0h,0e0h	; b5f1  ...........80...
	defb 060h,000h,000h,080h,080h,004h,000h,088h,0c1h,0e1h,061h,063h,062h,076h,07ch,038h	; b601  `.........acbv|8
	defb 000h	; b611

; ----------------------------------------------------------------------
; DATOS rachas_B612: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 72, de la lista 0x894B (p00:4705); lo leen p00:46B0 (34 bytes)
;   0xb612..0xb634  (34 bytes)
DATA_rachas_B612:
	defb 0a0h,00eh,007h,023h,01fh,00ch,040h,03fh,00fh,000h,00fh,010h,020h,020h,030h,01fh	; b612  ...#..@?....  0.
	defb 007h,00ah,025h,0f5h,0c0h,088h,0bch,0f8h,0c0h,060h,070h,0f0h,030h,000h,040h,0e0h	; b622  ..%......`p.0.@.
	defb 0e0h,000h	; b632

; ----------------------------------------------------------------------
; DATOS rachas_B634: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 76, de la lista 0x894B (p00:4705); lo leen p00:46B0 (28 bytes)
;   0xb634..0xb650  (28 bytes)
DATA_rachas_B634:
	defb 003h,000h,088h,001h,000h,01ch,006h,002h,007h,03fh,019h,008h,000h,08dh,0c0h,060h	; b634  .........?.....`
	defb 00eh,037h,0c3h,083h,006h,098h,080h,0c0h,0e0h,060h,060h,000h	; b644  .7.......``.

; ----------------------------------------------------------------------
; DATOS rachas_B650: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 48, de la lista 0x8627 (p00:4705); lo leen p00:46EA (34 bytes)
;   0xb650..0xb672  (34 bytes)
DATA_rachas_B650:
	defb 098h,000h,040h,064h,023h,030h,030h,034h,033h,030h,060h,060h,061h,06bh,074h,076h	; b650  ..@d#00430``aktv
	defb 033h,000h,00ch,0fch,0f0h,060h,036h,0feh,0fch,003h,030h,085h,0f0h,0fch,03eh,076h	; b660  3....`6...0...>v
	defb 0e0h,000h	; b670

; ----------------------------------------------------------------------
; DATOS rachas_B672: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 56, de la lista 0x8627 (p00:4705); lo leen p00:46EA (32 bytes)
;   0xb672..0xb692  (32 bytes)
DATA_rachas_B672:
	defb 002h,000h,095h,040h,060h,034h,037h,033h,030h,070h,060h,064h,068h,038h,030h,010h	; b672  ...@`4730p`dh80.
	defb 001h,044h,0f3h,06dh,064h,07ah,0fch,0f0h,005h,030h,002h,060h,082h,0c0h,000h,000h	; b682  .D.mdz...0.`....

; ----------------------------------------------------------------------
; DATOS rachas_B692: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 76, de la lista 0x8958 (p00:4705); lo leen p00:46B0, p00:46EA (15
;   bytes)
;   0xb692..0xb6a1  (15 bytes)
DATA_rachas_B692:
	defb 007h,000h,083h,020h,01fh,00ch,00dh,000h,083h,0fch,0feh,006h,006h,000h,000h	; b692  ... ...........

; ----------------------------------------------------------------------
; DATOS rachas_B6A1: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 72, de la lista 0x8972 (p00:4705); lo leen p00:46B0, p00:46EA (33
;   bytes)
;   0xb6a1..0xb6c2  (33 bytes)
DATA_rachas_B6A1:
	defb 099h,000h,01ch,03eh,00ch,00ch,004h,004h,005h,007h,00ch,018h,030h,030h,038h,01fh	; b6a1  ...>........008.
	defb 007h,004h,013h,00dh,004h,010h,038h,078h,0f0h,080h,004h,000h,083h,038h,0f8h,0e0h	; b6b1  ......8x.....8..
	defb 000h	; b6c1

; ----------------------------------------------------------------------
; DATOS rachas_B6C2: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 52, de la lista 0x8637 (p00:4705); lo leen p00:46EA (26 bytes)
;   0xb6c2..0xb6dc  (26 bytes)
DATA_rachas_B6C2:
	defb 084h,000h,00ch,006h,007h,005h,006h,081h,00eh,003h,00ch,083h,006h,007h,003h,008h	; b6c2  ................
	defb 000h,003h,002h,085h,004h,00ch,038h,0f0h,0e0h,000h	; b6d2  ......8...

; ----------------------------------------------------------------------
; DATOS rachas_B6DC: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 56, de la lista 0x8637 (p00:4705); lo leen p00:46EA (34 bytes)
;   0xb6dc..0xb6fe  (34 bytes)
DATA_rachas_B6DC:
	defb 0a0h,000h,002h,003h,001h,000h,000h,008h,007h,006h,000h,001h,002h,007h,00ch,018h	; b6dc  ................
	defb 010h,000h,000h,080h,0c0h,000h,020h,0f0h,030h,060h,080h,040h,0e0h,060h,040h,06ch	; b6ec  ...... .0`.@.`@l
	defb 03ch,000h	; b6fc

; ----------------------------------------------------------------------
; DATOS rachas_B6FE: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 52, de la lista 0x8654 (p00:4705); lo leen p00:46EA (33 bytes)
;   0xb6fe..0xb71f  (33 bytes)
DATA_rachas_B6FE:
	defb 08bh,00ch,003h,000h,01ch,00ch,00ch,008h,01bh,01eh,01ch,00ch,004h,000h,08ah,007h	; b6fe  ................
	defb 000h,0e0h,0f0h,020h,000h,000h,0f0h,0fch,01eh,003h,00eh,084h,00ch,018h,070h,0c0h	; b70e  ... ..........p.
	defb 000h	; b71e

; ----------------------------------------------------------------------
; DATOS rachas_B71F: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 68, de la lista 0x8958 (p00:4705); lo leen p00:46B0, p00:46EA (23
;   bytes)
;   0xb71f..0xb736  (23 bytes)
DATA_rachas_B71F:
	defb 007h,000h,083h,083h,0ffh,07ch,005h,000h,081h,003h,007h,000h,083h,0e0h,0f8h,03ch	; b71f  .....|.........<
	defb 003h,01ch,083h,018h,070h,0c0h,000h	; b72f

; ----------------------------------------------------------------------
; DATOS rachas_B736: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 68, de la lista 0x8965 (p00:4705); lo leen p00:46B0, p00:46EA (30
;   bytes)
;   0xb736..0xb754  (30 bytes)
DATA_rachas_B736:
	defb 002h,000h,082h,040h,020h,004h,030h,088h,070h,061h,062h,072h,034h,03eh,01eh,00ch	; b736  ...@ .0.pabr4>..
	defb 003h,000h,088h,030h,018h,00eh,00eh,007h,007h,006h,002h,005h,000h,000h	; b746  ...0..........

; ----------------------------------------------------------------------
; DATOS rachas_B754: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 48, de la lista 0x8644 (p00:4705); lo leen p00:46EA (32 bytes)
;   0xb754..0xb774  (32 bytes)
DATA_rachas_B754:
	defb 08bh,001h,010h,038h,018h,00dh,047h,07eh,032h,003h,001h,001h,005h,000h,090h,080h	; b754  ...8..G~2.......
	defb 0e0h,0e0h,07eh,0c6h,003h,003h,046h,03ch,080h,080h,0c0h,0c0h,0e0h,0e0h,060h,000h	; b764  ..~...F<......`.

; ----------------------------------------------------------------------
; DATOS rachas_B774: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 64, de la lista 0x8965 (p00:4705); lo leen p00:46B0 (34 bytes)
;   0xb774..0xb796  (34 bytes)
DATA_rachas_B774:
	defb 0a0h,000h,001h,020h,01fh,00fh,000h,010h,00fh,007h,000h,000h,00fh,018h,010h,01fh	; b774  ... ............
	defb 007h,0c0h,0c0h,0c6h,0feh,0f8h,0c0h,0c4h,0feh,0fch,0c0h,0c0h,0e0h,0f8h,0dch,0cch	; b784  ................
	defb 000h,000h	; b794

; ----------------------------------------------------------------------
; DATOS rachas_B796: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 76, de la lista 0x8965 (p00:4705); lo leen p00:46B0 (33 bytes)
;   0xb796..0xb7b7  (33 bytes)
DATA_rachas_B796:
	defb 085h,018h,00ch,04dh,07fh,03fh,003h,00ch,003h,018h,002h,031h,082h,070h,060h,003h	; b796  ...M.?.....1.p`.
	defb 000h,002h,080h,08ch,000h,01ch,07eh,0c0h,000h,000h,080h,000h,083h,0ffh,07eh,000h	; b7a6  ......~.......~.
	defb 000h	; b7b6

; ----------------------------------------------------------------------
; DATOS rachas_B7B7: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 64, de la lista 0x8958 (p00:4705); lo leen p00:46B0 (33 bytes)
;   0xb7b7..0xb7d8  (33 bytes)
DATA_rachas_B7B7:
	defb 09ah,00ch,006h,006h,027h,03fh,01eh,006h,006h,007h,00eh,036h,066h,066h,016h,00eh	; b7b7  ....'?.....6ff..
	defb 00ch,000h,000h,0deh,0c7h,003h,000h,078h,0feh,00eh,007h,004h,003h,082h,006h,038h	; b7c7  .......x.......8
	defb 000h	; b7d7

; ----------------------------------------------------------------------
; DATOS rachas_B7D8: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 72, de la lista 0x8958 (p00:4705); lo leen p00:46B0 (32 bytes)
;   0xb7d8..0xb7f8  (32 bytes)
DATA_rachas_B7D8:
	defb 090h,000h,01ch,03eh,00ch,00ch,004h,004h,005h,007h,00ch,018h,030h,030h,038h,01fh	; b7d8  ...>........008.
	defb 007h,004h,000h,085h,010h,038h,078h,0f0h,080h,004h,000h,083h,038h,0f8h,0e0h,000h	; b7e8  .....8x.....8...

; ----------------------------------------------------------------------
; DATOS rachas_B7F8: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 52, de la lista 0x8644 (p00:4705); lo leen p00:46EA (33 bytes)
;   0xb7f8..0xb819  (33 bytes)
DATA_rachas_B7F8:
	defb 003h,000h,097h,038h,018h,01bh,00fh,01ch,03ch,066h,046h,043h,063h,03dh,018h,000h	; b7f8  ...8....<fFCc=..
	defb 000h,070h,038h,030h,030h,0f0h,0fch,07eh,047h,043h,003h,083h,083h,086h,00ch,070h	; b808  .p800..~GC.....p
	defb 000h	; b818

; ----------------------------------------------------------------------
; DATOS rachas_B819: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 56, de la lista 0x8644 (p00:4705); lo leen p00:46EA (30 bytes)
;   0xb819..0xb837  (30 bytes)
DATA_rachas_B819:
	defb 002h,000h,08ch,060h,03fh,018h,001h,003h,002h,004h,004h,006h,002h,003h,001h,004h	; b819  ...`?...........
	defb 000h,084h,07ch,0fch,0e0h,080h,006h,000h,084h,0f0h,0f8h,070h,000h,000h	; b829  ..|........p..

; ----------------------------------------------------------------------
; DATOS rachas_B837: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 64, de la lista 0x8972 (p00:4705); lo leen p00:46B0 (33 bytes)
;   0xb837..0xb858  (33 bytes)
DATA_rachas_B837:
	defb 002h,003h,089h,023h,03fh,01bh,006h,006h,007h,00eh,01ch,00ch,004h,000h,08ah,007h	; b837  ...#?...........
	defb 080h,080h,03ch,0f8h,000h,000h,0f0h,0fch,01eh,003h,00eh,084h,00ch,018h,070h,0c0h	; b847  ..<...........p.
	defb 000h	; b857

; ----------------------------------------------------------------------
; DATOS rachas_B858: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 68, de la lista 0x8972 (p00:4705); lo leen p00:46B0 (29 bytes)
;   0xb858..0xb875  (29 bytes)
DATA_rachas_B858:
	defb 005h,000h,089h,010h,019h,01bh,01ah,014h,014h,019h,00dh,00ch,005h,000h,085h,070h	; b858  ...............p
	defb 030h,078h,0fch,036h,003h,033h,085h,067h,0eeh,07ch,040h,080h,000h	; b868  0x.6.3.g.|@..

; ----------------------------------------------------------------------
; DATOS rachas_B875: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 64, de la lista 0x897F (p00:4705); lo leen p00:46B0 (34 bytes)
;   0xb875..0xb897  (34 bytes)
DATA_rachas_B875:
	defb 098h,000h,080h,0c0h,049h,067h,060h,069h,067h,060h,0c0h,0c0h,0c3h,0d7h,0e8h,0ech	; b875  ....Ig`ig`......
	defb 067h,004h,013h,00dh,0f4h,0c0h,06ch,0fch,0f8h,003h,060h,085h,0e0h,0f8h,07ch,0ech	; b885  g.....l...`...|.
	defb 0c0h,000h	; b895

; ----------------------------------------------------------------------
; DATOS rachas_B897: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 72, de la lista 0x897F (p00:4705); lo leen p00:46B0 (34 bytes)
;   0xb897..0xb8b9  (34 bytes)
DATA_rachas_B897:
	defb 0a0h,004h,003h,001h,001h,003h,002h,003h,001h,003h,05ch,030h,070h,060h,008h,007h	; b897  ..........\0p`..
	defb 000h,000h,004h,0d3h,0cdh,004h,000h,000h,080h,0e0h,0f8h,06ch,06eh,066h,0c6h,080h	; b8a7  ...........lnf..
	defb 000h,000h	; b8b7

; ----------------------------------------------------------------------
; DATOS rachas_B8B9: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 76, de la lista 0x897F (p00:4705); lo leen p00:46B0 (24 bytes)
;   0xb8b9..0xb8d1  (24 bytes)
DATA_rachas_B8B9:
	defb 007h,000h,092h,001h,001h,002h,000h,030h,078h,078h,030h,000h,000h,01ch,03eh,07eh	; b8b9  .......0xx0...>~
	defb 07eh,0fch,0f8h,0e0h,080h,007h,000h,000h	; b8c9  ~.......

; ----------------------------------------------------------------------
; DATOS rachas_B8D1: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 128, de la lista 0x860B (p00:4705); lo leen p00:46FE (118 bytes)
;   0xb8d1..0xb947  (118 bytes)
DATA_rachas_B8D1:
	defb 086h,060h,098h,006h,001h,006h,018h,00dh,000h,084h,0e0h,010h,010h,00fh,00ah,000h	; b8d1  .`..............
	defb 086h,038h,004h,03ch,0c3h,080h,080h,004h,000h,085h,070h,00ch,003h,004h,018h,005h	; b8e1  .8.<......p.....
	defb 000h,089h,080h,040h,043h,044h,038h,008h,010h,060h,080h,004h,000h,085h,001h,0c1h	; b8f1  ...@CD8..`......
	defb 03eh,008h,008h,003h,010h,081h,0e0h,005h,000h,083h,001h,00eh,0f0h,004h,020h,082h	; b901  >............. .
	defb 040h,080h,007h,000h,002h,008h,082h,006h,003h,006h,000h,082h,033h,0cch,008h,000h	; b911  @...........3...
	defb 082h,080h,040h,003h,020h,087h,030h,090h,070h,010h,008h,008h,007h,003h,000h,082h	; b921  ..@. .0.p.......
	defb 00ch,033h,004h,000h,002h,001h,084h,00eh,008h,010h,0f0h,004h,000h,083h,0ech,013h	; b931  .3..............
	defb 060h,003h,080h,007h,000h,000h	; b941

; ----------------------------------------------------------------------
; DATOS trio_B947: tres punteros de la fase 1, al llegar el scroll a 0x100
;   (p00:4A72; p00:4AA5/4AAA lo ponen directamente): lista de caracteres y dos
;   de copias (p00:4AAF); lo leen p00:4AAF (6 bytes)
;   0xb947..0xb94d  (6 bytes)
DATA_trio_B947:
	defw 0b953h,0b95fh,0b95fh	; b947  -> DATA_caracteres_B953 0xb95f 0xb95f

; ----------------------------------------------------------------------
; DATOS trio_B94D: tres punteros de la fase 6, al llegar el scroll a 0x1D6
;   (p00:4A72; p00:4AA5/4AAA lo ponen directamente): lista de caracteres y dos
;   de copias (p00:4AAF); lo leen p00:4AAF (6 bytes)
;   0xb94d..0xb953  (6 bytes)
DATA_trio_B94D:
	defw 0b960h,0b96ch,0b96ch	; b94d  -> DATA_caracteres_B960 0xb96c 0xb96c

; ----------------------------------------------------------------------
; DATOS caracteres_B953: lista de caracteres (p00:4AB6 -> 48FE) del trio
;   0xB947; se solapan 3 bloques: (copias_B95F B95F-B960) (copias_B95F
;   B95F-B960); lo leen p00:4AB6, p00:4AC6 (13 bytes)
;   0xb953..0xb960  (13 bytes)
DATA_caracteres_B953:
	defb 005h,017h,06ah,07eh,01ah,071h,002h,09ch,06bh,030h,022h,072h,000h	; b953  ..j~.q..k0"r.

; ----------------------------------------------------------------------
; DATOS caracteres_B960: lista de caracteres (p00:4AB6 -> 48FE) del trio
;   0xB94D; se solapan 3 bloques: (copias_B96C B96C-B96D) (copias_B96C
;   B96C-B96D); lo leen p00:4AB6, p00:4AC6 (13 bytes)
;   0xb960..0xb96d  (13 bytes)
DATA_caracteres_B960:
	defb 007h,086h,0a9h,04ah,0dch,0ach,007h,0b8h,0a9h,09ch,00ch,0adh,000h	; b960  ...J.........

; ----------------------------------------------------------------------
; DATOS tabla_B96D: 5 punteros, uno por personaje (0xE24E de 0 a 4): rachas a
;   los dibujos de sprite (0x1800) (p00:44EC: 0xB96D + 2 x indice); lo leen
;   p00:46A1 (10 bytes)
;   0xb96d..0xb977  (10 bytes)
DATA_tabla_B96D:
	defw 0b977h,0ba21h,0bac3h,0bb77h,0bc32h	; b96d

; ----------------------------------------------------------------------
; DATOS rachas_B977: rachas a los dibujos de sprite (0x1800) de la personaje
;   0; lo leen p00:46A1 (170 bytes)
;   0xb977..0xba21  (170 bytes)
DATA_rachas_B977:
	defb 0a9h,007h,01ch,030h,000h,003h,00fh,01fh,03ch,07bh,03fh,03fh,00fh,013h,077h,0e6h	; b977  ...0....<{??..w.
	defb 09dh,080h,000h,000h,07ch,0aeh,0ach,0fah,07fh,0ffh,0ffh,0feh,0f0h,0c0h,0dch,0e6h	; b987  ....|...........
	defb 07bh,000h,003h,00fh,03ch,070h,0e0h,0c0h,083h,004h,007h,000h,083h,07ch,0feh,082h	; b997  {...<p.......|..
	defb 004h,000h,081h,080h,009h,000h,0a9h,007h,01ch,030h,000h,003h,00fh,01fh,03ch,07bh	; b9a7  .........0....<{
	defb 03fh,0bfh,0cfh,063h,01dh,073h,000h,080h,000h,000h,07ch,0aeh,0ach,0fah,07dh,0fdh	; b9b7  ?..c.s....|...}.
	defb 0fdh,0feh,0f1h,0c6h,0b8h,00eh,048h,000h,003h,08fh,03ch,070h,0e0h,0c0h,083h,004h	; b9c7  ......H...<p....
	defb 007h,000h,083h,07ch,0feh,082h,004h,000h,081h,080h,007h,000h,084h,007h,018h,020h	; b9d7  ...|...........
	defb 020h,005h,040h,08eh,020h,030h,00ch,012h,077h,0e6h,09dh,0e0h,018h,004h,004h,052h	; b9e7   .@. 0..w......R
	defb 054h,002h,003h,005h,08bh,00eh,030h,040h,0dch,0e6h,07bh,048h,007h,018h,0a0h,020h	; b9f7  T.....0@..{H...
	defb 005h,040h,08eh,020h,090h,0cch,062h,01dh,073h,000h,0e0h,018h,004h,004h,052h,054h	; ba07  .@. ..b.s.....RT
	defb 002h,003h,005h,085h,00eh,031h,046h,0b8h,00eh,000h	; ba17  .....1F...

; ----------------------------------------------------------------------
; DATOS rachas_BA21: rachas a los dibujos de sprite (0x1800) de la personaje
;   1; lo leen p00:46A1 (162 bytes)
;   0xba21..0xbac3  (162 bytes)
DATA_rachas_BA21:
	defb 004h,000h,088h,020h,038h,03fh,03ch,03bh,018h,00ch,007h,008h,000h,088h,07ch,09ah	; ba21  ... 8?<.......|.
	defb 070h,030h,0dah,07ch,0fch,0e4h,00ah,000h,002h,080h,086h,040h,000h,050h,058h,08fh	; ba31  p0.|.......@.PX.
	defb 003h,007h,000h,089h,064h,08ah,00ah,005h,003h,002h,018h,0f8h,0e0h,005h,000h,082h	; ba41  ....d...........
	defb 020h,038h,003h,03fh,082h,01fh,00eh,003h,001h,081h,003h,005h,000h,08bh,07ch,09ah	; ba51   8.?..........|.
	defb 070h,0f0h,0fah,0fch,0fch,0f4h,0e0h,0c0h,080h,004h,000h,081h,002h,004h,000h,086h	; ba61  p...............
	defb 040h,0c0h,0d0h,01ch,00ch,004h,003h,000h,081h,090h,003h,000h,089h,064h,08ah,00ah	; ba71  @............d..
	defb 005h,003h,002h,008h,008h,010h,007h,000h,08ah,020h,038h,0a7h,0a0h,063h,014h,053h	; ba81  ......... 8..c.S
	defb 058h,08fh,003h,006h,000h,08ah,07ch,086h,00ah,00ah,0c7h,025h,082h,014h,0f8h,0e0h	; ba91  X.....|....%....
	defb 004h,000h,09eh,002h,020h,038h,027h,020h,060h,0f0h,0d1h,01ah,00eh,004h,003h,000h	; baa1  .... 8' `.......
	defb 000h,090h,000h,000h,07ch,086h,00ah,00ah,007h,005h,002h,014h,038h,070h,0c0h,000h	; bab1  ....|.......8p..
	defb 000h,000h	; bac1

; ----------------------------------------------------------------------
; DATOS rachas_BAC3: rachas a los dibujos de sprite (0x1800) de la personaje
;   2; lo leen p00:46A1 (180 bytes)
;   0xbac3..0xbb77  (180 bytes)
DATA_rachas_BAC3:
	defb 0a0h,00eh,03fh,07fh,0ffh,0ffh,0fch,01ch,034h,032h,038h,00ch,01fh,067h,0f8h,0dfh	; bac3  ..?.....428..g..
	defb 067h,0ech,0feh,0feh,0f8h,0eeh,007h,005h,003h,001h,001h,000h,0f0h,0dch,03ch,0c0h	; bad3  g.............<.
	defb 0d8h,005h,000h,002h,003h,083h,00bh,00dh,007h,00ah,000h,0afh,010h,0a8h,0aah,0f4h	; bae3  ................
	defb 0ceh,0b6h,0fch,000h,000h,003h,003h,000h,000h,00eh,03fh,07fh,0ffh,0ffh,0fch,01ch	; baf3  ..........?.....
	defb 034h,032h,038h,004h,03ch,018h,004h,01fh,000h,0ech,0feh,0feh,0f8h,0eeh,007h,005h	; bb03  428.<...........
	defb 003h,001h,001h,000h,0f1h,0fbh,07eh,00ch,008h,000h,080h,003h,000h,002h,003h,086h	; bb13  ......~.........
	defb 08bh,00dh,007h,000h,003h,003h,007h,000h,087h,010h,0a8h,0aah,0f4h,0ceh,0b6h,0fch	; bb23  ................
	defb 004h,000h,0c0h,00eh,031h,040h,080h,080h,0e3h,013h,02bh,02dh,037h,008h,010h,067h	; bb33  ....1@....+-7..g
	defb 080h,0d8h,067h,0ech,012h,006h,008h,016h,0a9h,0aah,0f5h,0ceh,0b6h,0fch,000h,0c4h	; bb43  ..g.............
	defb 03bh,003h,0d8h,008h,00eh,0b1h,040h,080h,080h,0e3h,013h,0abh,02dh,037h,008h,03bh	; bb53  ......@.....-7..
	defb 01bh,004h,01fh,000h,0ech,012h,006h,008h,016h,0a9h,0aah,0f5h,0ceh,0b6h,0fch,001h	; bb63  ................
	defb 00bh,076h,00ch,000h	; bb73

; ----------------------------------------------------------------------
; DATOS rachas_BB77: rachas a los dibujos de sprite (0x1800) de la personaje
;   3; lo leen p00:46A1 (187 bytes)
;   0xbb77..0xbc32  (187 bytes)
DATA_rachas_BB77:
	defb 0a6h,020h,033h,019h,02dh,032h,03ch,031h,00ch,01bh,074h,00ch,095h,0eah,0a5h,0aah	; bb77  . 3.-2<1..t.....
	defb 080h,000h,0f0h,0f0h,0c2h,00eh,020h,0beh,046h,0f8h,000h,000h,0b8h,04ch,082h,000h	; bb87  ...... .F....L..
	defb 000h,017h,008h,004h,000h,000h,001h,004h,000h,081h,001h,005h,000h,086h,0f0h,00ch	; bb97  ................
	defb 002h,00ch,030h,0c0h,004h,000h,084h,0d8h,004h,002h,001h,003h,000h,08eh,020h,033h	; bba7  ..0........... 3
	defb 019h,02dh,032h,03ch,031h,00ch,01bh,0f4h,085h,0eah,0a5h,08ah,003h,000h,002h,0f0h	; bbb7  .-2<1...........
	defb 08ah,0c2h,00eh,020h,0beh,046h,0f8h,000h,0b8h,046h,080h,003h,000h,086h,097h,008h	; bbc7  ... .F...F......
	defb 004h,080h,000h,001h,003h,000h,081h,001h,006h,000h,086h,0f0h,00ch,002h,00ch,030h	; bbd7  ...............0
	defb 0c0h,003h,000h,083h,0d8h,006h,001h,003h,000h,09eh,037h,028h,014h,02ah,025h,022h	; bbe7  ..........7(.*%"
	defb 032h,00fh,018h,074h,00dh,095h,0eah,0a5h,0aah,080h,0f0h,00ch,00eh,032h,0c2h,01eh	; bbf7  2..t.........2..
	defb 042h,0beh,078h,000h,0d8h,0b4h,04eh,083h,003h,000h,09fh,0b7h,028h,014h,0aah,025h	; bc07  B.x...N.....(..%
	defb 022h,032h,00fh,01ah,0f5h,085h,0eah,0a5h,08ah,000h,000h,0f0h,00ch,00eh,032h,0c2h	; bc17  "2............2.
	defb 01eh,042h,0beh,008h,048h,0beh,047h,080h,000h,000h,000h	; bc27  .B..H.G....

; ----------------------------------------------------------------------
; DATOS rachas_BC32: rachas a los dibujos de sprite (0x1800) de la personaje
;   4; lo leen p00:46A1 (131 bytes)
;   0xbc32..0xbcb5  (131 bytes)
DATA_rachas_BC32:
	defb 002h,000h,003h,030h,088h,03ah,01bh,0f8h,076h,02fh,079h,010h,00eh,009h,000h,087h	; bc32  ...0.:..v/y.....
	defb 088h,0dah,030h,080h,000h,000h,080h,006h,000h,08ah,008h,00ch,001h,004h,007h,009h	; bc42  ..0.............
	defb 000h,006h,00ch,001h,009h,000h,084h,060h,005h,0c0h,040h,008h,000h,003h,030h,088h	; bc52  .......`..@...0.
	defb 03ah,01bh,0f8h,076h,02fh,079h,010h,00eh,009h,000h,087h,088h,0dah,030h,080h,000h	; bc62  :..v/y.......0..
	defb 000h,080h,006h,000h,08ah,008h,00ch,001h,004h,007h,009h,000h,006h,00ch,001h,009h	; bc72  ................
	defb 000h,084h,060h,005h,0c0h,040h,009h,000h,083h,003h,01fh,07fh,004h,0ffh,083h,07fh	; bc82  ..`..@..........
	defb 01fh,003h,006h,000h,083h,0c0h,0f8h,0feh,004h,0ffh,083h,0feh,0f8h,0c0h,008h,000h	; bc92  ................
	defb 086h,007h,01fh,03fh,03fh,01fh,007h,00ah,000h,086h,0e0h,0f8h,0fch,0fch,0f8h,0e0h	; bca2  ...??...........
	defb 005h,000h,000h	; bcb2

; ----------------------------------------------------------------------
; DATOS rachas_BCB5: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p00:450A (120 bytes)
;   0xbcb5..0xbd2d  (120 bytes)
DATA_rachas_BCB5:
	defb 005h,000h,003h,080h,084h,09dh,01dh,000h,09dh,003h,080h,00ah,000h,082h,0a0h,058h	; bcb5  ...............X
	defb 00ah,000h,004h,040h,087h,0c0h,07dh,040h,05dh,040h,040h,0c0h,00bh,000h,081h,0a0h	; bcc5  ...@..}@]@@.....
	defb 005h,000h,08ah,038h,0c4h,005h,019h,000h,080h,080h,09eh,000h,01eh,003h,080h,002h	; bcd5  ...8............
	defb 000h,002h,041h,083h,0a1h,0a8h,031h,003h,000h,083h,080h,054h,0abh,00bh,000h,003h	; bce5  ..A...1....T....
	defb 040h,086h,0deh,060h,05eh,05eh,040h,0c0h,00ah,000h,084h,080h,000h,094h,080h,008h	; bcf5  @..`^^@.........
	defb 000h,003h,0c0h,002h,0ddh,083h,020h,0ddh,0ddh,003h,0c0h,009h,000h,083h,0a0h,058h	; bd05  ...... ........X
	defb 0a0h,00ah,000h,002h,0c0h,087h,0deh,0c0h,03eh,0deh,0deh,0c0h,0c0h,009h,000h,085h	; bd15  ........>.......
	defb 080h,054h,0abh,094h,080h,003h,000h,000h	; bd25  .T......

; ----------------------------------------------------------------------
; DATOS tabla_BD2D: 5 punteros, uno por personaje (0xE24E de 0 a 4): rachas a
;   los dibujos de sprite (0x1800) (p00:44EC: 0xBD2D + 2 x indice); lo leen
;   p00:46CF (10 bytes)
;   0xbd2d..0xbd37  (10 bytes)
DATA_tabla_BD2D:
	defw 0bd37h,0bda6h,0be13h,0be8fh,0bf04h	; bd2d

; ----------------------------------------------------------------------
; DATOS rachas_BD37: rachas a los dibujos de sprite (0x1800) de la personaje
;   0; lo leen p00:46CF (111 bytes)
;   0xbd37..0xbda6  (111 bytes)
DATA_rachas_BD37:
	defb 094h,007h,01fh,03fh,03fh,079h,07eh,07fh,07ch,07bh,03fh,03fh,00fh,013h,077h,0e6h	; bd37  ...??y~.|{??..w.
	defb 09dh,0c0h,0c0h,080h,080h,009h,000h,003h,080h,084h,00eh,018h,037h,037h,005h,06fh	; bd47  ............77.o
	defb 08ch,060h,06fh,060h,030h,037h,018h,00eh,000h,000h,0f0h,0fch,0fah,004h,0f1h,09bh	; bd57  .`o`07..........
	defb 001h,0f1h,00ah,00ch,0f0h,000h,000h,010h,087h,01fh,0bfh,03fh,079h,07eh,07fh,07ch	; bd67  ...........?y~.|
	defb 07bh,03fh,0bfh,0cfh,063h,01dh,073h,000h,0c0h,080h,080h,009h,000h,087h,080h,0c0h	; bd77  {?..c.s.........
	defb 000h,00eh,018h,037h,037h,005h,06fh,08ch,060h,06fh,060h,030h,037h,018h,00eh,000h	; bd87  ...77.o.`o`07...
	defb 000h,0f0h,0fch,0fah,004h,0f1h,087h,001h,0f1h,00ah,00ch,0f0h,000h,000h,000h	; bd97  ...............

; ----------------------------------------------------------------------
; DATOS rachas_BDA6: rachas a los dibujos de sprite (0x1800) de la personaje
;   1; lo leen p00:46CF (109 bytes)
;   0xbda6..0xbe13  (109 bytes)
DATA_rachas_BDA6:
	defb 004h,000h,08ah,020h,038h,0bfh,0bfh,07fh,01fh,05fh,057h,088h,007h,006h,000h,088h	; bda6  ... 8...._W.....
	defb 07ch,09ah,070h,0f0h,0f8h,0ffh,0bfh,09ch,006h,000h,08ch,001h,002h,000h,064h,08ah	; bdb6  |.p...........d.
	defb 00ah,007h,000h,000h,040h,0f8h,0e0h,004h,000h,08ah,0c1h,0fah,07ch,0beh,01eh,02eh	; bdc6  ....@.......|...
	defb 047h,00bh,001h,002h,006h,000h,08bh,002h,020h,038h,03fh,03fh,07fh,0dfh,0dfh,017h	; bdd6  G....... 8??....
	defb 008h,007h,006h,000h,088h,07ch,09ah,070h,0f0h,0f8h,0ffh,0bfh,09ch,005h,000h,08dh	; bde6  .....|.p........
	defb 090h,001h,002h,000h,064h,08ah,00ah,007h,000h,000h,040h,0f8h,0e0h,004h,000h,08ah	; bdf6  ....d.....@.....
	defb 0c1h,0fah,07ch,0beh,01eh,02eh,047h,00bh,001h,002h,005h,000h,000h	; be06  ..|...G......

; ----------------------------------------------------------------------
; DATOS rachas_BE13: rachas a los dibujos de sprite (0x1800) de la personaje
;   2; lo leen p00:46CF (124 bytes)
;   0xbe13..0xbe8f  (124 bytes)
DATA_rachas_BE13:
	defb 095h,00eh,03fh,07fh,0ffh,0ffh,0feh,01eh,03ah,039h,03ch,00fh,01fh,067h,0f8h,0dfh	; be13  ..?.....:9<..g..
	defb 067h,0ech,0feh,0feh,0f8h,0f4h,005h,000h,086h,080h,0f0h,0dch,03ch,0c0h,0d8h,003h	; be23  g...........<...
	defb 000h,0b3h,001h,009h,0d4h,0d5h,0f9h,0e5h,0d8h,07dh,001h,000h,002h,007h,000h,070h	; be33  .........}.....p
	defb 0f8h,004h,0f4h,0ech,00dh,0eah,0e8h,0eah,00dh,0ech,0f4h,004h,0f8h,070h,000h,000h	; be43  .............p..
	defb 00eh,0bfh,07fh,0ffh,0ffh,0feh,01eh,0bah,039h,03ch,007h,03fh,01bh,024h,01fh,000h	; be53  ........9<.?.$..
	defb 0ech,0feh,0fch,0f8h,0f4h,005h,000h,084h,080h,0f0h,0dch,03ch,005h,000h,09ch,001h	; be63  ...........<....
	defb 009h,0d4h,0d5h,0f9h,0e5h,0d8h,07dh,001h,000h,002h,007h,000h,070h,0f8h,004h,0f4h	; be73  ......}.....p...
	defb 0ech,00dh,0eah,0e8h,0eah,00dh,0ech,0f4h,004h,0f8h,070h,000h	; be83  ..........p.

; ----------------------------------------------------------------------
; DATOS rachas_BE8F: rachas a los dibujos de sprite (0x1800) de la personaje
;   3; lo leen p00:46CF (117 bytes)
;   0xbe8f..0xbf04  (117 bytes)
DATA_rachas_BE8F:
	defb 0a6h,036h,03bh,01dh,02dh,032h,03ch,031h,00ch,01bh,074h,00ch,095h,0eah,0a5h,0aah	; be8f  .6..-2<1..t.....
	defb 080h,000h,0f0h,0f0h,0c2h,00eh,020h,0beh,046h,0f8h,000h,000h,0dah,058h,080h,000h	; be9f  ...... .F....X..
	defb 000h,0f0h,00ch,002h,00ch,030h,0c0h,004h,000h,081h,0dah,006h,000h,002h,0beh,002h	; beaf  .....0..........
	defb 0bah,002h,0a0h,005h,0bah,093h,0beh,05eh,02eh,014h,000h,036h,0bbh,01dh,02dh,0b2h	; bebf  .......^...6..-.
	defb 03ch,031h,00ch,01ah,0f5h,085h,0eah,0a5h,08ah,003h,000h,002h,0f0h,08ah,0c2h,00eh	; becf  <1..............
	defb 020h,0beh,024h,000h,0dah,0d8h,040h,080h,003h,000h,089h,0f0h,00ch,002h,00ch,030h	; bedf   .$...@........0
	defb 0c0h,000h,000h,0dah,006h,000h,002h,0beh,002h,0bah,002h,0a0h,005h,0bah,085h,0beh	; beef  ................
	defb 05eh,02eh,014h,000h,000h	; beff

; ----------------------------------------------------------------------
; DATOS rachas_BF04: rachas a los dibujos de sprite (0x1800) de la personaje
;   4; lo leen p00:46CF (110 bytes)
;   0xbf04..0xbf72  (110 bytes)
DATA_rachas_BF04:
	defb 002h,000h,003h,030h,088h,03ah,01bh,0f8h,076h,02fh,079h,010h,00eh,009h,000h,087h	; bf04  ...0.:..v/y.....
	defb 088h,0dah,030h,080h,000h,000h,080h,006h,000h,08ah,080h,0c0h,010h,046h,070h,09ch	; bf14  ..0..........Fp.
	defb 004h,060h,0c0h,010h,003h,000h,08fh,014h,02ah,041h,02ah,041h,02ah,014h,050h,014h	; bf24  .`......*A*A*.P.
	defb 02ah,041h,02ah,041h,02ah,014h,003h,000h,003h,030h,088h,03ah,01bh,0f8h,076h,02fh	; bf34  *A*A*....0.:..v/
	defb 079h,010h,00eh,009h,000h,087h,088h,0dah,030h,080h,000h,000h,080h,006h,000h,08ah	; bf44  y.......0.......
	defb 080h,0c0h,010h,046h,070h,09ch,004h,060h,0c0h,010h,003h,000h,090h,02ah,014h,022h	; bf54  ...Fp..`.....*."
	defb 05dh,022h,014h,02ah,050h,02ah,014h,022h,05dh,022h,014h,02ah,000h,000h	; bf64  ]".*P*."]".*..

; ----------------------------------------------------------------------
; DATOS relleno_ff: 142 bytes a 0xFF hasta el final del banco: relleno; lo
;   leen nadie (142 bytes)
;   0xbf72..0xc000  (142 bytes)
DATA_relleno_ff:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff2  ..............
