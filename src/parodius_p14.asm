; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 14 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS mapas: 9 punteros, uno por fase (0xE241 de 1 a 9): el mapa de cada
;   fase (p00:5241: 0x7FFE + 2 x fase); lo leen p00:5247 (18 bytes)
;   0x8000..0x8012  (18 bytes)
DATA_mapas:
	defw 08012h,081c2h,08432h,08642h,08822h,08a02h,08c72h,08df2h,09002h	; 8000

; ----------------------------------------------------------------------
; DATOS mapa_8012: mapa de la fase 1: columnas de 6 bloques, 72 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (432 bytes)
;   0x8012..0x81c2  (432 bytes)
DATA_mapa_8012:
	defb 000h,001h,000h,002h,000h,000h	; 8012
	defb 002h,000h,003h,001h,002h,004h	; 8018
	defb 000h,001h,000h,002h,003h,005h	; 801e
	defb 000h,003h,001h,000h,001h,005h	; 8024
	defb 003h,001h,000h,002h,000h,005h	; 802a
	defb 000h,003h,002h,000h,001h,005h	; 8030
	defb 002h,000h,000h,001h,002h,005h	; 8036
	defb 000h,001h,000h,003h,000h,005h	; 803c
	defb 002h,000h,003h,001h,000h,005h	; 8042
	defb 000h,003h,002h,000h,001h,005h	; 8048
	defb 001h,002h,000h,003h,002h,005h	; 804e
	defb 003h,001h,003h,001h,000h,005h	; 8054
	defb 002h,003h,000h,003h,001h,005h	; 805a
	defb 000h,001h,000h,001h,002h,005h	; 8060
	defb 003h,002h,001h,003h,000h,005h	; 8066
	defb 000h,003h,002h,000h,003h,005h	; 806c
	defb 003h,000h,001h,002h,000h,005h	; 8072
	defb 002h,001h,002h,000h,003h,006h	; 8078
	defb 001h,000h,001h,000h,002h,007h	; 807e
	defb 000h,003h,000h,003h,00dh,008h	; 8084
	defb 015h,000h,002h,001h,000h,007h	; 808a
	defb 016h,001h,000h,003h,002h,007h	; 8090
	defb 016h,000h,003h,002h,001h,007h	; 8096
	defb 016h,002h,000h,001h,000h,007h	; 809c
	defb 016h,000h,003h,000h,002h,007h	; 80a2
	defb 017h,002h,000h,001h,000h,007h	; 80a8
	defb 018h,000h,003h,002h,00eh,008h	; 80ae
	defb 019h,003h,002h,000h,000h,007h	; 80b4
	defb 016h,000h,000h,001h,00fh,008h	; 80ba
	defb 017h,002h,003h,000h,000h,007h	; 80c0
	defb 019h,000h,001h,002h,00dh,008h	; 80c6
	defb 01ah,003h,002h,001h,000h,007h	; 80cc
	defb 017h,002h,001h,000h,003h,007h	; 80d2
	defb 018h,000h,002h,003h,000h,007h	; 80d8
	defb 01eh,018h,001h,000h,010h,008h	; 80de
	defb 01dh,01eh,033h,034h,011h,008h	; 80e4
	defb 01dh,01ch,000h,001h,012h,008h	; 80ea
	defb 01dh,01fh,002h,003h,000h,007h	; 80f0
	defb 019h,001h,000h,003h,002h,008h	; 80f6
	defb 016h,003h,001h,000h,001h,007h	; 80fc
	defb 016h,001h,002h,000h,003h,007h	; 8102
	defb 016h,000h,003h,001h,000h,007h	; 8108
	defb 017h,001h,002h,000h,002h,007h	; 810e
	defb 019h,000h,001h,003h,00eh,008h	; 8114
	defb 01ah,002h,003h,000h,002h,007h	; 811a
	defb 01fh,000h,002h,003h,001h,007h	; 8120
	defb 016h,001h,003h,001h,00eh,008h	; 8126
	defb 016h,002h,000h,002h,000h,007h	; 812c
	defb 016h,003h,001h,000h,003h,007h	; 8132
	defb 017h,000h,002h,000h,00eh,008h	; 8138
	defb 018h,000h,003h,025h,021h,009h	; 813e
	defb 017h,001h,02ch,026h,022h,009h	; 8144
	defb 019h,002h,02dh,027h,023h,00ah	; 814a
	defb 01ah,001h,02eh,028h,024h,008h	; 8150
	defb 016h,003h,02fh,02ah,029h,007h	; 8156
	defb 017h,000h,030h,02bh,000h,007h	; 815c
	defb 019h,001h,002h,000h,003h,007h	; 8162
	defb 016h,000h,003h,001h,013h,008h	; 8168
	defb 01ah,002h,001h,000h,014h,008h	; 816e
	defb 018h,000h,003h,001h,000h,007h	; 8174
	defb 01eh,01fh,002h,003h,000h,007h	; 817a
	defb 01dh,01bh,000h,002h,013h,008h	; 8180
	defb 019h,001h,003h,000h,014h,008h	; 8186
	defb 016h,000h,002h,001h,000h,007h	; 818c
	defb 016h,002h,000h,001h,000h,007h	; 8192
	defb 016h,000h,003h,002h,003h,00bh	; 8198
	defb 020h,003h,001h,000h,001h,005h	; 819e
	defb 000h,001h,002h,003h,000h,005h	; 81a4
	defb 002h,000h,001h,000h,002h,005h	; 81aa
	defb 003h,001h,000h,002h,001h,005h	; 81b0
	defb 001h,003h,002h,000h,003h,00ch	; 81b6
	defb 000h,001h,003h,001h,000h,000h	; 81bc

; ----------------------------------------------------------------------
; DATOS mapa_81C2: mapa de la fase 2: columnas de 6 bloques, 104 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (624 bytes)
;   0x81c2..0x8432  (624 bytes)
DATA_mapa_81C2:
	defb 000h,001h,000h,000h,002h,000h	; 81c2
	defb 006h,000h,000h,003h,000h,004h	; 81c8
	defb 007h,003h,000h,000h,003h,005h	; 81ce
	defb 007h,000h,001h,000h,000h,005h	; 81d4
	defb 007h,002h,000h,000h,001h,005h	; 81da
	defb 007h,003h,003h,002h,000h,005h	; 81e0
	defb 007h,001h,000h,001h,002h,005h	; 81e6
	defb 007h,001h,000h,000h,002h,005h	; 81ec
	defb 007h,000h,000h,003h,002h,005h	; 81f2
	defb 007h,001h,000h,003h,00bh,00eh	; 81f8
	defb 007h,002h,000h,002h,00ch,00fh	; 81fe
	defb 007h,003h,000h,001h,00dh,010h	; 8204
	defb 008h,000h,003h,000h,00bh,00eh	; 820a
	defb 009h,001h,000h,001h,00ch,00fh	; 8210
	defb 00ah,000h,002h,000h,00dh,010h	; 8216
	defb 007h,003h,000h,003h,001h,005h	; 821c
	defb 007h,001h,002h,000h,003h,005h	; 8222
	defb 012h,001h,013h,015h,000h,011h	; 8228
	defb 003h,000h,014h,016h,003h,000h	; 822e
	defb 000h,001h,000h,002h,001h,000h	; 8234
	defb 006h,002h,017h,015h,000h,004h	; 823a
	defb 012h,003h,018h,01ah,002h,011h	; 8240
	defb 002h,001h,019h,01bh,000h,000h	; 8246
	defb 01ch,002h,000h,003h,001h,004h	; 824c
	defb 009h,001h,000h,000h,000h,005h	; 8252
	defb 01dh,026h,029h,002h,003h,011h	; 8258
	defb 001h,027h,02ah,000h,001h,000h	; 825e
	defb 000h,028h,01ah,003h,000h,000h	; 8264
	defb 006h,023h,01bh,000h,021h,024h	; 826a
	defb 01eh,001h,002h,020h,022h,00fh	; 8270
	defb 01fh,026h,029h,001h,023h,025h	; 8276
	defb 001h,023h,02bh,002h,002h,000h	; 827c
	defb 006h,002h,000h,001h,000h,004h	; 8282
	defb 02ah,001h,002h,000h,030h,00fh	; 8288
	defb 02dh,02ch,000h,002h,021h,00fh	; 828e
	defb 02dh,02eh,000h,003h,02fh,00fh	; 8294
	defb 01ah,000h,001h,000h,00ch,00fh	; 829a
	defb 016h,001h,000h,000h,00dh,025h	; 82a0
	defb 000h,013h,015h,000h,001h,000h	; 82a6
	defb 006h,014h,016h,001h,000h,004h	; 82ac
	defb 007h,002h,003h,000h,00bh,00eh	; 82b2
	defb 032h,031h,000h,001h,00ch,00fh	; 82b8
	defb 01fh,000h,001h,000h,00dh,010h	; 82be
	defb 001h,002h,026h,029h,003h,011h	; 82c4
	defb 006h,000h,027h,02ah,000h,004h	; 82ca
	defb 012h,002h,028h,01ah,002h,011h	; 82d0
	defb 002h,003h,023h,01bh,001h,000h	; 82d6
	defb 02ch,001h,000h,002h,000h,004h	; 82dc
	defb 01ah,000h,003h,000h,003h,005h	; 82e2
	defb 02dh,006h,000h,002h,021h,00eh	; 82e8
	defb 033h,01fh,001h,000h,02fh,010h	; 82ee
	defb 012h,002h,000h,000h,003h,011h	; 82f4
	defb 000h,001h,013h,015h,000h,000h	; 82fa
	defb 001h,000h,014h,016h,001h,000h	; 8300
	defb 026h,029h,003h,002h,000h,000h	; 8306
	defb 023h,02bh,000h,001h,002h,000h	; 830c
	defb 000h,001h,000h,000h,002h,000h	; 8312
	defb 02ch,000h,000h,001h,000h,004h	; 8318
	defb 02dh,031h,002h,000h,021h,00eh	; 831e
	defb 033h,000h,000h,002h,028h,00fh	; 8324
	defb 009h,003h,001h,001h,023h,010h	; 832a
	defb 00ah,000h,002h,000h,00bh,00eh	; 8330
	defb 007h,001h,000h,001h,00ch,00fh	; 8336
	defb 007h,000h,003h,000h,00dh,010h	; 833c
	defb 007h,002h,000h,003h,000h,005h	; 8342
	defb 007h,001h,000h,000h,002h,005h	; 8348
	defb 007h,000h,000h,001h,000h,005h	; 834e
	defb 007h,003h,002h,000h,003h,005h	; 8354
	defb 007h,000h,001h,002h,000h,005h	; 835a
	defb 012h,001h,000h,000h,003h,005h	; 8360
	defb 002h,000h,002h,000h,001h,011h	; 8366
	defb 000h,001h,000h,001h,000h,000h	; 836c
	defb 002h,000h,000h,002h,000h,000h	; 8372
	defb 002h,013h,031h,000h,003h,000h	; 8378
	defb 000h,019h,01fh,000h,000h,000h	; 837e
	defb 002h,003h,000h,001h,002h,000h	; 8384
	defb 001h,000h,003h,000h,000h,000h	; 838a
	defb 000h,000h,026h,029h,002h,000h	; 8390
	defb 001h,002h,023h,02bh,000h,000h	; 8396
	defb 000h,003h,000h,000h,003h,000h	; 839c
	defb 000h,003h,000h,001h,002h,000h	; 83a2
	defb 001h,000h,002h,000h,000h,000h	; 83a8
	defb 000h,000h,001h,000h,003h,000h	; 83ae
	defb 002h,000h,002h,000h,001h,000h	; 83b4
	defb 000h,001h,013h,015h,000h,000h	; 83ba
	defb 002h,000h,014h,016h,003h,000h	; 83c0
	defb 000h,001h,002h,000h,002h,000h	; 83c6
	defb 003h,000h,000h,003h,001h,000h	; 83cc
	defb 000h,002h,001h,000h,003h,000h	; 83d2
	defb 001h,000h,000h,026h,029h,000h	; 83d8
	defb 002h,000h,003h,014h,02bh,000h	; 83de
	defb 000h,001h,000h,003h,001h,000h	; 83e4
	defb 003h,000h,000h,001h,000h,000h	; 83ea
	defb 000h,013h,031h,000h,000h,000h	; 83f0
	defb 001h,019h,01fh,000h,001h,000h	; 83f6
	defb 003h,000h,001h,002h,000h,000h	; 83fc
	defb 000h,003h,000h,002h,001h,000h	; 8402
	defb 02ch,000h,001h,000h,002h,004h	; 8408
	defb 01ah,002h,000h,003h,00bh,00eh	; 840e
	defb 01ah,034h,038h,036h,034h,00fh	; 8414
	defb 01ah,035h,039h,037h,035h,00fh	; 841a
	defb 033h,000h,001h,002h,00dh,010h	; 8420
	defb 012h,003h,000h,003h,001h,011h	; 8426
	defb 001h,000h,002h,001h,000h,000h	; 842c

