; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 12 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS rachas_7FCC_cola: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter
;   desde el 112, ficha 1 de la lista de caracteres 0x6132 (p00:4925) (sigue
;   del banco 11); lo leen p00:4891 (167 bytes)
;   0x8000..0x80a7  (167 bytes)
DATA_rachas_7FCC_cola:
	defb 01eh,07eh,077h,0efh,0eeh,077h,073h,07bh,036h,07fh,07dh,056h,029h,021h,071h,051h	; 8000  .~w..ws{6.}V)!qQ
	defb 023h,047h,007h,04eh,00eh,0e6h,0cch,0bch,0b8h,0b0h,030h,0f0h,0e4h,077h,07fh,077h	; 8010  #G.N......0..w.w
	defb 07bh,032h,067h,06fh,077h,097h,0f7h,067h,07dh,0bdh,0dch,047h,027h,012h,080h,0e0h	; 8020  {2gow..g}..G'...
	defb 0f0h,038h,098h,0beh,0bfh,00dh,01dh,03bh,07fh,03ch,0beh,056h,03ch,0e4h,0cch,084h	; 8030  .8.......<.V<...
	defb 082h,022h,038h,02eh,09ah,077h,03eh,077h,077h,06fh,067h,036h,0d9h,07fh,037h,06fh	; 8040  ."8..w>wwog6..7o
	defb 02fh,05eh,034h,028h,041h,023h,04fh,07eh,00eh,01fh,01dh,0e8h,0bbh,000h,08ch,080h	; 8050  /^4(A#O~........
	defb 0e0h,0f0h,0a0h,047h,003h,0d6h,026h,054h,002h,0e8h,07eh,0e3h,080h,0bfh,080h,040h	; 8060  ...G..&T..~....@
	defb 0f8h,004h,03ch,0c5h,0ebh,0c3h,021h,04ah,094h,0a4h,0a4h,0f6h,0dbh,06dh,010h,018h	; 8070  ..<...!J.....m..
	defb 030h,030h,060h,060h,0c0h,0c0h,0e3h,0d9h,034h,008h,0e0h,0dfh,078h,080h,033h,0f9h	; 8080  00``....4...x.3.
	defb 0fch,076h,071h,03dh,03ch,00fh,0dfh,0f7h,0f1h,07dh,03dh,01fh,007h,007h,080h,080h	; 8090  .vq=<....}=.....
	defb 0e0h,0f0h,0f8h,038h,0beh,08fh,000h	; 80a0

; ----------------------------------------------------------------------
; DATOS rachas_80A7: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (46 bytes)
;   0x80a7..0x80d5  (46 bytes)
DATA_rachas_80A7:
	defb 081h,011h,005h,0c1h,082h,021h,0c1h,005h,031h,083h,021h,0c1h,0c1h,008h,0e1h,005h	; 80a7  .....!..1.!.....
	defb 0f1h,003h,0e1h,006h,0f1h,083h,0b1h,0fbh,0a1h,004h,091h,089h,081h,061h,061h,091h	; 80b7  .............aa.
	defb 091h,091h,091h,081h,091h,005h,081h,085h,091h,0a1h,0b1h,091h,091h,000h	; 80c7  ..............

; ----------------------------------------------------------------------
; DATOS rachas_80D5: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 112, ficha 1 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (146 bytes)
;   0x80d5..0x8167  (146 bytes)
DATA_rachas_80D5:
	defb 003h,0f1h,088h,0e1h,0f1h,0f1h,0e1h,0e1h,0f1h,0e1h,0f1h,005h,0e1h,084h,061h,096h	; 80d5  ..............a.
	defb 096h,081h,006h,061h,083h,091h,096h,081h,006h,061h,002h,081h,003h,061h,083h,0b1h	; 80e5  ...a.....a...a..
	defb 0f1h,0a1h,005h,0b1h,004h,0f1h,006h,0b1h,002h,0a1h,002h,091h,002h,081h,008h,0a1h	; 80f5  ................
	defb 003h,0b1h,005h,0a1h,00eh,0b1h,002h,0a1h,082h,061h,0a1h,004h,0b1h,004h,0a1h,002h	; 8105  .........a......
	defb 091h,081h,096h,003h,061h,007h,091h,081h,081h,003h,0b1h,082h,0a1h,0b1h,006h,0a1h	; 8115  ....a...........
	defb 005h,091h,002h,0a1h,08fh,0a9h,098h,081h,091h,096h,096h,061h,0a1h,096h,091h,081h	; 8125  ...........a....
	defb 091h,096h,096h,081h,003h,061h,083h,091h,098h,096h,003h,061h,083h,091h,096h,086h	; 8135  .....a.....a....
	defb 003h,061h,005h,0f1h,002h,0e1h,081h,0e6h,004h,0e1h,081h,0e9h,003h,0e6h,002h,091h	; 8145  .a..............
	defb 088h,081h,061h,091h,091h,098h,096h,0b1h,0b1h,006h,0a1h,008h,0b1h,003h,0f1h,005h	; 8155  ..a.............
	defb 0b1h,000h	; 8165

; ----------------------------------------------------------------------
; DATOS rachas_8167: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 70, ficha 0 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (26 bytes)
;   0x8167..0x8181  (26 bytes)
DATA_rachas_8167:
	defb 098h,000h,018h,010h,000h,000h,008h,040h,000h,007h,016h,001h,000h,00ch,00ch,001h	; 8167  .......@........
	defb 000h,000h,002h,000h,040h,000h,004h,004h,000h,000h	; 8177  ....@.....

; ----------------------------------------------------------------------
; DATOS rachas_8181: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 77, ficha 1 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (10 bytes)
;   0x8181..0x818b  (10 bytes)
DATA_rachas_8181:
	defb 088h,034h,04ah,0b4h,0d6h,05ah,05ah,034h,000h,000h	; 8181  .4J..ZZ4..

