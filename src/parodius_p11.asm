; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 11 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS tabla_5FFE: 9 punteros, uno por fase (0xE241 de 1 a 9): su lista de
;   caracteres (p00:44EC: 0x5FFE + 2 x fase); lo leen p00:4891 (18 bytes)
;   0x6000..0x6012  (18 bytes)
DATA_tabla_5FFE:
	defw 0606eh,06099h,060e2h,060f5h,06132h,06157h,06049h,06049h	; 6000
	defw 06049h	; 6010  -> DATA_caracteres_6049

; ----------------------------------------------------------------------
; DATOS tabla_6010: 9 punteros, uno por fase (0xE241 de 1 a 9): su lista de
;   copias (0xF000 = 0) (p00:44EC: 0x6010 + 2 x fase); lo leen p00:48A1 (18
;   bytes)
;   0x6012..0x6024  (18 bytes)
DATA_tabla_6010:
	defw 061b9h,061ceh,061efh,061f0h,0620dh,06222h,061ach,061ach	; 6012
	defw 061ach	; 6022  -> DATA_copias_61AC

; ----------------------------------------------------------------------
; DATOS tabla_6022: 9 punteros, uno por fase (0xE241 de 1 a 9): su lista de
;   copias (0xF000 = 1) (p00:44EC: 0x6022 + 2 x fase); lo leen p00:48AB (18
;   bytes)
;   0x6024..0x6036  (18 bytes)
DATA_tabla_6022:
	defw 06254h,06265h,06282h,0628bh,0629ch,062b5h,0624bh,0624bh	; 6024
	defw 0624bh	; 6034  -> DATA_copias_624B

; ----------------------------------------------------------------------
; DATOS caracteres_6036: lista de caracteres comun a todas las fases
;   (p00:4800); lo leen p00:4800 (19 bytes)
;   0x6036..0x6049  (19 bytes)
DATA_caracteres_6036:
	defb 007h,0d4h,063h,001h,0e8h,064h,007h,0b8h,064h,01bh,09dh,065h,001h,080h,064h,026h	; 6036  ..c..d..d..e..d&
	defb 067h,065h,000h	; 6046

; ----------------------------------------------------------------------
; DATOS caracteres_6049: lista de caracteres de la fase 7 (p00:48FE); lo leen
;   p00:4891 (37 bytes)
;   0x6049..0x606e  (37 bytes)
DATA_caracteres_6049:
	defb 007h,004h,084h,062h,0f0h,084h,007h,033h,0b0h,0d2h,02fh,0b2h,007h,04ah,0b0h,0d8h	; 6049  ...b...3../..J..
	defb 03eh,0b2h,007h,04ah,0b0h,0deh,055h,0b2h,007h,0f2h,083h,054h,0e5h,084h,007h,0f2h	; 6059  >..J..U....T....
	defb 083h,060h,0e5h,084h,000h	; 6069

; ----------------------------------------------------------------------
; DATOS caracteres_606E: lista de caracteres de la fase 1 (p00:48FE); lo leen
;   p00:4891 (43 bytes)
;   0x606e..0x6099  (43 bytes)
DATA_caracteres_606E:
	defb 005h,024h,069h,050h,030h,070h,002h,0feh,06fh,044h,00ah,075h,007h,09fh,0afh,0a0h	; 606e  .$iP0p..oD.u....
	defb 0d8h,0b1h,005h,0edh,0afh,0b0h,0f6h,0b1h,007h,033h,0b0h,0d2h,02fh,0b2h,007h,04ah	; 607e  .........3../..J
	defb 0b0h,0d8h,03eh,0b2h,007h,04ah,0b0h,0deh,055h,0b2h,000h	; 608e  ..>..J..U..

; ----------------------------------------------------------------------
; DATOS caracteres_6099: lista de caracteres de la fase 2 (p00:48FE); lo leen
;   p00:4891 (73 bytes)
;   0x6099..0x60e2  (73 bytes)
DATA_caracteres_6099:
	defb 007h,03ah,075h,051h,02ah,076h,007h,0ach,075h,06dh,097h,076h,007h,0beh,075h,071h	; 6099  .:uQ*v..um.v..uq
	defb 0a9h,076h,007h,0d0h,075h,079h,0bbh,076h,007h,09fh,0afh,0a0h,0d8h,0b1h,007h,0edh	; 60a9  .v..uy.v........
	defb 0afh,0b0h,0f6h,0b1h,007h,033h,0b0h,0d2h,02fh,0b2h,007h,04ah,0b0h,0d8h,03eh,0b2h	; 60b9  .....3../..J..>.
	defb 007h,04ah,0b0h,0deh,055h,0b2h,007h,0dah,075h,044h,0c5h,076h,007h,07eh,0b0h,0f6h	; 60c9  .J..U...uD.v.~..
	defb 08fh,0b3h,007h,0b6h,0b1h,0fah,05ah,0b4h,000h	; 60d9  ......Z..

; ----------------------------------------------------------------------
; DATOS caracteres_60E2: lista de caracteres de la fase 3 (p00:48FE); lo leen
;   p00:4891 (19 bytes)
;   0x60e2..0x60f5  (19 bytes)
DATA_caracteres_60E2:
	defb 007h,0f8h,076h,050h,02ch,07bh,007h,052h,077h,066h,081h,07bh,007h,09bh,079h,07ch	; 60e2  ..vP,{.Rwf.{..y|
	defb 0e9h,07ch,000h	; 60f2

; ----------------------------------------------------------------------
; DATOS caracteres_60F5: lista de caracteres de la fase 4 (p00:48FE); lo leen
;   p00:4891 (61 bytes)
;   0x60f5..0x6132  (61 bytes)
DATA_caracteres_60F5:
	defb 007h,0b6h,07dh,044h,0afh,07eh,007h,0c9h,07dh,053h,0c2h,07eh,007h,0f3h,07dh,060h	; 60f5  ..}D.~..}S.~..}`
	defb 0ech,07eh,007h,075h,07eh,084h,068h,07fh,007h,06ch,0b2h,047h,016h,0b3h,007h,0a4h	; 6105  .~.u~.h..l.G....
	defb 0b2h,0b0h,033h,0b3h,007h,09fh,0afh,0a0h,0d8h,0b1h,007h,033h,0b0h,0d2h,02fh,0b2h	; 6115  ..3........3../.
	defb 007h,04ah,0b0h,0d8h,03eh,0b2h,007h,04ah,0b0h,0deh,055h,0b2h,000h	; 6125  .J..>..J..U..

; ----------------------------------------------------------------------
; DATOS caracteres_6132: lista de caracteres de la fase 5 (p00:48FE); lo leen
;   p00:4891 (37 bytes)
;   0x6132..0x6157  (37 bytes)
DATA_caracteres_6132:
	defb 007h,08ch,07fh,050h,0a7h,080h,007h,0cch,07fh,070h,0d5h,080h,007h,0a0h,0b0h,060h	; 6132  ...P.....p.....`
	defb 0b1h,0b3h,007h,0c2h,0b0h,092h,0c7h,0b3h,007h,024h,0b1h,0beh,0fch,0b3h,007h,09fh	; 6142  .........$......
	defb 0afh,0a0h,0d8h,0b1h,000h	; 6152

; ----------------------------------------------------------------------
; DATOS caracteres_6157: lista de caracteres de la fase 6 (p00:48FE); lo leen
;   p00:4891 (85 bytes)
;   0x6157..0x61ac  (85 bytes)
DATA_caracteres_6157:
	defb 007h,067h,081h,046h,0bch,082h,007h,081h,081h,04dh,0ceh,082h,007h,081h,081h,04eh	; 6157  .g.F.....M.....N
	defb 0ceh,082h,007h,081h,081h,04fh,0ceh,082h,007h,08bh,081h,050h,0d8h,082h,007h,0f0h	; 6167  .....O.....P....
	defb 081h,06eh,042h,083h,007h,03ah,082h,078h,07bh,083h,007h,0afh,0b4h,044h,0fbh,0b4h	; 6177  .nB..:.x{....D..
	defb 007h,095h,0b4h,0a8h,0e1h,0b4h,007h,073h,0b4h,0a0h,0c1h,0b4h,007h,0edh,0afh,0b0h	; 6187  .......s........
	defb 0f6h,0b1h,007h,033h,0b0h,0d2h,02fh,0b2h,007h,04ah,0b0h,0d8h,03eh,0b2h,007h,04ah	; 6197  ...3../..J..>..J
	defb 0b0h,0deh,055h,0b2h,000h	; 61a7

; ----------------------------------------------------------------------
; DATOS copias_61AC: lista de copias (0xF000 = 0) de la fase 7 (p00:48B7); lo
;   leen p00:48A1 (13 bytes)
;   0x61ac..0x61b9  (13 bytes)
DATA_copias_61AC:
	defb 0d2h,0d5h,03fh,003h,0d8h,0dbh,03fh,003h,0deh,0e1h,03fh,003h,000h	; 61ac  ..?...?...?..

; ----------------------------------------------------------------------
; DATOS copias_61B9: lista de copias (0xF000 = 0) de la fase 1 (p00:48B7); lo
;   leen p00:48A1 (21 bytes)
;   0x61b9..0x61ce  (21 bytes)
DATA_copias_61B9:
	defb 0a4h,0aah,03fh,006h,0b0h,0b9h,02dh,008h,0d2h,0d5h,03fh,003h,0d8h,0dbh,03fh,003h	; 61b9  ..?...-...?...?.
	defb 0deh,0e1h,03fh,003h,000h	; 61c9

; ----------------------------------------------------------------------
; DATOS copias_61CE: lista de copias (0xF000 = 0) de la fase 2 (p00:48B7); lo
;   leen p00:48A1 (33 bytes)
;   0x61ce..0x61ef  (33 bytes)
DATA_copias_61CE:
	defb 06dh,06fh,039h,002h,071h,073h,039h,002h,079h,07ah,039h,001h,0a4h,0aah,03fh,006h	; 61ce  mo9.qs9.yz9...?.
	defb 0b0h,0b9h,03fh,008h,0d2h,0d5h,03fh,003h,0d8h,0dbh,03fh,003h,0deh,0e1h,03fh,003h	; 61de  ..?...?...?...?.
	defb 000h	; 61ee

; ----------------------------------------------------------------------
; DATOS copias_61EF: lista de copias (0xF000 = 0) de la fase 3 (p00:48B7); lo
;   leen p00:48A1 (1 bytes)
;   0x61ef..0x61f0  (1 bytes)
DATA_copias_61EF:
	defb 000h	; 61ef

; ----------------------------------------------------------------------
; DATOS copias_61F0: lista de copias (0xF000 = 0) de la fase 4 (p00:48B7); lo
;   leen p00:48A1 (29 bytes)
;   0x61f0..0x620d  (29 bytes)
DATA_copias_61F0:
	defb 060h,070h,03fh,002h,084h,08bh,03fh,002h,047h,04fh,03fh,003h,0a4h,0aah,03fh,006h	; 61f0  `p?...?.GO?...?.
	defb 0d2h,0d5h,03fh,003h,0d8h,0dbh,03fh,003h,0deh,0e1h,03fh,003h,000h	; 6200  ..?...?...?..

; ----------------------------------------------------------------------
; DATOS copias_620D: lista de copias (0xF000 = 0) de la fase 5 (p00:48B7); lo
;   leen p00:48A1 (21 bytes)
;   0x620d..0x6222  (21 bytes)
DATA_copias_620D:
	defb 050h,058h,03fh,006h,084h,08bh,03fh,007h,062h,064h,03fh,002h,092h,0b0h,03fh,00ch	; 620d  PX?...?.bd?...?.
	defb 0a4h,0aah,03fh,006h,000h	; 621d

; ----------------------------------------------------------------------
; DATOS copias_6222: lista de copias (0xF000 = 0) de la fase 6 (p00:48B7); lo
;   leen p00:48A1 (41 bytes)
;   0x6222..0x624b  (41 bytes)
DATA_copias_6222:
	defb 047h,049h,03fh,001h,056h,05dh,03fh,005h,076h,077h,03fh,001h,0a0h,0a4h,03fh,004h	; 6222  GI?.V]?.vw?...?.
	defb 0aah,0abh,03fh,001h,0a8h,0ach,03fh,002h,0d2h,0d5h,03fh,003h,0d8h,0dbh,03fh,003h	; 6232  ..?...?...?...?.
	defb 0deh,0e1h,03fh,003h,0b0h,0b9h,03fh,008h,000h	; 6242  ..?...?..

; ----------------------------------------------------------------------
; DATOS copias_624B: lista de copias (0xF000 = 1) de la fase 7 (p00:48B7); lo
;   leen p00:48AB (9 bytes)
;   0x624b..0x6254  (9 bytes)
DATA_copias_624B:
	defb 0d2h,0e4h,03fh,012h,076h,080h,03fh,00ah,000h	; 624b  ..?.v.?..

; ----------------------------------------------------------------------
; DATOS copias_6254: lista de copias (0xF000 = 1) de la fase 1 (p00:48B7); lo
;   leen p00:48AB (17 bytes)
;   0x6254..0x6265  (17 bytes)
DATA_copias_6254:
	defb 05eh,06eh,02dh,010h,044h,04ah,012h,010h,0b0h,0c1h,03fh,011h,0d2h,0e4h,03fh,012h	; 6254  ^n-.DJ....?...?.
	defb 000h	; 6264

; ----------------------------------------------------------------------
; DATOS copias_6265: lista de copias (0xF000 = 1) de la fase 2 (p00:48B7); lo
;   leen p00:48AB (29 bytes)
;   0x6265..0x6282  (29 bytes)
DATA_copias_6265:
	defb 051h,05fh,03fh,00eh,071h,075h,03fh,002h,073h,077h,03fh,002h,079h,07bh,03fh,001h	; 6265  Q_?.qu?.sw?.y{?.
	defb 07ah,07ch,03fh,001h,0b0h,0c1h,03fh,011h,0d2h,0e4h,03fh,012h,000h	; 6275  z|?...?...?..

; ----------------------------------------------------------------------
; DATOS copias_6282: lista de copias (0xF000 = 1) de la fase 3 (p00:48B7); lo
;   leen p00:48AB (9 bytes)
;   0x6282..0x628b  (9 bytes)
DATA_copias_6282:
	defb 050h,05bh,03fh,00bh,07ch,0b0h,03fh,034h,000h	; 6282  P[?.|.?4.

; ----------------------------------------------------------------------
; DATOS copias_628B: lista de copias (0xF000 = 1) de la fase 4 (p00:48B7); lo
;   leen p00:48AB (17 bytes)
;   0x628b..0x629c  (17 bytes)
DATA_copias_628B:
	defb 054h,058h,03fh,004h,060h,072h,03fh,012h,084h,08dh,03fh,009h,0d2h,0e4h,03fh,012h	; 628b  TX?.`r?...?...?.
	defb 000h	; 629b

; ----------------------------------------------------------------------
; DATOS copias_629C: lista de copias (0xF000 = 1) de la fase 5 (p00:48B7); lo
;   leen p00:48AB (25 bytes)
;   0x629c..0x62b5  (25 bytes)
DATA_copias_629C:
	defb 050h,050h,024h,006h,058h,058h,024h,006h,070h,070h,024h,022h,060h,068h,03fh,006h	; 629c  PP$.XX$.pp$"`h?.
	defb 092h,0d2h,03fh,00ch,0b0h,0e0h,03fh,020h,000h	; 62ac  ..?...? .

; ----------------------------------------------------------------------
; DATOS copias_62B5: lista de copias (0xF000 = 1) de la fase 6 (p00:48B7); lo
;   leen p00:48AB (21 bytes)
;   0x62b5..0x62ca  (21 bytes)
DATA_copias_62B5:
	defb 056h,062h,03fh,00ch,076h,088h,03fh,012h,0aah,0aeh,03fh,002h,0b0h,0c1h,03fh,011h	; 62b5  Vb?.v.?...?...?.
	defb 0d2h,0e4h,03fh,012h,000h	; 62c5

; ----------------------------------------------------------------------
; DATOS trio_62CA: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 1 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62ca..0x62d0  (6 bytes)
DATA_trio_62CA:
	defw 062fah,0637fh,063aeh	; 62ca  -> DATA_caracteres_62FA DATA_copias_637F DATA_copias_63AE

; ----------------------------------------------------------------------
; DATOS trio_62D0: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 2 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62d0..0x62d6  (6 bytes)
DATA_trio_62D0:
	defw 06301h,06380h,063afh	; 62d0  -> DATA_caracteres_6301 DATA_copias_6380 DATA_copias_63AF

; ----------------------------------------------------------------------
; DATOS trio_62D6: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 3 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62d6..0x62dc  (6 bytes)
DATA_trio_62D6:
	defw 06301h,06380h,063afh	; 62d6  -> DATA_caracteres_6301 DATA_copias_6380 DATA_copias_63AF

; ----------------------------------------------------------------------
; DATOS trio_62DC: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 4 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62dc..0x62e2  (6 bytes)
DATA_trio_62DC:
	defw 06332h,06391h,063bch	; 62dc  -> DATA_caracteres_6332 DATA_copias_6391 DATA_copias_63BC

; ----------------------------------------------------------------------
; DATOS trio_62E2: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 5 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62e2..0x62e8  (6 bytes)
DATA_trio_62E2:
	defw 06339h,06392h,063bch	; 62e2  -> DATA_caracteres_6339 DATA_copias_6392 DATA_copias_63BC

; ----------------------------------------------------------------------
; DATOS trio_62E8: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 6 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62e8..0x62ee  (6 bytes)
DATA_trio_62E8:
	defw 0634ch,0639fh,063bdh	; 62e8  -> DATA_caracteres_634C DATA_copias_639F DATA_copias_63BD

; ----------------------------------------------------------------------
; DATOS trio_62EE: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), de 0xE340 = 7 (p00:4483: 0x62C4 + 6 x n); lo leen p00:4483 (6
;   bytes)
;   0x62ee..0x62f4  (6 bytes)
DATA_trio_62EE:
	defw 0635fh,063a4h,063cah	; 62ee  -> DATA_caracteres_635F DATA_copias_63A4 DATA_copias_63CA