; ----------------------------------------------------------------------
; DATOS mapa_8432: mapa de la fase 3: columnas de 6 bloques, 88 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (528 bytes)
;   0x8432..0x8642  (528 bytes)
DATA_mapa_8432:
	defb 002h,000h,003h,002h,000h,000h	; 8432
	defb 000h,001h,000h,000h,003h,004h	; 8438
	defb 016h,000h,001h,003h,000h,028h	; 843e
	defb 017h,002h,003h,001h,000h,029h	; 8444
	defb 017h,000h,002h,003h,002h,005h	; 844a
	defb 017h,001h,000h,001h,000h,006h	; 8450
	defb 017h,000h,001h,002h,000h,006h	; 8456
	defb 017h,001h,000h,000h,003h,006h	; 845c
	defb 017h,000h,002h,000h,001h,005h	; 8462
	defb 017h,003h,000h,002h,000h,006h	; 8468
	defb 017h,001h,003h,000h,001h,028h	; 846e
	defb 017h,000h,002h,001h,003h,029h	; 8474
	defb 017h,002h,003h,000h,001h,028h	; 847a
	defb 017h,000h,001h,002h,000h,029h	; 8480
	defb 017h,001h,000h,003h,000h,005h	; 8486
	defb 017h,000h,002h,000h,001h,006h	; 848c
	defb 017h,001h,000h,003h,000h,005h	; 8492
	defb 018h,000h,003h,002h,007h,006h	; 8498
	defb 017h,002h,000h,001h,000h,005h	; 849e
	defb 017h,001h,000h,003h,008h,006h	; 84a4
	defb 017h,000h,003h,002h,001h,005h	; 84aa
	defb 018h,001h,002h,000h,000h,005h	; 84b0
	defb 017h,000h,000h,001h,003h,005h	; 84b6
	defb 019h,003h,002h,000h,001h,005h	; 84bc
	defb 01ah,002h,000h,003h,000h,006h	; 84c2
	defb 01bh,001h,002h,000h,001h,005h	; 84c8
	defb 017h,002h,003h,000h,008h,006h	; 84ce
	defb 018h,000h,001h,003h,000h,005h	; 84d4
	defb 017h,003h,000h,002h,001h,006h	; 84da
	defb 017h,002h,001h,000h,003h,028h	; 84e0
	defb 017h,003h,000h,002h,007h,006h	; 84e6
	defb 018h,001h,000h,003h,000h,005h	; 84ec
	defb 017h,000h,01eh,000h,000h,005h	; 84f2
	defb 017h,000h,01fh,001h,008h,006h	; 84f8
	defb 017h,002h,01fh,000h,007h,006h	; 84fe
	defb 017h,000h,020h,003h,000h,006h	; 8504
	defb 017h,001h,01eh,000h,000h,028h	; 850a
	defb 019h,003h,01fh,000h,002h,029h	; 8510
	defb 01dh,000h,01fh,000h,009h,006h	; 8516
	defb 017h,000h,020h,002h,000h,005h	; 851c
	defb 017h,000h,01eh,000h,000h,005h	; 8522
	defb 019h,002h,01fh,000h,007h,006h	; 8528
	defb 01ch,000h,01fh,003h,00bh,02ah	; 852e
	defb 01ch,001h,01fh,002h,00ch,02ah	; 8534
	defb 01ch,000h,01fh,000h,00dh,02ah	; 853a
	defb 01ch,002h,01fh,003h,00dh,02ah	; 8540
	defb 01bh,000h,020h,000h,007h,006h	; 8546
	defb 017h,000h,000h,001h,000h,005h	; 854c
	defb 017h,003h,002h,001h,000h,005h	; 8552
	defb 018h,001h,000h,002h,00fh,02ah	; 8558
	defb 019h,000h,003h,000h,00ch,02ah	; 855e
	defb 01ch,000h,000h,001h,010h,02ah	; 8564
	defb 01ch,016h,002h,000h,011h,02ah	; 856a
	defb 01ch,01dh,003h,001h,025h,027h	; 8570
	defb 01ch,01dh,000h,007h,012h,02ah	; 8576
	defb 01ch,017h,002h,000h,024h,02ah	; 857c
	defb 01ch,017h,003h,000h,013h,02ah	; 8582
	defb 01ch,018h,000h,001h,014h,02ah	; 8588
	defb 026h,017h,002h,003h,00ch,02ah	; 858e
	defb 01ch,021h,000h,001h,015h,02ah	; 8594
	defb 01ch,002h,003h,000h,007h,005h	; 859a
	defb 018h,000h,001h,003h,000h,005h	; 85a0
	defb 017h,002h,000h,001h,000h,006h	; 85a6
	defb 017h,000h,003h,000h,002h,005h	; 85ac
	defb 01dh,000h,01eh,001h,01eh,006h	; 85b2
	defb 01ch,022h,01fh,000h,02bh,028h	; 85b8
	defb 024h,021h,01fh,003h,02bh,029h	; 85be
	defb 01ch,016h,020h,002h,02bh,005h	; 85c4
	defb 01ch,021h,01eh,000h,02bh,005h	; 85ca
	defb 01ch,003h,01fh,001h,02bh,005h	; 85d0
	defb 01ch,002h,01fh,000h,02bh,005h	; 85d6
	defb 019h,000h,01fh,003h,02bh,028h	; 85dc
	defb 01bh,001h,01fh,000h,010h,029h	; 85e2
	defb 01ch,002h,01fh,000h,014h,028h	; 85e8
	defb 01ch,000h,01fh,002h,00ch,029h	; 85ee
	defb 01ch,003h,01fh,000h,00ch,005h	; 85f4
	defb 01ch,016h,020h,003h,010h,005h	; 85fa
	defb 01ch,019h,001h,000h,00dh,005h	; 8600
	defb 01ch,01ch,01dh,002h,007h,006h	; 8606
	defb 01ch,01ch,024h,019h,000h,005h	; 860c
	defb 01ch,01ch,01ch,018h,000h,005h	; 8612
	defb 01ch,01ch,01ch,017h,000h,005h	; 8618
	defb 01ch,01ch,01ch,01ah,007h,006h	; 861e
	defb 01ch,01ch,01ch,01dh,000h,005h	; 8624
	defb 01ch,01ch,01ch,017h,000h,005h	; 862a
	defb 01ch,01ch,01ch,01dh,008h,006h	; 8630
	defb 01ch,01ch,01ch,018h,000h,005h	; 8636
	defb 01ch,01ch,01ch,01dh,000h,023h	; 863c

; ----------------------------------------------------------------------
; DATOS mapa_8642: mapa de la fase 4: columnas de 6 bloques, 80 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (480 bytes)
;   0x8642..0x8822  (480 bytes)
DATA_mapa_8642:
	defb 001h,002h,000h,000h,002h,000h	; 8642
	defb 006h,003h,001h,003h,000h,004h	; 8648
	defb 016h,000h,002h,049h,001h,005h	; 864e
	defb 006h,047h,000h,000h,047h,005h	; 8654
	defb 007h,000h,001h,000h,01dh,019h	; 865a
	defb 030h,001h,000h,000h,00fh,004h	; 8660
	defb 007h,01dh,000h,04ah,049h,005h	; 8666
	defb 006h,047h,000h,049h,000h,005h	; 866c
	defb 007h,000h,000h,000h,000h,005h	; 8672
	defb 007h,000h,000h,000h,01dh,005h	; 8678
	defb 016h,047h,000h,04ah,049h,005h	; 867e
	defb 007h,01dh,000h,01dh,000h,005h	; 8684
	defb 017h,012h,006h,03ch,012h,008h	; 868a
	defb 011h,009h,030h,03dh,009h,008h	; 8690
	defb 011h,009h,016h,03dh,009h,008h	; 8696
	defb 018h,013h,01ah,03fh,013h,008h	; 869c
	defb 007h,047h,000h,00fh,043h,008h	; 86a2
	defb 007h,045h,027h,000h,048h,005h	; 86a8
	defb 016h,03fh,013h,049h,024h,023h	; 86ae
	defb 030h,049h,047h,00fh,025h,008h	; 86b4
	defb 02eh,02fh,038h,02fh,02fh,02dh	; 86ba
	defb 007h,04ah,049h,000h,047h,005h	; 86c0
	defb 030h,045h,02ch,045h,02ch,005h	; 86c6
	defb 007h,03fh,02ah,03dh,029h,005h	; 86cc
	defb 016h,047h,010h,03eh,029h,005h	; 86d2
	defb 02eh,02fh,02fh,044h,02ah,019h	; 86d8
	defb 049h,047h,048h,03ch,028h,00fh	; 86de
	defb 039h,02fh,038h,03dh,029h,022h	; 86e4
	defb 016h,04ah,01dh,03dh,029h,005h	; 86ea
	defb 007h,026h,02fh,044h,02ah,005h	; 86f0
	defb 030h,00bh,049h,03bh,047h,005h	; 86f6
	defb 016h,00bh,01dh,01ch,027h,023h	; 86fc
	defb 007h,00dh,000h,025h,013h,008h	; 8702
	defb 007h,047h,000h,000h,048h,005h	; 8708
	defb 020h,027h,01eh,01dh,024h,023h	; 870e
	defb 018h,013h,01fh,000h,025h,008h	; 8714
	defb 01ah,048h,047h,000h,028h,019h	; 871a
	defb 010h,045h,027h,027h,029h,00fh	; 8720
	defb 021h,03fh,013h,013h,02ah,022h	; 8726
	defb 030h,00ah,000h,047h,000h,005h	; 872c
	defb 007h,00bh,01dh,02fh,02fh,02dh	; 8732
	defb 016h,00bh,000h,049h,01dh,005h	; 8738
	defb 007h,00dh,027h,027h,021h,005h	; 873e
	defb 007h,049h,013h,013h,007h,005h	; 8744
	defb 02eh,02fh,02bh,000h,047h,005h	; 874a
	defb 007h,01dh,000h,000h,02fh,02dh	; 8750
	defb 016h,026h,049h,04ah,000h,005h	; 8756
	defb 007h,00bh,000h,024h,02ch,005h	; 875c
	defb 030h,00dh,01dh,00eh,014h,005h	; 8762
	defb 016h,000h,000h,047h,01dh,005h	; 8768
	defb 007h,000h,048h,000h,000h,005h	; 876e
	defb 007h,049h,000h,000h,049h,005h	; 8774
	defb 016h,000h,000h,00fh,000h,005h	; 877a
	defb 030h,000h,047h,000h,048h,005h	; 8780
	defb 007h,01dh,000h,000h,01dh,005h	; 8786
	defb 016h,000h,000h,043h,032h,005h	; 878c
	defb 007h,026h,049h,000h,048h,005h	; 8792
	defb 030h,00bh,02fh,02fh,02fh,02dh	; 8798
	defb 01ah,00bh,04ah,000h,010h,019h	; 879e
	defb 047h,00dh,000h,024h,02ch,000h	; 87a4
	defb 021h,049h,01dh,025h,015h,033h	; 87aa
	defb 007h,045h,027h,025h,013h,008h	; 87b0
	defb 007h,046h,035h,000h,047h,005h	; 87b6
	defb 016h,049h,048h,00fh,01dh,005h	; 87bc
	defb 030h,031h,000h,043h,032h,005h	; 87c2
	defb 006h,00fh,000h,049h,04ah,005h	; 87c8
	defb 02eh,02fh,02fh,02fh,038h,005h	; 87ce
	defb 030h,000h,047h,000h,00fh,005h	; 87d4
	defb 007h,037h,036h,000h,024h,023h	; 87da
	defb 016h,000h,00fh,000h,025h,008h	; 87e0
	defb 007h,045h,027h,049h,000h,005h	; 87e6
	defb 007h,03fh,013h,000h,04ah,005h	; 87ec
	defb 030h,000h,000h,000h,00fh,005h	; 87f2
	defb 016h,000h,049h,000h,047h,005h	; 87f8
	defb 007h,00fh,000h,01dh,000h,005h	; 87fe
	defb 007h,047h,000h,000h,000h,005h	; 8804
	defb 007h,000h,001h,049h,000h,005h	; 880a
	defb 007h,002h,04ah,000h,001h,005h	; 8810
	defb 007h,003h,000h,002h,000h,005h	; 8816
	defb 01ah,002h,000h,001h,003h,019h	; 881c