; ----------------------------------------------------------------------
; DATOS rachas_818B: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 4 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (101 bytes)
;   0x818b..0x81f0  (101 bytes)
DATA_rachas_818B:
	defb 092h,024h,07eh,042h,07ah,07ah,05ah,07eh,03ch,000h,042h,042h,000h,018h,000h,024h	; 818b  .$~BzzZ~<.BB...$
	defb 099h,006h,050h,003h,0dbh,084h,050h,003h,0abh,0ffh,007h,0bdh,086h,000h,0ffh,0ffh	; 819b  ..P...P.........
	defb 049h,0ffh,0ffh,003h,000h,0b1h,014h,0e3h,055h,014h,0e3h,014h,000h,031h,07fh,0e0h	; 81ab  I.......U....1..
	defb 0cfh,058h,053h,055h,0d6h,0c0h,0dfh,0c0h,0c7h,0cfh,09ch,018h,018h,012h,01fh,03fh	; 81bb  .XSU...........?
	defb 070h,06dh,06dh,070h,06fh,0a0h,04fh,097h,028h,0d1h,0e2h,00fh,0eeh,033h,07fh,0e0h	; 81cb  pmmpo.O.(....3..
	defb 0cfh,058h,053h,055h,0d6h,033h,000h,003h,0feh,088h,0ffh,018h,0c3h,02bh,003h,0edh	; 81db  .XSU.3.......+..
	defb 0edh,083h,003h,02bh,000h	; 81eb

; ----------------------------------------------------------------------
; DATOS rachas_81F0: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 110, ficha 5 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (74 bytes)
;   0x81f0..0x823a  (74 bytes)
DATA_rachas_81F0:
	defb 0c8h,01ch,0afh,03dh,00fh,062h,0d8h,0eeh,0f6h,028h,060h,0cch,012h,03eh,05ah,07ah	; 81f0  ...=.b...(`..>Zz
	defb 072h,0e4h,095h,07bh,005h,005h,066h,0f3h,0d8h,024h,098h,054h,0bah,094h,04ch,0b0h	; 8200  r..{..f..$.T..L.
	defb 000h,093h,0e6h,06fh,0cfh,00bh,057h,018h,04ch,0cah,0edh,055h,02ah,018h,02ch,024h	; 8210  ...o..W.L..U*.,$
	defb 0c4h,0d3h,0d7h,0cbh,0a4h,073h,0e8h,044h,038h,0b9h,0d2h,043h,049h,09ch,02eh,07ch	; 8220  .....s.D8..CI..|
	defb 00eh,000h,001h,007h,01fh,01eh,035h,07fh,0f4h,000h	; 8230  ......5...

; ----------------------------------------------------------------------
; DATOS rachas_823A: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 120, ficha 6 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (130 bytes)
;   0x823a..0x82bc  (130 bytes)
DATA_rachas_823A:
	defb 090h,0c0h,0a7h,094h,048h,0c6h,087h,021h,011h,000h,02ch,072h,065h,0f1h,0f0h,0e2h	; 823a  ....H..!..,re...
	defb 0c1h,003h,000h,0edh,00dh,0b3h,0d6h,0bch,039h,002h,007h,007h,08fh,04eh,034h,0ffh	; 824a  ........9....N4.
	defb 0fch,0eeh,002h,0ddh,0edh,099h,0f9h,073h,067h,080h,018h,010h,019h,08ch,0e7h,0f1h	; 825a  .......sg.......
	defb 0f9h,002h,0c3h,0c7h,0c2h,063h,061h,031h,0f8h,041h,0cbh,05dh,09fh,09dh,03bh,03dh	; 826a  .....ca1.A.]...=
	defb 0f3h,0bah,062h,03ch,018h,034h,09ah,07eh,04ch,07ah,07ch,094h,0ddh,0a4h,016h,06ah	; 827a  ..b<.4.~Lz|....j
	defb 0c8h,0d2h,0ach,0e0h,0cfh,058h,053h,055h,0d6h,033h,07fh,0e0h,0cfh,058h,053h,005h	; 828a  .....XSU.3...XS.
	defb 0e4h,0cch,0feh,007h,0f3h,0e5h,0c1h,0a7h,0fbh,0bah,0a4h,013h,058h,0cfh,0e0h,07fh	; 829a  ............X...
	defb 033h,06bh,0aah,0cah,01ah,0f3h,090h,05ch,0a2h,0d6h,055h,053h,058h,0cfh,0e0h,09ch	; 82aa  3k.....\..USX...
	defb 036h,000h	; 82ba

; ----------------------------------------------------------------------
; DATOS rachas_82BC: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 70, ficha 0 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x82bc..0x82ce  (18 bytes)
DATA_rachas_82BC:
	defb 002h,091h,003h,081h,081h,091h,003h,081h,084h,091h,081h,081h,091h,009h,081h,002h	; 82bc  ................
	defb 091h,000h	; 82cc

; ----------------------------------------------------------------------
; DATOS rachas_82CE: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 77, ficha 1 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (10 bytes)
;   0x82ce..0x82d8  (10 bytes)
DATA_rachas_82CE:
	defb 088h,0c1h,0c1h,021h,031h,0f1h,021h,0c1h,0c1h,000h	; 82ce  ...!1.!...

; ----------------------------------------------------------------------
; DATOS rachas_82D8: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 4 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (106 bytes)
;   0x82d8..0x8342  (106 bytes)
DATA_rachas_82D8:
	defb 002h,041h,002h,051h,082h,071h,051h,003h,041h,086h,0c4h,087h,071h,094h,011h,0c5h	; 82d8  .A.Q.qQ.A...q...
	defb 003h,041h,0b5h,051h,071h,051h,041h,041h,051h,041h,051h,071h,041h,041h,071h,051h	; 82e8  .A.QqQAAQAQqAAqQ
	defb 041h,011h,044h,077h,021h,077h,054h,054h,011h,011h,084h,071h,021h,087h,051h,084h	; 82f8  A.Dw!wTT...q!.Q.
	defb 041h,041h,051h,051h,041h,041h,051h,051h,041h,051h,041h,051h,041h,071h,051h,051h	; 8308  AAQQAAQQAQAQAqQQ
	defb 041h,081h,041h,071h,041h,051h,071h,051h,003h,041h,08dh,071h,0a1h,051h,071h,051h	; 8318  A.AqAQqQ.A.q.QqQ
	defb 041h,041h,051h,071h,041h,041h,071h,051h,003h,041h,08eh,051h,071h,051h,011h,041h	; 8328  AAQqAAqQ.A.QqQ.A
	defb 081h,051h,041h,051h,071h,041h,051h,071h,051h,000h	; 8338  .QAQqAQqQ.

; ----------------------------------------------------------------------
; DATOS rachas_8342: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 110, ficha 5 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (57 bytes)
;   0x8342..0x837b  (57 bytes)
DATA_rachas_8342:
	defb 081h,091h,003h,081h,002h,091h,002h,081h,086h,091h,081h,091h,091h,081h,091h,007h	; 8342  ................
	defb 081h,084h,091h,081h,081h,091h,005h,081h,004h,091h,083h,081h,061h,091h,003h,081h	; 8352  ............a...
	defb 081h,091h,008h,081h,081h,091h,003h,081h,081h,091h,007h,081h,002h,091h,081h,081h	; 8362  ................
	defb 003h,091h,002h,081h,083h,091h,081h,081h,000h	; 8372  .........

; ----------------------------------------------------------------------
; DATOS rachas_837B: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 120, ficha 6 de la lista de caracteres 0x6157 (p00:4925); lo leen
;   p00:4891 (119 bytes)
;   0x837b..0x83f2  (119 bytes)
DATA_rachas_837B:
	defb 081h,091h,003h,081h,081h,091h,004h,081h,002h,091h,003h,081h,082h,091h,081h,004h	; 837b  ................
	defb 091h,086h,081h,091h,081h,081h,091h,091h,003h,081h,088h,091h,081h,081h,061h,096h	; 838b  ..............a.
	defb 061h,061h,091h,005h,061h,084h,091h,061h,091h,091h,004h,061h,002h,091h,006h,061h	; 839b  aa..a..a...a...a
	defb 083h,091h,061h,091h,004h,061h,002h,091h,08bh,084h,061h,091h,061h,091h,061h,091h	; 83ab  ..a..a....a.a.a.
	defb 091h,064h,061h,081h,003h,091h,0afh,061h,071h,041h,041h,071h,051h,041h,041h,051h	; 83bb  .da....aqAAqQAAQ
	defb 071h,041h,041h,071h,051h,091h,041h,051h,071h,041h,064h,091h,091h,061h,061h,091h	; 83cb  qAAqQ.AQqAd..aa.
	defb 096h,041h,041h,071h,051h,041h,041h,051h,071h,041h,041h,061h,061h,091h,041h,051h	; 83db  .AAqQAAQqAAaa.AQ
	defb 071h,041h,041h,071h,081h,081h,000h	; 83eb

; ----------------------------------------------------------------------
; DATOS rachas_83F2: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 84, ficha 4 de la lista de caracteres 0x6049 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x83f2..0x8404  (18 bytes)
DATA_rachas_83F2:
	defb 090h,01bh,0ffh,0b0h,0ffh,099h,046h,011h,000h,0d0h,0fch,0fch,06ah,092h,004h,0b0h	; 83f2  ......F.....j...
	defb 000h,000h	; 8402

; ----------------------------------------------------------------------
; DATOS rachas_8404: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 98, ficha 0 de la lista de caracteres 0x6049 (p00:4925); lo leen
;   p00:4891 (225 bytes)
;   0x8404..0x84e5  (225 bytes)
DATA_rachas_8404:
	defb 0d8h,02eh,0ffh,092h,0ffh,0d9h,054h,02bh,000h,0f2h,081h,008h,0ffh,06ch,010h,046h	; 8404  ......T+.....l.F
	defb 000h,0edh,0c2h,0ffh,0ffh,0dch,029h,096h,000h,0f8h,0f6h,0fah,052h,020h,004h,050h	; 8414  ......).....R .P
	defb 000h,038h,07ch,0fah,0feh,0fah,064h,038h,000h,03ch,07eh,07ah,0ech,0e8h,052h,028h	; 8424  .8|...d8.<~z..R(
	defb 000h,001h,000h,001h,000h,01fh,0feh,000h,054h,080h,0c0h,060h,0f0h,0f0h,018h,04ah	; 8434  ........T..`...J
	defb 0a2h,000h,0feh,01fh,000h,001h,000h,001h,000h,04ah,018h,0f0h,0f0h,060h,0c0h,080h	; 8444  .........J...`..
	defb 000h,038h,05eh,03bh,05eh,03ch,001h,002h,000h,003h,008h,091h,0c0h,048h,0f0h,004h	; 8454  .8^.^<.......H..
	defb 0a9h,002h,001h,03ch,07eh,03bh,07eh,038h,000h,004h,0f0h,048h,0c0h,003h,008h,002h	; 8464  ...<~.~8...H....
	defb 000h,002h,010h,0bfh,000h,038h,07fh,080h,02ah,088h,064h,032h,080h,03eh,063h,088h	; 8474  .....8..*.d2.>c.
	defb 055h,080h,07fh,038h,000h,010h,010h,000h,000h,088h,063h,03eh,080h,032h,064h,088h	; 8484  U..8......c>.2d.
	defb 000h,000h,081h,066h,099h,066h,099h,066h,081h,000h,099h,066h,099h,066h,099h,066h	; 8494  ...f.f.f...f.f.f
	defb 099h,000h,0fch,003h,000h,0f0h,00ch,007h,0f8h,000h,003h,0ech,010h,02fh,0c0h,000h	; 84a4  ............./..
	defb 000h,07ch,083h,003h,000h,0a8h,0fch,003h,000h,000h,080h,060h,010h,008h,006h,0c1h	; 84b4  .|.........`....
	defb 03ch,000h,000h,080h,040h,030h,08eh,061h,01eh,0f0h,00fh,000h,007h,078h,080h,0f0h	; 84c4  <...@0.a.....x..
	defb 00fh,000h,087h,078h,080h,001h,00eh,0f0h,000h,003h,0f8h,007h,038h,0c0h,013h,0ffh	; 84d4  ...x........8...
	defb 000h	; 84e4

; ----------------------------------------------------------------------
; DATOS rachas_84E5: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 84, ficha 4 de la lista de caracteres 0x6049 (p00:4925); lo leen
;   p00:4891 (11 bytes)
;   0x84e5..0x84f0  (11 bytes)
DATA_rachas_84E5:
	defb 083h,0f0h,0feh,0feh,005h,0e0h,081h,0f0h,007h,0e0h,000h	; 84e5  ...........

; ----------------------------------------------------------------------
; DATOS rachas_84F0: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 98, ficha 0 de la lista de caracteres 0x6049 (p00:4925); lo leen
;   p00:4891 (211 bytes)
;   0x84f0..0x85c3  (211 bytes)
DATA_rachas_84F0:
	defb 084h,0f0h,0ffh,0feh,0eeh,004h,0e0h,084h,0f0h,0feh,0feh,0eeh,004h,0e0h,083h,0f0h	; 84f0  ................
	defb 0feh,0eeh,005h,0e0h,081h,0f0h,007h,0e0h,085h,0a0h,090h,090h,080h,080h,003h,060h	; 8500  ...............`
	defb 083h,0f0h,0e0h,0f0h,005h,0e0h,002h,070h,003h,050h,090h,040h,0a0h,0a0h,050h,070h	; 8510  .......p.P.@..Pp
	defb 050h,040h,040h,050h,080h,090h,040h,040h,050h,040h,050h,003h,070h,08ch,080h,050h	; 8520  P@@P..@@P@P.p..P
	defb 040h,040h,050h,070h,050h,050h,040h,050h,070h,050h,004h,040h,088h,070h,050h,040h	; 8530  @@PpPP@PpP.@.pP@
	defb 040h,070h,054h,080h,0a0h,003h,040h,0a2h,050h,070h,050h,040h,040h,080h,054h,070h	; 8540  @pT...@.PpP@@.Tp
	defb 040h,040h,050h,070h,070h,0f0h,0f0h,070h,050h,050h,040h,040h,0a0h,0f0h,070h,070h	; 8550  @@Ppp..pPP@@..pp
	defb 020h,050h,0b0h,080h,090h,040h,040h,050h,050h,070h,003h,0f0h,098h,080h,0b0h,050h	; 8560   P...@@PPp.....P
	defb 020h,070h,070h,0f0h,0f0h,000h,090h,0a0h,0b0h,0f0h,0b0h,0a0h,090h,000h,060h,050h	; 8570   pp...........`P
	defb 070h,0f0h,070h,050h,060h,003h,070h,003h,030h,081h,0f0h,003h,0a0h,002h,070h,081h	; 8580  p.pP`.p.0.....p.
	defb 030h,003h,0f0h,005h,0a0h,082h,030h,0f0h,007h,0a0h,006h,0f0h,081h,0a0h,003h,070h	; 8590  0.....0........p
	defb 003h,0a0h,002h,030h,081h,070h,004h,0a0h,084h,0f0h,030h,0f0h,0f0h,006h,0a0h,081h	; 85a0  ...0.p....0.....
	defb 0f0h,003h,000h,081h,0a0h,004h,000h,081h,030h,004h,000h,086h,070h,000h,000h,0a0h	; 85b0  ........0...p...
	defb 000h,000h,000h	; 85c0

; ----------------------------------------------------------------------
; DATOS tabla_85C1: 9 punteros, uno por fase (0xE241 de 1 a 9): lista de
;   rachas a los dibujos de sprite (p00:4705) (p00:44EC: 0x85C1 + 2 x indice);
;   lo leen p00:46FE (18 bytes)
;   0x85c3..0x85d5  (18 bytes)
DATA_tabla_85C1:
	defw 085d5h,085e2h,085e9h,085f0h,085fah,08604h,0860bh,0860bh	; 85c3
	defw 0860bh	; 85d3  -> DATA_nombres_860B

; ----------------------------------------------------------------------
; DATOS nombres_85D5: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 1; lo leen p00:46FE (13 bytes)
;   0x85d5..0x85e2  (13 bytes)
DATA_nombres_85D5:
	defb 0cch,08ch,089h,0e0h,0ach,089h,0f0h,0dah,089h,0c8h,031h,08dh,000h	; 85d5  ..........1..

; ----------------------------------------------------------------------
; DATOS nombres_85E2: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 2; lo leen p00:46FE (7 bytes)
;   0x85e2..0x85e9  (7 bytes)
DATA_nombres_85E2:
	defb 0d0h,01ch,08ah,0c0h,04dh,08dh,000h	; 85e2

; ----------------------------------------------------------------------
; DATOS nombres_85E9: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 3; lo leen p00:46FE (7 bytes)
;   0x85e9..0x85f0  (7 bytes)
DATA_nombres_85E9:
	defb 0e0h,05eh,08ah,0ech,09fh,08ah,000h	; 85e9

; ----------------------------------------------------------------------
; DATOS nombres_85F0: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 4; lo leen p00:46FE (10 bytes)
;   0x85f0..0x85fa  (10 bytes)
DATA_nombres_85F0:
	defb 0e8h,000h,08bh,0f0h,042h,08bh,0e0h,0a3h,08dh,000h	; 85f0  ....B.....

; ----------------------------------------------------------------------
; DATOS nombres_85FA: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 5; lo leen p00:46FE (10 bytes)
;   0x85fa..0x8604  (10 bytes)
DATA_nombres_85FA:
	defb 0c0h,084h,08bh,0d0h,0c3h,08bh,0d8h,0f8h,08bh,000h	; 85fa  ..........

; ----------------------------------------------------------------------
; DATOS nombres_8604: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 6; lo leen p00:46FE (7 bytes)
;   0x8604..0x860b  (7 bytes)
DATA_nombres_8604:
	defb 0e8h,066h,08eh,0f8h,033h,08ch,000h	; 8604

; ----------------------------------------------------------------------
; DATOS nombres_860B: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 7; lo leen p00:46FE (10 bytes)
;   0x860b..0x8615  (10 bytes)
DATA_nombres_860B:
	defb 080h,0d1h,0b8h,0c0h,0a7h,08eh,050h,0dch,08dh,000h	; 860b  ......P...

; ----------------------------------------------------------------------
; DATOS tabla_8613: 9 punteros, uno por fase (0xE241 de 1 a 9): lista de
;   rachas a los dibujos de sprite (p00:4705) (p00:44EC: 0x8613 + 2 x indice);
;   lo leen p00:46EA (18 bytes)
;   0x8615..0x8627  (18 bytes)
DATA_tabla_8613:
	defw 08627h,08637h,08644h,08654h,08664h,08674h,08683h,08683h	; 8615
	defw 08683h	; 8625

; ----------------------------------------------------------------------
; DATOS nombres_8627: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 1; lo leen p00:46EA (16 bytes)
;   0x8627..0x8637  (16 bytes)
DATA_nombres_8627:
	defb 0c8h,075h,08ch,030h,050h,0b6h,034h,0f1h,0b5h,038h,072h,0b6h,03ch,092h,0b6h,000h	; 8627  .u.0P.4..8r.<...

; ----------------------------------------------------------------------
; DATOS nombres_8637: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 2; lo leen p00:46EA (13 bytes)
;   0x8637..0x8644  (13 bytes)
DATA_nombres_8637:
	defb 030h,0a1h,0b6h,034h,0c2h,0b6h,038h,0dch,0b6h,03ch,092h,0b6h,000h	; 8637  0..4..8..<...

; ----------------------------------------------------------------------
; DATOS nombres_8644: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 3; lo leen p00:46EA (16 bytes)
;   0x8644..0x8654  (16 bytes)
DATA_nombres_8644:
	defb 0d0h,095h,08ch,030h,054h,0b7h,034h,0f8h,0b7h,038h,019h,0b8h,03ch,092h,0b6h,000h	; 8644  ...0T.4..8..<...

; ----------------------------------------------------------------------
; DATOS nombres_8654: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 4; lo leen p00:46EA (16 bytes)
;   0x8654..0x8664  (16 bytes)
DATA_nombres_8654:
	defb 0d8h,029h,08eh,030h,0cfh,0b5h,034h,0feh,0b6h,038h,0feh,0b6h,03ch,01fh,0b7h,000h	; 8654  .).0..4..8..<...

; ----------------------------------------------------------------------
; DATOS nombres_8664: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 5; lo leen p00:46EA (16 bytes)
;   0x8664..0x8674  (16 bytes)
DATA_nombres_8664:
	defb 0e8h,0d7h,08ch,030h,036h,0b7h,034h,054h,0b7h,038h,092h,0b6h,03ch,0f1h,0b5h,000h	; 8664  ...06.4T.8..<...

; ----------------------------------------------------------------------
; DATOS nombres_8674: lista de rachas a los dibujos de sprite (p00:4705) de la
;   fase 6; se solapan 4 bloques: (nombres_8683 8683-8684) (nombres_8683
;   8683-8684) (nombres_8683 8683-8684); lo leen p00:46EA (16 bytes)
;   0x8674..0x8684  (16 bytes)
DATA_nombres_8674:
	defb 0e0h,0e8h,08dh,030h,050h,0b6h,034h,0f1h,0b5h,038h,072h,0b6h,03ch,092h,0b6h,000h	; 8674  ...0P.4..8r.<...

; ----------------------------------------------------------------------
; DATOS tabla_8682: 9 punteros, uno por fase (0xE241 de 1 a 9): lista de
;   copias volteadas de dibujos de sprite (p00:4755) (p00:44EC: 0x8682 + 2 x
;   indice); lo leen p00:4749 (18 bytes)
;   0x8684..0x8696  (18 bytes)
DATA_tabla_8682:
	defw 08696h,0869bh,086a0h,086b6h,086a5h,086b6h,086b6h,086b6h	; 8684
	defw 086b6h	; 8694  -> DATA_filas_86B6

; ----------------------------------------------------------------------
; DATOS filas_8696: lista de copias volteadas de dibujos de sprite (p00:4755)
;   de la fase 1; lo leen p00:4749 (5 bytes)
;   0x8696..0x869b  (5 bytes)
DATA_filas_8696:
	defb 002h,002h,0e0h,0e8h,000h	; 8696

; ----------------------------------------------------------------------
; DATOS filas_869B: lista de copias volteadas de dibujos de sprite (p00:4755)
;   de la fase 2; lo leen p00:4749 (5 bytes)
;   0x869b..0x86a0  (5 bytes)
DATA_filas_869B:
	defb 002h,002h,0d0h,0d8h,000h	; 869b

; ----------------------------------------------------------------------
; DATOS filas_86A0: lista de copias volteadas de dibujos de sprite (p00:4755)
;   de la fase 3; lo leen p00:4749 (5 bytes)
;   0x86a0..0x86a5  (5 bytes)
DATA_filas_86A0:
	defb 001h,001h,0e4h,0e8h,000h	; 86a0

; ----------------------------------------------------------------------
; DATOS filas_86A5: lista de copias volteadas de dibujos de sprite (p00:4755)
;   de la fase 5; lo leen p00:4749 (17 bytes)
;   0x86a5..0x86b6  (17 bytes)
DATA_filas_86A5:
	defb 001h,002h,0c0h,0c8h,002h,001h,0d8h,0e0h,001h,003h,0d8h,0e4h,002h,004h,0c0h,0f0h	; 86a5  ................
	defb 000h	; 86b5

; ----------------------------------------------------------------------
; DATOS filas_86B6: lista de copias volteadas de dibujos de sprite (p00:4755)
;   de la fase 4; lo leen p00:4749, p00:46F4 (1 bytes)
;   0x86b6..0x86b7  (1 bytes)
DATA_filas_86B6:
	defb 000h	; 86b6

; ----------------------------------------------------------------------
; DATOS rachas_86B7: rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino,
;   >0x80 copia, 0 acaba); lo leen p00:46E4 (650 bytes)
;   0x86b7..0x8941  (650 bytes)
DATA_rachas_86B7:
	defb 087h,003h,007h,002h,000h,030h,070h,020h,019h,000h,089h,080h,0beh,0bfh,0beh,090h	; 86b7  .....0p ........
	defb 010h,010h,038h,03eh,018h,000h,088h,080h,0beh,0bfh,0beh,098h,034h,0c6h,0f7h,00fh	; 86c7  ..8>........4...
	defb 000h,081h,080h,009h,000h,0c2h,003h,007h,01fh,07fh,08fh,083h,085h,08eh,04fh,046h	; 86d7  ..............OF
	defb 020h,010h,00ch,003h,006h,0f5h,0fbh,0f4h,0fah,0fah,0eah,0d6h,0d4h,0ech,068h,070h	; 86e7   .............hp
	defb 030h,020h,020h,0c0h,000h,005h,035h,039h,01dh,06eh,005h,07ah,07ah,001h,06ch,01ch	; 86f7  0  ...59.n.zz.l.
	defb 039h,031h,005h,000h,000h,0a0h,0ach,09ch,0b8h,076h,0a0h,05eh,05eh,080h,036h,038h	; 8707  91.......v.^^.68
	defb 09ch,08ch,0a0h,000h,060h,0f0h,0f0h,060h,01dh,000h,088h,00ch,09eh,0feh,06ch,010h	; 8717  ....`..`......l.
	defb 020h,060h,040h,003h,0c0h,093h,061h,07fh,03fh,00eh,000h,000h,030h,030h,038h,038h	; 8727   `@...a.?...0088
	defb 02ch,02ch,02eh,067h,067h,0e2h,0c0h,0c0h,080h,004h,000h,085h,087h,0feh,071h,002h	; 8737  ,,.gg.........q.
	defb 002h,003h,004h,08bh,006h,007h,003h,001h,000h,000h,018h,07ch,0feh,0c0h,080h,003h	; 8747  ...........|....
	defb 000h,0a7h,024h,01bh,01bh,080h,0f8h,0f8h,070h,000h,004h,003h,000h,000h,001h,002h	; 8757  ..$.....p.......
	defb 002h,001h,000h,003h,04ch,0f0h,0e8h,0c4h,003h,024h,01bh,0dbh,0e0h,060h,0c0h,000h	; 8767  ....L....$...`..
	defb 000h,080h,0c0h,0f8h,06eh,067h,067h,0e3h,0c0h,007h,000h,002h,001h,090h,002h,000h	; 8777  ....ngg.........
	defb 030h,078h,078h,030h,000h,000h,01ch,03eh,07eh,07eh,0fch,0f8h,0e0h,080h,007h,000h	; 8787  0xx0...>~~......
	defb 080h,080h,01ah,086h,020h,007h,088h,014h,010h,0a0h,004h,020h,002h,029h,098h,02ah	; 8797  .... ...... .).*
	defb 04ch,080h,0feh,000h,0e0h,010h,078h,0e8h,0e8h,0f4h,06eh,00ah,00ch,030h,07ah,07bh	; 87a7  L.....x...n..0z{
	defb 018h,060h,0f0h,007h,008h,014h,010h,005h,020h,09bh,029h,028h,026h,0c1h,080h,060h	; 87b7  .`...... .)(&..`
	defb 01bh,0e0h,010h,078h,0e8h,0e8h,0f4h,06eh,00ah,00ch,030h,0b8h,058h,0b8h,078h,0b0h	; 87c7  ...x...n..0.X.x.
	defb 0cch,007h,008h,014h,010h,003h,020h,093h,038h,040h,080h,060h,020h,020h,040h,080h	; 87d7  ...... .8@.`  @.
	defb 0fbh,0e0h,010h,078h,0c8h,0f6h,0edh,068h,008h,00ch,030h,003h,078h,083h,038h,0d0h	; 87e7  ...x...h..0.x.8.
	defb 0e8h,080h,000h,01ch,085h,000h,000h,001h,086h,0f8h,006h,080h,095h,000h,0c2h,0c1h	; 87f7  ................
	defb 0e3h,077h,024h,000h,0f1h,00ch,002h,002h,001h,007h,00dh,00dh,042h,02fh,02bh,012h	; 8807  .w$.........B/+.
	defb 0c8h,0b8h,080h,040h,01ch,090h,030h,078h,0fch,037h,0d8h,0ech,077h,027h,00bh,01dh	; 8817  ...@..0x.7..w'..
	defb 00eh,067h,0d2h,0b8h,07ch,03eh,005h,000h,08bh,0c0h,060h,0b0h,0e0h,0c0h,0f0h,074h	; 8827  .g..|>....`....t
	defb 076h,07bh,03dh,01eh,080h,0c0h,01ch,0bfh,077h,02ch,090h,091h,04fh,000h,05bh,07dh	; 8837  v{=.....w,..O.[}
	defb 0eeh,0c6h,026h,04eh,07dh,03bh,000h,000h,0c4h,024h,0eah,0eah,095h,035h,0fah,0eah	; 8847  ..&N}....$...5..
	defb 07ch,0b5h,0ffh,08dh,071h,070h,0e0h,000h,077h,02ch,090h,091h,04fh,000h,001h,05dh	; 8857  |...qp..w,..O..]
	defb 0beh,0feh,0e6h,0deh,03dh,01bh,000h,000h,0c0h,020h,0e6h,0e8h,093h,034h,0f9h,0eah	; 8867  ....=.... ...4..
	defb 07ch,0b5h,0ffh,08ah,070h,0b8h,01ch,003h,000h,08bh,01bh,026h,024h,033h,000h,02dh	; 8877  |...p......&$3.-
	defb 03eh,036h,002h,016h,01dh,005h,000h,08bh,0c0h,024h,0e8h,096h,068h,0f0h,0b4h,0fch	; 8887  >6.......$..h...
	defb 0d4h,0a4h,0b0h,005h,000h,08bh,01bh,026h,024h,033h,000h,001h,02ch,03eh,032h,01eh	; 8897  .......&$3..,>2.
	defb 01dh,005h,000h,08bh,0c0h,020h,0ech,090h,06eh,0f0h,0b4h,0fch,0d8h,0a0h,060h,003h	; 88a7  ..... ..n.....`.
	defb 000h,080h,040h,01dh,0c0h,001h,0cah,03fh,069h,069h,07fh,000h,0adh,000h,06fh,093h	; 88b7  ..@....?ii....o.
	defb 015h,00ah,002h,000h,000h,080h,053h,0fch,02ah,02ah,0feh,000h,0edh,000h,0f6h,0c9h	; 88c7  ......S.**......
	defb 0a8h,050h,040h,000h,000h,004h,00ah,03fh,054h,054h,07fh,000h,0dbh,000h,07fh,063h	; 88d7  .P@....?TT.....c
	defb 055h,022h,040h,000h,000h,020h,050h,0fch,096h,096h,0feh,000h,0dbh,000h,0feh,0c6h	; 88e7  U"@.. P.........
	defb 0aah,044h,002h,000h,000h,080h,080h,01dh,0adh,000h,07eh,0c3h,0e1h,0f9h,07eh,001h	; 88f7  .D........~...~.
	defb 01ch,0f3h,006h,06dh,00bh,00bh,003h,001h,000h,000h,03ch,062h,046h,04eh,03ch,0c0h	; 8907  ...m......<bFN<.
	defb 060h,00eh,0a8h,0c0h,0b2h,064h,068h,020h,000h,07eh,0c3h,0e1h,0f9h,07eh,000h,0fch	; 8917  `....dh .~...~..
	defb 033h,046h,02dh,00bh,00bh,001h,003h,000h,090h,03ch,062h,046h,04eh,01ch,0e0h,037h	; 8927  3F-......<bFN..7
	defb 004h,0a8h,0c0h,0b8h,060h,06ch,002h,000h,000h,000h	; 8937  ....`l....

; ----------------------------------------------------------------------
; DATOS tabla_8941: 5 punteros, uno por personaje (0xE24E de 0 a 4): lista de
;   rachas a los dibujos de sprite (p00:4705) (p00:44EC: 0x8941 + 2 x indice);
;   lo leen p00:46B0 (10 bytes)
;   0x8941..0x894b  (10 bytes)
DATA_tabla_8941:
	defw 0894bh,08958h,08965h,08972h,0897fh	; 8941

; ----------------------------------------------------------------------
; DATOS nombres_894B: lista de rachas a los dibujos de sprite (p00:4705) de la
;   personaje 0; lo leen p00:46B0 (13 bytes)
;   0x894b..0x8958  (13 bytes)
DATA_nombres_894B:
	defb 040h,0cfh,0b5h,044h,0f1h,0b5h,048h,012h,0b6h,04ch,034h,0b6h,000h	; 894b  @..D..H..L4..

; ----------------------------------------------------------------------
; DATOS nombres_8958: lista de rachas a los dibujos de sprite (p00:4705) de la
;   personaje 1; lo leen p00:46B0 (13 bytes)
;   0x8958..0x8965  (13 bytes)
DATA_nombres_8958:
	defb 040h,0b7h,0b7h,044h,01fh,0b7h,048h,0d8h,0b7h,04ch,092h,0b6h,000h	; 8958  @..D..H..L...

; ----------------------------------------------------------------------
; DATOS nombres_8965: lista de rachas a los dibujos de sprite (p00:4705) de la
;   personaje 2; lo leen p00:46B0 (13 bytes)
;   0x8965..0x8972  (13 bytes)
DATA_nombres_8965:
	defb 040h,074h,0b7h,044h,036h,0b7h,048h,01fh,0b7h,04ch,096h,0b7h,000h	; 8965  @t.D6.H..L...

; ----------------------------------------------------------------------
; DATOS nombres_8972: lista de rachas a los dibujos de sprite (p00:4705) de la
;   personaje 3; lo leen p00:46B0 (13 bytes)
;   0x8972..0x897f  (13 bytes)
DATA_nombres_8972:
	defb 040h,037h,0b8h,044h,058h,0b8h,048h,0a1h,0b6h,04ch,0f1h,0b5h,000h	; 8972  @7.DX.H..L...

; ----------------------------------------------------------------------
; DATOS nombres_897F: lista de rachas a los dibujos de sprite (p00:4705) de la
;   personaje 4; lo leen p00:46B0 (13 bytes)
;   0x897f..0x898c  (13 bytes)
DATA_nombres_897F:
	defb 040h,075h,0b8h,044h,0f1h,0b5h,048h,097h,0b8h,04ch,0b9h,0b8h,000h	; 897f  @u.D..H..L...

; ----------------------------------------------------------------------
; DATOS rachas_898C: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 204, de la lista 0x85D5 (p00:4705); lo leen p00:46FE (32 bytes)
;   0x898c..0x89ac  (32 bytes)
DATA_rachas_898C:
	defb 086h,007h,01fh,03fh,07ch,070h,0f0h,004h,0e0h,08ch,0f0h,070h,07ch,03fh,01fh,007h	; 898c  ...?|p.....p|?..
	defb 0e0h,0f8h,0fch,03eh,00eh,00fh,004h,007h,086h,00fh,00eh,03eh,0fch,0f8h,0e0h,000h	; 899c  ...>.......>....

; ----------------------------------------------------------------------
; DATOS rachas_89AC: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 224, de la lista 0x85D5 (p00:4705); lo leen p00:46FE (46 bytes)
;   0x89ac..0x89da  (46 bytes)
DATA_rachas_89AC:
	defb 004h,000h,088h,001h,01dh,007h,00bh,00dh,007h,002h,003h,008h,000h,088h,0c0h,0a0h	; 89ac  ................
	defb 0a0h,0f0h,0c0h,0c0h,000h,080h,009h,000h,087h,001h,007h,00fh,038h,007h,002h,00ch	; 89bc  ............8...
	defb 008h,000h,088h,0e0h,0d0h,0d0h,0f8h,0c0h,0c0h,000h,060h,004h,000h,000h	; 89cc  ..........`...

; ----------------------------------------------------------------------
; DATOS rachas_89DA: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 240, de la lista 0x85D5 (p00:4705); lo leen p00:46FE (66 bytes)
;   0x89da..0x8a1c  (66 bytes)
DATA_rachas_89DA:
	defb 0c0h,03bh,056h,06fh,0aah,06ch,028h,010h,081h,077h,0fbh,0cch,083h,020h,010h,013h	; 89da  ..Vo.l(..w... ..
	defb 03ch,080h,0d8h,0c9h,053h,09dh,09fh,0bbh,0adh,0bbh,021h,058h,0bch,0cch,080h,000h	; 89ea  <...S.....!X....
	defb 000h,03bh,056h,06fh,0aah,06ch,028h,010h,091h,0cfh,037h,078h,07fh,07dh,07bh,038h	; 89fa  ..Vo.l(...7x.}{8
	defb 000h,0bch,0d8h,0c9h,053h,09dh,09fh,0bbh,0adh,0b9h,025h,05eh,0dch,0c8h,080h,000h	; 8a0a  ....S.....%^....
	defb 000h,000h	; 8a1a

; ----------------------------------------------------------------------
; DATOS rachas_8A1C: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 208, de la lista 0x85E2 (p00:4705); lo leen p00:46FE (66 bytes)
;   0x8a1c..0x8a5e  (66 bytes)
DATA_rachas_8A1C:
	defb 0c0h,000h,00fh,02fh,0edh,02dh,0efh,020h,0edh,02fh,0e0h,02fh,000h,0ffh,000h,0eah	; 8a1c  .../.-. ././....
	defb 055h,000h,000h,050h,050h,054h,054h,055h,054h,054h,050h,050h,000h,0f8h,004h,0bah	; 8a2c  U..PPTTUTTPP....
	defb 053h,000h,00fh,02fh,02dh,0edh,02fh,0e0h,02dh,0efh,020h,02fh,000h,0ffh,000h,0d5h	; 8a3c  S../-./.-. /....
	defb 06ah,000h,000h,050h,050h,004h,050h,055h,054h,054h,050h,050h,000h,0f8h,004h,05ah	; 8a4c  j..PP.PUTTPP...Z
	defb 0b3h,000h	; 8a5c

; ----------------------------------------------------------------------
; DATOS rachas_8A5E: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 224, de la lista 0x85E9 (p00:4705); lo leen p00:46FE (65 bytes)
;   0x8a5e..0x8a9f  (65 bytes)
DATA_rachas_8A5E:
	defb 091h,07fh,010h,03fh,010h,07fh,010h,03dh,0bdh,0bdh,03dh,000h,07fh,010h,03fh,010h	; 8a5e  ...?...=..=...?.
	defb 07fh,080h,003h,000h,088h,080h,000h,000h,05fh,05fh,000h,000h,080h,003h,000h,08eh	; 8a6e  ........__......
	defb 080h,07fh,03fh,07fh,000h,0bdh,0bdh,03dh,000h,07fh,010h,03fh,010h,07fh,003h,000h	; 8a7e  ..?....=...?....
	defb 089h,080h,000h,080h,000h,05fh,05fh,000h,000h,080h,003h,000h,081h,080h,003h,000h	; 8a8e  .....__.........
	defb 000h	; 8a9e

; ----------------------------------------------------------------------
; DATOS rachas_8A9F: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 236, de la lista 0x85E9 (p00:4705); lo leen p00:46FE (97 bytes)
;   0x8a9f..0x8b00  (97 bytes)
DATA_rachas_8A9F:
	defb 08eh,000h,061h,077h,02fh,01fh,03ch,03bh,07bh,075h,074h,068h,028h,028h,008h,003h	; 8a9f  ..aw/.<.{uth((..
	defb 000h,08eh,0e0h,0f8h,0c0h,038h,0c0h,000h,080h,0c0h,0e0h,070h,038h,01ch,00ah,006h	; 8aaf  .....8.....p8...
	defb 004h,000h,002h,028h,0aah,068h,074h,075h,07bh,03bh,03ch,01fh,02fh,077h,061h,000h	; 8abf  ...(.htu{.<./wa.
	defb 000h,006h,00ah,01ch,038h,070h,0e0h,0c0h,080h,000h,0c0h,03ch,0c0h,0f8h,0e0h,000h	; 8acf  ....8p.....<....
	defb 000h,060h,050h,038h,01ch,00eh,007h,003h,001h,000h,003h,01ch,003h,01fh,007h,003h	; 8adf  .`P8............
	defb 000h,08eh,010h,014h,014h,016h,02eh,0aeh,0deh,0dch,03ch,0f8h,0f4h,0eeh,086h,000h	; 8aef  ..........<.....
	defb 000h	; 8aff

; ----------------------------------------------------------------------
; DATOS rachas_8B00: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 232, de la lista 0x85F0 (p00:4705); lo leen p00:46FE (66 bytes)
;   0x8b00..0x8b42  (66 bytes)
DATA_rachas_8B00:
	defb 0afh,003h,006h,00fh,00bh,01fh,01fh,07fh,0ffh,0dfh,0ffh,0b7h,09dh,077h,00dh,002h	; 8b00  .............w..
	defb 001h,080h,0c0h,0e0h,0fch,0feh,0feh,0f6h,0feh,0ffh,0edh,0bdh,0f3h,07eh,0d0h,020h	; 8b10  .............~.
	defb 0c0h,000h,000h,003h,007h,007h,01fh,03fh,03fh,057h,05fh,04dh,03fh,017h,011h,00fh	; 8b20  .......??W_M?...
	defb 003h,000h,08eh,0c0h,060h,0f0h,0dch,0feh,0feh,0f6h,0fch,0eah,0fah,076h,0c4h,078h	; 8b30  ....`........v.x
	defb 000h,000h	; 8b40

; ----------------------------------------------------------------------
; DATOS rachas_8B42: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 240, de la lista 0x85F0 (p00:4705); lo leen p00:46FE (66 bytes)
;   0x8b42..0x8b84  (66 bytes)
DATA_rachas_8B42:
	defb 0c0h,000h,003h,00fh,01ch,038h,035h,063h,067h,03eh,067h,063h,035h,038h,01ch,00fh	; 8b42  .....85cg>gc58..
	defb 003h,000h,060h,0f8h,01ch,08eh,0d6h,0e3h,073h,03eh,073h,0e3h,0d6h,00eh,09ch,0f8h	; 8b52  ..`.....s>s.....
	defb 060h,000h,003h,00fh,00ch,03ah,031h,07bh,066h,067h,066h,07bh,031h,038h,00eh,00fh	; 8b62  `....:1{fgf{18..
	defb 003h,000h,0e0h,0f8h,018h,02eh,0c6h,0efh,0b3h,073h,0b3h,0efh,0c6h,00eh,038h,0f8h	; 8b72  .........s....8.
	defb 0e0h,000h	; 8b82

; ----------------------------------------------------------------------
; DATOS rachas_8B84: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 192, de la lista 0x85FA (p00:4705); lo leen p00:46FE (63 bytes)
;   0x8b84..0x8bc3  (63 bytes)
DATA_rachas_8B84:
	defb 005h,000h,0abh,01fh,07fh,07fh,0f8h,000h,000h,0d0h,0e8h,077h,078h,01fh,018h,034h	; 8b84  ...........wx..4
	defb 03ch,018h,004h,0c4h,0f2h,0d2h,0e9h,069h,068h,068h,0b8h,070h,0f0h,0c0h,000h,000h	; 8b94  <......ihh.p....
	defb 003h,005h,007h,003h,01fh,07fh,07fh,0f8h,000h,0d0h,0e8h,077h,078h,01fh,003h,000h	; 8ba4  ...........wx...
	defb 08dh,080h,0bfh,000h,0c0h,0f0h,0d0h,0e8h,068h,068h,0a8h,070h,0f0h,0c0h,000h	; 8bb4  ........hh.p...

; ----------------------------------------------------------------------
; DATOS rachas_8BC3: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 208, de la lista 0x85FA (p00:4705); lo leen p00:46FE (53 bytes)
;   0x8bc3..0x8bf8  (53 bytes)
DATA_rachas_8BC3:
	defb 002h,000h,084h,00eh,03fh,07fh,07fh,004h,0ffh,083h,06fh,072h,01fh,006h,000h,08ah	; 8bc3  ....?.....or....
	defb 0c2h,030h,0cch,0f0h,08ah,0f0h,088h,071h,0c0h,080h,006h,000h,089h,00fh,03fh,07fh	; 8bd3  .0.....q......?.
	defb 07fh,0ffh,0ffh,06fh,072h,01fh,007h,000h,089h,080h,0f0h,0e4h,0f8h,0c7h,0f8h,084h	; 8be3  ...or...........
	defb 070h,080h,004h,000h,000h	; 8bf3

; ----------------------------------------------------------------------
; DATOS rachas_8BF8: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 216, de la lista 0x85FA (p00:4705); lo leen p00:46FE (59 bytes)
;   0x8bf8..0x8c33  (59 bytes)
DATA_rachas_8BF8:
	defb 08dh,0f8h,0cch,0eeh,0f7h,073h,0bdh,05eh,02dh,017h,00bh,005h,002h,001h,007h,000h	; 8bf8  .....s.^-.......
	defb 091h,080h,0c0h,060h,070h,038h,0ech,0f6h,0dbh,060h,0b0h,040h,000h,001h,003h,006h	; 8c08  ...`p8...`.@....
	defb 006h,005h,003h,006h,081h,005h,003h,006h,086h,007h,005h,005h,004h,040h,0a0h,004h	; 8c18  .............@..
	defb 0d0h,084h,050h,0d0h,050h,050h,004h,0d0h,002h,050h,000h	; 8c28  ..P.PP...P.

; ----------------------------------------------------------------------
; DATOS rachas_8C33: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 248, de la lista 0x8604 (p00:4705); lo leen p00:46FE (66 bytes)
;   0x8c33..0x8c75  (66 bytes)
DATA_rachas_8C33:
	defb 0b4h,000h,001h,00fh,03fh,07fh,07fh,05fh,07fh,0fdh,0bfh,07ah,08dh,0b0h,041h,00ah	; 8c33  ....?.._...z..A.
	defb 000h,0e0h,0dch,0feh,0f6h,0ffh,0fbh,0b7h,0f7h,0c9h,030h,0c6h,084h,028h,0c0h,000h	; 8c43  ..........0..(..
	defb 000h,01bh,02dh,03fh,01fh,07fh,02fh,05fh,02fh,027h,035h,012h,00ch,019h,00ch,004h	; 8c53  ..-?../_/'5.....
	defb 001h,000h,0f0h,0b8h,0f8h,003h,0fch,089h,0feh,0ffh,0bdh,0edh,0d0h,024h,082h,02ch	; 8c63  .............$.,
	defb 0f0h,000h	; 8c73

; ----------------------------------------------------------------------
; DATOS rachas_8C75: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 200, de la lista 0x8627 (p00:4705); lo leen p00:46EA (32 bytes)
;   0x8c75..0x8c95  (32 bytes)
DATA_rachas_8C75:
	defb 08dh,000h,030h,020h,003h,058h,014h,00bh,004h,005h,004h,005h,003h,001h,004h,000h	; 8c75  ..0 .X..........
	defb 081h,080h,004h,000h,08ah,0c0h,020h,010h,018h,03ch,0f4h,02ch,0b8h,070h,000h,000h	; 8c85  ...... ..<.,.p..

; ----------------------------------------------------------------------
; DATOS rachas_8C95: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 208, de la lista 0x8644 (p00:4705); lo leen p00:46EA (66 bytes)
;   0x8c95..0x8cd7  (66 bytes)
DATA_rachas_8C95:
	defb 0c0h,007h,01fh,01fh,03fh,03bh,03fh,03dh,01dh,01dh,007h,008h,01bh,01dh,01eh,007h	; 8c95  ....?.?=........
	defb 000h,0e0h,0f8h,0f8h,0fch,07ch,0fch,0fch,0f8h,0f8h,0e0h,010h,088h,0e4h,07eh,0f8h	; 8ca5  .....|........~.
	defb 0f0h,007h,01fh,01fh,03fh,03bh,03fh,03fh,018h,01fh,007h,008h,01bh,01bh,01dh,01eh	; 8cb5  ....?.??........
	defb 00fh,0e0h,0f8h,0f8h,0fch,07ch,0fch,0fch,0f8h,0f8h,0e0h,000h,00ch,0e6h,0fbh,07ch	; 8cc5  .....|.........|
	defb 0eeh,000h	; 8cd5

; ----------------------------------------------------------------------
; DATOS rachas_8CD7: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 232, de la lista 0x8664 (p00:4705); lo leen p00:46EA (90 bytes)
;   0x8cd7..0x8d31  (90 bytes)
DATA_rachas_8CD7:
	defb 004h,000h,086h,005h,02eh,0b7h,01eh,007h,003h,009h,000h,082h,080h,060h,004h,0e0h	; 8cd7  .............`..
	defb 081h,0c0h,009h,000h,086h,001h,005h,02eh,017h,00eh,003h,003h,001h,007h,000h,086h	; 8ce7  ................
	defb 080h,040h,0c0h,0c0h,0e0h,0e0h,003h,0f0h,081h,0e0h,007h,000h,086h,005h,002h,000h	; 8cf7  .@..............
	defb 000h,001h,003h,003h,007h,082h,003h,001h,006h,000h,002h,080h,083h,000h,0c0h,0e0h	; 8d07  ................
	defb 003h,0f0h,082h,0e0h,0c0h,009h,000h,082h,001h,003h,004h,007h,082h,003h,001h,008h	; 8d17  ................
	defb 000h,082h,0c0h,0e0h,004h,0f0h,082h,0e0h,0c0h,000h	; 8d27  ..........

; ----------------------------------------------------------------------
; DATOS rachas_8D31: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 200, de la lista 0x85D5 (p00:4705); lo leen p00:46FE (28 bytes)
;   0x8d31..0x8d4d  (28 bytes)
DATA_rachas_8D31:
	defb 003h,000h,08ah,003h,00fh,00bh,017h,017h,01fh,017h,00fh,00fh,003h,006h,000h,083h	; 8d31  ................
	defb 0c0h,0f0h,0f0h,004h,0f8h,002h,0f0h,081h,0c0h,003h,000h,000h	; 8d41  ............

; ----------------------------------------------------------------------
; DATOS rachas_8D4D: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 192, de la lista 0x85E2 (p00:4705); lo leen p00:46FE (86 bytes)
;   0x8d4d..0x8da3  (86 bytes)
DATA_rachas_8D4D:
	defb 003h,000h,08ah,01dh,03eh,0f7h,0f5h,0f3h,0edh,09ah,0fah,07ch,01ah,006h,000h,002h	; 8d4d  ....>......|....
	defb 0e0h,088h,000h,060h,060h,000h,0e0h,0e0h,000h,0c0h,006h,000h,08bh,001h,01fh,03dh	; 8d5d  ...``..........=
	defb 0feh,0f6h,0f3h,0e9h,09ah,0fch,07ah,01ah,004h,000h,096h,01eh,0fch,0e0h,080h,0ffh	; 8d6d  ......z.........
	defb 0f6h,000h,060h,0e0h,000h,0c0h,0c0h,000h,000h,001h,003h,007h,006h,01eh,03ch,03bh	; 8d7d  ..`...........<.
	defb 07dh,006h,0ffh,082h,07fh,01eh,004h,000h,08ch,01eh,0fch,0e0h,080h,0ffh,0f6h,0c0h	; 8d8d  }...............
	defb 0ffh,0f6h,080h,0f8h,0dch,000h	; 8d9d

; ----------------------------------------------------------------------
; DATOS rachas_8DA3: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 224, de la lista 0x85F0 (p00:4705); lo leen p00:46FE (57 bytes)
;   0x8da3..0x8ddc  (57 bytes)
DATA_rachas_8DA3:
	defb 09fh,000h,003h,01ch,063h,09dh,06ch,064h,000h,000h,064h,06ch,09dh,063h,01ch,003h	; 8da3  ....c.ld..dl.c..
	defb 000h,000h,0c0h,038h,0c6h,0b9h,036h,026h,000h,000h,026h,036h,0b9h,0c6h,038h,0c0h	; 8db3  ...8..6&..&6..8.
	defb 005h,000h,088h,01fh,060h,09fh,06dh,06dh,09fh,060h,01fh,008h,000h,088h,0f8h,006h	; 8dc3  ....`.mm.`......
	defb 0f9h,0b6h,0b6h,0f9h,006h,0f8h,004h,000h,000h	; 8dd3  .........

; ----------------------------------------------------------------------
; DATOS rachas_8DDC: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 80, de la lista 0x860B (p00:4705); lo leen p00:46FE (12 bytes)
;   0x8ddc..0x8de8  (12 bytes)
DATA_rachas_8DDC:
	defb 088h,000h,020h,070h,030h,000h,002h,007h,003h,018h,000h,000h	; 8ddc  .. p0.......

; ----------------------------------------------------------------------
; DATOS rachas_8DE8: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 224, de la lista 0x8674 (p00:4705); lo leen p00:46EA (65 bytes)
;   0x8de8..0x8e29  (65 bytes)
DATA_rachas_8DE8:
	defb 002h,000h,002h,00fh,08ah,017h,03dh,03ah,03dh,03ah,01eh,006h,00fh,007h,001h,004h	; 8de8  ......=:=:......
	defb 000h,08ch,060h,0f8h,0fch,03ch,0bch,058h,07ch,09ch,0fch,0fch,0f0h,0e0h,003h,000h	; 8df8  ..`..<.X|.......
	defb 08eh,03ch,07eh,0dfh,0f3h,0e9h,0f2h,078h,069h,0f0h,0e5h,0f3h,0efh,07fh,07eh,003h	; 8e08  .<~....xi.....~.
	defb 000h,08eh,0f8h,0fch,07ch,0dch,09eh,02eh,01eh,05eh,0ach,0fch,0f8h,070h,000h,000h	; 8e18  ....|....^...p..
	defb 000h	; 8e28

; ----------------------------------------------------------------------
; DATOS rachas_8E29: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 216, de la lista 0x8654 (p00:4705); lo leen p00:46EA (61 bytes)
;   0x8e29..0x8e66  (61 bytes)
DATA_rachas_8E29:
	defb 002h,000h,089h,01eh,03fh,02fh,02fh,027h,013h,009h,004h,003h,008h,000h,08ah,0c0h	; 8e29  ....?//'........
	defb 0f0h,0f8h,0fch,0fch,0feh,07eh,01eh,0c6h,03ch,003h,000h,0a0h,001h,000h,060h,003h	; 8e39  .....~..<.....`.
	defb 00fh,01fh,03fh,03fh,07fh,07eh,078h,063h,03ch,000h,001h,023h,000h,000h,078h,0fch	; 8e49  ..??.~xc<..#..x.
	defb 0f4h,0f4h,0e4h,0c8h,090h,022h,0c0h,000h,000h,040h,000h,000h,000h	; 8e59  ....."...@...

; ----------------------------------------------------------------------
; DATOS rachas_8E66: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 232, de la lista 0x8604 (p00:4705); lo leen p00:46FE (65 bytes)
;   0x8e66..0x8ea7  (65 bytes)
DATA_rachas_8E66:
	defb 002h,000h,08ch,007h,01dh,017h,01bh,03eh,029h,027h,03eh,00eh,01bh,019h,00fh,004h	; 8e66  .......>)'>.....
	defb 000h,0aeh,070h,0d8h,0dch,074h,07ch,0ech,0a8h,0dch,074h,0d4h,08ch,078h,000h,000h	; 8e76  ..p..t|...t..x..
	defb 003h,036h,04eh,051h,06bh,02eh,0fbh,09fh,0b7h,0ffh,06eh,0dbh,09bh,0ceh,079h,007h	; 8e86  .6NQk.....n...y.
	defb 0c0h,020h,0e6h,0bdh,0d9h,0f1h,07fh,0e6h,0d4h,0ffh,0d9h,0e9h,0bbh,0e4h,01ch,0f0h	; 8e96  . ..............
	defb 000h	; 8ea6

; ----------------------------------------------------------------------
; DATOS rachas_8EA7: rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 +
;   8 x 192, de la lista 0x860B (p00:4705); lo leen p00:46FE (141 bytes)
;   0x8ea7..0x8f34  (141 bytes)
DATA_rachas_8EA7:
	defb 083h,000h,04ah,0cah,003h,04ah,081h,044h,00ah,000h,086h,0c0h,0a0h,0a0h,0c0h,080h	; 8ea7  ..J..J.D........
	defb 080h,009h,000h,082h,002h,006h,005h,002h,00ah,000h,081h,06ch,004h,092h,081h,06ch	; 8eb7  ...........l...l
	defb 009h,000h,087h,00ch,012h,002h,004h,008h,010h,01eh,00ah,000h,081h,06ch,004h,092h	; 8ec7  .............l..
	defb 081h,06ch,009h,000h,087h,01eh,010h,01ch,002h,002h,012h,00ch,00ah,000h,081h,06ch	; 8ed7  .l.............l
	defb 004h,092h,081h,06ch,009h,000h,082h,010h,033h,004h,014h,081h,013h,00ah,000h,081h	; 8ee7  ...l....3.......
	defb 06ch,004h,092h,081h,06ch,009h,000h,087h,030h,049h,00ah,012h,022h,042h,079h,00ah	; 8ef7  l...l...0I.."By.
	defb 000h,081h,0b6h,004h,049h,081h,0b6h,009h,000h,087h,078h,041h,072h,04ah,00ah,04ah	; 8f07  ....I.....xArJ.J
	defb 031h,00ah,000h,081h,0b6h,004h,049h,081h,0b6h,009h,000h,082h,040h,0cdh,004h,052h	; 8f17  1.....I.....@..R
	defb 081h,04dh,00ah,000h,081h,0b6h,004h,049h,081h,0b6h,009h,000h,000h	; 8f27  .M.....I.....

; ----------------------------------------------------------------------
; DATOS rachas_8F34: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x62FA (p00:4925); lo leen
;   p00:44B3 (937 bytes)
;   0x8f34..0x92dd  (937 bytes)
DATA_rachas_8F34:
	defb 008h,0ffh,003h,000h,002h,001h,003h,003h,003h,001h,003h,003h,00ah,007h,084h,003h	; 8f34  ................
	defb 002h,003h,003h,003h,001h,085h,000h,01fh,03fh,027h,067h,003h,07fh,091h,03fh,09fh	; 8f44  ........?'g...?.
	defb 0cfh,0efh,077h,0f7h,0f7h,0b7h,0f7h,0f7h,0cfh,01fh,01fh,04fh,0f7h,0ffh,0ffh,006h	; 8f54  ..w........O....
	defb 000h,087h,003h,00fh,0e0h,000h,000h,001h,001h,003h,002h,002h,000h,082h,00eh,003h	; 8f64  ................
	defb 003h,000h,081h,078h,003h,000h,002h,001h,08ch,003h,002h,002h,000h,008h,001h,000h	; 8f74  ...x............
	defb 060h,004h,000h,000h,0efh,005h,0ffh,082h,03fh,01fh,004h,0ffh,08eh,0feh,0fch,0e0h	; 8f84  `.......?.......
	defb 000h,001h,007h,01fh,03fh,07fh,07fh,0ffh,0ffh,0f0h,0f0h,003h,0f8h,005h,0fch,008h	; 8f94  ....?...........
	defb 0feh,003h,0fch,002h,0f8h,089h,0f0h,0ffh,07fh,07fh,03fh,01fh,00fh,017h,01dh,003h	; 8fa4  ..........?.....
	defb 0ffh,090h,0feh,0f8h,0e0h,0feh,0fch,0e0h,0c0h,0fdh,0f7h,09fh,03fh,070h,0c0h,0feh	; 8fb4  ............?p..
	defb 080h,080h,005h,0c0h,088h,0feh,0c0h,0c0h,0e0h,0c0h,068h,057h,03fh,003h,000h,085h	; 8fc4  ..........hW?...
	defb 001h,003h,00fh,01fh,03fh,003h,000h,096h,001h,003h,00fh,01ch,038h,07fh,0ffh,0ffh	; 8fd4  ....?.......8...
	defb 0efh,0cfh,0efh,0cfh,0cfh,070h,0e0h,0c1h,081h,003h,007h,000h,00ch,078h,003h,0ffh	; 8fe4  .....p.......x..
	defb 0ach,0feh,000h,07dh,0fdh,018h,004h,000h,001h,083h,00fh,01fh,038h,067h,0dfh,0a7h	; 8ff4  ...}........8g..
	defb 06fh,07fh,0a5h,0f0h,0c0h,0cfh,0f7h,0fbh,0fdh,0fdh,0feh,0feh,03eh,004h,004h,006h	; 9004  o...........>...
	defb 007h,007h,003h,002h,00fh,006h,007h,006h,007h,007h,003h,0e2h,0ffh,005h,007h,08bh	; 9014  ................
	defb 003h,002h,00fh,0c0h,080h,080h,0feh,0feh,0fch,0f8h,0f0h,004h,000h,08dh,0e0h,0f8h	; 9024  ................
	defb 0fch,0feh,000h,00fh,07fh,0ffh,0f0h,0fch,0feh,0ffh,080h,003h,0c0h,003h,0e0h,006h	; 9034  ................
	defb 0f0h,006h,0f8h,005h,0fch,08ch,0ffh,0c0h,0f0h,0fch,0feh,080h,0c0h,0e0h,0c7h,08fh	; 9044  ................
	defb 087h,0c0h,003h,0e0h,085h,0f0h,0feh,0ffh,0f0h,0fch,004h,0ffh,098h,000h,00fh,07fh	; 9054  ................
	defb 010h,0f0h,0fch,0feh,03fh,000h,00fh,07fh,010h,0f6h,0fch,0fbh,03fh,000h,00fh,07fh	; 9064  ....?.......?...
	defb 010h,0feh,007h,001h,000h,0a4h,007h,010h,03fh,0e0h,0ffh,07fh,037h,01fh,0e3h,00fh	; 9074  ........?...7...
	defb 0ffh,001h,0ffh,0feh,0fch,0f0h,07eh,02bh,0ebh,088h,09dh,089h,088h,0ebh,09fh,03fh	; 9084  ......~+.......?
	defb 015h,0aah,0d5h,07fh,037h,01fh,08eh,0e4h,0f3h,0feh,003h,0ffh,089h,0f0h,0dch,076h	; 9094  ....7..........v
	defb 0b6h,09bh,0c9h,0e1h,046h,0bfh,003h,0feh,085h,0ceh,0feh,0ffh,003h,0fch,003h,000h	; 90a4  ....F...........
	defb 0adh,001h,003h,001h,0f8h,0fah,03fh,01fh,007h,001h,006h,003h,0e2h,0ffh,0cfh,063h	; 90b4  ......?........c
	defb 0edh,003h,0ffh,080h,048h,01fh,067h,0efh,0cfh,01fh,03fh,001h,002h,0f0h,000h,000h	; 90c4  ....H.g...?.....
	defb 003h,00fh,01fh,03fh,07fh,07fh,03fh,07fh,0ffh,0ffh,07fh,01fh,003h,000h,007h,0ffh	; 90d4  ...?..?.........
	defb 08ah,00fh,03fh,0ffh,0ffh,0fch,0f0h,0c0h,080h,000h,0feh,003h,0fch,084h,0feh,07fh	; 90e4  ..?.............
	defb 07eh,038h,003h,0ffh,088h,0fch,0f0h,0c7h,01fh,0ffh,0e7h,0f9h,0feh,004h,0ffh,081h	; 90f4  ~8..............
	defb 0feh,006h,000h,082h,007h,00fh,004h,000h,089h,001h,003h,003h,001h,0ffh,07fh,03fh	; 9104  ...............?
	defb 01fh,007h,003h,000h,0c9h,0feh,0fch,0f8h,0f0h,07fh,08bh,0c0h,0e0h,0feh,0f8h,0f0h	; 9114  ................
	defb 03fh,007h,0e3h,0cfh,09fh,087h,03fh,0e7h,0dfh,0bfh,0bfh,03fh,09fh,0feh,0f8h,0f3h	; 9124  ?.....?....?....
	defb 0cfh,0dfh,09fh,09fh,0cfh,00fh,000h,01ch,0f3h,0a7h,06fh,06fh,0b3h,0fch,07ch,008h	; 9134  ..........oo..|.
	defb 001h,0c3h,0e3h,0e3h,0f1h,03ch,000h,001h,007h,00fh,01fh,01eh,008h,03fh,0e0h,0f8h	; 9144  .....<.......?..
	defb 0e8h,0fah,0fdh,0b6h,0fch,0e0h,0c0h,0feh,0f8h,0e0h,005h,017h,05fh,0f8h,004h,0fch	; 9154  ............_...
	defb 002h,0f8h,0aah,0f0h,007h,000h,000h,007h,0f0h,0feh,0fch,0e0h,07fh,0d0h,000h,000h	; 9164  ................
	defb 0feh,0f0h,017h,05fh,0ffh,0ffh,0f8h,08fh,0c0h,0e0h,0f0h,0f8h,008h,000h,040h,01fh	; 9174  ..._..........@.
	defb 03fh,023h,001h,000h,003h,001h,010h,000h,007h,025h,052h,009h,0fch,003h,000h,082h	; 9184  ?#.......%R.....
	defb 018h,001h,005h,000h,083h,030h,038h,018h,003h,01ch,004h,00eh,002h,00fh,085h,006h	; 9194  .....08.........
	defb 0feh,000h,040h,040h,009h,000h,083h,078h,0fch,01eh,004h,0feh,086h,020h,000h,010h	; 91a4  ..@@...x..... ..
	defb 018h,00ch,00eh,003h,007h,0ach,00fh,01eh,078h,000h,0e0h,0fch,000h,000h,0c0h,0f0h	; 91b4  ........x.......
	defb 07ch,00eh,006h,006h,000h,000h,006h,006h,002h,0c0h,0f8h,01eh,000h,000h,03fh,000h	; 91c4  |.............?.
	defb 000h,001h,000h,040h,000h,000h,0feh,000h,000h,0f0h,0feh,080h,0c0h,080h,0feh,0feh	; 91d4  ...@............
	defb 0fch,002h,003h,07fh,002h,03fh,083h,03eh,01eh,0c0h,003h,000h,081h,0f0h,008h,000h	; 91e4  .....?.>........
	defb 088h,038h,0feh,01fh,000h,006h,01ch,0fch,001h,003h,0ffh,088h,000h,003h,007h,007h	; 91f4  .8..............
	defb 00fh,00eh,03eh,0f8h,082h,00fh,003h,005h,000h,08eh,07fh,000h,080h,040h,000h,000h	; 9204  ..>..........@..
	defb 038h,00eh,000h,0fch,0feh,0feh,080h,080h,003h,0c0h,087h,01eh,00fh,00fh,007h,003h	; 9214  8...............
	defb 003h,001h,004h,000h,006h,080h,00eh,000h,081h,080h,006h,000h,084h,080h,040h,0c0h	; 9224  ..............@.
	defb 07fh,006h,0ffh,083h,0e0h,080h,07fh,005h,0ffh,081h,0f0h,004h,0f8h,002h,0fch,081h	; 9234  ................
	defb 0feh,004h,000h,003h,080h,081h,0c0h,004h,000h,084h,0c0h,0e0h,0f0h,0f8h,005h,000h	; 9244  ................
	defb 002h,080h,083h,0e0h,0c0h,0c0h,003h,0e0h,003h,0f0h,003h,0c0h,005h,0e0h,006h,0fch	; 9254  ................
	defb 003h,0feh,087h,0ffh,0edh,0f9h,0e9h,0e9h,0e4h,0f0h,003h,0ffh,002h,0bfh,083h,0ffh	; 9264  ................
	defb 0bfh,07fh,006h,0f0h,003h,0f8h,082h,0f0h,0c0h,005h,000h,082h,0f8h,0fch,003h,0feh	; 9274  ................
	defb 003h,0ffh,082h,07fh,0ffh,004h,07fh,002h,0ffh,005h,0f8h,003h,0fch,008h,0ffh,085h	; 9284  ................
	defb 096h,08ah,0ceh,0c4h,0e1h,008h,0ffh,083h,0fch,0f9h,0fah,004h,0ffh,084h,03fh,0ffh	; 9294  ..............?.
	defb 087h,07fh,007h,0ffh,088h,0f0h,0f8h,0f0h,0f1h,0f9h,0f3h,0e7h,01fh,004h,0ffh,002h	; 92a4  ................
	defb 0bfh,09dh,0ffh,07fh,07fh,0feh,0ffh,0fdh,0fdh,0edh,0fch,0f4h,0f2h,0feh,0feh,0fch	; 92b4  ................
	defb 0f0h,001h,007h,0ffh,0ffh,07fh,01fh,087h,0c1h,0f0h,0feh,0ffh,0ffh,0f8h,0fch,006h	; 92c4  ................
	defb 0ffh,084h,0fch,0f3h,0cfh,01fh,004h,0ffh,000h	; 92d4  .........

; ----------------------------------------------------------------------
; DATOS rachas_92DD: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x62FA (p00:4925); lo leen
;   p00:44B3 (373 bytes)
;   0x92dd..0x9452  (373 bytes)
DATA_rachas_92DD:
	defb 06eh,0f0h,082h,0feh,0e0h,008h,0feh,002h,0e0h,004h,0f0h,01ah,0feh,007h,0f0h,081h	; 92dd  n...............
	defb 0e0h,006h,0feh,002h,0e0h,002h,0feh,082h,0e0h,0f0h,005h,0e0h,007h,0feh,081h,0e0h	; 92ed  ................
	defb 005h,0feh,005h,0e0h,081h,040h,007h,0f0h,081h,040h,013h,0f0h,081h,050h,006h,0f0h	; 92fd  .....@...@...P..
	defb 081h,050h,004h,0f0h,081h,040h,009h,0f0h,083h,0f7h,070h,070h,006h,0f0h,002h,070h	; 930d  .P...@....pp...p
	defb 005h,0f0h,002h,0e0h,081h,0b0h,005h,0f0h,002h,0e0h,081h,0b0h,005h,0f0h,002h,0e0h	; 931d  ................
	defb 081h,0b0h,003h,0feh,081h,0e0h,00ch,0e4h,003h,040h,081h,0eeh,004h,0feh,018h,0e4h	; 932d  .........@......
	defb 081h,044h,004h,0e4h,003h,0feh,003h,040h,081h,0e0h,005h,0e4h,081h,0e0h,006h,0feh	; 933d  .D.....@........
	defb 003h,040h,004h,0feh,081h,0f0h,003h,040h,004h,0feh,081h,0f0h,003h,040h,002h,0feh	; 934d  .@.....@.....@..
	defb 003h,0f0h,084h,0f0h,090h,090h,0f9h,003h,0feh,085h,0e0h,0f0h,090h,099h,0e9h,004h	; 935d  ................
	defb 0feh,002h,0e0h,002h,090h,002h,0f9h,084h,090h,0e0h,090h,090h,003h,0f9h,002h,0feh	; 936d  ................
	defb 081h,0e0h,003h,090h,085h,0feh,0ffh,0ffh,0f9h,0feh,008h,0f9h,003h,0e4h,085h,0f0h	; 937d  ................
	defb 0e4h,0e0h,0e0h,090h,004h,040h,003h,0f0h,099h,0f9h,0f0h,0f0h,070h,070h,090h,0e0h	; 938d  .....@......pp..
	defb 0e0h,0b0h,0f9h,0f9h,070h,097h,000h,090h,0e9h,090h,0f0h,070h,090h,0f0h,090h,0e9h	; 939d  ....p......p....
	defb 0e9h,0feh,015h,0b0h,003h,0a0h,081h,0b0h,00ch,0bah,002h,0b0h,009h,0a0h,002h,0b0h	; 93ad  ................
	defb 005h,0a0h,081h,0a9h,007h,0e0h,007h,0b0h,005h,0a0h,005h,090h,004h,0a9h,002h,090h	; 93bd  ................
	defb 005h,0a9h,006h,090h,002h,0b0h,005h,0a0h,082h,090h,0b9h,006h,0a0h,081h,0e0h,003h	; 93cd  ................
	defb 090h,081h,0b0h,003h,0a0h,003h,0e0h,081h,0b0h,004h,0a0h,002h,090h,081h,0a0h,005h	; 93dd  ................
	defb 090h,083h,040h,094h,090h,007h,0a9h,003h,090h,003h,040h,008h,094h,003h,054h,081h	; 93ed  ..@.......@...T.
	defb 040h,005h,090h,003h,0a9h,002h,090h,002h,040h,003h,0e4h,082h,040h,0a4h,003h,094h	; 93fd  @.......@...@...
	defb 003h,0f0h,005h,080h,002h,0a0h,002h,0f0h,004h,098h,081h,040h,017h,054h,081h,040h	; 940d  ...........@.T.@
	defb 00fh,054h,004h,040h,00ch,054h,003h,040h,012h,054h,003h,040h,005h,054h,005h,040h	; 941d  .T.@.T.@.T.@.T.@
	defb 003h,054h,003h,040h,081h,054h,007h,040h,004h,054h,004h,040h,00bh,054h,005h,040h	; 942d  .T.@.T.@.T.@.T.@
	defb 00fh,054h,081h,040h,008h,054h,003h,040h,010h,054h,01eh,0e4h,007h,040h,002h,094h	; 943d  .T.@.T.@.T...@..
	defb 07fh,040h,057h,040h,000h	; 944d

; ----------------------------------------------------------------------
; DATOS rachas_9452: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (240 bytes)
;   0x9452..0x9542  (240 bytes)
DATA_rachas_9452:
	defb 084h,04bh,0abh,04bh,00bh,004h,000h,084h,012h,02ah,012h,002h,004h,000h,004h,0ffh	; 9452  .K.K.....*......
	defb 005h,000h,083h,039h,046h,02ch,005h,000h,083h,001h,000h,002h,003h,003h,083h,001h	; 9462  ...9F,..........
	defb 097h,050h,00ch,000h,085h,003h,00fh,0c7h,0d8h,0c0h,005h,000h,005h,0ffh,09dh,055h	; 9472  .P.............U
	defb 0aah,0ffh,000h,01ch,03eh,070h,006h,010h,066h,000h,01eh,060h,000h,054h,054h,000h	; 9482  ....>p..f..`.TT.
	defb 07ch,000h,0ffh,0ffh,0f0h,0f7h,0efh,0efh,0aah,055h,002h,01ah,006h,03ah,081h,080h	; 9492  |........U...:..
	defb 005h,055h,084h,080h,0bfh,00bh,06bh,006h,0ebh,008h,0ffh,002h,000h,088h,06bh,07fh	; 94a2  .U....k.......k.
	defb 07fh,055h,000h,000h,07eh,042h,003h,05ah,08eh,042h,062h,07eh,07fh,03fh,09fh,0cfh	; 94b2  .U..~B.Z.Bb~.?..
	defb 067h,0b3h,059h,02ch,0ffh,0aah,055h,004h,0ffh,083h,000h,002h,00ah,004h,01ah,082h	; 94c2  g.Y,..U.........
	defb 00ah,002h,003h,000h,095h,001h,005h,015h,055h,05ah,000h,007h,03fh,0f0h,0ffh,0f5h	; 94d2  ........UZ..?...
	defb 0aah,055h,03fh,05fh,02fh,057h,0abh,095h,0aah,0d0h,005h,0ffh,0c5h,055h,0aah,0aah	; 94e2  .U?_/W.......U..
	defb 07fh,07fh,0bfh,0bfh,05fh,05fh,0afh,0afh,0aah,0adh,0d5h,0d6h,0e8h,0e3h,0f4h,0e0h	; 94f2  ....__..........
	defb 020h,07fh,07fh,03ch,0c0h,080h,000h,000h,01eh,060h,000h,054h,054h,000h,07ch,000h	; 9502   ..<.....`.TT.|.
	defb 000h,0c0h,060h,0b0h,0d8h,0ech,0f6h,0f8h,000h,060h,02eh,0b7h,090h,0dbh,080h,000h	; 9512  ..`......`......
	defb 01eh,06eh,036h,01ah,00ch,006h,002h,000h,000h,0c0h,060h,0b0h,0d8h,0ech,0f6h,0f8h	; 9522  .n6.......`.....
	defb 03eh,0ddh,004h,0cbh,084h,09dh,03eh,040h,050h,003h,058h,083h,05bh,057h,04fh,000h	; 9532  >.....>@P.X.[WO.

; ----------------------------------------------------------------------
; DATOS rachas_9542: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 116, ficha 1 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (10 bytes)
;   0x9542..0x954c  (10 bytes)
DATA_rachas_9542:
	defb 088h,080h,0dch,0eeh,0f6h,0fah,0fch,0feh,0ffh,000h	; 9542  ..........

; ----------------------------------------------------------------------
; DATOS rachas_954C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 118, ficha 2 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (10 bytes)
;   0x954c..0x9556  (10 bytes)
DATA_rachas_954C:
	defb 088h,07eh,080h,0deh,0eeh,0f6h,0fah,0fch,0feh,000h	; 954c  .~........

; ----------------------------------------------------------------------
; DATOS rachas_9556: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 121, ficha 3 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (43 bytes)
;   0x9556..0x9581  (43 bytes)
DATA_rachas_9556:
	defb 005h,000h,083h,07ch,0feh,0c0h,004h,000h,084h,01fh,07fh,080h,03fh,004h,000h,084h	; 9556  ...|........?...
	defb 0e0h,0f8h,0fch,003h,003h,000h,085h,007h,01fh,07fh,07fh,03fh,003h,000h,085h,0f0h	; 9566  ...........?....
	defb 0feh,0f4h,0ffh,0c0h,005h,000h,083h,0c0h,0f0h,0fch,000h	; 9576  ...........

; ----------------------------------------------------------------------
; DATOS rachas_9581: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 133, ficha 4 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (15 bytes)
;   0x9581..0x9590  (15 bytes)
DATA_rachas_9581:
	defb 003h,000h,085h,003h,00ch,010h,010h,020h,003h,000h,081h,0ffh,004h,000h,000h	; 9581  ....... .......

; ----------------------------------------------------------------------
; DATOS rachas_9590: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 139, ficha 5 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (3 bytes)
;   0x9590..0x9593  (3 bytes)
DATA_rachas_9590:
	defb 008h,020h,000h	; 9590

; ----------------------------------------------------------------------
; DATOS rachas_9593: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 141, ficha 6 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (13 bytes)
;   0x9593..0x95a0  (13 bytes)
DATA_rachas_9593:
	defb 004h,000h,081h,09fh,006h,090h,002h,048h,083h,034h,00fh,000h,000h	; 9593  .......H.4...

; ----------------------------------------------------------------------
; DATOS rachas_95A0: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 143, ficha 7 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (34 bytes)
;   0x95a0..0x95c2  (34 bytes)
DATA_rachas_95A0:
	defb 088h,000h,006h,03ch,008h,07fh,008h,008h,030h,003h,000h,095h,03eh,002h,03eh,002h	; 95a0  ...<....0...>.>.
	defb 03eh,000h,008h,008h,07fh,008h,07fh,004h,004h,003h,003h,000h,024h,022h,022h,041h	; 95b0  >...........$""A
	defb 081h,000h	; 95c0

; ----------------------------------------------------------------------
; DATOS rachas_95C2: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (186 bytes)
;   0x95c2..0x967c  (186 bytes)
DATA_rachas_95C2:
	defb 013h,040h,005h,050h,002h,040h,081h,050h,00dh,040h,008h,050h,006h,040h,084h,070h	; 95c2  .@.P.@.P.@.P.@.p
	defb 0f0h,040h,040h,006h,050h,088h,070h,0f0h,070h,050h,050h,054h,054h,040h,003h,050h	; 95d2  .@@.P.p.pPPTT@.P
	defb 005h,040h,084h,050h,054h,050h,050h,004h,040h,081h,070h,003h,050h,004h,040h,086h	; 95e2  .@.PTPP.@.p.P.@.
	defb 070h,0f0h,070h,050h,040h,050h,003h,040h,083h,050h,070h,050h,003h,040h,087h,050h	; 95f2  p.pP@P.@.PpP.@.P
	defb 070h,0f0h,070h,050h,040h,050h,00ah,040h,003h,070h,081h,050h,006h,040h,082h,070h	; 9602  p.pP@P.@.p.P.@.p
	defb 050h,007h,040h,002h,050h,090h,070h,050h,050h,040h,054h,054h,050h,050h,070h,050h	; 9612  P.@.P.pPP@TTPPpP
	defb 050h,070h,0f0h,070h,050h,050h,008h,040h,002h,050h,003h,070h,082h,0f0h,075h,004h	; 9622  Pp.pPP.@.P.p..u.
	defb 054h,006h,040h,002h,050h,007h,040h,084h,054h,070h,050h,050h,004h,040h,003h,050h	; 9632  T.@.P.@.TpPP.@.P
	defb 003h,040h,003h,050h,083h,054h,040h,040h,006h,050h,083h,054h,040h,050h,004h,040h	; 9642  .@.P.T@@.P.T@P.@
	defb 002h,050h,086h,070h,050h,050h,040h,050h,040h,005h,050h,003h,040h,083h,050h,070h	; 9652  .P.pPP@P@.P.@.Pp
	defb 050h,005h,040h,002h,050h,083h,070h,050h,050h,005h,040h,08bh,050h,070h,050h,050h	; 9662  P.@.P.pPP.@.PpPP
	defb 040h,040h,074h,0f4h,074h,054h,054h,003h,040h,000h	; 9672  @@t.tTT.@.

; ----------------------------------------------------------------------
; DATOS rachas_967C: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 116, ficha 1 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (10 bytes)
;   0x967c..0x9686  (10 bytes)
DATA_rachas_967C:
	defb 088h,070h,0f0h,070h,050h,050h,040h,050h,040h,000h	; 967c  .p.pPP@P@.

; ----------------------------------------------------------------------
; DATOS rachas_9686: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 118, ficha 2 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (9 bytes)
;   0x9686..0x968f  (9 bytes)
DATA_rachas_9686:
	defb 083h,040h,0f0h,070h,003h,050h,002h,040h,000h	; 9686  .@.p.P.@.

; ----------------------------------------------------------------------
; DATOS rachas_968F: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 121, ficha 3 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (33 bytes)
;   0x968f..0x96b0  (33 bytes)
DATA_rachas_968F:
	defb 006h,080h,082h,090h,0bah,006h,040h,082h,043h,0fbh,005h,040h,083h,050h,020h,053h	; 968f  ......@.C..@.P S
	defb 005h,080h,083h,090h,0a8h,0fbh,005h,080h,083h,098h,099h,0fah,006h,080h,002h,090h	; 969f  ................
	defb 000h	; 96af

; ----------------------------------------------------------------------
; DATOS rachas_96B0: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 133, ficha 4 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (3 bytes)
;   0x96b0..0x96b3  (3 bytes)
DATA_rachas_96B0:
	defb 010h,0f0h,000h	; 96b0

; ----------------------------------------------------------------------
; DATOS rachas_96B3: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 139, ficha 5 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (3 bytes)
;   0x96b3..0x96b6  (3 bytes)
DATA_rachas_96B3:
	defb 008h,0f0h,000h	; 96b3

; ----------------------------------------------------------------------
; DATOS rachas_96B6: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 141, ficha 6 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (3 bytes)
;   0x96b6..0x96b9  (3 bytes)
DATA_rachas_96B6:
	defb 010h,0f0h,000h	; 96b6

; ----------------------------------------------------------------------
; DATOS rachas_96B9: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 143, ficha 7 de la lista de caracteres 0x6301 (p00:4925); lo leen
;   p00:44B3 (3 bytes)
;   0x96b9..0x96bc  (3 bytes)
DATA_rachas_96B9:
	defb 020h,0f0h,000h	; 96b9

; ----------------------------------------------------------------------
; DATOS rachas_96BC: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x6332 (p00:4925); lo leen
;   p00:44B3 (797 bytes)
;   0x96bc..0x99d9  (797 bytes)
DATA_rachas_96BC:
	defb 00ch,0ffh,086h,00fh,0e7h,0e7h,08fh,07fh,07fh,003h,03fh,00ah,0ffh,081h,0f8h,006h	; 96bc  ..........?.....
	defb 0ffh,092h,09fh,007h,0fdh,0fbh,0f3h,0f7h,0e7h,0cfh,09fh,03fh,0ffh,0ffh,0f7h,0f7h	; 96cc  ...........?....
	defb 0efh,00fh,0c3h,0dfh,003h,000h,081h,003h,004h,0ffh,002h,000h,083h,0c0h,0ffh,0f0h	; 96dc  ................
	defb 003h,0ffh,093h,07fh,001h,003h,007h,0feh,00fh,00fh,01fh,0ffh,0fch,000h,000h,0c1h	; 96ec  ................
	defb 087h,0efh,0cfh,0dfh,0feh,07fh,003h,0ffh,08eh,0f7h,0f3h,080h,000h,004h,043h,0e3h	; 96fc  ..............C.
	defb 0f3h,0f3h,0fbh,0fbh,0e7h,0f7h,0fbh,004h,0ffh,09ah,001h,000h,010h,086h,0e7h,0f3h	; 970c  ................
	defb 0fbh,0ffh,0bfh,0feh,0bfh,09fh,0cfh,0c7h,0c3h,0e3h,000h,03fh,000h,010h,00eh,0cfh	; 971c  ...........?....
	defb 0e7h,0f8h,0f7h,0fch,006h,0ffh,088h,0e0h,0c0h,080h,0feh,0fch,0f8h,0f0h,0c0h,003h	; 972c  ................
	defb 000h,085h,0c0h,0e0h,0f0h,0f8h,0fch,006h,000h,082h,080h,0e0h,003h,000h,002h,080h	; 973c  ................
	defb 085h,0c0h,0e0h,0e0h,0feh,0f8h,006h,000h,004h,0fch,004h,0feh,081h,0e0h,003h,0f0h	; 974c  ................
	defb 003h,0f8h,081h,0fch,008h,0feh,003h,0ffh,002h,000h,086h,0c0h,0f0h,0f8h,0f8h,0f0h	; 975c  ................
	defb 0f0h,003h,0e0h,002h,0c0h,081h,0feh,004h,0fch,003h,0f8h,004h,000h,002h,080h,002h	; 976c  ................
	defb 0c0h,002h,0e0h,086h,0f0h,0f8h,0fch,0f8h,0f0h,0f0h,003h,0e0h,002h,0c0h,002h,080h	; 977c  ................
	defb 086h,000h,0feh,0fch,0f8h,0f0h,080h,003h,000h,002h,080h,006h,000h,083h,0e1h,0f8h	; 978c  ................
	defb 0feh,004h,0ffh,086h,01fh,0ffh,03fh,000h,0c0h,0c0h,003h,0ffh,088h,0fch,0e1h,007h	; 979c  ......?.........
	defb 01fh,01fh,0ffh,0ffh,0feh,004h,0ffh,088h,0feh,0f8h,0e0h,000h,0feh,080h,080h,0c0h	; 97ac  ................
	defb 003h,0e0h,081h,0f0h,005h,0feh,003h,0ffh,081h,0f0h,003h,0f8h,003h,0fch,089h,0feh	; 97bc  ................
	defb 0f7h,0f3h,0b9h,099h,0cfh,0c7h,0e1h,0ffh,004h,000h,08ch,0e0h,0fch,080h,0f0h,0f8h	; 97cc  ................
	defb 0feh,0c0h,0e0h,0f0h,0f8h,0fch,0feh,003h,0ffh,004h,0feh,005h,0fch,002h,0f8h,002h	; 97dc  ................
	defb 0f0h,089h,0fch,0feh,0feh,080h,0c0h,0c0h,0e0h,0f0h,0f0h,004h,0f8h,005h,0fch,003h	; 97ec  ................
	defb 0f8h,08bh,0f0h,0e0h,0c0h,000h,000h,0feh,0f8h,0c0h,0fch,000h,000h,004h,0ffh,084h	; 97fc  ................
	defb 00fh,0e7h,0e7h,00fh,003h,0ffh,085h,0f0h,0fch,060h,003h,08fh,003h,0ffh,095h,083h	; 980c  .........`......
	defb 003h,079h,0fch,0fch,0feh,0feh,0fch,0fch,0feh,0ffh,09fh,007h,00fh,083h,09eh,0cch	; 981c  .y..............
	defb 0c0h,0e1h,081h,0c3h,004h,000h,084h,007h,03fh,0ffh,0ffh,006h,000h,082h,001h,007h	; 982c  ........?.......
	defb 003h,000h,085h,003h,007h,00fh,01fh,03fh,003h,000h,002h,001h,081h,003h,003h,007h	; 983c  .......?........
	defb 003h,00fh,003h,01fh,005h,03fh,00dh,07fh,004h,03fh,004h,01fh,002h,00fh,003h,007h	; 984c  .....?...?......
	defb 002h,003h,003h,0ffh,087h,07fh,03fh,01fh,00fh,003h,07fh,01fh,008h,000h,002h,001h	; 985c  ......?.........
	defb 002h,003h,004h,007h,003h,00fh,002h,01fh,081h,03fh,003h,000h,084h,003h,00fh,007h	; 986c  .........?......
	defb 003h,003h,001h,006h,000h,082h,006h,00ch,003h,0ffh,08fh,07fh,0ffh,0ffh,000h,000h	; 987c  ................
	defb 003h,0ffh,000h,000h,007h,03fh,001h,003h,00fh,03fh,004h,0ffh,089h,01fh,07fh,0ffh	; 988c  .....?...?......
	defb 0ffh,000h,001h,003h,007h,07fh,003h,0ffh,003h,000h,086h,001h,00fh,01fh,03fh,07fh	; 989c  ..............?.
	defb 07fh,003h,0ffh,004h,003h,002h,007h,006h,00fh,00fh,01fh,006h,00fh,003h,007h,002h	; 98ac  ................
	defb 003h,002h,001h,002h,0ffh,085h,07fh,01fh,00fh,003h,000h,008h,0ffh,082h,03fh,001h	; 98bc  ..............?.
	defb 003h,000h,086h,001h,007h,01fh,03fh,01fh,01fh,004h,03fh,002h,07fh,084h,03fh,07fh	; 98cc  ......?...?...?.
	defb 0ffh,0ffh,005h,001h,0a0h,07fh,03fh,01fh,007h,001h,000h,000h,0ffh,0ffh,0feh,03eh	; 98dc  ......?........>
	defb 00fh,0ffh,03eh,000h,00fh,00eh,018h,0f8h,0e0h,080h,000h,000h,0f0h,0f1h,0e1h,0c1h	; 98ec  ..>.............
	defb 0c3h,0c3h,083h,087h,0f9h,006h,0f8h,086h,0f0h,0e3h,0e1h,0f1h,0f0h,0f0h,003h,0f8h	; 98fc  ................
	defb 083h,0ffh,001h,001h,005h,000h,085h,0f8h,0fch,0fch,0feh,0feh,005h,0ffh,002h,03fh	; 990c  ...............?
	defb 084h,00fh,001h,000h,000h,004h,07fh,002h,03fh,0ach,0bfh,0dfh,0fch,0f8h,0f3h,0e7h	; 991c  ........?.......
	defb 0cfh,08fh,09fh,0bfh,0ffh,03fh,01fh,0c7h,0e3h,0f1h,0f8h,003h,0efh,0dfh,09fh,09fh	; 992c  .....?..........
	defb 09eh,0ceh,0c0h,0f0h,0cfh,0e3h,0f1h,079h,0fbh,01fh,03fh,07fh,0ffh,0fch,0e0h,084h	; 993c  .......y..?.....
	defb 098h,0f8h,0f8h,0fch,08fh,03fh,004h,07fh,09dh,037h,00fh,0ffh,0ffh,0f8h,0c0h,0feh	; 994c  .....?...7......
	defb 0fch,0f0h,0feh,0e7h,0c0h,00fh,01fh,038h,023h,087h,037h,0fch,0f0h,0e2h,0e6h,0e6h	; 995c  .......8#.7.....
	defb 0e4h,0f0h,0f8h,01fh,047h,063h,003h,073h,097h,0e7h,0cfh,0fch,0f8h,0f9h,0f9h,0f8h	; 996c  ....Gc.s........
	defb 0fch,0f8h,0f0h,07fh,03fh,00fh,0fch,061h,007h,007h,07fh,0ffh,0e0h,087h,08fh,03fh	; 997c  ....?..a.......?
	defb 004h,0ffh,084h,007h,0e1h,0f1h,0fch,003h,0ffh,085h,0f0h,0c0h,080h,08fh,07fh,003h	; 998c  ................
	defb 0ffh,085h,01fh,007h,003h,0f1h,0feh,003h,0ffh,08ah,0f2h,0b0h,081h,0e1h,0e1h,0c1h	; 999c  ................
	defb 0f3h,0f3h,00fh,0e7h,004h,0f3h,092h,0e7h,00fh,006h,00ch,006h,00ch,006h,00ch,006h	; 99ac  ................
	defb 00ch,00fh,016h,00fh,016h,00fh,016h,00fh,016h,008h,004h,082h,00fh,016h,003h,000h	; 99bc  ................
	defb 085h,07fh,000h,000h,004h,004h,003h,000h,083h,07fh,000h,000h,000h	; 99cc  .............

; ----------------------------------------------------------------------
; DATOS rachas_99D9: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x6332 (p00:4925); lo leen
;   p00:44B3 (366 bytes)
;   0x99d9..0x9b47  (366 bytes)
DATA_rachas_99D9:
	defb 03ah,0f0h,082h,077h,0e7h,004h,0f0h,003h,070h,082h,0e7h,0feh,003h,0f7h,081h,070h	; 99d9  :..w....p......p
	defb 003h,0f7h,081h,075h,003h,0f7h,081h,0f0h,003h,070h,002h,074h,085h,075h,074h,0f5h	; 99e9  ...u.....p.t.ut.
	defb 0f7h,0f5h,005h,0f7h,081h,0f0h,003h,070h,002h,074h,085h,0f5h,0f4h,0f5h,0f7h,0f7h	; 99f9  .......p.t......
	defb 005h,0f5h,08ah,0e0h,0f0h,070h,070h,0e4h,0f5h,0f4h,0ffh,0f7h,0f5h,006h,0f7h,081h	; 9a09  .....pp.........
	defb 0feh,003h,0e0h,002h,0e4h,083h,0e5h,0feh,0f5h,00ah,0feh,07fh,0e0h,005h,0f0h,081h	; 9a19  ................
	defb 0e0h,003h,0f0h,081h,0e0h,004h,0feh,084h,0f0h,0e0h,0e0h,0f0h,00ch,0feh,081h,0e0h	; 9a29  ................
	defb 017h,0feh,003h,0f0h,085h,0e0h,0f0h,0e0h,0feh,0feh,006h,0e0h,002h,0feh,002h,0e0h	; 9a39  ................
	defb 016h,0feh,003h,0e0h,015h,0feh,002h,0ffh,003h,0feh,081h,0e0h,009h,0f0h,081h,0e0h	; 9a49  ................
	defb 003h,0f0h,081h,0feh,004h,0e0h,003h,0feh,081h,0f0h,005h,0e0h,081h,0f0h,004h,0feh	; 9a59  ................
	defb 006h,0f0h,002h,0e0h,002h,0feh,078h,070h,082h,0b0h,090h,003h,070h,003h,0f7h,004h	; 9a69  ......xp....p...
	defb 070h,00ch,0f7h,004h,070h,004h,0f7h,004h,070h,03bh,0f7h,081h,070h,007h,0f0h,004h	; 9a79  p...p...p...p...
	defb 0f7h,005h,070h,008h,0f7h,004h,070h,005h,0f7h,007h,070h,005h,0f7h,003h,070h,003h	; 9a89  ..p...p...p...p.
	defb 0f7h,005h,070h,018h,0f7h,082h,0ffh,0f7h,006h,070h,00bh,0f7h,002h,0f0h,003h,0e0h	; 9a99  ..p......p......
	defb 008h,0f7h,005h,0f0h,003h,070h,081h,0feh,005h,0f0h,083h,070h,0f7h,0e0h,004h,0f0h	; 9aa9  .....p.....p....
	defb 088h,070h,0f0h,070h,0f0h,0e0h,0e0h,0f0h,070h,003h,0f7h,084h,0ffh,070h,050h,070h	; 9ab9  .p.p....p....pPp
	defb 008h,0f0h,003h,070h,081h,0e0h,003h,0f0h,089h,0f5h,0e0h,0f0h,0feh,0f0h,0f0h,0e0h	; 9ac9  ...p............
	defb 050h,0e0h,004h,0f0h,084h,070h,0f0h,070h,050h,003h,0f0h,082h,0e0h,070h,005h,0f0h	; 9ad9  P....p.pP....p..
	defb 002h,0e0h,006h,0f0h,002h,0f9h,087h,0f0h,0feh,0feh,0e0h,050h,050h,0e9h,004h,0f9h	; 9ae9  ...........PP...
	defb 004h,0f8h,004h,0f9h,005h,0f8h,081h,0fah,003h,0f9h,004h,0f8h,081h,0fah,003h,0f9h	; 9af9  ................
	defb 081h,0f8h,003h,0f7h,0aah,0f0h,070h,050h,070h,0a0h,090h,080h,0a0h,070h,070h,0f0h	; 9b09  ......pPp....pp.
	defb 0f0h,0a0h,090h,080h,0a0h,0b0h,090h,0a0h,090h,0b0h,090h,0a0h,090h,0b0h,090h,0a0h	; 9b19  ................
	defb 090h,0b0h,090h,0a0h,090h,0b0h,090h,0a0h,090h,0b0h,090h,0a0h,090h,0b0h,090h,003h	; 9b29  ................
	defb 077h,085h,0f7h,0ffh,0ffh,0b0h,090h,003h,077h,083h,0f7h,0ffh,0ffh,000h	; 9b39  w.......w.....

; ----------------------------------------------------------------------
; DATOS rachas_9B47: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 48, ficha 0 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (46 bytes)
;   0x9b47..0x9b75  (46 bytes)
DATA_rachas_9B47:
	defb 083h,080h,0c0h,0c0h,007h,0e0h,002h,0c0h,081h,080h,003h,000h,0a0h,004h,005h,004h	; 9b47  ................
	defb 002h,002h,003h,001h,001h,012h,019h,014h,016h,009h,00dh,007h,001h,000h,001h,006h	; 9b57  ................
	defb 009h,00eh,013h,018h,014h,003h,002h,003h,004h,005h,004h,004h,005h,000h	; 9b67  ..............

; ----------------------------------------------------------------------
; DATOS rachas_9B75: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 48, ficha 0 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (7 bytes)
;   0x9b75..0x9b7c  (7 bytes)
DATA_rachas_9B75:
	defb 00bh,091h,005h,081h,020h,041h,000h	; 9b75

; ----------------------------------------------------------------------
; DATOS rachas_9B7C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 64, ficha 1 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (357 bytes)
;   0x9b7c..0x9ce1  (357 bytes)
DATA_rachas_9B7C:
	defb 0e1h,058h,03ch,07ch,07ch,0f4h,0fch,0feh,07fh,0ffh,087h,01bh,07fh,0ffh,0ffh,0c3h	; 9b7c  .X<||...........
	defb 03ch,0e7h,0cfh,0e3h,0feh,0ffh,0b1h,0efh,0c0h,0c0h,03fh,00fh,03fh,05fh,0bfh,0fdh	; 9b8c  <.........?.?_..
	defb 0feh,07fh,0e3h,080h,0bch,07fh,0ffh,0c0h,03fh,071h,0e3h,0f0h,03fh,01fh,0fbh,0ffh	; 9b9c  ........?q..?...
	defb 070h,080h,0c1h,0e1h,046h,0e7h,0c6h,0bbh,07fh,0fbh,0fch,0feh,03ch,03fh,07fh,04fh	; 9bac  p...F.......<?.O
	defb 09fh,07fh,0ffh,0ffh,0f7h,0f8h,0f0h,0c0h,03ch,0ffh,0ffh,0deh,0edh,0edh,02dh,08ch	; 9bbc  ........<.....-.
	defb 061h,0feh,0ffh,0ffh,0efh,09fh,07fh,0c1h,01eh,063h,041h,05dh,070h,06dh,079h,03ch	; 9bcc  a........cA]pmy<
	defb 03fh,0c0h,003h,0e0h,084h,0f0h,0f8h,0b8h,078h,007h,0ffh,082h,07fh,078h,003h,0fch	; 9bdc  ?.......x....x..
	defb 089h,074h,0bch,0beh,0bfh,006h,006h,0dfh,0bfh,0bfh,003h,07fh,0adh,070h,0f8h,070h	; 9bec  .t...........p.p
	defb 0fbh,0fdh,0feh,0feh,0ffh,0a1h,0f8h,0fch,0ffh,00fh,0bfh,078h,067h,0c3h,00fh,07fh	; 9bfc  ...........xg...
	defb 0ffh,0f0h,0fch,00fh,0f3h,06fh,07ch,078h,030h,0c8h,0f3h,0efh,0ffh,0fbh,03fh,01eh	; 9c0c  .....o|x0.....?.
	defb 00ch,013h,0efh,0ffh,0ffh,03fh,03eh,01fh,0ceh,006h,003h,003h,085h,04fh,00ch,03fh	; 9c1c  .....?>......O.?
	defb 0ffh,071h,003h,0e0h,08dh,07fh,05fh,03fh,013h,07fh,03fh,01fh,007h,0f8h,070h,0feh	; 9c2c  .q...._?..?...p.
	defb 0feh,0fdh,003h,0feh,0b5h,067h,0b1h,0feh,007h,01fh,030h,098h,0c3h,0e0h,01eh,0e1h	; 9c3c  .....g....0.....
	defb 0ffh,0ffh,0f7h,00fh,0fch,07fh,0bfh,07fh,07fh,0ffh,0ffh,07fh,03fh,0feh,0fdh,0fbh	; 9c4c  ............?...
	defb 0f7h,047h,0adh,007h,002h,07fh,03eh,0c3h,0ffh,0ffh,0f3h,0fch,07fh,0f2h,0c7h,03fh	; 9c5c  .G....>........?
	defb 0f0h,0fch,006h,00dh,0e1h,030h,0d0h,0ffh,001h,000h,003h,0ffh,094h,07fh,03fh,03fh	; 9c6c  .....0........??
	defb 01fh,017h,00fh,008h,004h,0e0h,080h,0feh,0f9h,0e7h,01fh,0f8h,0f0h,080h,0e0h,0f1h	; 9c7c  ................
	defb 0f1h,003h,0fbh,09bh,0f1h,007h,003h,001h,002h,002h,0b0h,002h,03eh,080h,060h,0bch	; 9c8c  ............>.`.
	defb 002h,070h,001h,01ch,03eh,01fh,00eh,00ah,012h,010h,000h,000h,00fh,007h,01fh,003h	; 9c9c  .p..>...........
	defb 03fh,003h,07fh,002h,000h,086h,0c0h,0e0h,0f0h,0f1h,0f3h,0e7h,003h,000h,082h,010h	; 9cac  ?...............
	defb 07ch,003h,0feh,095h,0fch,0f8h,0feh,0feh,0dch,068h,030h,0c0h,0bfh,0bfh,0dfh,0dfh	; 9cbc  |........h0.....
	defb 0e6h,0c0h,0fch,0c0h,079h,098h,0fch,07fh,0fdh,003h,0fah,088h,0ffh,0e0h,01fh,030h	; 9ccc  ....y..........0
	defb 0c0h,003h,03fh,0ffh,000h	; 9cdc

; ----------------------------------------------------------------------
; DATOS rachas_9CE1: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 64, ficha 1 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (263 bytes)
;   0x9ce1..0x9de8  (263 bytes)
DATA_rachas_9CE1:
	defb 00fh,091h,08bh,0f1h,0e1h,0f1h,0e1h,098h,098h,091h,091h,0b9h,0e8h,081h,004h,098h	; 9ce1  ................
	defb 002h,091h,081h,098h,006h,091h,08eh,0f1h,0e1h,0f1h,0e1h,091h,098h,098h,099h,0b9h	; 9cf1  ................
	defb 0f9h,0e8h,0e8h,098h,098h,006h,091h,083h,098h,081h,081h,003h,098h,004h,091h,083h	; 9d01  ................
	defb 098h,091h,0f1h,004h,091h,085h,081h,061h,061h,081h,098h,004h,091h,086h,081h,091h	; 9d11  .......aa.......
	defb 0f1h,091h,091h,081h,005h,091h,002h,081h,016h,091h,082h,0f9h,0a9h,006h,091h,083h	; 9d21  ................
	defb 0b9h,0f9h,0a9h,005h,091h,094h,061h,081h,098h,098h,0b9h,0a1h,0a1h,0b1h,061h,091h	; 9d31  ......a.......a.
	defb 098h,099h,0b9h,0a1h,0a1h,0b1h,0a1h,0a1h,0a9h,0a9h,004h,091h,002h,0a1h,002h,0a9h	; 9d41  ................
	defb 004h,091h,084h,081h,061h,081h,098h,003h,091h,084h,081h,0f1h,091h,081h,004h,091h	; 9d51  ....a...........
	defb 082h,081h,091h,003h,098h,002h,081h,002h,061h,084h,0f9h,0a9h,098h,098h,004h,091h	; 9d61  ........a.......
	defb 002h,081h,088h,091h,0a9h,0b1h,0bah,0a1h,0a1h,0bah,0a1h,005h,091h,082h,098h,091h	; 9d71  ................
	defb 007h,098h,003h,091h,004h,098h,083h,096h,0a9h,0a1h,005h,091h,08dh,098h,091h,081h	; 9d81  ................
	defb 091h,0a9h,0b1h,0bah,0a1h,0a1h,0feh,0f1h,0f1h,0feh,004h,098h,002h,0f1h,003h,0e1h	; 9d91  ................
	defb 085h,0e4h,0f1h,0e1h,0feh,0feh,004h,0e1h,002h,0e8h,002h,0f1h,081h,0f4h,004h,0f1h	; 9da1  ................
	defb 081h,0feh,003h,0e1h,002h,0f1h,082h,041h,0f1h,007h,041h,003h,091h,081h,081h,005h	; 9db1  .......A..A.....
	defb 041h,083h,0e1h,0f1h,0f4h,010h,0f1h,081h,0e1h,004h,0f1h,003h,0feh,005h,0e1h,081h	; 9dc1  A...............
	defb 081h,003h,091h,003h,098h,002h,081h,084h,0f1h,091h,081h,098h,004h,091h,085h,0e0h	; 9dd1  ................
	defb 0e1h,0f1h,0feh,0e8h,003h,098h,000h	; 9de1

; ----------------------------------------------------------------------
; DATOS rachas_9DE8: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 160, ficha 2 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (375 bytes)
;   0x9de8..0x9f5f  (375 bytes)
DATA_rachas_9DE8:
	defb 0a2h,017h,01fh,03fh,03fh,09fh,0cfh,0e7h,0b3h,0fah,09dh,0c9h,0e1h,001h,0e0h,0f0h	; 9de8  ...??...........
	defb 0c8h,0cah,0dbh,0dfh,0feh,0deh,0ffh,0ffh,07fh,0bfh,03fh,03fh,09fh,0dfh,00fh,0d7h	; 9df8  ..........??....
	defb 0dbh,0feh,0feh,005h,0ffh,081h,0feh,004h,07fh,09ch,03fh,037h,03fh,03bh,080h,0e0h	; 9e08  ..........?7?...
	defb 0f0h,0b0h,0b8h,0dch,0ech,0ech,0d5h,06dh,0a9h,0c1h,01ch,00fh,03fh,03fh,0ffh,07fh	; 9e18  .......m....??..
	defb 09fh,020h,09ah,0c7h,0e6h,0b3h,003h,0ffh,0bfh,0fch,000h,021h,0f6h,0eeh,0f6h,0f6h	; 9e28  . .........!....
	defb 0f2h,0f6h,0f0h,0e6h,0e9h,0c1h,01bh,05bh,0cdh,021h,078h,0dfh,01bh,001h,0f0h,0fch	; 9e38  .......[.!x.....
	defb 0feh,0beh,0beh,0deh,0efh,0edh,029h,01ch,03eh,013h,007h,005h,000h,000h,009h,033h	; 9e48  ......).>......3
	defb 062h,027h,077h,077h,01bh,03bh,0f8h,0d0h,0b0h,080h,060h,080h,000h,000h,07fh,03fh	; 9e58  b'ww......`....?
	defb 01fh,0a3h,0b0h,0c3h,0f8h,0e0h,07fh,07fh,003h,03fh,08bh,01fh,00fh,000h,03fh,01fh	; 9e68  .........?....?.
	defb 00fh,007h,010h,00fh,003h,000h,008h,0ffh,0b4h,0f0h,0eeh,0f8h,0f0h,0e7h,05fh,0fdh	; 9e78  .............._.
	defb 07fh,000h,000h,003h,00fh,01fh,03fh,07fh,07ch,0ffh,0e0h,0f8h,0e0h,080h,0efh,0f6h	; 9e88  ......?.|.......
	defb 0f6h,0f8h,0e1h,0c4h,01fh,00eh,01fh,00fh,0e3h,007h,03fh,09eh,0deh,09fh,0bfh,03fh	; 9e98  ..........?....?
	defb 07fh,030h,068h,0f0h,0fch,0f3h,0efh,0efh,0dfh,07eh,07ch,035h,02bh,003h,00bh,0b3h	; 9ea8  .0h......~|5+...
	defb 005h,0e1h,0f2h,0fbh,0fch,0a6h,06fh,077h,07fh,0feh,0fch,0f4h,0ech,0c8h,0feh,0fdh	; 9eb8  ......ow........
	defb 0fbh,026h,074h,071h,003h,001h,07fh,03fh,01fh,0f0h,0dch,0f2h,0fch,030h,07fh,03ch	; 9ec8  .&tq...?.....0.<
	defb 03fh,0feh,0deh,000h,06fh,005h,0f0h,000h,071h,0e5h,01fh,0bfh,0dfh,0f8h,0dch,0f0h	; 9ed8  ?...o...q.......
	defb 0fch,00eh,01fh,003h,000h,08eh,0bbh,044h,0ffh,07eh,0ffh,080h,0c0h,080h,000h,0feh	; 9ee8  .......D.~......
	defb 0fch,0f4h,0efh,0efh,005h,0ffh,083h,003h,01fh,07fh,004h,0ffh,0d9h,07ch,037h,001h	; 9ef8  .............|7.
	defb 0bbh,0bah,015h,0cfh,0feh,0cch,08fh,0c3h,090h,07ch,01fh,0beh,0fdh,0fbh,0efh,0efh	; 9f08  .........|......
	defb 0dfh,0dfh,09fh,03fh,01ch,000h,05eh,07fh,03fh,03eh,01fh,003h,040h,060h,09dh,0ceh	; 9f18  ...?..^.?>..@`..
	defb 0e5h,0f3h,0ffh,0feh,0f8h,0c0h,0feh,0feh,0fch,0fch,0f9h,0e3h,067h,0cdh,01fh,001h	; 9f28  ............g...
	defb 050h,05fh,06fh,07bh,037h,0bbh,00fh,00ch,000h,00ch,0e6h,0c1h,098h,02ch,0feh,0c0h	; 9f38  P_o{7........,..
	defb 003h,04eh,0cdh,09eh,01dh,00bh,03eh,0c0h,080h,0c0h,0f1h,0bfh,071h,030h,000h,000h	; 9f48  .N....>.....q0..
	defb 080h,060h,0f0h,0feh,035h,03ch,000h	; 9f58

; ----------------------------------------------------------------------
; DATOS rachas_9F5F: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 160, ficha 2 de la lista de caracteres 0x6339 (p00:4925); lo leen
;   p00:44B3 (124 bytes)
;   0x9f5f..0x9fdb  (124 bytes)
DATA_rachas_9F5F:
	defb 003h,0feh,004h,0f1h,07fh,0e1h,081h,0e1h,01fh,0feh,009h,0f1h,082h,0feh,0eeh,004h	; 9f5f  ................
	defb 0feh,007h,0e1h,002h,0feh,081h,0f1h,004h,0e1h,00bh,0f1h,081h,0feh,007h,0f1h,006h	; 9f6f  ................
	defb 0e1h,009h,0feh,006h,0e1h,002h,0feh,007h,0e1h,082h,0feh,0e1h,005h,0feh,003h,0e1h	; 9f7f  ................
	defb 081h,0feh,005h,0e1h,008h,0feh,081h,0f1h,005h,0e1h,004h,0feh,004h,0e1h,00dh,0f1h	; 9f8f  ................
	defb 003h,0feh,00ah,0e1h,084h,0feh,0f1h,0e1h,0e1h,004h,0f1h,005h,0feh,007h,0e1h,005h	; 9f9f  ................
	defb 0f1h,004h,0feh,084h,0f1h,0feh,0f1h,0f1h,003h,0e1h,084h,061h,081h,0e1h,0e1h,004h	; 9faf  ...........a....
	defb 0f1h,082h,098h,086h,006h,0e1h,002h,081h,003h,0e1h,003h,0f1h,085h,061h,0e8h,0f9h	; 9fbf  .............a..
	defb 0f9h,0f1h,003h,0e1h,004h,091h,084h,0f1h,0feh,0feh,0e1h,000h	; 9fcf  ............

; ----------------------------------------------------------------------
; DATOS rachas_9FDB: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x634C (p00:4925) (sigue en el
;   banco 13, en 0xA000); lo leen p00:44B3 (37 bytes)
;   0x9fdb..0xa000  (37 bytes)
DATA_rachas_9FDB:
	defb 006h,000h,082h,080h,0c0h,006h,000h,082h,001h,003h,003h,000h,002h,080h,004h,0c0h	; 9fdb  ................
	defb 003h,080h,004h,000h,081h,0f0h,003h,0e0h,08dh,0c0h,080h,080h,000h,006h,007h,003h	; 9feb  ................
	defb 003h,001h,000h,000h,001h	; 9ffb