; ----------------------------------------------------------------------
; DATOS trio_62F4: tres punteros: lista de caracteres y dos de copias
;   (p00:44AB), la que pone p00:445B; lo leen p00:445B (6 bytes)
;   0x62f4..0x62fa  (6 bytes)
DATA_trio_62F4:
	defw 06366h,063a5h,063cbh	; 62f4  -> DATA_caracteres_6366 DATA_copias_63A5 DATA_copias_63CB

; ----------------------------------------------------------------------
; DATOS caracteres_62FA: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62CA; lo leen p00:44B3 (7 bytes)
;   0x62fa..0x6301  (7 bytes)
DATA_caracteres_62FA:
	defb 007h,034h,08fh,051h,0ddh,092h,000h	; 62fa

; ----------------------------------------------------------------------
; DATOS caracteres_6301: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62D0; lo leen p00:44B3 (49 bytes)
;   0x6301..0x6332  (49 bytes)
DATA_caracteres_6301:
	defb 003h,052h,094h,051h,0c2h,095h,003h,042h,095h,074h,07ch,096h,003h,04ch,095h,076h	; 6301  .R.Q...B.t|..L.v
	defb 086h,096h,003h,056h,095h,079h,08fh,096h,007h,081h,095h,085h,0b0h,096h,007h,090h	; 6311  ...V.y..........
	defb 095h,08bh,0b3h,096h,007h,093h,095h,08dh,0b6h,096h,007h,0a0h,095h,08fh,0b9h,096h	; 6321  ................
	defb 000h	; 6331

; ----------------------------------------------------------------------
; DATOS caracteres_6332: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62DC; lo leen p00:44B3 (7 bytes)
;   0x6332..0x6339  (7 bytes)
DATA_caracteres_6332:
	defb 007h,0bch,096h,050h,0d9h,099h,000h	; 6332

; ----------------------------------------------------------------------
; DATOS caracteres_6339: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62E2; lo leen p00:44B3 (19 bytes)
;   0x6339..0x634c  (19 bytes)
DATA_caracteres_6339:
	defb 006h,047h,09bh,030h,075h,09bh,006h,07ch,09bh,040h,0e1h,09ch,007h,0e8h,09dh,0a0h	; 6339  .G.0u..|.@......
	defb 05fh,09fh,000h	; 6349

; ----------------------------------------------------------------------
; DATOS caracteres_634C: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62E8; lo leen p00:44B3 (19 bytes)
;   0x634c..0x635f  (19 bytes)
DATA_caracteres_634C:
	defb 007h,0dbh,09fh,050h,0d6h,0a1h,007h,017h,0a0h,060h,0eeh,0a1h,007h,0cdh,0a1h,09ah	; 634c  ...P.....`......
	defb 0c9h,0a2h,000h	; 635c

; ----------------------------------------------------------------------
; DATOS caracteres_635F: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62EE; lo leen p00:44B3 (7 bytes)
;   0x635f..0x6366  (7 bytes)
DATA_caracteres_635F:
	defb 007h,0d0h,0a2h,050h,04dh,0a7h,000h	; 635f

; ----------------------------------------------------------------------
; DATOS caracteres_6366: lista de caracteres (p00:44B3 -> 48FE) del trio
;   0x62F4; lo leen p00:44B3 (25 bytes)
;   0x6366..0x637f  (25 bytes)
DATA_caracteres_6366:
	defb 004h,052h,094h,051h,0c2h,095h,004h,042h,095h,074h,07ch,096h,004h,04ch,095h,076h	; 6366  .R.Q...B.t|..L.v
	defb 086h,096h,004h,056h,095h,079h,08fh,096h,000h	; 6376  ...V.y...

; ----------------------------------------------------------------------
; DATOS copias_637F: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62CA;
;   lo leen p00:44C3 (1 bytes)
;   0x637f..0x6380  (1 bytes)
DATA_copias_637F:
	defb 000h	; 637f

; ----------------------------------------------------------------------
; DATOS copias_6380: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62D0;
;   lo leen p00:44C3 (17 bytes)
;   0x6380..0x6391  (17 bytes)
DATA_copias_6380:
	defb 074h,075h,01bh,001h,076h,077h,01bh,001h,085h,087h,036h,001h,08bh,08ch,036h,001h	; 6380  tu..vw....6...6.
	defb 000h	; 6390

; ----------------------------------------------------------------------
; DATOS copias_6391: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62DC;
;   lo leen p00:44C3 (1 bytes)
;   0x6391..0x6392  (1 bytes)
DATA_copias_6391:
	defb 000h	; 6391

; ----------------------------------------------------------------------
; DATOS copias_6392: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62E2;
;   lo leen p00:44C3 (13 bytes)
;   0x6392..0x639f  (13 bytes)
DATA_copias_6392:
	defb 030h,036h,036h,006h,040h,06dh,036h,02dh,0a0h,0d0h,03fh,030h,000h	; 6392  066.@m6-..?0.

; ----------------------------------------------------------------------
; DATOS copias_639F: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62E8;
;   lo leen p00:44C3 (5 bytes)
;   0x639f..0x63a4  (5 bytes)
DATA_copias_639F:
	defb 06bh,0abh,03fh,002h,000h	; 639f

; ----------------------------------------------------------------------
; DATOS copias_63A4: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62EE;
;   lo leen p00:44C3 (1 bytes)
;   0x63a4..0x63a5  (1 bytes)
DATA_copias_63A4:
	defb 000h	; 63a4

; ----------------------------------------------------------------------
; DATOS copias_63A5: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62F4;
;   lo leen p00:44C3 (9 bytes)
;   0x63a5..0x63ae  (9 bytes)
DATA_copias_63A5:
	defb 074h,075h,024h,001h,076h,077h,024h,001h,000h	; 63a5  tu$.vw$..

; ----------------------------------------------------------------------
; DATOS copias_63AE: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62CA;
;   lo leen p00:44C3 (1 bytes)
;   0x63ae..0x63af  (1 bytes)
DATA_copias_63AE:
	defb 000h	; 63ae

; ----------------------------------------------------------------------
; DATOS copias_63AF: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62D0;
;   lo leen p00:44C3 (13 bytes)
;   0x63af..0x63bc  (13 bytes)
DATA_copias_63AF:
	defb 076h,078h,01bh,001h,079h,07fh,01bh,006h,085h,088h,03fh,003h,000h	; 63af  vx..y.....?..

; ----------------------------------------------------------------------
; DATOS copias_63BC: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62DC;
;   lo leen p00:44C3 (1 bytes)
;   0x63bc..0x63bd  (1 bytes)
DATA_copias_63BC:
	defb 000h	; 63bc

; ----------------------------------------------------------------------
; DATOS copias_63BD: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62E8;
;   lo leen p00:44C3 (13 bytes)
;   0x63bd..0x63ca  (13 bytes)
DATA_copias_63BD:
	defb 050h,05ah,03fh,002h,060h,0a0h,03fh,00bh,09ah,09ch,03fh,001h,000h	; 63bd  PZ?.`.?...?..

; ----------------------------------------------------------------------
; DATOS copias_63CA: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62EE;
;   lo leen p00:44C3 (1 bytes)
;   0x63ca..0x63cb  (1 bytes)
DATA_copias_63CA:
	defb 000h	; 63ca

; ----------------------------------------------------------------------
; DATOS copias_63CB: lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x62F4;
;   lo leen p00:44C3 (9 bytes)
;   0x63cb..0x63d4  (9 bytes)
DATA_copias_63CB:
	defb 076h,078h,024h,001h,079h,07fh,024h,006h,000h	; 63cb  vx$.y.$..

; ----------------------------------------------------------------------
; DATOS rachas_63D4: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (172 bytes)
;   0x63d4..0x6480  (172 bytes)
DATA_rachas_63D4:
	defb 005h,000h,08ch,060h,0f0h,0feh,079h,033h,003h,003h,001h,000h,000h,001h,001h,003h	; 63d4  ...`..y3........
	defb 003h,081h,001h,003h,000h,088h,080h,0c0h,0c0h,0c4h,080h,0e0h,0f0h,0fah,006h,000h	; 63e4  ................
	defb 002h,060h,09bh,06fh,09fh,0eeh,0ceh,0d1h,01dh,01fh,07eh,060h,0f0h,0f0h,060h,000h	; 63f4  .`.o......~`..`.
	defb 003h,003h,007h,003h,007h,007h,0bfh,07fh,019h,03ch,03bh,010h,03bh,017h,003h,007h	; 6404  .........<......
	defb 09eh,033h,078h,040h,030h,030h,000h,00ch,08eh,0cfh,0e3h,000h,003h,063h,0f0h,0d0h	; 6414  .3x@00.......c..
	defb 0c0h,0f0h,0f8h,060h,0f0h,0f0h,060h,000h,000h,0e3h,0f7h,00fh,00fh,0c7h,0e0h,003h	; 6424  ...`..`.........
	defb 0f0h,0abh,0e0h,0ceh,0c4h,0c0h,0cch,09eh,01eh,00ch,000h,03eh,07eh,0fch,0f4h,0eeh	; 6434  ...........>~...
	defb 0c4h,000h,000h,0f8h,0f0h,0f6h,0efh,0cfh,006h,080h,080h,01fh,01fh,03fh,03fh,01fh	; 6444  .............??.
	defb 01fh,00dh,001h,007h,007h,00fh,00fh,007h,003h,007h,00fh,01fh,03fh,003h,07eh,09bh	; 6454  ............?.~.
	defb 03eh,00ch,03ch,08bh,0d3h,0d3h,056h,063h,0c1h,03ch,09dh,01dh,03fh,03fh,00eh,03eh	; 6464  >.<...Vc.<..??.>
	defb 040h,03ah,01eh,010h,076h,07fh,07eh,0f6h,07fh,039h,03eh,000h	; 6474  @:..v.~..9>.

; ----------------------------------------------------------------------
; DATOS rachas_6480: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 38, ficha 2 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (56 bytes)
;   0x6480..0x64b8  (56 bytes)
DATA_rachas_6480:
	defb 081h,0ffh,006h,07fh,002h,000h,006h,0fch,082h,000h,0ffh,006h,07fh,002h,000h,006h	; 6480  ................
	defb 0fch,002h,0ffh,081h,07fh,004h,040h,084h,07fh,000h,000h,0fch,004h,004h,084h,0fch	; 6490  ......@.........
	defb 0ffh,0ffh,07fh,004h,040h,084h,07fh,000h,000h,0fch,004h,004h,08ah,0fch,0ffh,0ffh	; 64a0  ....@...........
	defb 008h,008h,01ch,008h,02ah,07fh,000h,000h	; 64b0  ....*...

; ----------------------------------------------------------------------
; DATOS rachas_64B8: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 27, ficha 1 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (48 bytes)
;   0x64b8..0x64e8  (48 bytes)
DATA_rachas_64B8:
	defb 002h,066h,008h,000h,002h,066h,008h,000h,002h,066h,008h,000h,002h,066h,08ah,034h	; 64b8  .f...f...f...f.4
	defb 018h,02ch,018h,034h,018h,02ch,018h,0ffh,0ffh,008h,000h,002h,0ffh,008h,000h,002h	; 64c8  .,.4.,..........
	defb 0ffh,008h,000h,002h,0ffh,002h,000h,081h,001h,008h,000h,081h,001h,004h,000h,000h	; 64d8  ................

; ----------------------------------------------------------------------
; DATOS rachas_64E8: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 1, ficha 0 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (127 bytes)
;   0x64e8..0x6567  (127 bytes)
DATA_rachas_64E8:
	defb 007h,0f1h,002h,0a1h,013h,091h,083h,0a1h,091h,0a1h,008h,0f1h,003h,0a1h,002h,0f9h	; 64e8  ................
	defb 004h,0a9h,086h,0a1h,0f1h,0a1h,091h,091h,0f1h,004h,091h,002h,0f1h,081h,0a1h,003h	; 64f8  ................
	defb 0f9h,002h,0a1h,005h,091h,003h,0a1h,085h,091h,0a1h,0a1h,091h,091h,003h,0f1h,003h	; 6508  ................
	defb 0a1h,003h,091h,084h,0a1h,0f1h,0a1h,091h,003h,0a1h,002h,0f1h,002h,091h,002h,0f1h	; 6518  ................
	defb 002h,0a1h,08bh,091h,0f1h,0a1h,091h,0f1h,0a1h,0a1h,091h,091h,0f9h,0f9h,003h,0a1h	; 6528  ................
	defb 003h,091h,003h,0f1h,081h,0a1h,003h,091h,086h,0f1h,0a1h,0f1h,0f1h,0a1h,0a1h,004h	; 6538  ................
	defb 091h,002h,0f1h,003h,0a1h,002h,091h,005h,0f9h,002h,0a9h,084h,091h,0f9h,0f9h,0fah	; 6548  ................
	defb 004h,0a9h,005h,0fah,082h,0a9h,0f9h,006h,0fah,084h,0a9h,091h,0a9h,0fah,000h	; 6558  ...............

; ----------------------------------------------------------------------
; DATOS rachas_6567: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 38, ficha 2 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (54 bytes)
;   0x6567..0x659d  (54 bytes)
DATA_rachas_6567:
	defb 082h,000h,070h,004h,040h,004h,070h,004h,040h,002h,070h,082h,000h,0f0h,004h,0a0h	; 6567  ..p.@.p.@.p.....
	defb 004h,0f0h,004h,0a0h,084h,0f0h,000h,000h,090h,004h,060h,004h,090h,004h,060h,084h	; 6577  ..........`...`.
	defb 090h,000h,000h,0f0h,004h,0a0h,004h,0f0h,004h,0a0h,08ah,0f0h,000h,000h,050h,0e0h	; 6587  ..............P.
	defb 0e0h,030h,070h,050h,0f0h,000h	; 6597