; ----------------------------------------------------------------------
; DATOS mapa_8822: mapa de la fase 5: columnas de 6 bloques, 80 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (480 bytes)
;   0x8822..0x8a02  (480 bytes)
DATA_mapa_8822:
	defb 001h,002h,003h,000h,001h,007h	; 8822
	defb 013h,000h,001h,000h,00ah,004h	; 8828
	defb 010h,002h,000h,003h,000h,005h	; 882e
	defb 011h,00dh,000h,00dh,00bh,004h	; 8834
	defb 010h,000h,001h,000h,00ah,004h	; 883a
	defb 014h,000h,000h,002h,01ah,006h	; 8840
	defb 013h,00ch,002h,001h,000h,004h	; 8846
	defb 015h,01ch,000h,003h,000h,004h	; 884c
	defb 014h,000h,003h,000h,00bh,008h	; 8852
	defb 013h,00dh,000h,001h,00ah,004h	; 8858
	defb 014h,000h,000h,000h,000h,004h	; 885e
	defb 011h,01ch,002h,001h,000h,004h	; 8864
	defb 010h,001h,000h,000h,01ah,006h	; 886a
	defb 010h,000h,002h,00dh,000h,005h	; 8870
	defb 012h,00ch,000h,003h,000h,004h	; 8876
	defb 013h,000h,000h,000h,000h,004h	; 887c
	defb 010h,001h,000h,000h,00ah,008h	; 8882
	defb 014h,000h,002h,00ch,00bh,007h	; 8888
	defb 015h,01ch,000h,000h,000h,004h	; 888e
	defb 013h,00ch,000h,001h,000h,004h	; 8894
	defb 010h,002h,003h,000h,00ah,008h	; 889a
	defb 010h,000h,000h,003h,01bh,009h	; 88a0
	defb 014h,00dh,001h,000h,000h,007h	; 88a6
	defb 011h,00ch,000h,002h,000h,004h	; 88ac
	defb 010h,01ch,001h,000h,00ah,008h	; 88b2
	defb 012h,00dh,000h,000h,001h,005h	; 88b8
	defb 013h,000h,000h,003h,01bh,009h	; 88be
	defb 010h,002h,000h,00ch,00bh,007h	; 88c4
	defb 011h,000h,001h,002h,01ah,006h	; 88ca
	defb 014h,01ch,003h,000h,00bh,007h	; 88d0
	defb 00ch,000h,000h,000h,00ah,004h	; 88d6
	defb 000h,00dh,000h,00ch,00bh,008h	; 88dc
	defb 000h,001h,000h,000h,000h,000h	; 88e2
	defb 00ch,000h,003h,00ch,000h,000h	; 88e8
	defb 000h,000h,002h,000h,000h,000h	; 88ee
	defb 00dh,002h,000h,001h,00ch,000h	; 88f4
	defb 000h,000h,003h,000h,000h,000h	; 88fa
	defb 00ch,000h,003h,000h,01ch,000h	; 8900
	defb 000h,01ch,000h,000h,00ch,000h	; 8906
	defb 000h,003h,001h,00dh,000h,000h	; 890c
	defb 000h,001h,000h,003h,00bh,007h	; 8912
	defb 000h,000h,002h,000h,00ah,008h	; 8918
	defb 013h,000h,000h,000h,000h,005h	; 891e
	defb 010h,01ch,001h,00ch,00eh,004h	; 8924
	defb 011h,003h,000h,01ch,00fh,004h	; 892a
	defb 012h,00dh,000h,002h,00bh,008h	; 8930
	defb 013h,000h,003h,000h,00ah,007h	; 8936
	defb 010h,01ch,000h,001h,01bh,009h	; 893c
	defb 012h,00dh,000h,001h,00bh,007h	; 8942
	defb 016h,018h,002h,000h,000h,005h	; 8948
	defb 017h,019h,000h,000h,00ah,004h	; 894e
	defb 014h,00ch,000h,00ch,00eh,004h	; 8954
	defb 011h,01ch,000h,003h,00fh,004h	; 895a
	defb 014h,000h,001h,000h,01bh,009h	; 8960
	defb 015h,000h,000h,00dh,00eh,004h	; 8966
	defb 013h,01ch,000h,000h,00fh,004h	; 896c
	defb 016h,018h,000h,002h,01ah,006h	; 8972
	defb 017h,019h,003h,000h,00bh,007h	; 8978
	defb 012h,00ch,000h,000h,001h,004h	; 897e
	defb 013h,01ch,003h,000h,000h,004h	; 8984
	defb 010h,001h,000h,00ch,00bh,008h	; 898a
	defb 010h,000h,002h,000h,01ch,005h	; 8990
	defb 012h,01ch,000h,003h,000h,004h	; 8996
	defb 015h,000h,001h,000h,000h,004h	; 899c
	defb 010h,000h,000h,002h,00ah,008h	; 89a2
	defb 014h,003h,000h,00dh,01bh,009h	; 89a8
	defb 015h,01ch,001h,000h,000h,007h	; 89ae
	defb 013h,00ch,000h,000h,000h,004h	; 89b4
	defb 010h,000h,002h,00ch,00eh,004h	; 89ba
	defb 010h,000h,001h,00dh,00fh,004h	; 89c0
	defb 014h,00dh,000h,003h,000h,007h	; 89c6
	defb 011h,00ch,002h,000h,000h,004h	; 89cc
	defb 010h,000h,003h,01ch,00eh,004h	; 89d2
	defb 010h,000h,000h,001h,00fh,004h	; 89d8
	defb 016h,018h,000h,002h,000h,004h	; 89de
	defb 017h,019h,01ch,000h,000h,004h	; 89e4
	defb 010h,000h,001h,00ch,00eh,004h	; 89ea
	defb 010h,003h,000h,00dh,00fh,004h	; 89f0
	defb 016h,018h,00dh,002h,000h,007h	; 89f6
	defb 017h,019h,001h,000h,003h,008h	; 89fc