; ----------------------------------------------------------------------
; DATOS rachas_659D: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 27, ficha 1 de la lista de caracteres 0x6036 (p00:4925); lo leen
;   p00:4800 (46 bytes)
;   0x659d..0x65cb  (46 bytes)
DATA_rachas_659D:
	defb 082h,030h,070h,008h,000h,082h,030h,070h,008h,000h,082h,030h,070h,008h,000h,08ch	; 659d  .0p...0p...0p...
	defb 030h,070h,070h,0f0h,070h,0f0h,070h,0f0h,070h,0f0h,070h,050h,008h,000h,082h,070h	; 65ad  0pp.p.p.p.pP...p
	defb 050h,008h,000h,082h,070h,050h,008h,000h,082h,070h,050h,010h,0f0h,000h	; 65bd  P...pP...pP...

; ----------------------------------------------------------------------
; DATOS personaje_65CB: 6 punteros del personaje 0 (0xE24E): rachas a los tres
;   tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez en
;   0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B); lo leen
;   p00:480F (12 bytes)
;   0x65cb..0x65d7  (12 bytes)
DATA_personaje_65CB:
	defw 0666ch,06809h,06823h,0683dh,06857h,06871h	; 65cb

; ----------------------------------------------------------------------
; DATOS personaje_65D7: 6 punteros del personaje 1 (0xE24E): rachas a los tres
;   tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez en
;   0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B); lo leen
;   p00:480F (12 bytes)
;   0x65d7..0x65e3  (12 bytes)
DATA_personaje_65D7:
	defw 06629h,066ffh,06718h,06731h,0674ah,06763h	; 65d7

; ----------------------------------------------------------------------
; DATOS personaje_65E3: 6 punteros del personaje 2 (0xE24E): rachas a los tres
;   tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez en
;   0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B); lo leen
;   p00:480F (12 bytes)
;   0x65e3..0x65ef  (12 bytes)
DATA_personaje_65E3:
	defw 0664ah,06778h,06796h,067b6h,067d4h,067f2h	; 65e3

; ----------------------------------------------------------------------
; DATOS personaje_65EF: 6 punteros del personaje 3 (0xE24E): rachas a los tres
;   tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez en
;   0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B); lo leen
;   p00:480F (12 bytes)
;   0x65ef..0x65fb  (12 bytes)
DATA_personaje_65EF:
	defw 06607h,066b0h,066c0h,066d0h,066e0h,066f0h	; 65ef

; ----------------------------------------------------------------------
; DATOS personaje_65FB: 6 punteros del personaje 4 (0xE24E): rachas a los tres
;   tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez en
;   0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B); lo leen
;   p00:480F (12 bytes)
;   0x65fb..0x6607  (12 bytes)
DATA_personaje_65FB:
	defw 0668eh,06881h,068a3h,068c5h,068e7h,06909h	; 65fb

; ----------------------------------------------------------------------
; DATOS rachas_6607: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   0 del personaje 3; lo leen p00:4820 (34 bytes)
;   0x6607..0x6629  (34 bytes)
DATA_rachas_6607:
	defb 0a0h,07fh,03fh,03fh,036h,037h,038h,037h,030h,0ffh,0ffh,003h,093h,0f3h,023h,0f3h	; 6607  ..??67870.....#.
	defb 013h,03bh,03bh,030h,02fh,030h,03fh,07fh,0ffh,023h,0f3h,00bh,0f3h,00bh,003h,003h	; 6617  ...0/0?..#......
	defb 001h,000h	; 6627

; ----------------------------------------------------------------------
; DATOS rachas_6629: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   0 del personaje 1; lo leen p00:4820 (33 bytes)
;   0x6629..0x664a  (33 bytes)
DATA_rachas_6629:
	defb 003h,000h,09dh,006h,00fh,007h,00fh,006h,000h,000h,018h,070h,0fch,038h,0ceh,0f4h	; 6629  ...........p.8..
	defb 019h,03fh,07fh,0ffh,0feh,003h,03fh,000h,07ah,0b8h,08dh,0b7h,09ah,06bh,0b9h,000h	; 6639  .?....?.z....k..
	defb 000h	; 6649

; ----------------------------------------------------------------------
; DATOS rachas_664A: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   0 del personaje 2; lo leen p00:4820 (34 bytes)
;   0x664a..0x666c  (34 bytes)
DATA_rachas_664A:
	defb 0a0h,000h,004h,020h,011h,003h,047h,00eh,01fh,080h,000h,0f0h,0f8h,0dch,0bch,05ch	; 664a  ... ..G........\
	defb 03dh,0bch,03eh,039h,03bh,01fh,00fh,000h,001h,0f8h,0f0h,0e2h,0c0h,088h,004h,020h	; 665a  =.>9...........
	defb 000h,000h	; 666a

; ----------------------------------------------------------------------
; DATOS rachas_666C: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   0 del personaje 0; lo leen p00:4820 (34 bytes)
;   0x666c..0x668e  (34 bytes)
DATA_rachas_666C:
	defb 0a0h,00fh,01dh,00fh,010h,03fh,03ch,038h,03eh,0f0h,008h,0f0h,008h,0fch,01ch,09ch	; 666c  .....?<8>.......
	defb 01ch,038h,03fh,038h,03fh,03fh,038h,01fh,00fh,03ch,0fch,01ch,09ch,09ch,01ch,0f8h	; 667c  .8?8??8..<......
	defb 0f0h,000h	; 668c

; ----------------------------------------------------------------------
; DATOS rachas_668E: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   0 del personaje 4; lo leen p00:4820 (34 bytes)
;   0x668e..0x66b0  (34 bytes)
DATA_rachas_668E:
	defb 0a0h,000h,080h,060h,077h,038h,010h,023h,0a7h,000h,001h,006h,0eeh,01ch,008h,0c4h	; 668e  ...`w8.#........
	defb 0e5h,0a7h,023h,010h,038h,077h,060h,080h,000h,0e5h,0c4h,008h,01ch,0eeh,006h,001h	; 669e  ..#.8w`.........
	defb 000h,000h	; 66ae

; ----------------------------------------------------------------------
; DATOS rachas_66B0: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   1 del personaje 3; lo leen p00:4820 (16 bytes)
;   0x66b0..0x66c0  (16 bytes)
DATA_rachas_66B0:
	defb 002h,0f6h,006h,096h,008h,0f9h,006h,096h,082h,086h,088h,006h,0f9h,002h,0f8h,000h	; 66b0  ................

; ----------------------------------------------------------------------
; DATOS rachas_66C0: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   2 del personaje 3; lo leen p00:4820 (16 bytes)
;   0x66c0..0x66d0  (16 bytes)
DATA_rachas_66C0:
	defb 002h,0f8h,006h,0a8h,008h,0fah,006h,0a8h,082h,098h,099h,006h,0fah,002h,0f9h,000h	; 66c0  ................

; ----------------------------------------------------------------------
; DATOS rachas_66D0: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   3 del personaje 3; lo leen p00:4820 (16 bytes)
;   0x66d0..0x66e0  (16 bytes)
DATA_rachas_66D0:
	defb 002h,0fch,006h,0c3h,008h,0f3h,006h,0c3h,082h,0c2h,022h,006h,0f3h,002h,0f2h,000h	; 66d0  ..........".....

; ----------------------------------------------------------------------
; DATOS rachas_66E0: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   4 del personaje 3; lo leen p00:4820 (16 bytes)
;   0x66e0..0x66f0  (16 bytes)
DATA_rachas_66E0:
	defb 002h,0f4h,006h,074h,008h,0f7h,006h,074h,082h,054h,055h,006h,0f7h,002h,0f5h,000h	; 66e0  ...t...t.TU.....

; ----------------------------------------------------------------------
; DATOS rachas_66F0: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   5 del personaje 3; lo leen p00:4820 (15 bytes)
;   0x66f0..0x66ff  (15 bytes)
DATA_rachas_66F0:
	defb 002h,0f0h,006h,0e0h,008h,0feh,006h,0e0h,002h,000h,006h,0feh,002h,0f0h,000h	; 66f0  ...............

; ----------------------------------------------------------------------
; DATOS rachas_66FF: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   1 del personaje 1; lo leen p00:4820 (25 bytes)
;   0x66ff..0x6718  (25 bytes)
DATA_rachas_66FF:
	defb 007h,0f0h,081h,0e0h,004h,090h,002h,080h,081h,090h,003h,080h,089h,060h,066h,076h	; 66ff  .............`fv
	defb 070h,040h,040h,080h,080h,090h,005h,060h,000h	; 670f  p@@....`.

; ----------------------------------------------------------------------
; DATOS rachas_6718: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   2 del personaje 1; lo leen p00:4820 (25 bytes)
;   0x6718..0x6731  (25 bytes)
DATA_rachas_6718:
	defb 007h,0f0h,081h,0e0h,004h,0b0h,002h,0a0h,081h,0b0h,003h,0a0h,089h,090h,099h,097h	; 6718  ................
	defb 070h,040h,040h,0a0h,0a0h,0b0h,005h,090h,000h	; 6728  p@@......

; ----------------------------------------------------------------------
; DATOS rachas_6731: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   3 del personaje 1; lo leen p00:4820 (25 bytes)
;   0x6731..0x674a  (25 bytes)
DATA_rachas_6731:
	defb 007h,0f0h,081h,0e0h,004h,030h,002h,020h,081h,030h,003h,020h,089h,0c0h,0cch,0c7h	; 6731  .....0. .0. ....
	defb 070h,040h,040h,020h,020h,030h,005h,0c0h,000h	; 6741  p@@  0...

; ----------------------------------------------------------------------
; DATOS rachas_674A: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   4 del personaje 1; lo leen p00:4820 (25 bytes)
;   0x674a..0x6763  (25 bytes)
DATA_rachas_674A:
	defb 007h,0f0h,081h,0e0h,004h,070h,002h,050h,081h,070h,003h,050h,089h,040h,044h,074h	; 674a  .....p.P.p.P.@Dt
	defb 070h,040h,040h,050h,050h,070h,005h,040h,000h	; 675a  p@@PPp.@.

; ----------------------------------------------------------------------
; DATOS rachas_6763: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   5 del personaje 1; lo leen p00:4820 (21 bytes)
;   0x6763..0x6778  (21 bytes)
DATA_rachas_6763:
	defb 00ch,0f0h,002h,0e0h,089h,0f0h,0e0h,0f0h,0f0h,0e0h,0eeh,0e7h,070h,040h,003h,0e0h	; 6763  ............p@..
	defb 081h,0f0h,005h,0e0h,000h	; 6773

; ----------------------------------------------------------------------
; DATOS rachas_6778: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   1 del personaje 2; lo leen p00:4820 (30 bytes)
;   0x6778..0x6796  (30 bytes)
DATA_rachas_6778:
	defb 005h,0f1h,084h,0a1h,091h,091h,0f1h,003h,0a1h,002h,0f1h,086h,0a1h,091h,0a1h,0f1h	; 6778  ................
	defb 0b1h,0b1h,003h,0a1h,086h,0f1h,091h,0a1h,0f1h,0b1h,0b1h,003h,0f1h,000h	; 6788  ..............

; ----------------------------------------------------------------------
; DATOS rachas_6796: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   2 del personaje 2; lo leen p00:4820 (32 bytes)
;   0x6796..0x67b6  (32 bytes)
DATA_rachas_6796:
	defb 003h,0f0h,082h,0b0h,0f0h,003h,0b0h,002h,0f0h,084h,0a0h,0b0h,0b0h,0f0h,003h,0b0h	; 6796  ................
	defb 081h,0f0h,003h,0b0h,088h,0a0h,0f0h,0f0h,0b0h,0b0h,0f0h,0b0h,0b0h,003h,0f0h,000h	; 67a6  ................

; ----------------------------------------------------------------------
; DATOS rachas_67B6: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   3 del personaje 2; lo leen p00:4820 (30 bytes)
;   0x67b6..0x67d4  (30 bytes)
DATA_rachas_67B6:
	defb 005h,0f0h,084h,020h,0c0h,0c0h,0f0h,003h,020h,002h,0f0h,086h,020h,0c0h,020h,0f0h	; 67b6  ... .... ... . .
	defb 030h,030h,003h,020h,086h,0f0h,0c0h,020h,0f0h,030h,030h,003h,0f0h,000h	; 67c6  00. ... .00...

; ----------------------------------------------------------------------
; DATOS rachas_67D4: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   4 del personaje 2; lo leen p00:4820 (30 bytes)
;   0x67d4..0x67f2  (30 bytes)
DATA_rachas_67D4:
	defb 005h,0f0h,084h,050h,040h,040h,0f0h,003h,050h,002h,0f0h,086h,050h,040h,050h,0f0h	; 67d4  ...P@@..P...P@P.
	defb 070h,070h,003h,050h,086h,0f0h,040h,050h,0f0h,070h,070h,003h,0f0h,000h	; 67e4  pp.P..@P.pp...

; ----------------------------------------------------------------------
; DATOS rachas_67F2: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   5 del personaje 2; lo leen p00:4820 (23 bytes)
;   0x67f2..0x6809  (23 bytes)
DATA_rachas_67F2:
	defb 005h,0f0h,003h,0e0h,081h,0f0h,003h,0e0h,002h,0f0h,003h,0e0h,003h,0f0h,003h,0e0h	; 67f2  ................
	defb 083h,0f0h,0e0h,0e0h,006h,0f0h,000h	; 6802

; ----------------------------------------------------------------------
; DATOS rachas_6809: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   1 del personaje 0; lo leen p00:4820 (26 bytes)
;   0x6809..0x6823  (26 bytes)
DATA_rachas_6809:
	defb 002h,0f1h,08eh,0e1h,081h,081h,091h,0a1h,091h,0f1h,0f1h,0e1h,061h,061h,081h,091h	; 6809  ............aa..
	defb 081h,007h,091h,081h,061h,007h,081h,081h,061h,000h	; 6819  ....a...a.

; ----------------------------------------------------------------------
; DATOS rachas_6823: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   2 del personaje 0; lo leen p00:4820 (26 bytes)
;   0x6823..0x683d  (26 bytes)
DATA_rachas_6823:
	defb 002h,0f0h,08eh,0e0h,0b0h,0b0h,0a0h,0f0h,0a0h,0f0h,0f0h,0e0h,080h,080h,090h,0a0h	; 6823  ................
	defb 090h,007h,0a0h,081h,080h,007h,090h,081h,080h,000h	; 6833  ..........

; ----------------------------------------------------------------------
; DATOS rachas_683D: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   3 del personaje 0; lo leen p00:4820 (26 bytes)
;   0x683d..0x6857  (26 bytes)
DATA_rachas_683D:
	defb 002h,0f0h,08eh,0e0h,020h,020h,030h,0a0h,030h,0f0h,0f0h,0e0h,0c0h,0c0h,020h,030h	; 683d  ....  0.0..... 0
	defb 020h,007h,030h,081h,0c0h,007h,020h,081h,0c0h,000h	; 684d   .0... ...

; ----------------------------------------------------------------------
; DATOS rachas_6857: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   4 del personaje 0; lo leen p00:4820 (26 bytes)
;   0x6857..0x6871  (26 bytes)
DATA_rachas_6857:
	defb 002h,0f0h,08eh,0e0h,050h,050h,070h,0f0h,070h,0f0h,0f0h,0e0h,040h,040h,050h,070h	; 6857  ....PPp.p...@@Pp
	defb 050h,007h,070h,081h,040h,007h,050h,081h,040h,000h	; 6867  P.p.@.P.@.

; ----------------------------------------------------------------------
; DATOS rachas_6871: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   5 del personaje 0; lo leen p00:4820 (16 bytes)
;   0x6871..0x6881  (16 bytes)
DATA_rachas_6871:
	defb 002h,0f0h,003h,0e0h,005h,0f0h,004h,0e0h,082h,0f0h,0e0h,007h,0f0h,009h,0e0h,000h	; 6871  ................

; ----------------------------------------------------------------------
; DATOS rachas_6881: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   1 del personaje 4; lo leen p00:4820 (34 bytes)
;   0x6881..0x68a3  (34 bytes)
DATA_rachas_6881:
	defb 0a0h,000h,0f0h,0e0h,0f0h,0e0h,060h,080h,090h,090h,0f0h,0e0h,0f0h,0e0h,060h,080h	; 6881  ......`.......`.
	defb 090h,090h,080h,060h,0e0h,0f0h,0e0h,0f0h,000h,090h,080h,060h,0e0h,0f0h,0e0h,0f0h	; 6891  ...`.......`....
	defb 040h,000h	; 68a1