; ----------------------------------------------------------------------
; DATOS mapa_8A02: mapa de la fase 6: columnas de 6 bloques, 104 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (624 bytes)
;   0x8a02..0x8c72  (624 bytes)
DATA_mapa_8A02:
	defb 001h,000h,002h,000h,001h,000h	; 8a02
	defb 000h,003h,001h,000h,003h,000h	; 8a08
	defb 002h,000h,004h,002h,000h,000h	; 8a0e
	defb 000h,001h,002h,000h,001h,000h	; 8a14
	defb 005h,000h,003h,002h,000h,000h	; 8a1a
	defb 006h,002h,001h,000h,005h,000h	; 8a20
	defb 007h,001h,000h,003h,007h,000h	; 8a26
	defb 002h,000h,001h,000h,003h,000h	; 8a2c
	defb 00ah,000h,002h,001h,000h,008h	; 8a32
	defb 00bh,000h,001h,000h,003h,009h	; 8a38
	defb 00dh,003h,000h,001h,002h,009h	; 8a3e
	defb 00bh,000h,001h,003h,000h,00ch	; 8a44
	defb 00bh,002h,000h,002h,001h,009h	; 8a4a
	defb 00dh,000h,003h,001h,000h,00ch	; 8a50
	defb 00eh,001h,002h,000h,002h,00fh	; 8a56
	defb 00fh,000h,003h,003h,000h,00eh	; 8a5c
	defb 01bh,000h,002h,000h,01eh,013h	; 8a62
	defb 011h,053h,04fh,04fh,055h,016h	; 8a68
	defb 01ch,001h,000h,003h,01eh,016h	; 8a6e
	defb 012h,000h,002h,001h,01eh,016h	; 8a74
	defb 010h,053h,04fh,04fh,055h,013h	; 8a7a
	defb 019h,000h,002h,003h,020h,017h	; 8a80
	defb 01ch,003h,001h,000h,001h,015h	; 8a86
	defb 011h,000h,002h,002h,000h,016h	; 8a8c
	defb 010h,043h,047h,043h,049h,016h	; 8a92
	defb 01ch,044h,048h,044h,04bh,014h	; 8a98
	defb 011h,001h,000h,001h,020h,013h	; 8a9e
	defb 01dh,000h,003h,000h,01eh,014h	; 8aa4
	defb 01bh,043h,047h,043h,048h,013h	; 8aaa
	defb 011h,044h,048h,044h,04bh,014h	; 8ab0
	defb 01ch,002h,000h,003h,000h,016h	; 8ab6
	defb 012h,000h,003h,001h,001h,013h	; 8abc
	defb 018h,015h,003h,000h,010h,014h	; 8ac2
	defb 01ch,01ch,04dh,04ch,019h,013h	; 8ac8
	defb 011h,016h,002h,001h,011h,016h	; 8ace
	defb 01bh,045h,04ch,011h,01ch,017h	; 8ad4
	defb 01dh,016h,003h,000h,01ch,015h	; 8ada
	defb 011h,011h,04dh,04ch,011h,016h	; 8ae0
	defb 01ch,016h,000h,002h,019h,013h	; 8ae6
	defb 01ah,046h,04ch,011h,012h,014h	; 8aec
	defb 014h,001h,042h,003h,000h,016h	; 8af2
	defb 017h,000h,021h,002h,002h,00fh	; 8af8
	defb 00fh,002h,022h,000h,001h,00eh	; 8afe
	defb 00dh,000h,003h,001h,000h,00ch	; 8b04
	defb 040h,002h,001h,000h,002h,009h	; 8b0a
	defb 023h,03fh,03eh,000h,029h,02ch	; 8b10
	defb 024h,024h,024h,024h,024h,02ch	; 8b16
	defb 025h,027h,02bh,02fh,02ah,009h	; 8b1c
	defb 00dh,000h,003h,002h,000h,00ch	; 8b22
	defb 00eh,002h,001h,000h,001h,00eh	; 8b28
	defb 014h,000h,002h,003h,000h,014h	; 8b2e
	defb 016h,001h,000h,002h,000h,013h	; 8b34
	defb 015h,000h,003h,000h,002h,017h	; 8b3a
	defb 017h,002h,001h,000h,003h,016h	; 8b40
	defb 014h,000h,003h,002h,000h,014h	; 8b46
	defb 015h,001h,000h,001h,003h,016h	; 8b4c
	defb 01bh,002h,001h,000h,01eh,015h	; 8b52
	defb 012h,01ch,000h,003h,01fh,014h	; 8b58
	defb 010h,053h,04fh,04fh,054h,015h	; 8b5e
	defb 019h,000h,02eh,01ch,011h,013h	; 8b64
	defb 019h,053h,04fh,04fh,054h,015h	; 8b6a
	defb 011h,01ch,014h,000h,01fh,014h	; 8b70
	defb 01ch,053h,04fh,04fh,054h,014h	; 8b76
	defb 019h,000h,011h,01ch,019h,017h	; 8b7c
	defb 012h,002h,000h,001h,022h,014h	; 8b82
	defb 018h,000h,003h,002h,000h,014h	; 8b88
	defb 01ch,001h,000h,003h,001h,014h	; 8b8e
	defb 019h,000h,002h,001h,000h,014h	; 8b94
	defb 019h,003h,001h,000h,02eh,014h	; 8b9a
	defb 01ch,000h,001h,002h,01eh,014h	; 8ba0
	defb 019h,002h,003h,000h,01eh,014h	; 8ba6
	defb 019h,001h,000h,001h,020h,014h	; 8bac
	defb 01ch,051h,04fh,04eh,01bh,016h	; 8bb2
	defb 011h,015h,002h,000h,019h,014h	; 8bb8
	defb 01ah,052h,04fh,04eh,010h,014h	; 8bbe
	defb 018h,016h,003h,002h,011h,016h	; 8bc4
	defb 01ch,050h,04fh,04eh,012h,015h	; 8bca
	defb 019h,017h,000h,001h,010h,017h	; 8bd0
	defb 01ch,052h,04fh,04eh,011h,013h	; 8bd6
	defb 019h,017h,002h,000h,012h,016h	; 8bdc
	defb 011h,051h,04fh,04eh,010h,015h	; 8be2
	defb 012h,016h,001h,003h,011h,016h	; 8be8
	defb 012h,051h,04fh,04eh,012h,017h	; 8bee
	defb 010h,014h,003h,000h,01bh,013h	; 8bf4
	defb 011h,050h,04fh,04eh,018h,014h	; 8bfa
	defb 012h,015h,000h,002h,019h,015h	; 8c00
	defb 01bh,052h,04fh,04eh,019h,016h	; 8c06
	defb 01dh,017h,002h,000h,01ah,00eh	; 8c0c
	defb 00eh,001h,02eh,002h,000h,00fh	; 8c12
	defb 00dh,000h,003h,000h,001h,00ch	; 8c18
	defb 040h,002h,001h,003h,03ch,02ch	; 8c1e
	defb 023h,03fh,03eh,000h,03dh,02ch	; 8c24
	defb 024h,024h,041h,035h,028h,02ch	; 8c2a
	defb 024h,02fh,001h,002h,02bh,036h	; 8c30
	defb 034h,003h,000h,001h,03bh,038h	; 8c36
	defb 035h,000h,002h,000h,03bh,038h	; 8c3c
	defb 035h,002h,003h,000h,03bh,039h	; 8c42
	defb 034h,000h,001h,003h,03bh,038h	; 8c48
	defb 033h,002h,000h,000h,03ah,038h	; 8c4e
	defb 032h,000h,002h,001h,037h,036h	; 8c54
	defb 031h,003h,001h,001h,000h,030h	; 8c5a
	defb 002h,000h,000h,002h,003h,000h	; 8c60
	defb 000h,001h,002h,000h,000h,000h	; 8c66
	defb 001h,000h,003h,000h,003h,000h	; 8c6c

; ----------------------------------------------------------------------
; DATOS mapa_8C72: mapa de la fase 7: columnas de 6 bloques, 64 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (384 bytes)
;   0x8c72..0x8df2  (384 bytes)
DATA_mapa_8C72:
	defb 003h,002h,000h,002h,001h,014h	; 8c72
	defb 000h,002h,002h,001h,000h,004h	; 8c78
	defb 012h,003h,000h,002h,002h,005h	; 8c7e
	defb 007h,002h,007h,003h,002h,004h	; 8c84
	defb 012h,001h,012h,002h,003h,006h	; 8c8a
	defb 012h,002h,003h,001h,000h,003h	; 8c90
	defb 003h,001h,000h,013h,001h,000h	; 8c96
	defb 000h,000h,002h,00ah,002h,002h	; 8c9c
	defb 003h,000h,012h,000h,003h,002h	; 8ca2
	defb 012h,002h,008h,001h,000h,000h	; 8ca8
	defb 008h,002h,009h,013h,002h,003h	; 8cae
	defb 004h,003h,007h,00ah,012h,000h	; 8cb4
	defb 00ch,00fh,010h,00dh,007h,001h	; 8cba
	defb 00bh,00fh,010h,00eh,011h,010h	; 8cc0
	defb 007h,000h,002h,00ah,00fh,008h	; 8cc6
	defb 012h,001h,003h,000h,001h,008h	; 8ccc
	defb 007h,002h,001h,00ah,002h,004h	; 8cd2
	defb 001h,003h,003h,01bh,003h,005h	; 8cd8
	defb 002h,01dh,018h,01ch,000h,006h	; 8cde
	defb 011h,00fh,01ah,00fh,001h,003h	; 8ce4
	defb 01ah,019h,00fh,00fh,00fh,010h	; 8cea
	defb 01eh,01ah,00eh,017h,015h,008h	; 8cf0
	defb 01fh,000h,002h,001h,016h,004h	; 8cf6
	defb 007h,001h,003h,000h,002h,005h	; 8cfc
	defb 012h,002h,007h,003h,002h,004h	; 8d02
	defb 01eh,00fh,022h,001h,003h,006h	; 8d08
	defb 001h,011h,021h,002h,003h,002h	; 8d0e
	defb 020h,010h,00fh,026h,023h,010h	; 8d14
	defb 020h,021h,00fh,024h,00fh,01eh	; 8d1a
	defb 01ch,015h,00fh,01ah,00eh,015h	; 8d20
	defb 003h,009h,001h,011h,025h,006h	; 8d26
	defb 001h,002h,000h,002h,003h,001h	; 8d2c
	defb 002h,01dh,027h,028h,029h,001h	; 8d32
	defb 00fh,00eh,00fh,00eh,00fh,00fh	; 8d38
	defb 00dh,00fh,00dh,00fh,00dh,00fh	; 8d3e
	defb 001h,002h,003h,001h,02ah,002h	; 8d44
	defb 02dh,003h,00ah,02ch,002h,003h	; 8d4a
	defb 00fh,029h,01ch,00ch,02bh,001h	; 8d50
	defb 00fh,021h,017h,01ah,02eh,00fh	; 8d56
	defb 00fh,01fh,001h,00fh,00eh,00fh	; 8d5c
	defb 021h,001h,013h,032h,031h,00fh	; 8d62
	defb 033h,002h,00ah,001h,030h,003h	; 8d68
	defb 001h,014h,013h,002h,000h,003h	; 8d6e
	defb 011h,021h,00fh,01dh,00dh,001h	; 8d74
	defb 00fh,021h,02fh,00fh,00eh,003h	; 8d7a
	defb 00fh,010h,00eh,01eh,01eh,002h	; 8d80
	defb 00fh,012h,013h,002h,013h,003h	; 8d86
	defb 01eh,002h,00ah,001h,003h,001h	; 8d8c
	defb 001h,003h,001h,002h,003h,001h	; 8d92
	defb 012h,002h,003h,01ch,00fh,00fh	; 8d98
	defb 034h,003h,011h,010h,011h,00fh	; 8d9e
	defb 02ah,013h,00fh,035h,010h,00fh	; 8da4
	defb 00ah,036h,00eh,001h,036h,00fh	; 8daa
	defb 002h,01ah,02bh,002h,013h,00fh	; 8db0
	defb 003h,003h,034h,001h,003h,001h	; 8db6
	defb 012h,001h,002h,003h,011h,00fh	; 8dbc
	defb 012h,01dh,00fh,029h,011h,00fh	; 8dc2
	defb 015h,00fh,011h,00fh,010h,00fh	; 8dc8
	defb 00ch,00dh,00ch,00fh,010h,00fh	; 8dce
	defb 01ah,00fh,01eh,00fh,012h,001h	; 8dd4
	defb 011h,00fh,01ah,00eh,001h,014h	; 8dda
	defb 00fh,021h,00fh,037h,002h,004h	; 8de0
	defb 007h,033h,013h,001h,003h,004h	; 8de6
	defb 001h,002h,003h,000h,002h,006h	; 8dec

; ----------------------------------------------------------------------
; DATOS mapa_8DF2: mapa de la fase 8: columnas de 6 bloques, 88 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (528 bytes)
;   0x8df2..0x9002  (528 bytes)
DATA_mapa_8DF2:
	defb 038h,001h,003h,001h,002h,003h	; 8df2
	defb 01eh,011h,022h,001h,003h,001h	; 8df8
	defb 039h,00fh,011h,02bh,026h,002h	; 8dfe
	defb 011h,03ch,00dh,02ah,013h,003h	; 8e04
	defb 00fh,03dh,00eh,02ah,03eh,001h	; 8e0a
	defb 03ah,00fh,011h,040h,03fh,001h	; 8e10
	defb 015h,011h,022h,002h,001h,001h	; 8e16
	defb 03bh,002h,001h,001h,003h,008h	; 8e1c
	defb 01fh,001h,002h,003h,01ch,01eh	; 8e22
	defb 00fh,042h,003h,034h,01ch,01eh	; 8e28
	defb 041h,043h,046h,049h,001h,04fh	; 8e2e
	defb 00fh,044h,047h,04ah,04dh,002h	; 8e34
	defb 00fh,045h,048h,04bh,04eh,003h	; 8e3a
	defb 00fh,007h,035h,010h,00fh,001h	; 8e40
	defb 00fh,003h,002h,04ch,00fh,01eh	; 8e46
	defb 00fh,012h,001h,00fh,021h,01eh	; 8e4c
	defb 00fh,058h,001h,002h,01ch,015h	; 8e52
	defb 00fh,013h,052h,012h,003h,049h	; 8e58
	defb 00fh,050h,051h,053h,054h,001h	; 8e5e
	defb 00fh,00eh,002h,012h,055h,002h	; 8e64
	defb 00fh,00dh,003h,007h,00dh,003h	; 8e6a
	defb 011h,05bh,002h,003h,056h,002h	; 8e70
	defb 032h,001h,003h,059h,057h,001h	; 8e76
	defb 046h,003h,002h,001h,05ah,003h	; 8e7c
	defb 001h,002h,001h,002h,003h,001h	; 8e82
	defb 036h,00fh,00fh,00fh,022h,001h	; 8e88
	defb 036h,00fh,00fh,00fh,022h,002h	; 8e8e
	defb 036h,00fh,00fh,00fh,022h,003h	; 8e94
	defb 036h,00fh,00fh,00fh,022h,001h	; 8e9a
	defb 036h,00fh,00fh,00fh,022h,001h	; 8ea0
	defb 05ch,051h,051h,09ch,05dh,002h	; 8ea6
	defb 001h,002h,003h,001h,002h,001h	; 8eac
	defb 038h,002h,003h,002h,003h,001h	; 8eb2
	defb 01eh,012h,007h,003h,026h,003h	; 8eb8
	defb 061h,00fh,012h,001h,05eh,002h	; 8ebe
	defb 011h,062h,047h,060h,05fh,001h	; 8ec4
	defb 00fh,063h,064h,04eh,00fh,014h	; 8eca
	defb 00fh,002h,011h,00fh,02fh,01eh	; 8ed0
	defb 065h,001h,011h,00fh,01eh,01eh	; 8ed6
	defb 00ch,029h,003h,00fh,021h,01eh	; 8edc
	defb 00fh,00fh,00fh,00fh,00fh,01eh	; 8ee2
	defb 02eh,00fh,011h,00eh,00fh,010h	; 8ee8
	defb 02eh,00fh,011h,00dh,00fh,00fh	; 8eee
	defb 00dh,00fh,010h,00fh,011h,00fh	; 8ef4
	defb 00eh,00fh,010h,00fh,011h,00fh	; 8efa
	defb 00fh,011h,02eh,00fh,010h,00fh	; 8f00
	defb 00fh,011h,02eh,00fh,010h,00fh	; 8f06
	defb 00fh,00fh,00fh,00fh,00fh,00fh	; 8f0c
	defb 032h,066h,067h,068h,069h,001h	; 8f12
	defb 017h,00ah,001h,002h,073h,002h	; 8f18
	defb 01ah,013h,06dh,06fh,074h,00fh	; 8f1e
	defb 011h,06ah,06eh,070h,013h,00fh	; 8f24
	defb 00fh,06bh,001h,071h,075h,00fh	; 8f2a
	defb 00fh,00dh,002h,072h,00ah,00fh	; 8f30
	defb 01ah,00eh,003h,01dh,076h,00fh	; 8f36
	defb 011h,06ch,001h,00fh,00fh,00fh	; 8f3c
	defb 015h,00fh,00fh,00fh,00fh,00fh	; 8f42
	defb 016h,01ah,00fh,07bh,065h,00fh	; 8f48
	defb 061h,00fh,00fh,07ch,04ch,00fh	; 8f4e
	defb 077h,062h,062h,047h,07dh,00fh	; 8f54
	defb 078h,079h,063h,064h,07eh,00fh	; 8f5a
	defb 02dh,02ah,003h,04ch,00fh,00fh	; 8f60
	defb 00fh,07fh,002h,07ah,00fh,008h	; 8f66
	defb 00fh,002h,001h,003h,00eh,009h	; 8f6c
	defb 00fh,001h,003h,002h,00fh,055h	; 8f72
	defb 065h,012h,084h,003h,088h,00fh	; 8f78
	defb 01ah,007h,014h,000h,086h,00fh	; 8f7e
	defb 080h,012h,008h,001h,00ah,00fh	; 8f84
	defb 080h,081h,014h,01dh,087h,00fh	; 8f8a
	defb 01ah,082h,085h,00fh,02eh,00fh	; 8f90
	defb 011h,083h,08bh,08ah,089h,00fh	; 8f96
	defb 00fh,003h,001h,003h,00fh,05dh	; 8f9c
	defb 00fh,001h,002h,003h,00fh,00ch	; 8fa2
	defb 08ch,08dh,08dh,08eh,03ah,010h	; 8fa8
	defb 00fh,00fh,00fh,00fh,08fh,00fh	; 8fae
	defb 00fh,00fh,00fh,00fh,010h,00fh	; 8fb4
	defb 00fh,00fh,00fh,00fh,010h,00fh	; 8fba
	defb 00fh,00fh,00fh,02fh,023h,00fh	; 8fc0
	defb 00fh,00fh,077h,090h,00fh,00fh	; 8fc6
	defb 00fh,00fh,00fh,00fh,00fh,00fh	; 8fcc
	defb 091h,00fh,00fh,00fh,00fh,01eh	; 8fd2
	defb 01eh,017h,00eh,03ah,017h,017h	; 8fd8
	defb 015h,01ah,094h,088h,00fh,015h	; 8fde
	defb 016h,00fh,025h,092h,00fh,016h	; 8fe4
	defb 01ah,00fh,093h,07ah,00fh,010h	; 8fea
	defb 011h,094h,003h,001h,088h,00fh	; 8ff0
	defb 00fh,093h,002h,003h,07ah,00fh	; 8ff6
	defb 05bh,002h,001h,002h,001h,066h	; 8ffc

; ----------------------------------------------------------------------
; DATOS mapa_9002: mapa de la fase 9: columnas de 6 bloques, 112 columnas, las
;   que cubre el recorrido (p09:BB86); lo leen p00:526D (672 bytes)
;   0x9002..0x92a2  (672 bytes)
DATA_mapa_9002:
	defb 001h,002h,003h,003h,001h,003h	; 9002
	defb 003h,003h,003h,002h,002h,002h	; 9008
	defb 002h,003h,013h,02ch,003h,002h	; 900e
	defb 007h,001h,013h,083h,003h,001h	; 9014
	defb 008h,002h,01ch,083h,002h,003h	; 901a
	defb 095h,002h,046h,000h,003h,001h	; 9020
	defb 01fh,003h,002h,002h,038h,003h	; 9026
	defb 012h,002h,001h,003h,071h,002h	; 902c
	defb 001h,003h,038h,002h,001h,002h	; 9032
	defb 002h,001h,032h,003h,001h,003h	; 9038
	defb 003h,013h,08bh,007h,002h,034h	; 903e
	defb 007h,02ah,001h,003h,001h,01eh	; 9044
	defb 030h,002h,01dh,029h,015h,017h	; 904a
	defb 015h,03ah,00fh,00dh,016h,01eh	; 9050
	defb 016h,01eh,088h,021h,017h,015h	; 9056
	defb 01eh,017h,080h,017h,01eh,016h	; 905c
	defb 015h,01eh,080h,017h,017h,01eh	; 9062
	defb 016h,03bh,002h,001h,01ch,01eh	; 9068
	defb 01fh,001h,026h,02ch,002h,059h	; 906e
	defb 012h,026h,015h,004h,002h,001h	; 9074
	defb 002h,003h,016h,01eh,003h,06eh	; 907a
	defb 038h,001h,078h,058h,001h,01eh	; 9080
	defb 015h,002h,01dh,029h,013h,015h	; 9086
	defb 016h,017h,080h,051h,015h,016h	; 908c
	defb 01eh,015h,080h,017h,015h,01eh	; 9092
	defb 01eh,016h,024h,061h,08dh,016h	; 9098
	defb 046h,066h,067h,068h,05bh,049h	; 909e
	defb 083h,001h,002h,003h,003h,001h	; 90a4
	defb 00fh,028h,02ch,02ah,001h,002h	; 90aa
	defb 00eh,00dh,00fh,021h,029h,014h	; 90b0
	defb 00fh,017h,00fh,08ch,00fh,01eh	; 90b6
	defb 00fh,05dh,00ah,001h,066h,015h	; 90bc
	defb 00fh,001h,013h,003h,002h,016h	; 90c2
	defb 00eh,002h,02ah,002h,001h,01eh	; 90c8
	defb 00fh,012h,06eh,026h,01dh,010h	; 90ce
	defb 00fh,061h,072h,036h,00fh,00fh	; 90d4
	defb 03ah,02dh,001h,00ah,011h,00fh	; 90da
	defb 091h,02dh,002h,003h,024h,00fh	; 90e0
	defb 01eh,012h,02ah,002h,003h,001h	; 90e6
	defb 043h,00fh,021h,001h,003h,002h	; 90ec
	defb 00fh,00fh,021h,096h,036h,00fh	; 90f2
	defb 066h,011h,00dh,032h,00ah,00fh	; 90f8
	defb 050h,066h,05bh,00ah,050h,00fh	; 90fe
	defb 007h,001h,002h,001h,003h,00fh	; 9104
	defb 017h,012h,026h,007h,052h,00fh	; 910a
	defb 078h,007h,013h,01ah,00fh,017h	; 9110
	defb 027h,028h,087h,033h,066h,01eh	; 9116
	defb 00fh,00fh,076h,003h,031h,015h	; 911c
	defb 00fh,05bh,001h,003h,074h,016h	; 9122
	defb 002h,003h,001h,002h,003h,049h	; 9128
	defb 001h,003h,002h,001h,001h,003h	; 912e
	defb 003h,003h,038h,002h,003h,001h	; 9134
	defb 002h,00ah,097h,003h,038h,001h	; 913a
	defb 001h,002h,002h,013h,095h,003h	; 9140
	defb 053h,003h,001h,078h,07ch,002h	; 9146
	defb 03bh,097h,002h,001h,003h,001h	; 914c
	defb 01dh,027h,00fh,00fh,028h,029h	; 9152
	defb 011h,00fh,00fh,00fh,00fh,00fh	; 9158
	defb 024h,00fh,00fh,098h,00fh,056h	; 915e
	defb 043h,098h,00fh,00fh,00fh,015h	; 9164
	defb 065h,00fh,099h,00fh,00dh,016h	; 916a
	defb 080h,00fh,00fh,099h,00fh,055h	; 9170
	defb 024h,099h,00fh,098h,09ah,010h	; 9176
	defb 011h,00fh,09ah,00fh,00fh,00fh	; 917c
	defb 066h,067h,00fh,068h,00fh,00fh	; 9182
	defb 084h,001h,002h,003h,066h,00fh	; 9188
	defb 01ch,042h,012h,002h,001h,034h	; 918e
	defb 00dh,03bh,001h,001h,002h,017h	; 9194
	defb 00fh,007h,05ah,01dh,027h,01eh	; 919a
	defb 02dh,002h,071h,074h,099h,010h	; 91a0
	defb 04dh,001h,014h,084h,00fh,00fh	; 91a6
	defb 061h,023h,007h,001h,09ah,00fh	; 91ac
	defb 024h,09ah,007h,001h,09ah,07dh	; 91b2
	defb 011h,05bh,002h,003h,01eh,015h	; 91b8
	defb 029h,001h,001h,003h,071h,016h	; 91be
	defb 09ah,012h,05ah,027h,09ah,022h	; 91c4
	defb 00dh,002h,014h,091h,099h,00fh	; 91ca
	defb 099h,032h,007h,013h,098h,09ah	; 91d0
	defb 09ah,099h,002h,00ah,00fh,00fh	; 91d6
	defb 09bh,09ah,001h,002h,09ah,098h	; 91dc
	defb 099h,09bh,029h,001h,099h,010h	; 91e2
	defb 09bh,09ah,098h,027h,09ah,01eh	; 91e8
	defb 09ah,099h,09ah,09bh,021h,01eh	; 91ee
	defb 099h,099h,099h,099h,09ah,04bh	; 91f4
	defb 09ah,098h,09ah,09bh,099h,09ah	; 91fa
	defb 098h,09bh,09bh,099h,09ah,098h	; 9200
	defb 09bh,09bh,098h,09ah,099h,09ah	; 9206
	defb 09bh,09ah,099h,09ah,098h,098h	; 920c
	defb 001h,014h,002h,066h,067h,00fh	; 9212
	defb 026h,033h,01dh,081h,002h,001h	; 9218
	defb 031h,044h,00fh,061h,027h,015h	; 921e
	defb 08ch,079h,08ch,00fh,00eh,016h	; 9224
	defb 00fh,022h,066h,02fh,017h,01eh	; 922a
	defb 00fh,02dh,001h,002h,059h,014h	; 9230
	defb 044h,02dh,014h,01dh,052h,010h	; 9236
	defb 061h,00dh,011h,00fh,00fh,00fh	; 923c
	defb 011h,00dh,080h,09ah,00fh,00fh	; 9242
	defb 011h,00fh,024h,00fh,09ah,010h	; 9248
	defb 091h,00fh,00fh,00fh,099h,01eh	; 924e
	defb 01eh,091h,00fh,041h,015h,015h	; 9254
	defb 015h,017h,011h,017h,016h,016h	; 925a
	defb 016h,045h,001h,002h,074h,01eh	; 9260
	defb 095h,001h,002h,02ch,00ah,017h	; 9266
	defb 007h,002h,00ah,046h,001h,008h	; 926c
	defb 024h,029h,00ah,033h,027h,006h	; 9272
	defb 011h,00fh,00fh,011h,00fh,015h	; 9278
	defb 024h,00fh,00fh,00fh,00fh,016h	; 927e
	defb 015h,03ah,00fh,00fh,021h,01eh	; 9284
	defb 016h,017h,03ah,077h,017h,01eh	; 928a
	defb 030h,074h,080h,015h,030h,014h	; 9290
	defb 012h,002h,080h,016h,003h,001h	; 9296
	defb 001h,003h,036h,033h,001h,002h	; 929c