; ----------------------------------------------------------------------
; DATOS rachas_68A3: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   2 del personaje 4; lo leen p00:4820 (34 bytes)
;   0x68a3..0x68c5  (34 bytes)
DATA_rachas_68A3:
	defb 002h,0f0h,09eh,0e0h,0f0h,0e0h,090h,0a0h,0b0h,0f0h,0f0h,0e0h,0f0h,0e0h,090h,0a0h	; 68a3  ................
	defb 0b0h,0b0h,0a0h,090h,0e0h,0f0h,0e0h,0f0h,0f0h,0b0h,0a0h,090h,0e0h,0f0h,0e0h,0f0h	; 68b3  ................
	defb 0f0h,000h	; 68c3

; ----------------------------------------------------------------------
; DATOS rachas_68C5: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   3 del personaje 4; lo leen p00:4820 (34 bytes)
;   0x68c5..0x68e7  (34 bytes)
DATA_rachas_68C5:
	defb 002h,0f0h,09eh,0e0h,0f0h,0e0h,0c0h,020h,030h,030h,0f0h,0e0h,0f0h,0e0h,0c0h,020h	; 68c5  ....... 00.....
	defb 030h,030h,020h,0c0h,0e0h,0f0h,0e0h,0f0h,0f0h,030h,020h,0c0h,0e0h,0f0h,0e0h,0f0h	; 68d5  00 ......0 .....
	defb 0f0h,000h	; 68e5

; ----------------------------------------------------------------------
; DATOS rachas_68E7: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   4 del personaje 4; lo leen p00:4820 (34 bytes)
;   0x68e7..0x6909  (34 bytes)
DATA_rachas_68E7:
	defb 002h,0f0h,09eh,0e0h,0f0h,0e0h,040h,050h,070h,070h,0f0h,0e0h,0f0h,0e0h,040h,050h	; 68e7  ......@Ppp....@P
	defb 070h,070h,050h,040h,0e0h,0f0h,0e0h,0f0h,0f0h,070h,050h,040h,0e0h,0f0h,0e0h,0f0h	; 68f7  ppP@.....pP@....
	defb 0f0h,000h	; 6907

; ----------------------------------------------------------------------
; DATOS rachas_6909: rachas (p00:4F7F) a los tres tercios (p00:4F4E), puntero
;   5 del personaje 4; lo leen p00:4820 (27 bytes)
;   0x6909..0x6924  (27 bytes)
DATA_rachas_6909:
	defb 002h,0f0h,083h,0e0h,0f0h,0e0h,005h,0f0h,083h,0e0h,0f0h,0e0h,006h,0f0h,083h,0e0h	; 6909  ................
	defb 0f0h,0e0h,005h,0f0h,085h,0e0h,0f0h,0e0h,0f0h,0f0h,000h	; 6919  ...........

; ----------------------------------------------------------------------
; DATOS rachas_6924: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (243 bytes)
;   0x6924..0x6a17  (243 bytes)
DATA_rachas_6924:
	defb 09fh,000h,001h,001h,003h,007h,007h,01fh,087h,001h,007h,03fh,0e0h,000h,030h,0c0h	; 6924  ...........?..0.
	defb 000h,0e1h,0fch,003h,0cfh,023h,000h,000h,0fdh,0e0h,03fh,081h,0f0h,0bch,003h,00fh	; 6934  .....#....?.....
	defb 003h,000h,0b5h,0f0h,01fh,060h,0f8h,003h,01fh,001h,007h,03fh,0e0h,0ffh,030h,0c0h	; 6944  .....`.....?..0.
	defb 0ffh,000h,080h,0f8h,01fh,060h,0f8h,003h,01fh,000h,000h,0c0h,0f0h,0f0h,0f8h,0fch	; 6954  .....`..........
	defb 0e0h,0feh,0f8h,0c0h,0e0h,0ffh,030h,0c0h,0ffh,01eh,0fch,003h,0cfh,023h,000h,000h	; 6964  ......0......#..
	defb 0fdh,01fh,03fh,081h,0f0h,0bch,003h,00fh,003h,0ffh,0ffh,00fh,01fh,060h,0f8h,003h	; 6974  ..?..........`..
	defb 01fh,0ffh,082h,0ech,0feh,0fdh,0ffh,000h,00fh,0fah,021h,05eh,0f7h,02ch,0ffh,080h	; 6984  ..........!^.,..
	defb 0c7h,000h,001h,007h,03bh,05dh,07bh,079h,0b7h,000h,080h,063h,099h,019h,07ch,0f8h	; 6994  .....]{y...c..|.
	defb 0f3h,000h,01dh,0bfh,0cfh,0f3h,0f0h,0e9h,0f3h,000h,000h,0c0h,0e8h,0deh,0feh,0d5h	; 69a4  ................
	defb 0a4h,0fbh,0f9h,0f5h,0f7h,000h,0efh,0f8h,0ffh,0c5h,093h,0bch,03dh,0e1h,0f7h,0d0h	; 69b4  ............=...
	defb 0ffh,0ffh,0f7h,0f3h,0fbh,0f5h,0fch,0fdh,0ffh,07fh,032h,0f9h,0fdh,0b8h,0fah,0fdh	; 69c4  ..........2.....
	defb 000h,00fh,0e1h,03ch,007h,0f0h,0d8h,090h,081h,078h,090h,0c6h,0b9h,002h,0ffh,0c7h	; 69d4  ...<.....x......
	defb 0fch,09fh,02eh,077h,063h,0efh,0feh,077h,009h,007h,0f3h,0e7h,0bfh,0dfh,0ffh,0ffh	; 69e4  ...wc..w........
	defb 000h,0ffh,0afh,0bfh,0c7h,0cbh,0f5h,093h,0fdh,033h,097h,0c7h,0e4h,0c9h,0e3h,0f7h	; 69f4  .........3......
	defb 091h,028h,080h,074h,0feh,0c6h,0f1h,053h,0eeh,06fh,0b9h,074h,0feh,082h,0d7h,055h	; 6a04  .(.t...S.o.t...U
	defb 0eeh,090h,000h	; 6a14

; ----------------------------------------------------------------------
; DATOS rachas_6A17: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 126, ficha 0 de la lista de caracteres 0xB953 (p00:4925); lo leen
;   p00:4AB6 (389 bytes)
;   0x6a17..0x6b9c  (389 bytes)
DATA_rachas_6A17:
	defb 098h,004h,003h,002h,000h,000h,001h,006h,01fh,03bh,035h,01fh,01ah,01fh,00dh,006h	; 6a17  ..........5.....
	defb 005h,06fh,03fh,01bh,00fh,007h,003h,001h,081h,005h,000h,0a3h,080h,0c0h,0f8h,0fch	; 6a27  .o?.............
	defb 0e9h,0f2h,0b6h,0fdh,0efh,0ffh,0ffh,03fh,07eh,05bh,07fh,0c0h,0dah,01ch,005h,0a0h	; 6a37  .......?~[......
	defb 07bh,03fh,037h,01fh,01bh,08fh,00fh,000h,080h,0c0h,0e8h,06fh,03fh,01fh,086h,005h	; 6a47  {?7........o?...
	defb 000h,083h,0b5h,0bfh,0f7h,004h,000h,0ffh,017h,0ffh,0bch,0e0h,000h,000h,005h,0fbh	; 6a57  ................
	defb 0fch,0a1h,000h,000h,048h,0efh,0ffh,0ffh,0efh,000h,0f7h,06fh,03dh,03fh,076h,07dh	; 6a67  ....H......o=?v}
	defb 0a8h,0d0h,0b0h,0e4h,087h,062h,0a9h,0e0h,050h,0deh,0f4h,0bah,0ffh,017h,0ech,0c1h	; 6a77  .....b..P.......
	defb 019h,00fh,075h,09eh,0fdh,0d7h,0cdh,097h,09bh,02fh,035h,05fh,001h,080h,034h,058h	; 6a87  ..u....../5_..4X
	defb 072h,0bbh,0feh,0efh,0bch,000h,000h,005h,04ah,0bdh,0efh,0fah,058h,07dh,076h,03dh	; 6a97  r.......J...X}v=
	defb 027h,07eh,04ch,0b0h,0bfh,0f7h,0bdh,008h,0dfh,0fbh,0bfh,03bh,060h,0b0h,0e0h,078h	; 6aa7  '~L.........`..x
	defb 0e5h,0d6h,07eh,0dbh,092h,03fh,0cah,00bh,0bfh,0f7h,0ffh,0dfh,077h,086h,0deh,089h	; 6ab7  ..~..?......w...
	defb 0f7h,0ffh,0dfh,0fdh,06ah,04fh,06bh,05eh,02bh,036h,02bh,02dh,077h,0d3h,0deh,001h	; 6ac7  ....jOk^+6+-w...
	defb 0f7h,043h,0dfh,0bdh,0a3h,0c9h,0b1h,09dh,049h,0b5h,0e1h,049h,0e1h,077h,0e0h,0deh	; 6ad7  .C......I..I.w..
	defb 0e2h,0f7h,0e1h,0dfh,0fdh,0bfh,0f7h,0bdh,0c3h,0dfh,0fbh,0bfh,02bh,077h,0e8h,0deh	; 6ae7  ............+w..
	defb 0fah,0f7h,09ch,0d1h,0fdh,003h,0ffh,0c8h,07fh,0efh,017h,0ceh,0ffh,077h,0ffh,0deh	; 6af7  .............w..
	defb 0f0h,0f7h,0e0h,0dfh,0fdh,0efh,0fah,09fh,0f7h,0cch,0b8h,0e0h,080h,050h,080h,0d0h	; 6b07  .............P..
	defb 080h,0d4h,06ah,0fch,0eah,0afh,01ah,09fh,012h,097h,04bh,08dh,047h,081h,061h,0c9h	; 6b17  ..j.......K.G.a.
	defb 0b3h,0e2h,057h,0e7h,08eh,0e4h,0f5h,07fh,097h,07fh,0dfh,07fh,0efh,092h,03fh,0cah	; 6b27  ..W...........?.
	defb 083h,0bfh,0f7h,0a2h,0dfh,077h,004h,0deh,0ffh,0f7h,008h,0dfh,0fdh,000h,008h,040h	; 6b37  .....w.........@
	defb 003h,000h,095h,022h,040h,077h,03fh,0deh,09bh,0f7h,0cdh,0dfh,0fdh,06bh,0feh,098h	; 6b47  ..."@w?......k..
	defb 0f0h,0a0h,0c0h,000h,000h,0a0h,0c0h,080h,005h,000h,095h,0a5h,0e6h,083h,0c2h,061h	; 6b57  ...............a
	defb 0d0h,0f4h,0b8h,0eeh,0bdh,0d4h,081h,0cbh,07fh,000h,000h,06ch,09ch,038h,0f0h,0c0h	; 6b67  ...........l.8..
	defb 004h,000h,09fh,015h,02ah,056h,0bfh,0d6h,0bfh,0efh,050h,0e0h,0a0h,0c0h,080h,000h	; 6b77  ....*V....P.....
	defb 080h,04bh,0ech,0beh,0f5h,0feh,0ebh,0beh,0f7h,0ffh,077h,0ffh,0deh,0ffh,0f7h,0ffh	; 6b87  .K........w.....
	defb 0dfh,0fdh,008h,0ffh,000h	; 6b97