; ----------------------------------------------------------------------
; DATOS bloques_por_fase: 9 punteros, uno por fase: los bloques de 4 x 4
;   caracteres de cada fase (p00:5264: 0x92A0 + 2 x fase); lo leen p00:5267
;   (18 bytes)
;   0x92a2..0x92b4  (18 bytes)
DATA_bloques_por_fase:
	defw 092f4h,09604h,09964h,09be4h,0a054h,0a1e4h,0a704h,0a704h,0a704h	; 92a2

; ----------------------------------------------------------------------
; DATOS bloques_comunes: los bloques 0 a 3, comunes a todas las fases: 16
;   bytes cada uno, cuatro filas de cuatro caracteres (p00:5278); lo leen
;   p00:5278 (64 bytes)
;   0x92b4..0x92f4  (64 bytes)
DATA_bloques_comunes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92b4  ................
	defb 000h,000h,000h,000h,000h,025h,000h,000h,000h,000h,000h,000h,000h,000h,000h,024h	; 92c4  .....%.........$
	defb 000h,000h,000h,000h,024h,000h,000h,000h,000h,000h,025h,000h,000h,000h,000h,000h	; 92d4  ....$.....%.....
	defb 000h,000h,000h,025h,000h,000h,000h,000h,024h,000h,000h,000h,000h,000h,000h,000h	; 92e4  ...%....$.......