; ----------------------------------------------------------------------
; DATOS rachas_6B9C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 48, ficha 1 de la lista de caracteres 0xB953 (p00:4925); lo leen
;   p00:4AB6 (1122 bytes)
;   0x6b9c..0x6ffe  (1122 bytes)
DATA_rachas_6B9C:
	defb 088h,0f3h,0b1h,0fbh,0fah,0b9h,07dh,0ech,0fdh,003h,000h,087h,001h,002h,000h,004h	; 6b9c  ......}.........
	defb 000h,004h,000h,004h,008h,085h,00ch,088h,002h,001h,001h,005h,000h,088h,051h,0c3h	; 6bac  ..............Q.
	defb 026h,087h,02fh,00ch,019h,010h,003h,000h,09dh,001h,003h,001h,018h,03ch,000h,000h	; 6bbc  &./..........<..
	defb 01fh,0f6h,0f9h,01fh,0feh,0feh,003h,07fh,0efh,0fdh,043h,0f1h,0f8h,0dch,000h,000h	; 6bcc  ..........C.....
	defb 0e0h,0d0h,0b8h,05ch,0b6h,0cdh,004h,000h,084h,007h,03dh,05fh,076h,003h,000h,0ffh	; 6bdc  ...\......=_v...
	defb 001h,0ffh,0f9h,08fh,09fh,0efh,0f9h,095h,0ebh,03bh,08eh,0cfh,0e5h,07eh,054h,0feh	; 6bec  .............~T.
	defb 0deh,0fch,07eh,0eeh,0fch,0feh,007h,0d7h,0feh,0e7h,06dh,0feh,0d7h,0a1h,000h,07eh	; 6bfc  ..~.......m....~
	defb 0efh,0fdh,0f5h,0b7h,0ffh,000h,080h,000h,080h,0c0h,0c0h,060h,0e0h,0fbh,0d6h,068h	; 6c0c  ...........`...h
	defb 083h,04fh,01fh,03dh,06fh,0edh,067h,003h,0c0h,0d2h,0e7h,0ffh,0ffh,0d0h,070h,0f0h	; 6c1c  .O.=o.g.......p.
	defb 0b0h,0f0h,0b0h,0f0h,0f0h,0bch,0fdh,068h,079h,070h,040h,000h,0ffh,077h,0fch,0deh	; 6c2c  .......hyp@..w..
	defb 0e4h,0f7h,0e8h,0dfh,0fdh,077h,0fch,0deh,0d8h,0f7h,0ffh,0dfh,0fdh,0c5h,0f1h,0f8h	; 6c3c  .....w..........
	defb 0bdh,0f4h,0feh,0aeh,0fdh,077h,052h,0deh,0d4h,0f7h,072h,0dfh,0fdh,081h,00fh,03eh	; 6c4c  .....wR...r....>
	defb 07dh,0efh,0f7h,0beh,0f8h,07fh,0f6h,0dfh,0fbh,0ffh,0afh,0feh,0dfh,003h,00fh,082h	; 6c5c  }...............
	defb 01dh,02fh,003h,07fh,0c9h,05ah,0fch,0ffh,0a5h,0efh,076h,0d1h,0adh,0d4h,000h,0c0h	; 6c6c  ./...Z....v.....
	defb 0fch,0bfh,0fdh,0efh,0fdh,048h,007h,01dh,01fh,00ah,005h,007h,006h,003h,0fdh,0dfh	; 6c7c  .....H..........
	defb 0ebh,0ebh,057h,00ah,005h,000h,000h,0fah,0f7h,0bfh,0fdh,0efh,0bfh,0feh,000h,080h	; 6c8c  ..W.............
	defb 0f7h,0d6h,0afh,07dh,0efh,0f1h,000h,0b7h,0d3h,07dh,0efh,0c2h,0dbh,080h,000h,000h	; 6c9c  ...}.....}......
	defb 001h,001h,002h,006h,01dh,0f8h,0a0h,044h,0fbh,088h,0f2h,0c9h,07fh,03fh,004h,0ffh	; 6cac  .......D.....?..
	defb 094h,004h,040h,017h,07dh,0fdh,0eah,064h,080h,003h,01fh,074h,0dfh,090h,003h,00fh	; 6cbc  ..@.}..d...t....
	defb 07dh,0f0h,0ddh,0f7h,0bfh,003h,000h,0c5h,004h,000h,011h,005h,00fh,008h,00bh,02fh	; 6ccc  }............../
	defb 07ch,0f0h,0c0h,080h,000h,01ch,07eh,0dah,01eh,01dh,01fh,03fh,03ah,0bfh,0fbh,06fh	; 6cdc  |.....~....?:..o
	defb 09eh,05fh,0abh,0bfh,06dh,0f7h,052h,0deh,0d4h,0f7h,072h,0dfh,0fdh,077h,000h,002h	; 6cec  ._..m.R...r..w..
	defb 011h,007h,04bh,00dh,037h,0e0h,0d8h,07eh,0dbh,0d0h,0fdh,0dfh,0bfh,03fh,02fh,03bh	; 6cfc  ..K.7..~.....?/.
	defb 01fh,09fh,0dbh,0efh,06fh,0f7h,0f7h,0bbh,0dbh,0f8h,0f7h,0ffh,0ffh,003h,000h,094h	; 6d0c  ....o...........
	defb 0c0h,060h,0f0h,0d8h,0feh,02eh,03eh,057h,07fh,05dh,0e0h,0d7h,0bdh,000h,000h,003h	; 6d1c  .`....>W.]......
	defb 07fh,0fdh,0e0h,048h,003h,000h,0a3h,0feh,0e7h,0a9h,010h,002h,0ffh,0fch,0f4h,0e0h	; 6d2c  ...H............
	defb 0d0h,088h,040h,010h,000h,0fch,01fh,049h,000h,002h,020h,000h,000h,015h,09fh,0bbh	; 6d3c  ..@....I.. .....
	defb 03fh,03dh,03fh,0b5h,07fh,0edh,067h,003h,0f8h,0feh,003h,0ffh,0ffh,00fh,0f7h,07fh	; 6d4c  ?=?...g.........
	defb 01dh,00fh,003h,001h,081h,06eh,0b4h,0fdh,0cdh,079h,0dbh,0b7h,04ch,0feh,059h,0b4h	; 6d5c  .....n...y..L.Y.
	defb 0e1h,0a6h,09fh,02dh,07fh,07eh,003h,000h,0a0h,0cah,065h,0bah,0d5h,060h,0e0h,0a0h	; 6d6c  ...-.~....e..`..
	defb 0c0h,0c0h,080h,000h,000h,0e9h,0abh,0f4h,0d4h,051h,003h,08eh,01bh,007h,03dh,07fh	; 6d7c  .........Q....=.
	defb 0edh,0e6h,059h,03eh,038h,077h,0d3h,0deh,0d4h,0f7h,072h,0dfh,0fdh,06ch,0b8h,0e5h	; 6d8c  ..Y>8w....r..l..
	defb 05eh,0ebh,0bah,0f7h,0ddh,02ch,018h,030h,038h,010h,038h,070h,0dch,0dfh,0f6h,060h	; 6d9c  ^....,.08.8p...`
	defb 0bdh,0efh,0f7h,0edh,0d6h,0d0h,0c1h,0f7h,0bfh,0fdh,0efh,083h,018h,0f2h,0bch,0efh	; 6dac  ................
	defb 07eh,0efh,0feh,030h,0ffh,0b7h,03dh,057h,0bch,0e0h,0a5h,0fbh,0d6h,0cbh,08fh,014h	; 6dbc  ~..0..=W........
	defb 087h,009h,05fh,06dh,0b7h,0d7h,0abh,016h,003h,002h,001h,094h,0ffh,0a1h,0b3h,0c1h	; 6dcc  .._m............
	defb 000h,000h,044h,0a0h,0fdh,0dfh,077h,027h,0deh,010h,0f7h,062h,0dfh,0fdh,0e1h,080h	; 6ddc  ..D...w'...b....
	defb 080h,0d0h,0e2h,0ach,0a8h,0efh,0bah,03fh,00fh,003h,001h,090h,040h,0d0h,0f2h,0bch	; 6dec  .......?....@...
	defb 0efh,07eh,0efh,0feh,078h,0e3h,0a4h,05fh,005h,000h,000h,0a0h,06ah,059h,0fbh,0dfh	; 6dfc  .~..x.._....jY..
	defb 0b2h,0ffh,007h,000h,020h,05ah,0bbh,0e8h,0dbh,0e9h,07dh,077h,05fh,075h,01fh,00fh	; 6e0c  .... Z....}w_u..
	defb 007h,003h,001h,001h,050h,080h,01ah,0b6h,029h,03dh,036h,07dh,05ah,06fh,0bfh,00fh	; 6e1c  ....P...)=6}Zo..
	defb 04fh,01dh,00fh,003h,001h,081h,077h,03fh,03dh,097h,09dh,0dfh,0edh,0aah,0f5h,054h	; 6e2c  O.....w?=......T
	defb 080h,000h,003h,00dh,03fh,076h,025h,000h,000h,0f0h,0feh,097h,003h,000h,07fh,0afh	; 6e3c  ....?v%.........
	defb 05dh,017h,005h,08bh,0e2h,0f9h,0a0h,001h,043h,087h,026h,04fh,0bfh,00bh,05fh,07fh	; 6e4c  ].......C.&O.._.
	defb 06fh,05dh,07fh,076h,05dh,076h,0d4h,077h,0ffh,0deh,0d0h,0f7h,0d0h,0dfh,0fdh,07fh	; 6e5c  o].v]v.w........
	defb 054h,0efh,0d4h,0edh,0bah,0feh,0d6h,0f7h,0bdh,0f5h,0dah,0fdh,090h,0d6h,0dch,0bbh	; 6e6c  T...............
	defb 0a6h,0ffh,06ah,0aeh,03fh,052h,02fh,077h,0f8h,0deh,0f0h,0a6h,0f0h,0dfh,0fdh,0fbh	; 6e7c  ..j.?R/w........
	defb 0d6h,0f8h,0e0h,0dah,0fbh,09eh,0f8h,0f8h,0d0h,0e0h,0c0h,080h,003h,000h,0f5h,035h	; 6e8c  ...............5
	defb 08fh,095h,0aeh,0dbh,0ceh,058h,0e0h,0dfh,0f3h,0feh,0beh,0ffh,0ebh,0ffh,0fdh,000h	; 6e9c  .....X..........
	defb 081h,055h,0aah,0bdh,01eh,0fbh,0dfh,077h,0ffh,0deh,05fh,0f7h,07fh,0dfh,0fdh,077h	; 6eac  .U.....w.._....w
	defb 083h,0deh,0ffh,0f7h,0ffh,0dfh,0fdh,064h,0a0h,0d4h,0bbh,0f4h,0ebh,07eh,0eah,088h	; 6ebc  .......d.....~..
	defb 04ah,0b5h,05fh,0ebh,0fdh,0afh,035h,075h,0deh,0ebh,07fh,0fbh,02bh,0feh,0ffh,0b6h	; 6ecc  J._...5u....+...
	defb 0fbh,0dfh,0beh,0fbh,0eeh,0ddh,0feh,06ch,0a8h,0e5h,05eh,0ebh,0beh,0f7h,0d5h,09bh	; 6edc  .......l..^.....
	defb 00eh,04fh,0a6h,0c7h,023h,053h,0c2h,0d0h,0c1h,0f7h,0bfh,0fdh,0efh,09ah,004h,0f2h	; 6eec  .O..#S..........
	defb 0bch,0efh,07eh,0efh,0deh,047h,015h,000h,081h,055h,0aah,0bdh,0ffh,0fbh,0dfh,0deh	; 6efc  ..~..G...U......
	defb 0f5h,02eh,038h,044h,003h,000h,09ah,090h,0a1h,083h,00eh,017h,06bh,044h,00bh,068h	; 6f0c  ..8D........kD.h
	defb 0d1h,083h,046h,08fh,01bh,03fh,06dh,003h,002h,00ch,0f0h,0a0h,074h,0eah,050h,0fah	; 6f1c  ..F..?m.....t.P.
	defb 0c0h,004h,000h,083h,004h,020h,08bh,003h,000h,0a1h,001h,052h,021h,0dah,06eh,0f8h	; 6f2c  ..... .....R!.n.
	defb 0b0h,0e0h,0c0h,081h,016h,02bh,051h,0e0h,02ah,0fch,0d4h,0fch,0aah,0d0h,0eeh,0bch	; 6f3c  .....+Q.*.......
	defb 0f8h,050h,0e0h,0e0h,0c0h,080h,0bfh,0ech,078h,0e0h,080h,004h,000h,08bh,005h,028h	; 6f4c  .P......x......(
	defb 017h,0abh,0c5h,0bfh,0efh,0c0h,0c0h,080h,080h,004h,000h,090h,0fdh,0b7h,0f5h,0efh	; 6f5c  ................
	defb 0b6h,0d8h,072h,0d8h,0feh,0cfh,0bfh,0fdh,0efh,0ffh,05ah,03fh,008h,0ffh,090h,077h	; 6f6c  ..r.......Z?...w
	defb 0ffh,0deh,0ffh,0f7h,0ffh,0dfh,0fdh,0dfh,0f6h,0ffh,0bdh,0efh,0f7h,0edh,0d6h,006h	; 6f7c  ................
	defb 0ffh,083h,0fdh,0ffh,0f7h,005h,0ffh,081h,0efh,004h,0ffh,081h,0dfh,007h,0ffh,082h	; 6f8c  ................
	defb 0fbh,07fh,003h,0ffh,004h,000h,093h,003h,007h,008h,010h,000h,007h,03fh,0fdh,06dh	; 6f9c  .............?.m
	defb 0dfh,0f6h,0bch,000h,0ffh,06fh,0fdh,003h,087h,001h,003h,000h,086h,0f0h,0fch,0bfh	; 6fac  .....o..........
	defb 077h,01bh,007h,005h,000h,0adh,0c0h,0e0h,0f8h,011h,031h,021h,023h,041h,043h,041h	; 6fbc  w.........1!#ACA
	defb 043h,078h,0d8h,0f0h,0f0h,0a0h,0f0h,0e0h,0e0h,05fh,03bh,02fh,013h,017h,01fh,015h	; 6fcc  Cx......._./....
	defb 017h,03fh,095h,0f7h,0d6h,0afh,07dh,0efh,0f1h,041h,041h,021h,020h,020h,010h,000h	; 6fdc  .?....}..AA!  ..
	defb 08ch,0e0h,0a0h,003h,0e0h,002h,0f0h,089h,078h,017h,01fh,01bh,03fh,02bh,06fh,05bh	; 6fec  ........x...?+o[
	defb 0f3h,000h	; 6ffc

; ----------------------------------------------------------------------
; DATOS rachas_6FFE: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 68, ficha 1 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (50 bytes)
;   0x6ffe..0x7030  (50 bytes)
DATA_rachas_6FFE:
	defb 0b0h,000h,001h,007h,03bh,05dh,07bh,079h,0b7h,000h,080h,063h,099h,019h,07ch,0f8h	; 6ffe  .....]{y...c..|.
	defb 0f3h,000h,000h,0c0h,0e8h,0deh,0feh,0d5h,0a4h,0fbh,0f9h,0f5h,0f7h,000h,0efh,0f8h	; 700e  ................
	defb 0ffh,07fh,032h,0f9h,0fdh,0b8h,0fah,0fdh,0ffh,080h,074h,0feh,0c6h,0f1h,053h,0eeh	; 701e  ..2.......t...S.
	defb 06fh,000h	; 702e

; ----------------------------------------------------------------------
; DATOS rachas_7030: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (234 bytes)
;   0x7030..0x711a  (234 bytes)
DATA_rachas_7030:
	defb 002h,0e0h,081h,050h,003h,040h,082h,050h,054h,003h,050h,002h,054h,086h,0e4h,0e5h	; 7030  ...P.@.PT.P.T...
	defb 0e5h,050h,054h,0e5h,005h,054h,088h,050h,054h,0e4h,054h,054h,0e4h,054h,054h,003h	; 7040  .PT..T.PT.TT.TT.
	defb 050h,085h,054h,0e4h,054h,0e5h,054h,003h,050h,08dh,054h,044h,0e4h,0e5h,050h,050h	; 7050  P.T.T.T.P.TD..PP
	defb 0e0h,050h,054h,0e4h,054h,0e5h,054h,003h,050h,002h,040h,083h,050h,040h,054h,003h	; 7060  .PT.T.T.P.@.P@T.
	defb 0e5h,088h,054h,044h,0e4h,0e5h,055h,0e5h,054h,0e5h,005h,054h,091h,0e5h,054h,0e4h	; 7070  ..TD..U.T..T..T.
	defb 054h,054h,0e4h,054h,044h,0eeh,0eeh,0e5h,054h,0e4h,054h,0e5h,054h,066h,004h,0e6h	; 7080  TT.TD...T.T.Tf..
	defb 003h,0feh,081h,060h,003h,0e6h,084h,0feh,0e0h,0feh,0feh,003h,070h,095h,0e0h,070h	; 7090  ...`........p..p
	defb 0f0h,0e5h,0e5h,070h,070h,075h,075h,0f5h,0e5h,0f5h,0e5h,070h,070h,075h,0f5h,0f5h	; 70a0  ...ppuu....ppu..
	defb 0e5h,0f5h,0e5h,004h,070h,0a8h,0f0h,0e0h,0f5h,0e5h,0f5h,075h,0e5h,0f5h,0feh,0f5h	; 70b0  ....p......u....
	defb 0e7h,0eeh,075h,0e5h,0f5h,0e5h,0f7h,0f5h,0feh,0eeh,0e5h,0f5h,075h,0f5h,0f5h,0e5h	; 70c0  ..u.........u...
	defb 0e5h,0e0h,0f5h,0f5h,0e5h,075h,0f5h,0e5h,0f5h,0feh,0feh,0e7h,0feh,0e7h,004h,0feh	; 70d0  .....u..........
	defb 081h,0e7h,003h,0feh,081h,0e7h,003h,0f7h,09eh,0f5h,075h,0f0h,0e5h,0e5h,0f5h,075h	; 70e0  ..........u....u
	defb 0feh,0f7h,075h,0f5h,0e5h,0e5h,0feh,0e7h,0feh,0f5h,0e5h,075h,0f5h,0e5h,0e5h,075h	; 70f0  ..u........u...u
	defb 0f5h,075h,0f5h,0e5h,0e5h,075h,0e5h,003h,0f5h,08fh,075h,050h,0e5h,0e5h,0f5h,075h	; 7100  .u...u....uP...u
	defb 0e5h,0f5h,075h,050h,0e5h,0e5h,0f5h,075h,0feh,000h	; 7110  ..uP...u..

; ----------------------------------------------------------------------
; DATOS rachas_711A: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 126, ficha 0 de la lista de caracteres 0xB953 (p00:4925); lo leen
;   p00:4AB6 (264 bytes)
;   0x711a..0x7222  (264 bytes)
DATA_rachas_711A:
	defb 008h,090h,085h,080h,090h,080h,090h,080h,003h,090h,002h,080h,086h,090h,080h,090h	; 711a  ................
	defb 080h,090h,080h,008h,098h,002h,090h,082h,080h,090h,006h,080h,084h,090h,080h,098h	; 712a  ................
	defb 090h,003h,098h,081h,090h,003h,080h,083h,090h,080h,090h,004h,098h,004h,090h,006h	; 713a  ................
	defb 098h,002h,090h,005h,098h,083h,099h,090h,090h,003h,098h,003h,090h,002h,080h,081h	; 714a  ................
	defb 098h,004h,080h,083h,098h,080h,080h,004h,090h,002h,098h,002h,096h,083h,060h,080h	; 715a  ..............`.
	defb 090h,004h,060h,085h,080h,086h,098h,090h,090h,005h,060h,082h,080h,090h,003h,060h	; 716a  ..`.......`....`
	defb 086h,080h,060h,090h,060h,060h,080h,003h,060h,081h,080h,003h,090h,005h,060h,081h	; 717a  ..`.``..`.....`.
	defb 096h,004h,090h,08dh,060h,090h,060h,060h,080h,080h,086h,060h,060h,080h,060h,060h	; 718a  ....`.``...``.``
	defb 080h,003h,060h,081h,080h,004h,060h,082h,080h,086h,005h,080h,083h,086h,080h,086h	; 719a  ..`...`.........
	defb 005h,080h,08fh,060h,080h,060h,060h,080h,060h,080h,060h,086h,060h,086h,060h,086h	; 71aa  ...`.``.`.`.`.`.
	defb 060h,080h,003h,060h,091h,080h,060h,060h,080h,060h,060h,086h,060h,086h,060h,086h	; 71ba  `..`..``.``.`.`.
	defb 080h,080h,060h,080h,060h,086h,003h,060h,088h,080h,060h,086h,060h,086h,080h,086h	; 71ca  ..`.`..`..`.`...
	defb 086h,004h,080h,004h,086h,087h,066h,080h,088h,080h,086h,080h,086h,003h,060h,081h	; 71da  ......f.......`.
	defb 080h,009h,060h,081h,080h,005h,060h,083h,080h,060h,080h,004h,060h,083h,080h,060h	; 71ea  ..`...`..`..`..`
	defb 080h,005h,060h,081h,086h,00ah,060h,087h,086h,060h,060h,086h,060h,060h,086h,003h	; 71fa  ..`...`..``.``..
	defb 060h,083h,086h,060h,060h,008h,086h,086h,080h,086h,080h,086h,060h,086h,036h,060h	; 720a  `..``.......`.6`
	defb 002h,080h,082h,060h,0e0h,018h,080h,000h	; 721a  ...`....

; ----------------------------------------------------------------------
; DATOS rachas_7222: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 48, ficha 1 de la lista de caracteres 0xB953 (p00:4925); lo leen
;   p00:4AB6 (744 bytes)
;   0x7222..0x750a  (744 bytes)
DATA_rachas_7222:
	defb 033h,090h,084h,098h,080h,090h,098h,003h,090h,003h,080h,007h,090h,084h,080h,090h	; 7222  3...............
	defb 090h,080h,006h,090h,081h,080h,007h,090h,087h,080h,098h,090h,080h,090h,090h,080h	; 7232  ................
	defb 003h,090h,085h,080h,090h,090h,080h,090h,003h,080h,085h,090h,098h,090h,080h,098h	; 7242  ................
	defb 004h,080h,004h,090h,081h,098h,005h,080h,006h,090h,081h,080h,005h,090h,084h,080h	; 7252  ................
	defb 090h,098h,080h,005h,090h,08ch,080h,090h,080h,090h,080h,080h,090h,080h,090h,080h	; 7262  ................
	defb 090h,090h,003h,080h,002h,090h,08bh,098h,090h,098h,080h,098h,080h,080h,090h,098h	; 7272  ................
	defb 080h,098h,004h,080h,003h,090h,08ch,080h,090h,080h,090h,080h,090h,098h,080h,098h	; 7282  ................
	defb 080h,098h,080h,007h,090h,082h,080h,098h,003h,090h,005h,080h,007h,090h,085h,098h	; 7292  ................
	defb 090h,090h,098h,090h,004h,098h,004h,090h,084h,080h,090h,080h,098h,004h,090h,083h	; 72a2  ................
	defb 080h,090h,080h,003h,090h,082h,098h,080h,008h,090h,002h,080h,092h,090h,080h,090h	; 72b2  ................
	defb 090h,098h,090h,090h,080h,080h,098h,090h,090h,098h,090h,080h,098h,080h,098h,003h	; 72c2  ................
	defb 090h,081h,080h,004h,090h,002h,098h,081h,080h,003h,098h,081h,090h,005h,080h,004h	; 72d2  ................
	defb 098h,002h,080h,082h,090h,080h,004h,090h,081h,080h,003h,090h,084h,098h,090h,080h	; 72e2  ................
	defb 080h,00bh,098h,009h,090h,082h,080h,090h,004h,080h,08fh,090h,080h,080h,090h,080h	; 72f2  ................
	defb 090h,090h,098h,080h,098h,080h,098h,080h,090h,080h,007h,098h,002h,090h,083h,080h	; 7302  ................
	defb 090h,098h,004h,080h,081h,090h,003h,080h,081h,090h,004h,080h,083h,090h,080h,090h	; 7312  ................
	defb 003h,080h,005h,090h,08bh,080h,090h,080h,090h,080h,090h,090h,080h,098h,080h,080h	; 7322  ................
	defb 004h,090h,004h,098h,003h,090h,004h,098h,081h,088h,008h,098h,081h,090h,007h,098h	; 7332  ................
	defb 08bh,090h,080h,090h,080h,090h,080h,090h,080h,090h,098h,080h,005h,090h,08eh,098h	; 7342  ................
	defb 090h,090h,080h,090h,080h,090h,060h,090h,080h,060h,080h,060h,080h,003h,060h,083h	; 7352  ......`..`.`..`.
	defb 080h,060h,060h,005h,090h,081h,080h,006h,060h,083h,090h,060h,080h,006h,060h,084h	; 7362  .``.....`..`..`.
	defb 080h,060h,080h,060h,007h,090h,08dh,096h,090h,080h,090h,090h,098h,090h,098h,060h	; 7372  .`.`...........`
	defb 096h,080h,080h,090h,004h,060h,096h,080h,060h,080h,060h,090h,060h,080h,060h,080h	; 7382  .....`..`.`.`.`.
	defb 060h,060h,080h,080h,098h,080h,090h,080h,090h,060h,090h,060h,060h,003h,080h,002h	; 7392  ``.......`.``...
	defb 098h,089h,060h,080h,080h,060h,080h,080h,098h,080h,080h,004h,090h,002h,080h,081h	; 73a2  ..`..`..........
	defb 060h,003h,090h,004h,060h,08bh,080h,090h,090h,080h,060h,080h,080h,060h,060h,086h	; 73b2  `...`.....`..``.
	defb 086h,006h,098h,087h,060h,086h,080h,098h,080h,098h,080h,005h,090h,089h,060h,080h	; 73c2  ....`.........`.
	defb 090h,060h,098h,090h,090h,080h,090h,004h,060h,085h,090h,080h,080h,090h,080h,003h	; 73d2  .`......`.......
	defb 098h,003h,090h,004h,060h,081h,090h,004h,080h,004h,060h,097h,090h,060h,090h,080h	; 73e2  ....`.....`..`..
	defb 060h,080h,090h,090h,080h,090h,080h,090h,090h,060h,060h,080h,090h,080h,090h,080h	; 73f2  `........``.....
	defb 060h,080h,060h,003h,090h,086h,080h,090h,080h,090h,060h,090h,003h,080h,087h,090h	; 7402  `.`.......`.....
	defb 080h,090h,060h,080h,060h,080h,005h,090h,003h,060h,002h,090h,003h,098h,08bh,080h	; 7412  ..`.`....`......
	defb 060h,080h,060h,080h,060h,090h,090h,060h,090h,060h,004h,090h,006h,080h,083h,060h	; 7422  `.`.`..`.`.....`
	defb 086h,060h,003h,080h,08ch,086h,080h,086h,060h,080h,060h,080h,060h,080h,060h,080h	; 7432  .`......`.`.`.`.
	defb 060h,003h,080h,085h,060h,080h,060h,086h,060h,004h,080h,083h,060h,080h,060h,003h	; 7442  `...`.`.`...`.`.
	defb 080h,082h,086h,080h,003h,086h,002h,060h,002h,080h,002h,086h,081h,080h,004h,060h	; 7452  .......`.......`
	defb 081h,080h,009h,060h,081h,080h,005h,060h,082h,080h,086h,00ah,080h,081h,086h,005h	; 7462  ...`...`........
	defb 080h,087h,086h,080h,086h,080h,080h,060h,086h,006h,080h,005h,060h,081h,080h,006h	; 7472  .......`....`...
	defb 060h,08ch,080h,060h,080h,086h,060h,080h,060h,080h,080h,086h,080h,080h,003h,060h	; 7482  `..`..`.`......`
	defb 082h,080h,060h,003h,080h,090h,060h,080h,060h,060h,080h,060h,060h,080h,060h,080h	; 7492  ..`...`.``.``.`.
	defb 060h,080h,060h,060h,080h,060h,005h,080h,003h,060h,006h,080h,002h,060h,007h,080h	; 74a2  `.``.`...`...`..
	defb 084h,060h,080h,060h,080h,007h,060h,006h,090h,002h,060h,00bh,090h,002h,060h,005h	; 74b2  .`.`..`...`...`.
	defb 090h,004h,060h,004h,090h,004h,060h,005h,090h,02bh,060h,048h,080h,00ch,090h,081h	; 74c2  ..`...`..+`H....
	defb 096h,007h,090h,081h,098h,003h,080h,005h,090h,003h,098h,012h,090h,085h,080h,090h	; 74d2  ................
	defb 090h,080h,090h,003h,080h,083h,090h,080h,090h,003h,080h,003h,098h,002h,090h,002h	; 74e2  ................
	defb 080h,081h,098h,006h,090h,086h,060h,090h,060h,080h,060h,080h,004h,060h,088h,090h	; 74f2  ......`.`.`..`..
	defb 080h,080h,090h,090h,080h,090h,098h,000h	; 7502  ........

; ----------------------------------------------------------------------
; DATOS rachas_750A: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 68, ficha 1 de la lista de caracteres 0x606E (p00:4925); lo leen
;   p00:4891 (48 bytes)
;   0x750a..0x753a  (48 bytes)
DATA_rachas_750A:
	defb 003h,070h,08dh,0e0h,070h,0f0h,0e5h,0e5h,070h,070h,075h,075h,0f5h,0e5h,0f5h,0e5h	; 750a  .p..p...ppuu....
	defb 004h,070h,09ch,0f0h,0e0h,0f5h,0e5h,0f5h,075h,0e5h,0f5h,0feh,0f5h,0e7h,0e7h,0f5h	; 751a  .p......u.......
	defb 0f5h,0e5h,075h,0f5h,0e5h,0f5h,0e5h,0f5h,075h,050h,0e5h,0e5h,0f5h,075h,0e5h,000h	; 752a  ..u.....uP...u..

; ----------------------------------------------------------------------
; DATOS rachas_753A: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (114 bytes)
;   0x753a..0x75ac  (114 bytes)
DATA_rachas_753A:
	defb 0f0h,0bah,0a2h,068h,0ebh,0fdh,0b5h,0b5h,098h,094h,0c6h,0bbh,0efh,09dh,0f7h,0dch	; 753a  ...h............
	defb 066h,01ch,03eh,007h,00fh,01fh,01fh,03fh,00fh,001h,00fh,03ch,018h,080h,086h,0cfh	; 754a  f.>....?...<....
	defb 0ceh,00eh,03fh,07fh,0fch,0f0h,001h,03bh,077h,00eh,0bfh,028h,03ch,0f8h,0fch,0feh	; 755a  ..?.....w..(<...
	defb 0f8h,00eh,03fh,07fh,0fch,0f0h,001h,03bh,077h,00eh,0bfh,028h,03ch,0f8h,0fch,0feh	; 756a  ..?.....w..(<...
	defb 0f8h,01ch,03eh,007h,00fh,01fh,01fh,03fh,00fh,0c1h,08fh,03ch,018h,080h,086h,0cfh	; 757a  ..>....?...<....
	defb 0ceh,073h,0ffh,0a3h,0efh,01fh,09fh,007h,0ffh,0c1h,000h,0c2h,0e4h,0c3h,0bfh,03ch	; 758a  .s.............<
	defb 070h,0c3h,0f0h,0f8h,078h,01bh,083h,007h,003h,0cch,004h,0e0h,0f1h,0fbh,0fbh,0f9h	; 759a  p...x...........
	defb 0c0h,000h	; 75aa

; ----------------------------------------------------------------------
; DATOS rachas_75AC: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 109, ficha 1 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x75ac..0x75be  (18 bytes)
DATA_rachas_75AC:
	defb 090h,0f4h,0fah,08ah,0d0h,0e9h,0fah,0c5h,0e0h,0fah,0feh,0d0h,0e8h,0a6h,009h,0fah	; 75ac  ................
	defb 0fch,000h	; 75bc

; ----------------------------------------------------------------------
; DATOS rachas_75BE: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 113, ficha 2 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x75be..0x75d0  (18 bytes)
DATA_rachas_75BE:
	defb 090h,0ffh,003h,00fh,01fh,01fh,07fh,0b5h,098h,000h,001h,003h,00fh,00fh,03fh,07fh	; 75be  ..............?.
	defb 08eh,000h	; 75ce

; ----------------------------------------------------------------------
; DATOS rachas_75D0: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 121, ficha 3 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (10 bytes)
;   0x75d0..0x75da  (10 bytes)
DATA_rachas_75D0:
	defb 088h,094h,0c6h,03fh,057h,08dh,037h,014h,002h,000h	; 75d0  ...?W.7...

; ----------------------------------------------------------------------
; DATOS rachas_75DA: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 68, ficha 9 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (80 bytes)
;   0x75da..0x762a  (80 bytes)
DATA_rachas_75DA:
	defb 002h,000h,086h,007h,00fh,01dh,01dh,07dh,070h,003h,000h,093h,080h,0b8h,0b8h,080h	; 75da  .......}p.......
	defb 0b8h,07eh,075h,079h,01ch,01bh,009h,000h,000h,070h,080h,0e0h,000h,0c0h,080h,005h	; 75ea  .~uy.....p......
	defb 000h,08bh,08fh,0bfh,0b0h,080h,0bfh,01fh,0e0h,0e0h,000h,0c0h,080h,003h,000h,09fh	; 75fa  ................
	defb 001h,007h,00fh,01eh,01eh,07dh,073h,0c0h,0c0h,080h,007h,03fh,0f8h,080h,0bfh,07fh	; 760a  .....}s....?....
	defb 07fh,079h,01fh,01eh,00fh,000h,000h,0bfh,080h,0f0h,07eh,00eh,0c0h,0f0h,030h,000h	; 761a  .y........~...0.

; ----------------------------------------------------------------------
; DATOS rachas_762A: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 81, ficha 0 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (109 bytes)
;   0x762a..0x7697  (109 bytes)
DATA_rachas_762A:
	defb 083h,0c0h,0c3h,032h,003h,0c2h,083h,0c6h,096h,020h,003h,0c3h,002h,0c2h,002h,0c6h	; 762a  ...2..... ......
	defb 09dh,0a0h,098h,0b9h,0a8h,0a8h,098h,096h,096h,090h,090h,096h,096h,0a6h,0a6h,096h	; 763a  ................
	defb 096h,0b9h,0a6h,096h,098h,098h,0a6h,0a6h,096h,0a0h,090h,098h,0b6h,0a9h,003h,096h	; 764a  ................
	defb 08dh,0b9h,0a6h,096h,098h,098h,0a6h,0a6h,096h,0a8h,098h,098h,0b6h,0a9h,003h,096h	; 765a  ................
	defb 08eh,0a8h,098h,0b9h,0a8h,0a8h,098h,096h,096h,098h,098h,096h,096h,0a6h,0a6h,003h	; 766a  ................
	defb 096h,08bh,066h,096h,0a6h,0a6h,096h,096h,066h,096h,0a6h,0b6h,0a6h,004h,096h,002h	; 767a  ..f.....f.......
	defb 0a6h,005h,096h,086h,0a6h,096h,096h,0b6h,0a6h,0a6h,003h,096h,000h	; 768a  .............

; ----------------------------------------------------------------------
; DATOS rachas_7697: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 109, ficha 1 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x7697..0x76a9  (18 bytes)
DATA_rachas_7697:
	defb 090h,090h,060h,096h,0a6h,096h,060h,096h,096h,060h,090h,0a6h,096h,096h,0a9h,060h	; 7697  ..`...`..`.....`
	defb 090h,000h	; 76a7

; ----------------------------------------------------------------------
; DATOS rachas_76A9: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 113, ficha 2 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (18 bytes)
;   0x76a9..0x76bb  (18 bytes)
DATA_rachas_76A9:
	defb 090h,000h,030h,0c0h,020h,0c0h,0c0h,0c6h,096h,020h,090h,0b0h,0a0h,090h,090h,060h	; 76a9  ..0. .... .....`
	defb 096h,000h	; 76b9

; ----------------------------------------------------------------------
; DATOS rachas_76BB: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 121, ficha 3 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (10 bytes)
;   0x76bb..0x76c5  (10 bytes)
DATA_rachas_76BB:
	defb 088h,020h,0c3h,0c6h,0cah,0c9h,0c9h,0c6h,0c6h,000h	; 76bb  . ........

; ----------------------------------------------------------------------
; DATOS rachas_76C5: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 68, ficha 9 de la lista de caracteres 0x6099 (p00:4925); lo leen
;   p00:4891 (51 bytes)
;   0x76c5..0x76f8  (51 bytes)
DATA_rachas_76C5:
	defb 003h,0a0h,009h,090h,084h,0a0h,090h,090h,0a0h,00ah,090h,003h,0a0h,006h,090h,081h	; 76c5  ................
	defb 0a0h,003h,090h,086h,0a0h,090h,0a0h,090h,090h,0a0h,003h,090h,002h,0a0h,006h,090h	; 76d5  ................
	defb 084h,0a0h,090h,090h,0a0h,003h,090h,081h,0a9h,00ah,090h,002h,0a0h,084h,090h,0a0h	; 76e5  ................
	defb 090h,090h,000h	; 76f5

; ----------------------------------------------------------------------
; DATOS rachas_76F8: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (90 bytes)
;   0x76f8..0x7752  (90 bytes)
DATA_rachas_76F8:
	defb 0d0h,09bh,079h,0e6h,018h,07eh,0bdh,093h,06eh,098h,066h,0fah,07bh,0f5h,059h,086h	; 76f8  ..y..~..n.f.{.Y.
	defb 030h,06ch,0eah,05fh,0beh,07dh,05dh,0b2h,05eh,0b0h,066h,03dh,0c6h,0b9h,046h,0bbh	; 7708  0l._.}].^.f=..F.
	defb 0dch,09ch,037h,07dh,032h,0fdh,0bbh,066h,03ah,000h,080h,0e7h,0adh,0c9h,036h,0f8h	; 7718  ..7}2..f:.....6.
	defb 06eh,000h,03ch,07eh,07ah,065h,09ah,0c5h,05dh,000h,000h,001h,0c3h,0bah,0c5h,05bh	; 7728  n.<~ze..]......[
	defb 0bch,006h,0cdh,0efh,04fh,027h,0b5h,0d6h,002h,002h,007h,015h,03ah,02bh,015h,06eh	; 7738  ....O'......:+.n
	defb 0adh,003h,000h,085h,060h,0f8h,072h,057h,0a2h,000h	; 7748  ....`.rW..

; ----------------------------------------------------------------------
; DATOS rachas_7752: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 102, ficha 1 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (585 bytes)
;   0x7752..0x799b  (585 bytes)
DATA_rachas_7752:
	defb 081h,05ah,003h,07eh,0ffh,03ch,092h,054h,038h,008h,038h,076h,07eh,03ch,092h,054h	; 7752  .Z.~.<.T8.8v~<.T
	defb 038h,000h,0a0h,0e5h,047h,002h,05ah,0e7h,052h,0a0h,022h,0d4h,0a0h,0d4h,020h,032h	; 7762  8...G.Z.R."... 2
	defb 0cfh,023h,0e4h,047h,00ah,0c6h,010h,0ffh,09bh,0a3h,0ddh,055h,089h,0d6h,022h,08fh	; 7772  .#.G.......U..".
	defb 076h,000h,0a1h,0aah,0aah,0bah,022h,0ffh,0d7h,000h,001h,017h,02dh,037h,07fh,06fh	; 7782  v.....".....-7.o
	defb 022h,000h,080h,0f0h,0d8h,0f4h,0bch,0f6h,044h,000h,0f0h,020h,047h,0f2h,004h,00fh	; 7792  ".......D.. G...
	defb 000h,01fh,00fh,003h,040h,038h,001h,00fh,000h,03ch,05eh,067h,0b9h,05eh,0e0h,0fch	; 77a2  ....@8...<^g.^..
	defb 0f8h,000h,000h,003h,00fh,018h,007h,03fh,03fh,0e0h,000h,0f0h,000h,0f8h,0fch,0f1h	; 77b2  .......??.......
	defb 00eh,030h,078h,06bh,003h,037h,04fh,07eh,07eh,00ch,01eh,0dah,0c0h,0ech,0e2h,07eh	; 77c2  .0xk.7O~~......~
	defb 07eh,03eh,047h,0e0h,0bah,0dbh,05bh,06bh,02ch,0c6h,07ch,0e2h,007h,0dbh,0dah,0d6h	; 77d2  ~>G...[k,.|.....
	defb 034h,063h,007h,01fh,03fh,07fh,07fh,03dh,07eh,0feh,0e0h,0f8h,0fch,0fch,0deh,0eeh	; 77e2  4c..?..=~.......
	defb 0eeh,0cfh,0f0h,0fbh,0f1h,07ah,07eh,03eh,00ah,006h,003h,01fh,03dh,03ch,0b8h,0dch	; 77f2  .....z~>....=<..
	defb 060h,000h,0c9h,0e0h,08ah,0e0h,0f5h,017h,05fh,01fh,0e0h,0e0h,070h,0f0h,0f0h,003h	; 7802  `......._...p...
	defb 0f8h,08dh,07fh,02fh,02fh,017h,01fh,00ch,08fh,004h,000h,001h,000h,001h,007h,003h	; 7812  ...//...........
	defb 000h,08bh,030h,0fch,00eh,0e6h,0fbh,03dh,00ch,00eh,000h,001h,003h,005h,000h,084h	; 7822  ..0....=........
	defb 0f2h,0fch,00eh,006h,004h,000h,082h,001h,003h,004h,002h,081h,001h,004h,000h,08dh	; 7832  ................
	defb 08fh,09fh,0bfh,0dfh,07fh,038h,074h,039h,087h,0f0h,0feh,0f7h,0e2h,003h,000h,08dh	; 7842  .....8t9........
	defb 080h,0c0h,060h,0a0h,0c0h,05fh,05fh,00bh,06fh,033h,09fh,0c6h,043h,005h,0fch,002h	; 7852  ..`..__.o3..C...
	defb 0f8h,083h,038h,0ffh,040h,003h,0c0h,08bh,0ech,073h,0bch,000h,000h,010h,03eh,027h	; 7862  ..8.@....s....>'
	defb 027h,01fh,00fh,004h,000h,084h,0c0h,0fch,03fh,003h,006h,000h,084h,0ffh,0f8h,000h	; 7872  '.......?.......
	defb 000h,003h,001h,087h,0fch,0e0h,078h,00fh,007h,003h,002h,003h,001h,002h,000h,090h	; 7882  ......x.........
	defb 0afh,055h,08ah,001h,030h,054h,0f8h,017h,00fh,08bh,047h,087h,04bh,087h,00bh,0f7h	; 7892  .U..0T....G.K...
	defb 007h,0ffh,085h,0c2h,0f1h,0f0h,0f8h,0f8h,003h,0fch,09ah,0fdh,0ffh,0ffh,07dh,04fh	; 78a2  ..............}O
	defb 04fh,07dh,03fh,0f0h,0f3h,01eh,039h,07fh,03fh,02fh,01fh,03ch,09ch,0deh,0fch,0fch	; 78b2  O}?...9.?/.<....
	defb 0f8h,0f0h,0e9h,0c3h,000h,003h,0ffh,003h,07fh,0b2h,0e0h,0f0h,07ch,01fh,007h,0fdh	; 78c2  ............|...
	defb 0ffh,0fdh,0fch,0feh,0eeh,0feh,0feh,03fh,0dfh,0b0h,0fdh,060h,0cfh,045h,047h,003h	; 78d2  .......?...`.EG.
	defb 038h,07eh,01fh,07fh,0ffh,0ffh,0b7h,0ffh,0efh,0bah,077h,0d8h,0bbh,0dfh,0ffh,0dfh	; 78e2  8~........w.....
	defb 0fbh,0adh,000h,003h,00fh,03fh,07fh,0ffh,0ffh,0fdh,0f6h,080h,003h,0ffh,08bh,0dfh	; 78f2  .....?..........
	defb 0fdh,0bfh,01fh,07fh,0ffh,0ffh,0b7h,0ffh,0efh,0bah,003h,03fh,002h,01fh,083h,00fh	; 7902  ...........?....
	defb 007h,003h,003h,0ffh,086h,06fh,0f3h,0ffh,0edh,0feh,0f8h,005h,0fch,0fah,0feh,0f6h	; 7912  .....o..........
	defb 0feh,0feh,0fah,0feh,09fh,0ebh,04ah,028h,07fh,0d5h,079h,0deh,0d6h,0a1h,0d2h,080h	; 7922  ......J(..y.....
	defb 04dh,08fh,00fh,01bh,01ah,033h,043h,006h,08eh,05bh,0cch,0ffh,0ffh,0fbh,0dfh,0ffh	; 7932  M....3C..[......
	defb 03ah,006h,07fh,03fh,00fh,003h,0e0h,0ffh,08eh,05bh,0cch,0ffh,0ffh,0fbh,01fh,0ffh	; 7942  :..?.....[......
	defb 0efh,0fdh,01eh,0ffh,0ffh,007h,060h,0ffh,003h,001h,000h,000h,006h,00fh,00fh,01fh	; 7952  ......`.........
	defb 000h,062h,063h,065h,02dh,028h,030h,01ch,081h,03ch,042h,05ah,066h,001h,0efh,0dbh	; 7962  .bce-(0..<BZf...
	defb 083h,0f5h,007h,01fh,080h,0cch,0f3h,07ch,0e8h,03ch,006h,020h,070h,0f0h,0f8h,0f8h	; 7972  .......|.<. p...
	defb 03bh,013h,006h,00ch,006h,004h,003h,002h,087h,047h,00fh,01fh,03eh,0e0h,007h,03dh	; 7982  .........G..>..=
	defb 083h,0f5h,087h,01fh,000h,0cch,0f3h,07ch,000h	; 7992  .......|.

; ----------------------------------------------------------------------
; DATOS rachas_799B: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 124, ficha 2 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (401 bytes)
;   0x799b..0x7b2c  (401 bytes)
DATA_rachas_799B:
	defb 08dh,0c9h,0e0h,08ah,0e0h,0f5h,017h,05fh,01fh,0e0h,0e0h,070h,0f0h,0f0h,003h,0f8h	; 799b  ......._...p....
	defb 08dh,07fh,02fh,02fh,017h,01fh,00ch,08fh,004h,000h,001h,000h,001h,007h,003h,000h	; 79ab  ..//............
	defb 08bh,030h,0fch,00eh,0e6h,0fbh,03dh,00ch,00eh,000h,001h,003h,005h,000h,084h,0f2h	; 79bb  .0....=.........
	defb 0fch,00eh,006h,004h,000h,082h,001h,003h,004h,002h,081h,001h,004h,000h,08dh,08fh	; 79cb  ................
	defb 09fh,0bfh,0dfh,07fh,038h,074h,039h,087h,0f0h,0feh,0f7h,0e2h,003h,000h,08dh,080h	; 79db  ....8t9.........
	defb 0c0h,060h,0a0h,0c0h,05fh,05fh,00bh,06fh,033h,09fh,0c6h,043h,005h,0fch,002h,0f8h	; 79eb  .`..__.o3..C....
	defb 083h,038h,0ffh,040h,003h,0c0h,08bh,0ech,073h,0bch,000h,000h,010h,03eh,027h,027h	; 79fb  .8.@....s....>''
	defb 01fh,00fh,004h,000h,084h,0c0h,0fch,03fh,003h,006h,000h,084h,0ffh,0f8h,000h,000h	; 7a0b  .......?........
	defb 003h,001h,087h,0fch,0e0h,078h,00fh,007h,003h,002h,003h,001h,092h,000h,0ffh,0afh	; 7a1b  .....x..........
	defb 055h,08ah,001h,030h,054h,0f8h,017h,00fh,08bh,047h,087h,04bh,087h,00bh,0f7h,007h	; 7a2b  U..0T....G.K....
	defb 0ffh,085h,0c2h,0f1h,0f0h,0f8h,0f8h,003h,0fch,099h,0fdh,0ffh,0ffh,07dh,04fh,04fh	; 7a3b  .............}OO
	defb 07dh,03fh,0f0h,0f3h,01eh,039h,07fh,03fh,02fh,01fh,03ch,09ch,0deh,0fch,0fch,0f8h	; 7a4b  }?...9.?/.<.....
	defb 0f0h,0e9h,0c3h,003h,000h,081h,0ffh,003h,07fh,0b8h,0e0h,0f0h,07ch,01fh,007h,0fdh	; 7a5b  ............|...
	defb 0ffh,0fdh,0fch,0feh,0eeh,0feh,0feh,03fh,0dfh,0b0h,0fdh,060h,0cfh,045h,047h,003h	; 7a6b  .......?...`.EG.
	defb 038h,07eh,01fh,07fh,0ffh,0ffh,0b7h,0ffh,0efh,0bah,077h,0d8h,0bbh,0dfh,0ffh,0dfh	; 7a7b  8~........w.....
	defb 0fbh,0adh,000h,003h,00fh,03fh,07fh,0ffh,0ffh,0fdh,0f6h,080h,000h,000h,0ffh,0dfh	; 7a8b  .....?..........
	defb 0fdh,0bfh,003h,03fh,002h,01fh,083h,00fh,007h,003h,003h,0ffh,086h,06fh,0f3h,0ffh	; 7a9b  ...?.........o..
	defb 0edh,0feh,0f8h,005h,0fch,0fah,0feh,0f6h,0feh,0feh,0fah,0feh,09fh,0ebh,04ah,028h	; 7aab  ..............J(
	defb 07fh,0d5h,079h,0deh,0d6h,0a1h,0d2h,080h,04dh,08fh,00fh,01bh,01ah,033h,043h,006h	; 7abb  ..y.....M....3C.
	defb 08eh,05bh,0cch,0ffh,0ffh,0fbh,0dfh,0ffh,03ah,006h,07fh,03fh,00fh,003h,0e0h,0ffh	; 7acb  .[......:..?....
	defb 08eh,05bh,0cch,0ffh,0ffh,0fbh,01fh,0ffh,0efh,0fdh,01eh,0ffh,0ffh,007h,060h,0ffh	; 7adb  .[............`.
	defb 003h,001h,000h,000h,006h,00fh,00fh,01fh,000h,062h,063h,065h,02dh,028h,030h,01ch	; 7aeb  .........bce-(0.
	defb 081h,03ch,042h,05ah,066h,001h,0efh,0dbh,083h,0f5h,007h,01fh,080h,0cch,0f3h,07ch	; 7afb  .<BZf..........|
	defb 0e8h,03ch,006h,020h,070h,0f0h,0f8h,0f8h,03bh,013h,006h,00ch,006h,004h,003h,002h	; 7b0b  .<. p...........
	defb 087h,047h,00fh,01fh,03fh,0e0h,007h,03dh,083h,0f5h,087h,01fh,000h,0cch,0f3h,07ch	; 7b1b  .G..?..=.......|
	defb 000h	; 7b2b

; ----------------------------------------------------------------------
; DATOS rachas_7B2C: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (85 bytes)
;   0x7b2c..0x7b81  (85 bytes)
DATA_rachas_7B2C:
	defb 08ch,090h,080h,060h,090h,080h,080h,060h,060h,090h,090h,080h,080h,004h,060h,081h	; 7b2c  ...`...``.....`.
	defb 090h,003h,080h,088h,060h,080h,060h,060h,090h,080h,060h,090h,003h,080h,086h,060h	; 7b3c  ....`.``..`....`
	defb 090h,080h,080h,096h,080h,004h,060h,002h,080h,084h,060h,090h,060h,080h,003h,090h	; 7b4c  ......`...`.`...
	defb 086h,080h,060h,060h,090h,080h,060h,004h,080h,094h,090h,080h,090h,060h,090h,090h	; 7b5c  ..``..`......`..
	defb 080h,080h,060h,090h,080h,060h,090h,080h,090h,060h,080h,090h,080h,060h,004h,090h	; 7b6c  ..`..`...`...`..
	defb 002h,080h,002h,060h,000h	; 7b7c

; ----------------------------------------------------------------------
; DATOS rachas_7B81: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 102, ficha 1 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (360 bytes)
;   0x7b81..0x7ce9  (360 bytes)
DATA_rachas_7B81:
	defb 0b6h,0d0h,090h,080h,060h,060h,0c0h,030h,0c0h,0b0h,0b0h,0a0h,0a0h,090h,0c0h,030h	; 7b81  ....``.0.......0
	defb 0c0h,070h,070h,050h,040h,040h,020h,0c0h,0c0h,030h,092h,0c9h,0c9h,098h,098h,080h	; 7b91  .ppP@@ ..0......
	defb 080h,030h,092h,0c9h,0c9h,098h,098h,088h,080h,030h,020h,0cah,0c9h,098h,098h,080h	; 7ba1  .0.......0 .....
	defb 080h,020h,020h,0c2h,0a2h,0c9h,098h,003h,080h,002h,030h,002h,020h,08bh,0c0h,090h	; 7bb1  .  .......0. ...
	defb 098h,030h,030h,020h,020h,0c0h,0c0h,090h,098h,008h,0f0h,090h,050h,040h,040h,090h	; 7bc1  .00  .......P@@.
	defb 080h,050h,040h,040h,0f0h,0e0h,0e0h,070h,070h,050h,050h,040h,003h,050h,002h,040h	; 7bd1  .P@@...ppPP@.P.@
	defb 002h,050h,003h,040h,004h,050h,002h,040h,082h,0a0h,030h,003h,020h,085h,0c0h,020h	; 7be1  .P.@.P.@..0. ..
	defb 020h,0a0h,030h,003h,020h,081h,0c0h,003h,020h,003h,0c0h,085h,030h,020h,020h,0c0h	; 7bf1   .0. ... ...0  .
	defb 020h,003h,0c0h,086h,030h,020h,020h,0c0h,090h,090h,003h,080h,004h,090h,005h,080h	; 7c01   ...0  .........
	defb 002h,060h,081h,098h,005h,080h,002h,090h,008h,060h,016h,0a0h,082h,090h,0a0h,004h	; 7c11  .`.......`......
	defb 0f0h,004h,0b0h,084h,0f0h,0b0h,0b0h,0f0h,004h,0a0h,002h,0f0h,006h,0b0h,081h,0f0h	; 7c21  ................
	defb 007h,0a0h,082h,0f0h,0b0h,006h,0a0h,004h,0f0h,089h,0bah,0b0h,0a0h,0a0h,0f0h,0a0h	; 7c31  ................
	defb 040h,040h,0b0h,006h,0a0h,081h,040h,003h,050h,003h,0a0h,081h,0a9h,005h,090h,004h	; 7c41  @@....@.P.......
	defb 0a0h,004h,090h,084h,080h,0f6h,0b6h,0a6h,008h,0a0h,002h,090h,006h,080h,084h,0a0h	; 7c51  ................
	defb 090h,098h,098h,008h,090h,005h,0f0h,003h,090h,008h,080h,081h,0b8h,029h,080h,002h	; 7c61  .............)..
	defb 098h,004h,080h,081h,090h,007h,080h,002h,098h,006h,080h,003h,090h,002h,098h,00ah	; 7c71  ................
	defb 080h,083h,098h,080h,0e8h,004h,080h,002h,090h,081h,098h,003h,080h,086h,086h,080h	; 7c81  ................
	defb 086h,086h,080h,098h,004h,080h,002h,086h,003h,090h,004h,080h,083h,086h,098h,098h	; 7c91  ................
	defb 006h,086h,082h,098h,080h,006h,086h,006h,080h,002h,060h,008h,086h,004h,060h,082h	; 7ca1  ..........`...`.
	defb 080h,060h,006h,080h,017h,086h,005h,060h,002h,086h,006h,060h,003h,086h,005h,060h	; 7cb1  .`.....`...`...`
	defb 003h,086h,00dh,060h,004h,0f0h,004h,0e0h,081h,060h,003h,0e0h,082h,0f0h,080h,003h	; 7cc1  ...`.....`......
	defb 086h,003h,060h,007h,090h,006h,060h,081h,090h,006h,060h,081h,080h,005h,060h,002h	; 7cd1  ..`...`...`...`.
	defb 090h,081h,086h,003h,060h,004h,090h,000h	; 7ce1  ....`...

; ----------------------------------------------------------------------
; DATOS rachas_7CE9: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 124, ficha 2 de la lista de caracteres 0x60E2 (p00:4925); lo leen
;   p00:4891 (205 bytes)
;   0x7ce9..0x7db6  (205 bytes)
DATA_rachas_7CE9:
	defb 016h,0a0h,082h,090h,0a0h,004h,0f0h,004h,0b0h,084h,0f0h,0b0h,0b0h,0f0h,004h,0a0h	; 7ce9  ................
	defb 002h,0f0h,006h,0b0h,081h,0f0h,007h,0a0h,082h,0f0h,0b0h,006h,0a0h,004h,0f0h,089h	; 7cf9  ................
	defb 0bah,0b0h,0a0h,0a0h,0f0h,0a0h,040h,040h,0b0h,003h,0a0h,003h,090h,081h,040h,003h	; 7d09  ......@@......@.
	defb 050h,003h,0a0h,081h,0a9h,005h,090h,004h,0a0h,004h,090h,084h,080h,0f6h,0b6h,0a6h	; 7d19  P...............
	defb 008h,0a0h,002h,090h,002h,080h,005h,0a0h,083h,090h,098h,098h,008h,090h,005h,0f0h	; 7d29  ................
	defb 003h,090h,032h,080h,002h,098h,004h,080h,081h,090h,007h,080h,004h,098h,004h,080h	; 7d39  ..2.............
	defb 003h,090h,002h,098h,00ah,080h,083h,098h,080h,0e8h,004h,080h,002h,090h,082h,098h	; 7d49  ................
	defb 080h,006h,086h,082h,080h,098h,004h,080h,002h,086h,003h,090h,004h,080h,081h,086h	; 7d59  ................
	defb 004h,098h,004h,086h,006h,080h,002h,060h,005h,086h,083h,088h,086h,086h,004h,060h	; 7d69  .......`.......`
	defb 082h,080h,060h,006h,080h,017h,086h,005h,060h,002h,086h,006h,060h,003h,086h,002h	; 7d79  ..`.....`...`...
	defb 066h,002h,060h,081h,066h,003h,086h,00dh,060h,004h,0f0h,004h,0e0h,081h,060h,003h	; 7d89  f.`.f...`.....`.
	defb 0e0h,082h,0f0h,080h,003h,086h,003h,060h,007h,090h,006h,060h,081h,090h,006h,060h	; 7d99  .......`...`...`
	defb 081h,080h,005h,060h,002h,090h,081h,086h,003h,060h,004h,090h,000h	; 7da9  ...`.....`...

; ----------------------------------------------------------------------
; DATOS rachas_7DB6: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 68, ficha 0 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (19 bytes)
;   0x7db6..0x7dc9  (19 bytes)
DATA_rachas_7DB6:
	defb 002h,000h,083h,028h,010h,028h,003h,000h,002h,010h,085h,038h,0feh,038h,010h,010h	; 7db6  ...(.(.....8.8..
	defb 009h,000h,000h	; 7dc6

; ----------------------------------------------------------------------
; DATOS rachas_7DC9: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 83, ficha 1 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (42 bytes)
;   0x7dc9..0x7df3  (42 bytes)
DATA_rachas_7DC9:
	defb 0a8h,031h,00fh,07fh,03ch,0feh,0f0h,08ch,07eh,018h,03ch,0e7h,0ffh,01eh,007h,01fh	; 7dc9  .1..<...~.<.....
	defb 0e0h,018h,03ch,0ffh,0fch,0c0h,0b3h,04ch,05eh,0e7h,0c3h,0e7h,0ffh,01eh,007h,01fh	; 7dd9  ..<....L^.......
	defb 0e0h,0e7h,0c3h,0ffh,0fch,0c0h,0b3h,04ch,05eh,000h	; 7de9  .......L^.

; ----------------------------------------------------------------------
; DATOS rachas_7DF3: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 96, ficha 2 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (130 bytes)
;   0x7df3..0x7e75  (130 bytes)
DATA_rachas_7DF3:
	defb 095h,000h,01fh,07fh,0feh,078h,070h,0f4h,083h,01eh,01fh,03fh,039h,03fh,017h,03fh	; 7df3  .....xp....?9?.?
	defb 037h,010h,038h,03ch,03ch,018h,003h,03ch,0e8h,000h,0f0h,0e8h,0d4h,0bah,07dh,0c6h	; 7e03  7.8<<..<......}.
	defb 0d6h,060h,02fh,06fh,05fh,03fh,0ffh,000h,05ah,000h,018h,03ch,05ah,05ah,07eh,0a5h	; 7e13  .`/o_?..Z..<ZZ~.
	defb 0adh,01eh,0ffh,03fh,080h,0ffh,080h,03fh,037h,0ffh,0e3h,000h,0b9h,01ch,080h,03fh	; 7e23  ...?...?7......?
	defb 037h,077h,0ffh,03fh,0b9h,0ffh,080h,03fh,02dh,07eh,0ffh,0c3h,0fch,0c0h,071h,01eh	; 7e33  7w.?...?-~....q.
	defb 02eh,03ch,004h,0ffh,0fch,0c0h,0f1h,01eh,00eh,05ah,07eh,081h,0ffh,01eh,0fdh,030h	; 7e43  .<.......Z~....0
	defb 0e0h,0d6h,0d6h,0ffh,0fch,0c0h,039h,0deh,0ceh,03ch,05ah,081h,0ffh,01eh,007h,01fh	; 7e53  ......9..<Z.....
	defb 0e0h,0ffh,0ffh,014h,0c3h,081h,081h,04ah,09ah,0ffh,0ffh,014h,0c3h,081h,081h,04ah	; 7e63  .......J.......J
	defb 0e6h,000h	; 7e73

; ----------------------------------------------------------------------
; DATOS rachas_7E75: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 132, ficha 3 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (58 bytes)
;   0x7e75..0x7eaf  (58 bytes)
DATA_rachas_7E75:
	defb 0b8h,000h,00fh,03fh,07fh,07fh,038h,003h,08eh,070h,070h,000h,039h,00ch,017h,03fh	; 7e75  ...?..8..pp.9..?
	defb 037h,03ch,05ah,081h,0ffh,01eh,007h,0e0h,071h,05ah,07eh,0ffh,0fch,0f8h,01fh,001h	; 7e85  7<Z.....qZ~.....
	defb 0e0h,0d6h,0d6h,081h,0ffh,01eh,007h,0c0h,071h,03ch,004h,0ffh,0fch,0c0h,000h,000h	; 7e95  ........q<......
	defb 0e0h,07eh,000h,0c3h,0fch,0c0h,001h,01fh,0f0h,000h	; 7ea5  .~........

; ----------------------------------------------------------------------
; DATOS rachas_7EAF: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 68, ficha 0 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (19 bytes)
;   0x7eaf..0x7ec2  (19 bytes)
DATA_rachas_7EAF:
	defb 002h,0b1h,003h,0a1h,003h,0b1h,002h,071h,003h,051h,003h,071h,002h,091h,003h,081h	; 7eaf  .......q.Q.q....
	defb 003h,091h,000h	; 7ebf

; ----------------------------------------------------------------------
; DATOS rachas_7EC2: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 83, ficha 1 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (42 bytes)
;   0x7ec2..0x7eec  (42 bytes)
DATA_rachas_7EC2:
	defb 092h,041h,051h,071h,0f7h,071h,051h,041h,041h,031h,021h,0ech,0ffh,0feh,0feh,0e6h	; 7ec2  .AQq.qQAA1!.....
	defb 096h,071h,051h,003h,0feh,08dh,0e6h,086h,098h,0a3h,092h,0ech,0ffh,0feh,0feh,0e6h	; 7ed2  .qQ.............
	defb 096h,0a7h,095h,003h,0feh,083h,0e6h,086h,098h,000h	; 7ee2  ..........

; ----------------------------------------------------------------------
; DATOS rachas_7EEC: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 96, ficha 2 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (124 bytes)
;   0x7eec..0x7f68  (124 bytes)
DATA_rachas_7EEC:
	defb 003h,0f1h,003h,0feh,092h,0e6h,086h,098h,0a9h,0b9h,098h,0b9h,0a9h,0b9h,098h,081h	; 7eec  ................
	defb 081h,061h,091h,0a1h,0e1h,0f1h,0f1h,003h,0b1h,002h,0a1h,003h,091h,002h,0f1h,086h	; 7efc  .a..............
	defb 0b1h,0a1h,0b1h,0a6h,081h,0a1h,005h,081h,097h,086h,081h,061h,0feh,0eeh,0e6h,096h	; 7f0c  ...........a....
	defb 099h,0bah,0bah,098h,0e8h,0e6h,0a6h,098h,0b9h,0bah,0bah,098h,098h,0a4h,0bah,098h	; 7f1c  ................
	defb 003h,0bah,083h,098h,074h,041h,003h,0feh,085h,0e6h,086h,098h,0f1h,0e1h,003h,0feh	; 7f2c  ....tA..........
	defb 085h,0e6h,086h,098h,0b1h,091h,003h,0feh,002h,0e6h,083h,098h,091h,081h,003h,0feh	; 7f3c  ................
	defb 085h,0e6h,086h,098h,086h,0a1h,004h,0feh,092h,0e6h,096h,0bbh,099h,0feh,0f8h,0f8h	; 7f4c  ................
	defb 0f6h,0feh,098h,0b1h,091h,0feh,0f5h,0f7h,0f4h,0feh,098h,000h	; 7f5c  ............

; ----------------------------------------------------------------------
; DATOS rachas_7F68: rachas (p00:4F7F) que van a 0x0000 + 8 x caracter desde
;   el 132, ficha 3 de la lista de caracteres 0x60F5 (p00:4925); lo leen
;   p00:4891 (36 bytes)
;   0x7f68..0x7f8c  (36 bytes)
DATA_rachas_7F68:
	defb 005h,0f1h,004h,0feh,089h,0e6h,0f6h,098h,0b9h,0a9h,0b9h,098h,086h,0a1h,006h,0feh	; 7f68  ................
	defb 082h,0b1h,091h,006h,0feh,082h,091h,081h,006h,0feh,082h,0f1h,0e1h,006h,0feh,002h	; 7f78  ................
	defb 074h,006h,0feh,000h	; 7f88

; ----------------------------------------------------------------------
; DATOS rachas_7F8C: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 80, ficha 0 de la lista de caracteres 0x6132 (p00:4925); lo leen
;   p00:4891 (64 bytes)
;   0x7f8c..0x7fcc  (64 bytes)
DATA_rachas_7F8C:
	defb 088h,00ch,008h,010h,020h,020h,088h,052h,074h,003h,000h,095h,020h,012h,044h,028h	; 7f8c  ....  .Rt... .D(
	defb 0adh,000h,000h,028h,0a8h,0a9h,0a9h,052h,02ch,000h,002h,014h,024h,024h,026h,033h	; 7f9c  ...(...R,...$$&3
	defb 01dh,005h,000h,09bh,0fch,0feh,083h,003h,000h,000h,001h,003h,00fh,03dh,063h,000h	; 7fac  .............=c.
	defb 000h,010h,000h,010h,008h,00ch,004h,005h,00ah,002h,00eh,01eh,01ch,018h,000h,000h	; 7fbc  ................

; ----------------------------------------------------------------------
; DATOS rachas_7FCC: rachas (p00:4F7F) que van a 0x2000 + 8 x caracter desde
;   el 112, ficha 1 de la lista de caracteres 0x6132 (p00:4925) (sigue en el
;   banco 12, en 0x8000); lo leen p00:4891 (52 bytes)
;   0x7fcc..0x8000  (52 bytes)
DATA_rachas_7FCC:
	defb 0ffh,007h,01fh,03fh,023h,066h,07ch,037h,006h,0c0h,0f0h,0f8h,088h,0cch,07ch,0d8h	; 7fcc  ...?#f|7......|.
	defb 0c0h,073h,08eh,0b4h,03fh,05fh,047h,03ah,08fh,0bbh,047h,0f3h,008h,03ch,0c5h,0ebh	; 7fdc  .s..?_G:..G..<..
	defb 0c3h,006h,057h,031h,086h,09fh,0afh,0a3h,01eh,008h,01ch,03eh,077h,07fh,077h,06fh	; 7fec  ..W1.......>w.wo
	defb 026h,000h,000h,004h	; 7ffc