; ----------------------------------------------------------------------
; DATOS bloques_92F4: los 49 bloques de la fase 1 (del 4 al 52 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres; lo leen p00:5282 (784
;   bytes)
;   0x92f4..0x9604  (784 bytes)
DATA_bloques_92F4:
	defb 000h,000h,000h,000h,050h,052h,053h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 92f4  ....PRST........
	defb 000h,000h,000h,000h,051h,052h,053h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 9304  ....QRST........
	defb 000h,05eh,05fh,060h,051h,059h,05ah,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; 9314  .^_`QYZ[........
	defb 05fh,060h,05fh,060h,058h,059h,05ah,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; 9324  _`_`XYZ[........
	defb 062h,063h,064h,065h,058h,059h,05ah,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; 9334  bcdeXYZ[........
	defb 05ch,05dh,05ch,05dh,058h,059h,05ah,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; 9344  \]\]XYZ[........
	defb 05ch,05ch,05dh,062h,058h,059h,05ah,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; 9354  \\]bXYZ[........
	defb 05fh,060h,061h,000h,058h,059h,05ah,056h,000h,000h,000h,000h,000h,000h,000h,000h	; 9364  _`a.XYZV........
	defb 000h,000h,000h,000h,051h,052h,053h,057h,000h,000h,000h,000h,000h,000h,000h,000h	; 9374  ....QRSW........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,05eh,05fh,061h,05eh,062h,065h,06ch	; 9384  .........^_a^bel
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05eh,05fh,060h,061h	; 9394  ............^_`a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,068h,065h,06bh,06dh	; 93a4  ............hekm
	defb 000h,000h,05eh,060h,000h,000h,068h,069h,05eh,05fh,066h,069h,068h,069h,063h,069h	; 93b4  ..^`..hi^_fihici
	defb 066h,06ah,06bh,06dh,06ah,062h,06ah,065h,062h,06bh,063h,06bh,06bh,062h,06bh,062h	; 93c4  fjkmjbjebkckkbkb
	defb 000h,000h,000h,000h,061h,000h,000h,000h,06ch,000h,000h,000h,06ah,060h,05fh,061h	; 93d4  ....a...l...j`_a
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05eh,05fh,060h,05fh	; 93e4  ............^_`_
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,05fh,060h,061h	; 93f4  ............`_`a
	defb 06eh,06fh,070h,06fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9404  nopo............
	defb 06fh,070h,06fh,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9414  opop............
	defb 072h,073h,074h,075h,06eh,06fh,070h,06fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9424  rstunopo........
	defb 072h,073h,074h,075h,075h,074h,073h,07ch,06eh,079h,07ah,07dh,000h,06eh,070h,071h	; 9434  rstuuts|nyz}.npq
	defb 072h,073h,074h,075h,070h,06fh,070h,071h,000h,000h,000h,000h,000h,000h,000h,000h	; 9444  rstupopq........
	defb 072h,073h,074h,075h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9454  rstu............
	defb 06eh,06fh,070h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9464  nopq............
	defb 073h,072h,07bh,072h,075h,079h,077h,07ah,075h,075h,07bh,07dh,070h,06fh,070h,071h	; 9474  sr{ruywzuu{}popq
	defb 077h,072h,07bh,074h,07bh,073h,07ah,07bh,075h,07bh,07ah,072h,074h,079h,07bh,075h	; 9484  wr{t{sz{u{zrty{u
	defb 072h,076h,07ah,077h,07ah,07bh,078h,074h,078h,075h,07ah,07bh,073h,076h,079h,077h	; 9494  rvzwz{xtxuz{svyw
	defb 072h,073h,074h,075h,06eh,070h,06fh,071h,000h,000h,000h,000h,000h,000h,000h,000h	; 94a4  rstunpoq........
	defb 070h,06fh,070h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94b4  popq............
	defb 07fh,091h,092h,080h,07eh,083h,09ah,09eh,08ah,089h,0afh,09ah,090h,08dh,0a5h,09bh	; 94c4  ....~...........
	defb 081h,0aeh,0aeh,094h,084h,0afh,0aeh,0afh,08bh,085h,086h,087h,0a5h,08eh,08fh,0abh	; 94d4  ................
	defb 0aeh,0aeh,0adh,095h,0aeh,0afh,0adh,09fh,088h,08ch,0a1h,0a8h,0a2h,0a3h,0a4h,0ach	; 94e4  ................
	defb 096h,097h,09ch,09dh,099h,0a0h,0a6h,000h,0a9h,0aah,000h,000h,05eh,05fh,060h,061h	; 94f4  ............^_`a
	defb 000h,000h,000h,04dh,04ah,04bh,04ch,0a1h,07ah,07bh,053h,07ch,07fh,095h,080h,05bh	; 9504  ...MJKL.z{S|...[
	defb 05dh,05eh,073h,074h,077h,05fh,0adh,0adh,0adh,0adh,054h,058h,0ach,057h,0a4h,0a8h	; 9514  ]^stw_....TX.W..
	defb 092h,075h,076h,0adh,054h,078h,079h,0aah,0a2h,0a3h,07dh,034h,096h,097h,098h,081h	; 9524  .uv.Txy...}4....
	defb 0aeh,0aeh,06dh,048h,055h,056h,049h,0adh,07eh,0abh,0adh,0adh,099h,09ah,0ach,0adh	; 9534  ..mHUVI.~.......
	defb 0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9544  ................
	defb 045h,046h,08ch,08dh,0adh,0adh,090h,0a7h,0ach,08bh,0a9h,000h,08eh,08fh,000h,000h	; 9554  EF..............
	defb 0a6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9564  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,06eh,031h,059h,032h,071h	; 9574  ...........n1Y2q
	defb 000h,000h,000h,000h,000h,000h,000h,000h,04eh,04fh,050h,051h,033h,05ah,072h,0adh	; 9584  ........NOPQ3Zr.
	defb 000h,000h,039h,03ah,000h,052h,040h,041h,06fh,070h,06bh,07bh,0ach,091h,08ah,0a5h	; 9594  ..9:.R@Aopk{....
	defb 036h,037h,0adh,03dh,03bh,03ch,088h,06ah,030h,069h,0a0h,044h,043h,09fh,047h,0ach	; 95a4  67.=.<.j0i.DC.G.
	defb 038h,000h,000h,000h,03eh,03fh,000h,000h,0adh,042h,000h,000h,089h,06ch,000h,000h	; 95b4  8...>?...B...l..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0b3h,0b4h,0b5h,0b3h,0b6h,0b7h,0b8h	; 95c4  ................
	defb 0b9h,0bah,0bah,0bbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95d4  ................
	defb 04ah,04bh,04bh,04ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95e4  JKKL............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,045h,046h,044h,047h,048h,049h	; 95f4  .........DEFDGHI

; ----------------------------------------------------------------------
; DATOS bloques_9604: los 54 bloques de la fase 2 (del 4 al 57 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres; lo leen p00:5282 (864
;   bytes)
;   0x9604..0x9964  (864 bytes)
DATA_bloques_9604:
	defb 000h,071h,051h,052h,072h,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 9604  .qQRr\]^........
	defb 051h,052h,051h,052h,05bh,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 9614  QRQR[\]^........
	defb 076h,06ah,06bh,06ch,000h,075h,05fh,060h,000h,000h,000h,000h,000h,000h,000h,000h	; 9624  vjkl.u_`........
	defb 069h,06ah,06bh,06ch,05fh,060h,05fh,060h,000h,000h,000h,000h,000h,000h,000h,000h	; 9634  ijkl_`_`........
	defb 069h,06ah,06bh,064h,05fh,060h,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9644  ijkd_`w.........
	defb 061h,062h,063h,064h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9654  abcd............
	defb 061h,06ah,06bh,06ch,000h,075h,05fh,060h,000h,000h,000h,000h,000h,000h,000h,000h	; 9664  ajkl.u_`........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,071h,052h	; 9674  ..............qR
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,051h,052h,051h,052h	; 9684  ............QRQR
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,051h,073h,000h,000h	; 9694  ............Qs..
	defb 051h,07ah,059h,05ah,05bh,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 96a4  QzYZ[\]^........
	defb 057h,058h,059h,05ah,05bh,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 96b4  WXYZ[\]^........
	defb 057h,058h,079h,052h,05bh,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 96c4  WXyR[\]^........
	defb 051h,052h,073h,000h,05bh,05ch,05dh,074h,000h,000h,000h,000h,000h,000h,000h,000h	; 96d4  QRs.[\]t........
	defb 069h,06ah,06bh,078h,05fh,060h,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96e4  ijkx_`w.........
	defb 000h,000h,000h,000h,000h,000h,071h,07ah,000h,072h,057h,058h,000h,070h,05bh,05ch	; 96f4  ......qz.rWX.p[\
	defb 071h,074h,000h,000h,05bh,05ch,074h,000h,059h,05ah,06eh,000h,05dh,05eh,06dh,000h	; 9704  qt..[\t.YZn.]^m.
	defb 072h,066h,06bh,06ch,06fh,068h,067h,068h,076h,069h,06ah,06bh,000h,076h,061h,062h	; 9714  rfklohghvijk.vab
	defb 069h,06ah,06bh,074h,065h,066h,06bh,06eh,06ch,065h,07bh,077h,061h,078h,000h,000h	; 9724  ijktefknle{wax..
	defb 000h,000h,071h,073h,000h,072h,05dh,05eh,000h,06fh,057h,058h,000h,070h,05bh,05ch	; 9734  ..qs.r]^.oWX.p[\
	defb 000h,000h,000h,000h,079h,051h,052h,07ah,059h,05ah,057h,058h,05dh,05eh,05bh,05ch	; 9744  ....yQRzYZWX]^[\
	defb 000h,000h,000h,000h,053h,074h,000h,000h,059h,05ah,074h,000h,05dh,05eh,06eh,000h	; 9754  ....St..YZt.]^n.
	defb 057h,058h,059h,05ah,06ah,06bh,069h,06ah,067h,068h,065h,066h,063h,064h,061h,07bh	; 9764  WXYZjkijghefcda{
	defb 079h,052h,07ah,073h,06bh,06ch,069h,06dh,067h,068h,065h,078h,05fh,060h,077h,000h	; 9774  yRzsklimghex_`w.
	defb 076h,06ah,06bh,06ch,000h,075h,05fh,077h,000h,000h,000h,000h,000h,000h,000h,000h	; 9784  vjkl.u_w........
	defb 069h,06ah,06ch,078h,075h,060h,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9794  ijlxu`w.........
	defb 069h,06ah,06bh,06ch,07ch,064h,067h,068h,000h,000h,06fh,06eh,000h,000h,076h,06eh	; 97a4  ijkl|dgh..on..vn
	defb 069h,06eh,000h,000h,07bh,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97b4  in..{w..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,072h,053h,054h,074h	; 97c4  ............rSTt
	defb 000h,071h,051h,07ah,072h,05ch,05dh,05eh,06fh,058h,059h,05ah,070h,05ch,05dh,05eh	; 97d4  .qQzr\]^oXYZp\]^
	defb 057h,058h,059h,06dh,05bh,05ch,05dh,06eh,059h,05ah,058h,079h,05dh,05eh,05bh,05ch	; 97e4  WXYm[\]nYZXy]^[\
	defb 000h,000h,000h,000h,000h,000h,000h,000h,051h,073h,000h,000h,05dh,06eh,000h,000h	; 97f4  ........Qs..]n..
	defb 06fh,058h,059h,05ah,070h,05ch,05dh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 9804  oXYZp\]^........
	defb 057h,06dh,000h,000h,05bh,05eh,074h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9814  Wm..[^t.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,072h,056h,000h,000h,070h,05ch	; 9824  ..........rV..p\
	defb 000h,071h,051h,07ah,072h,05ch,05dh,05eh,057h,058h,059h,05ah,05bh,05ch,05dh,05eh	; 9834  .qQzr\]^WXYZ[\]^
	defb 053h,054h,055h,074h,05bh,05ch,05dh,06dh,059h,05ah,058h,079h,05dh,05eh,05bh,05ch	; 9844  STUt[\]mYZXy]^[\
	defb 000h,000h,06fh,06ch,000h,000h,075h,07ch,000h,000h,000h,000h,000h,000h,000h,000h	; 9854  ..ol..u|........
	defb 069h,06ah,06bh,06ch,065h,066h,067h,068h,076h,069h,06ah,06bh,000h,076h,061h,062h	; 9864  ijklefghvijk.vab
	defb 069h,06ah,06bh,074h,065h,066h,06bh,06eh,070h,065h,07bh,077h,076h,078h,000h,000h	; 9874  ijktefknpe{wvx..
	defb 070h,06ah,06bh,06ch,075h,060h,07ch,068h,000h,000h,070h,06bh,000h,000h,076h,062h	; 9884  pjklu`|h..pk..vb
	defb 057h,058h,059h,05ah,06ah,06bh,069h,06ah,067h,068h,065h,066h,065h,066h,067h,068h	; 9894  WXYZjkijghefefgh
	defb 057h,058h,059h,06eh,06ah,06bh,069h,06dh,067h,068h,065h,06eh,063h,064h,07bh,077h	; 98a4  WXYnjkimghencd{w
	defb 053h,074h,000h,000h,05dh,06eh,000h,000h,057h,058h,054h,074h,05bh,05ch,05dh,079h	; 98b4  St..]n..WXTt[\]y
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,072h,053h,079h,052h	; 98c4  ............rSyR
	defb 06fh,06ah,06bh,06dh,075h,060h,07ch,06eh,000h,000h,06fh,06dh,000h,000h,076h,06eh	; 98d4  ojkmu`|n..om..vn
	defb 057h,058h,059h,05ah,07ch,06bh,069h,07bh,06fh,068h,065h,06dh,070h,067h,068h,06eh	; 98e4  WXYZ|ki{ohempghn
	defb 069h,06ah,06bh,06ch,065h,066h,06bh,069h,06ch,065h,07bh,077h,065h,06eh,000h,000h	; 98f4  ijklefkile{wen..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,072h,053h,054h,055h,06fh,05ch,05dh,05eh	; 9904  ........rSTUo\]^
	defb 000h,000h,000h,000h,000h,000h,000h,000h,053h,054h,074h,000h,05bh,05ch,05dh,06dh	; 9914  ........STt.[\]m
	defb 000h,071h,051h,07ah,072h,05ch,05dh,05eh,06fh,058h,059h,05ah,075h,060h,07ch,062h	; 9924  .qQzr\]^oXYZu`|b
	defb 053h,054h,055h,074h,065h,066h,06bh,06eh,070h,065h,07bh,077h,063h,078h,000h,000h	; 9934  STUtefknpe{wcx..
	defb 076h,069h,06ah,06bh,000h,076h,061h,062h,000h,000h,000h,000h,000h,000h,000h,000h	; 9944  vijk.vab........
	defb 059h,05ah,058h,079h,063h,064h,062h,078h,000h,000h,000h,000h,000h,000h,000h,000h	; 9954  YZXycdbx........

; ----------------------------------------------------------------------
; DATOS bloques_9964: los 40 bloques de la fase 3 (del 4 al 43 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres; lo leen p00:5282 (640
;   bytes)
;   0x9964..0x9be4  (640 bytes)
DATA_bloques_9964:
	defb 000h,06dh,06bh,06ah,059h,050h,051h,052h,000h,000h,000h,000h,000h,000h,000h,000h	; 9964  .mkjYPQR........
	defb 06ah,06ah,06bh,06ch,050h,051h,052h,053h,000h,000h,000h,000h,000h,000h,000h,000h	; 9974  jjklPQRS........
	defb 06ah,06bh,06ch,06bh,050h,051h,052h,053h,000h,000h,000h,000h,000h,000h,000h,000h	; 9984  jklkPQRS........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,068h,066h,067h,068h	; 9994  ............hfgh
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,068h,066h,000h,000h	; 99a4  ............hf..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,067h,068h	; 99b4  ..............gh
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,059h,050h,051h,052h	; 99c4  ............YPQR
	defb 000h,000h,000h,000h,000h,000h,000h,000h,059h,054h,050h,051h,053h,050h,051h,052h	; 99d4  ........YTPQSPQR
	defb 000h,000h,000h,000h,000h,000h,000h,000h,054h,055h,058h,052h,050h,051h,052h,053h	; 99e4  ........TUXRPQRS
	defb 000h,000h,000h,000h,000h,000h,000h,000h,054h,055h,058h,05ah,050h,051h,052h,053h	; 99f4  ........TUXZPQRS
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,051h,052h,05ah	; 9a04  ............PQRZ
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,059h,055h,059h,055h,053h,051h	; 9a14  ..........YUYUSQ
	defb 000h,000h,000h,000h,059h,055h,056h,058h,052h,051h,050h,054h,050h,051h,055h,053h	; 9a24  ....YUVXRQPTPQUS
	defb 059h,056h,059h,058h,053h,054h,051h,050h,056h,055h,051h,052h,050h,051h,052h,053h	; 9a34  YVYXSTQPVUQRPQRS
	defb 050h,055h,056h,054h,051h,053h,055h,056h,052h,054h,058h,051h,055h,057h,053h,050h	; 9a44  PUVTQSUVRTXQUWSP
	defb 052h,056h,059h,05ah,053h,054h,051h,050h,056h,055h,051h,052h,050h,051h,052h,053h	; 9a54  RVYZSTQPVUQRPQRS
	defb 000h,000h,000h,000h,050h,055h,056h,05ah,052h,051h,050h,054h,050h,051h,055h,053h	; 9a64  ....PUVZRQPTPQUS
	defb 000h,000h,000h,000h,000h,000h,000h,000h,055h,058h,05ah,000h,050h,051h,052h,053h	; 9a74  ........UXZ.PQRS
	defb 064h,05bh,05ch,05dh,000h,064h,063h,062h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a84  d[\].dcb........
	defb 05eh,05fh,05ch,05bh,05bh,05ch,060h,05dh,000h,000h,000h,000h,000h,000h,000h,000h	; 9a94  ^_\[[\`]........
	defb 05bh,05ch,05dh,05eh,05eh,05fh,060h,05dh,061h,065h,000h,000h,000h,000h,000h,000h	; 9aa4  [\]^^_`]ae......
	defb 05bh,05ch,05dh,05eh,05fh,060h,05bh,05ch,064h,061h,063h,060h,000h,000h,000h,000h	; 9ab4  [\]^_`[\dac`....
	defb 05bh,05ch,05dh,05eh,05fh,060h,05bh,05ch,05fh,060h,064h,063h,000h,000h,000h,000h	; 9ac4  [\]^_`[\_`dc....
	defb 05bh,05ch,05dh,05eh,05fh,060h,05bh,05ch,060h,061h,062h,065h,000h,000h,000h,000h	; 9ad4  [\]^_`[\`abe....
	defb 05bh,05ch,05dh,05eh,05dh,060h,05bh,05dh,05eh,05bh,05eh,05dh,061h,05eh,060h,063h	; 9ae4  [\]^]`[]^[^]a^`c
	defb 05bh,05ch,05dh,05eh,05fh,060h,05bh,05ch,000h,064h,060h,063h,000h,000h,000h,000h	; 9af4  [\]^_`[\.d`c....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,06dh,069h,000h,000h,064h,061h	; 9b04  ..........mi..da
	defb 000h,000h,000h,000h,000h,000h,000h,000h,06ah,06bh,06ch,06bh,05fh,060h,061h,063h	; 9b14  ........jklk_`ac
	defb 000h,000h,000h,000h,000h,000h,000h,000h,06ah,06eh,000h,000h,060h,065h,000h,000h	; 9b24  ........jn..`e..
	defb 060h,05dh,063h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b34  `]ce............
	defb 000h,000h,064h,063h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b44  ..dc............
	defb 06bh,06ch,06eh,000h,050h,051h,052h,05ah,000h,000h,000h,000h,000h,000h,000h,000h	; 9b54  kln.PQRZ........
	defb 060h,062h,060h,054h,06fh,074h,075h,064h,05ah,076h,077h,059h,05fh,057h,057h,06fh	; 9b64  `b`TotudZvwY_WWo
	defb 050h,055h,056h,054h,051h,06fh,055h,056h,065h,062h,060h,06fh,06fh,078h,079h,000h	; 9b74  PUVTQoUVeb`ooxy.
	defb 060h,060h,062h,05eh,06fh,070h,071h,064h,05ah,072h,073h,059h,061h,057h,057h,063h	; 9b84  ``b^opqdZrsYaWWc
	defb 000h,07ah,07bh,000h,05ah,057h,057h,059h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b94  .z{.ZWWY........
	defb 06eh,068h,067h,066h,06ah,06ah,06bh,06ch,000h,000h,000h,000h,000h,000h,000h,000h	; 9ba4  nhgfjjkl........
	defb 067h,068h,068h,06dh,06ah,069h,069h,069h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bb4  ghhmjiii........
	defb 056h,058h,055h,054h,050h,051h,052h,053h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bc4  VXUTPQRS........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,06ah,06bh,06ch,069h,050h,051h,052h,053h	; 9bd4  ........jkliPQRS

; ----------------------------------------------------------------------
; DATOS bloques_9BE4: los 71 bloques de la fase 4 (del 4 al 74 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres (sigue en el banco 15,
;   en 0xA000); lo leen p00:5282 (1052 bytes)
;   0x9be4..0xa000  (1052 bytes)
DATA_bloques_9BE4:
	defb 000h,000h,000h,000h,060h,054h,055h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 9be4  ....`TUT........
	defb 000h,000h,000h,000h,055h,054h,055h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bf4  ....UTUT........
	defb 072h,058h,059h,058h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c04  rXYX............
	defb 059h,058h,059h,058h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c14  YXYX............
	defb 06eh,06fh,06eh,06fh,056h,057h,056h,057h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c24  nonoVWVW........
	defb 06eh,06fh,06eh,06fh,068h,068h,068h,068h,06fh,06eh,06fh,06eh,068h,068h,068h,068h	; 9c34  nonohhhhononhhhh
	defb 000h,000h,000h,000h,000h,062h,065h,062h,060h,06ah,06dh,06ah,061h,068h,068h,068h	; 9c44  .....beb`jmjahhh
	defb 000h,000h,000h,000h,065h,064h,063h,062h,06dh,06bh,06ch,06ah,068h,068h,068h,068h	; 9c54  ....edcbmkljhhhh
	defb 000h,000h,000h,000h,065h,062h,065h,062h,06dh,06ah,06dh,06ah,068h,068h,068h,068h	; 9c64  ....ebebmjmjhhhh
	defb 000h,000h,000h,000h,065h,062h,065h,000h,06dh,06ah,06dh,070h,068h,068h,068h,071h	; 9c74  ....ebe.mjmphhhq
	defb 055h,070h,000h,000h,068h,071h,000h,000h,06fh,06eh,000h,000h,068h,071h,000h,000h	; 9c84  Up..hq..on..hq..
	defb 000h,000h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c94  ..D.............
	defb 000h,000h,000h,000h,000h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h	; 9ca4  .....D.........D
	defb 05bh,05ah,05bh,05ah,07ah,07ah,07ah,07ah,06fh,06eh,06fh,06eh,07ah,07ah,07ah,07ah	; 9cb4  [Z[Zzzzzononzzzz
	defb 06eh,06fh,06eh,06fh,061h,068h,068h,068h,06fh,06eh,06fh,06eh,061h,068h,068h,068h	; 9cc4  nonoahhhononahhh
	defb 06eh,06fh,06eh,06fh,068h,068h,068h,071h,06fh,06eh,06fh,06eh,068h,068h,068h,071h	; 9cd4  nonohhhqononhhhq
	defb 068h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ce4  hq..............
	defb 068h,071h,06eh,06fh,000h,000h,061h,068h,000h,000h,06fh,06eh,000h,000h,061h,068h	; 9cf4  hqno..ah..on..ah
	defb 059h,058h,059h,058h,000h,000h,000h,000h,000h,044h,000h,000h,000h,000h,000h,000h	; 9d04  YXYX.....D......
	defb 05bh,05ah,05bh,05ah,073h,07ah,07ah,07ah,06fh,06eh,06fh,06eh,073h,07ah,07ah,07ah	; 9d14  [Z[Zszzzononszzz
	defb 05bh,05ah,05bh,05ah,07ah,07ah,07ah,083h,06fh,06eh,06fh,06eh,07ah,07ah,07ah,083h	; 9d24  [Z[Zzzz.ononzzz.
	defb 000h,000h,000h,000h,055h,054h,055h,070h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d34  ....UTUp........
	defb 059h,058h,059h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d44  YXY.............
	defb 000h,000h,000h,000h,073h,07ah,07ah,083h,072h,07dh,07eh,082h,000h,076h,075h,000h	; 9d54  ....szz.r}~..vu.
	defb 055h,070h,060h,054h,068h,071h,061h,068h,000h,000h,06fh,06eh,000h,000h,061h,068h	; 9d64  Up`Thqah..on..ah
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,000h,000h,000h,000h,000h,000h	; 9d74  .........D......
	defb 000h,000h,06eh,06fh,000h,000h,073h,07ah,000h,000h,072h,07fh,000h,000h,000h,077h	; 9d84  ..no..sz..r....w
	defb 06eh,06fh,06eh,06fh,07ah,07ah,07ah,083h,07ch,07ch,07fh,082h,074h,074h,077h,000h	; 9d94  nonozzz.||..ttw.
	defb 059h,058h,05bh,05ah,000h,000h,073h,07ah,000h,000h,06fh,06eh,000h,000h,073h,07ah	; 9da4  YX[Z..sz..on..sz
	defb 000h,000h,072h,058h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9db4  ..rX............
	defb 000h,000h,000h,000h,000h,000h,060h,054h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dc4  ......`T........
	defb 000h,000h,06fh,06eh,055h,054h,057h,056h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dd4  ..onUTWV........
	defb 000h,000h,060h,054h,000h,000h,061h,068h,000h,000h,06fh,06eh,000h,000h,061h,068h	; 9de4  ..`T..ah..on..ah
	defb 055h,054h,055h,070h,068h,068h,068h,071h,06fh,06eh,06fh,06eh,068h,068h,068h,071h	; 9df4  UTUphhhqononhhhq
	defb 000h,000h,000h,000h,000h,000h,000h,062h,000h,000h,060h,06ah,000h,000h,061h,068h	; 9e04  .......b..`j..ah
	defb 000h,000h,06eh,06fh,000h,000h,061h,068h,000h,000h,06fh,06eh,000h,000h,061h,068h	; 9e14  ..no..ah..on..ah
	defb 061h,068h,068h,068h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e24  ahhh............
	defb 068h,068h,068h,068h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e34  hhhh............
	defb 068h,068h,068h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e44  hhhq............
	defb 073h,07ah,07ah,083h,073h,07ah,07ah,083h,072h,07ch,07fh,082h,000h,074h,077h,000h	; 9e54  szz.szz.r|...tw.
	defb 000h,000h,061h,068h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e64  ..ah............
	defb 000h,000h,053h,053h,055h,054h,069h,069h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e74  ..SSUTii........
	defb 059h,058h,07bh,07bh,000h,000h,053h,053h,000h,000h,053h,053h,000h,000h,053h,053h	; 9e84  YX{{..SS..SS..SS
	defb 000h,000h,053h,053h,000h,000h,053h,053h,000h,000h,053h,053h,000h,000h,053h,053h	; 9e94  ..SS..SS..SS..SS
	defb 059h,058h,059h,058h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,045h,000h	; 9ea4  YXYX..........E.
	defb 000h,064h,063h,000h,060h,06bh,06ch,070h,06fh,06eh,06fh,06eh,061h,068h,068h,071h	; 9eb4  .dc.`klpononahhq
	defb 061h,068h,068h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ec4  ahhq............
	defb 000h,000h,06eh,06fh,000h,000h,056h,057h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ed4  ..no..VW........
	defb 000h,000h,000h,000h,062h,000h,000h,000h,06ah,070h,000h,000h,068h,071h,000h,000h	; 9ee4  ....b...jp..hq..
	defb 06eh,06fh,000h,000h,068h,071h,000h,000h,06fh,06eh,000h,000h,068h,071h,000h,000h	; 9ef4  no..hq..on..hq..
	defb 000h,000h,06eh,06fh,000h,000h,061h,071h,000h,000h,06fh,06eh,000h,000h,061h,071h	; 9f04  ..no..aq..on..aq
	defb 000h,000h,060h,070h,000h,000h,061h,071h,000h,000h,06fh,06eh,000h,000h,061h,071h	; 9f14  ..`p..aq..on..aq
	defb 000h,000h,053h,053h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f24  ..SS............
	defb 000h,000h,07bh,07bh,000h,000h,053h,053h,000h,000h,053h,053h,000h,000h,053h,053h	; 9f34  ..{{..SS..SS..SS
	defb 000h,000h,053h,053h,065h,062h,053h,053h,06dh,06ah,069h,069h,068h,068h,068h,071h	; 9f44  ..SSebSSmjiihhhq
	defb 060h,055h,054h,055h,061h,068h,068h,068h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f54  `UTUahhh........
	defb 000h,000h,000h,000h,000h,062h,065h,062h,084h,089h,086h,089h,085h,066h,067h,066h	; 9f64  .....beb.....fgf
	defb 000h,000h,000h,000h,065h,064h,063h,062h,086h,087h,088h,089h,067h,066h,067h,066h	; 9f74  ....edcb....gfgf
	defb 000h,000h,000h,000h,065h,062h,065h,062h,086h,089h,086h,089h,067h,066h,067h,066h	; 9f84  ....ebeb....gfgf
	defb 000h,000h,000h,000h,065h,062h,065h,000h,086h,089h,086h,08bh,067h,066h,067h,08ch	; 9f94  ....ebe.....gfg.
	defb 000h,000h,06eh,06fh,000h,000h,08eh,079h,000h,000h,08dh,08fh,000h,000h,000h,077h	; 9fa4  ..no...y.......w
	defb 06eh,06fh,06eh,06fh,078h,079h,078h,095h,092h,092h,08fh,094h,074h,074h,077h,000h	; 9fb4  nonoxyx.....ttw.
	defb 073h,07ah,07ah,083h,08eh,078h,079h,095h,08dh,092h,08fh,094h,000h,074h,077h,000h	; 9fc4  szz..xy......tw.
	defb 000h,064h,063h,000h,084h,087h,088h,08bh,085h,066h,067h,08ch,061h,068h,068h,071h	; 9fd4  .dc......fg.ahhq
	defb 000h,000h,053h,053h,065h,062h,053h,053h,086h,089h,08ah,08ah,066h,067h,066h,08ch	; 9fe4  ..SSebSS....fgf.
	defb 000h,000h,000h,000h,000h,000h,000h,062h,000h,000h,084h,089h	; 9ff4  .......b....
