; ==========================================================================
; PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC) - banco 15 (se ejecuta en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS bloques_9BE4_cola: los 71 bloques de la fase 4 (del 4 al 74 del mapa):
;   16 bytes cada uno, cuatro filas de cuatro caracteres (sigue del banco 14);
;   lo leen p00:5282 (84 bytes)
;   0xa000..0xa054  (84 bytes)
DATA_bloques_9BE4_cola:
	defb 000h,000h,085h,066h,000h,000h,000h,000h,062h,000h,000h,000h,089h,08bh,000h,000h	; a000  ...f....b.......
	defb 067h,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,045h,000h,046h,000h,000h	; a010  g..........E.F..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,045h,000h,000h,000h,000h,000h,000h	; a020  .........E......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,046h,000h	; a030  ..............F.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a040  ................
	defb 000h,000h,000h,045h	; a050

; ----------------------------------------------------------------------
; DATOS bloques_A054: los 25 bloques de la fase 5 (del 4 al 28 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres; lo leen p00:5282 (400
;   bytes)
;   0xa054..0xa1e4  (400 bytes)
DATA_bloques_A054:
	defb 072h,074h,072h,073h,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a054  rtrstrsr........
	defb 085h,070h,071h,08bh,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a064  .pq.trsr........
	defb 084h,08dh,070h,071h,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a074  ..pqtrsr........
	defb 08bh,074h,072h,073h,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a084  .trstrsr........
	defb 072h,074h,072h,084h,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a094  rtr.trsr........
	defb 08dh,070h,071h,086h,074h,072h,073h,072h,000h,000h,000h,000h,000h,000h,000h,000h	; a0a4  .pq.trsr........
	defb 000h,000h,057h,000h,000h,000h,056h,000h,000h,000h,000h,000h,058h,05bh,051h,050h	; a0b4  ..W...V.....X[QP
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,058h,059h,000h	; a0c4  .............XY.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,057h,000h,000h,000h,056h,000h,000h	; a0d4  .........W...V..
	defb 000h,000h,000h,000h,000h,000h,000h,057h,000h,000h,000h,056h,000h,000h,000h,000h	; a0e4  .......W...V....
	defb 054h,000h,075h,000h,089h,08ah,077h,078h,088h,07bh,08ah,07dh,055h,087h,081h,082h	; a0f4  T.u...wx.{.}U...
	defb 076h,075h,000h,05ch,079h,07ah,091h,090h,07eh,07fh,080h,08fh,083h,081h,08eh,05dh	; a104  vu.\yz..~......]
	defb 072h,074h,072h,073h,073h,072h,074h,072h,058h,05bh,059h,050h,000h,000h,000h,000h	; a114  rtrssrtrX[YP....
	defb 072h,074h,072h,073h,08ch,070h,071h,08bh,000h,000h,000h,000h,000h,000h,000h,000h	; a124  rtrs.pq.........
	defb 072h,074h,072h,073h,084h,08dh,070h,071h,000h,052h,000h,000h,000h,000h,000h,000h	; a134  rtrs..pq.R......
	defb 072h,074h,072h,073h,08bh,072h,074h,072h,000h,058h,051h,000h,000h,000h,000h,000h	; a144  rtrs.rtr.XQ.....
	defb 072h,074h,072h,073h,073h,072h,074h,084h,059h,053h,051h,000h,000h,000h,000h,000h	; a154  rtrssrt.YSQ.....
	defb 072h,074h,072h,073h,08dh,070h,071h,086h,052h,000h,000h,05ah,000h,000h,000h,000h	; a164  rtrs.pq.R..Z....
	defb 072h,074h,072h,073h,073h,072h,074h,072h,055h,087h,081h,082h,088h,07bh,08ah,07dh	; a174  rtrssrtrU....{.}
	defb 072h,074h,072h,073h,073h,072h,074h,072h,083h,081h,08eh,05dh,07eh,07fh,080h,08fh	; a184  rtrssrtr...]~...
	defb 089h,08ah,077h,078h,054h,000h,075h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a194  ..wxT.u.........
	defb 079h,07ah,091h,090h,076h,075h,000h,05ch,000h,000h,000h,000h,000h,000h,000h,000h	; a1a4  yz..vu.\........
	defb 000h,000h,000h,057h,000h,000h,000h,056h,000h,000h,000h,000h,000h,052h,000h,000h	; a1b4  ...W...V.....R..
	defb 000h,000h,000h,000h,000h,057h,000h,000h,000h,056h,000h,000h,052h,000h,000h,05ah	; a1c4  .....W...V..R..Z
	defb 057h,000h,000h,000h,056h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1d4  W...V...........

; ----------------------------------------------------------------------
; DATOS bloques_A1E4: los 82 bloques de la fase 6 (del 4 al 85 del mapa): 16
;   bytes cada uno, cuatro filas de cuatro caracteres; lo leen p00:5282 (1312
;   bytes)
;   0xa1e4..0xa704  (1312 bytes)
DATA_bloques_A1E4:
	defb 076h,078h,079h,077h,082h,07eh,080h,082h,094h,080h,097h,080h,088h,08ah,08bh,089h	; a1e4  vxyw.~..........
	defb 076h,078h,079h,07ah,095h,07fh,085h,082h,091h,093h,080h,097h,088h,08ah,08bh,08ch	; a1f4  vxyz............
	defb 07bh,079h,078h,079h,096h,092h,07eh,085h,093h,084h,092h,086h,08dh,08bh,08ah,08bh	; a204  {yxy..~.........
	defb 07bh,078h,079h,077h,095h,096h,093h,081h,080h,086h,097h,080h,08dh,08ah,08bh,089h	; a214  {xyw............
	defb 000h,076h,078h,079h,076h,07ch,07ch,07dh,000h,000h,000h,000h,000h,000h,000h,000h	; a224  .vxyv||}........
	defb 078h,079h,07ah,07bh,07ch,07eh,07dh,07ch,000h,000h,000h,000h,000h,000h,000h,000h	; a234  xyz{|~}|........
	defb 088h,08eh,08eh,08fh,000h,088h,08ah,08bh,000h,000h,000h,000h,000h,000h,000h,000h	; a244  ................
	defb 07eh,091h,08fh,07fh,08ah,08bh,08ch,08dh,000h,000h,000h,000h,000h,000h,000h,000h	; a254  ~...............
	defb 078h,079h,07ah,07bh,07ch,085h,094h,082h,000h,000h,000h,000h,000h,000h,000h,000h	; a264  xyz{|...........
	defb 080h,086h,087h,083h,08ah,08bh,08ch,08dh,000h,000h,000h,000h,000h,000h,000h,000h	; a274  ................
	defb 097h,079h,094h,084h,099h,06dh,092h,082h,000h,000h,000h,000h,000h,000h,000h,000h	; a284  .y...m..........
	defb 092h,086h,087h,061h,085h,06ch,098h,097h,000h,000h,000h,000h,000h,000h,000h,000h	; a294  ...a.l..........
	defb 05ah,051h,051h,052h,053h,05eh,056h,058h,053h,050h,052h,052h,053h,06ah,062h,064h	; a2a4  ZQQRS^VXSPRRSjbd
	defb 05ch,065h,06ch,05ch,052h,052h,063h,06ah,052h,054h,054h,052h,052h,052h,057h,05eh	; a2b4  \el\RRcjRTTRRRW^
	defb 052h,051h,051h,061h,051h,052h,062h,053h,052h,050h,067h,053h,051h,052h,056h,053h	; a2c4  RQQaQRbSRPgSQRVS
	defb 065h,06ah,063h,06ch,05bh,05bh,05bh,05bh,000h,000h,000h,000h,000h,000h,000h,000h	; a2d4  ejcl[[[[........
	defb 059h,057h,05eh,060h,068h,051h,051h,068h,000h,000h,000h,000h,000h,000h,000h,000h	; a2e4  YW^`hQQh........
	defb 053h,05dh,052h,052h,06ch,051h,053h,059h,000h,000h,000h,000h,000h,000h,000h,000h	; a2f4  S]RRlQSY........
	defb 052h,054h,054h,052h,067h,06dh,066h,067h,000h,000h,000h,000h,000h,000h,000h,000h	; a304  RTTRgmfg........
	defb 052h,052h,056h,053h,060h,053h,051h,06dh,000h,000h,000h,000h,000h,000h,000h,000h	; a314  RRVS`SQm........
	defb 053h,051h,050h,067h,053h,057h,06ah,057h,053h,06bh,064h,063h,053h,056h,05dh,052h	; a324  SQPgSWjWSkdcSV]R
	defb 050h,05bh,05bh,053h,05fh,052h,05ch,052h,06bh,052h,068h,052h,052h,065h,06ch,052h	; a334  P[[S_R\RkRhRRelR
	defb 052h,051h,062h,053h,068h,052h,052h,053h,063h,06ah,050h,053h,051h,052h,052h,053h	; a344  RQbShRRScjPSQRRS
	defb 053h,051h,050h,067h,053h,057h,06ah,057h,053h,06ah,064h,063h,06ch,051h,051h,059h	; a354  SQPgSWjWSjdclQQY
	defb 050h,057h,05eh,053h,051h,05eh,057h,051h,055h,053h,053h,055h,052h,063h,06ah,052h	; a364  PW^SQ^WQUSSURcjR
	defb 052h,051h,062h,053h,059h,06ah,058h,053h,065h,05eh,064h,053h,060h,051h,051h,06dh	; a374  RQbSYjXSe^dS`QQm
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05ah,051h,052h,057h,053h,05eh,051h,050h	; a384  ........ZQRWS^QP
	defb 000h,000h,000h,000h,000h,000h,000h,000h,052h,05dh,056h,052h,064h,055h,055h,066h	; a394  ........R]VRdUUf
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05eh,052h,051h,061h,050h,057h,052h,053h	; a3a4  ........^RQaPWRS
	defb 000h,000h,000h,000h,000h,000h,000h,000h,059h,052h,064h,06bh,066h,052h,054h,054h	; a3b4  ........YRdkfRTT
	defb 000h,000h,000h,000h,000h,000h,000h,000h,051h,067h,067h,061h,068h,063h,06ah,06dh	; a3c4  ........Qggahcjm
	defb 07eh,091h,08fh,07fh,08bh,07dh,06fh,07fh,070h,071h,06eh,071h,046h,088h,074h,072h	; a3d4  ~....}o.pqnqF.tr
	defb 07eh,091h,08fh,07fh,06eh,06fh,072h,073h,070h,071h,074h,075h,074h,071h,073h,074h	; a3e4  ~...norspqtutqst
	defb 07eh,091h,08fh,07fh,070h,06fh,08ch,08dh,072h,08bh,000h,000h,071h,000h,048h,000h	; a3f4  ~...po..r...q.H.
	defb 000h,047h,074h,08eh,046h,000h,000h,088h,000h,000h,048h,000h,000h,000h,000h,000h	; a404  .Gt.F.....H.....
	defb 000h,000h,000h,000h,000h,048h,000h,000h,077h,000h,046h,000h,071h,000h,000h,000h	; a414  .....H..w.F.q...
	defb 072h,073h,06eh,06fh,074h,075h,070h,071h,073h,07fh,08eh,071h,070h,07eh,08ah,06fh	; a424  rsnotupqs..qp~.o
	defb 046h,000h,000h,076h,000h,048h,06fh,072h,047h,06eh,07ch,072h,076h,07fh,06fh,06eh	; a434  F..v.HorGn|rv.on
	defb 046h,000h,000h,000h,000h,000h,000h,046h,06fh,046h,000h,000h,07ch,06eh,000h,000h	; a444  F......FoF..|n..
	defb 072h,077h,048h,000h,074h,073h,06fh,046h,070h,06eh,07fh,06eh,071h,06fh,072h,071h	; a454  rwH.tsoFpn.nqorq
	defb 06fh,079h,075h,074h,07ch,07eh,07dh,07ch,000h,000h,000h,000h,000h,000h,000h,000h	; a464  oyut|~}|........
	defb 000h,046h,046h,049h,000h,000h,048h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a474  .FFI..H.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,056h,055h,052h,061h,062h,051h,052h,06ch	; a484  ........VURabQRl
	defb 07bh,072h,089h,000h,074h,071h,048h,000h,06eh,000h,000h,000h,089h,046h,000h,000h	; a494  {r..tqH.n....F..
	defb 07ah,077h,000h,000h,07ch,07ch,070h,077h,000h,000h,000h,000h,000h,000h,000h,000h	; a4a4  zw..||pw........
	defb 091h,08eh,07fh,089h,08ch,089h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4b4  ................
	defb 080h,094h,097h,08eh,091h,07eh,08eh,087h,08bh,08ch,08dh,071h,000h,000h,000h,000h	; a4c4  .....~.....q....
	defb 067h,052h,052h,080h,06dh,094h,093h,084h,08eh,08fh,090h,091h,08ah,08bh,08ch,089h	; a4d4  gRR.m...........
	defb 065h,052h,052h,06ch,097h,092h,090h,06ah,08eh,08fh,090h,091h,08ah,08bh,08ch,08dh	; a4e4  eRRl...j........
	defb 05bh,052h,052h,05bh,061h,051h,051h,053h,087h,080h,071h,083h,08ah,08bh,08ch,08dh	; a4f4  [RR[aQQS..q.....
	defb 07ch,07dh,07eh,07fh,083h,092h,099h,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; a504  |}~.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,079h,078h,077h	; a514  ............zyxw
	defb 098h,096h,093h,085h,080h,059h,060h,05ah,000h,000h,000h,000h,000h,000h,000h,000h	; a524  .....Y`Z........
	defb 063h,06dh,06bh,06ah,052h,05bh,05bh,052h,000h,000h,000h,000h,000h,000h,000h,000h	; a534  cmkjR[[R........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,079h,07ah,077h,07bh,07ch,07dh,07eh	; a544  ........xyzw{|}~
	defb 000h,000h,000h,000h,000h,000h,000h,000h,078h,079h,07ah,07bh,096h,080h,093h,085h	; a554  ........xyz{....
	defb 000h,000h,000h,000h,000h,000h,048h,000h,000h,076h,079h,06fh,076h,07ch,07eh,07fh	; a564  ......H..vyov|~.
	defb 000h,000h,048h,076h,046h,047h,06eh,074h,07ah,07bh,07fh,075h,07bh,07ch,07dh,07eh	; a574  ..HvFGntz{.u{|}~
	defb 000h,000h,088h,075h,000h,048h,047h,06fh,000h,000h,000h,088h,000h,000h,000h,000h	; a584  ...u.HGo........
	defb 088h,079h,08bh,08dh,000h,088h,072h,078h,000h,048h,074h,075h,000h,047h,070h,072h	; a594  .y....rx.Htu.Gpr
	defb 07fh,075h,06eh,06fh,07eh,070h,074h,078h,088h,07dh,07eh,07fh,048h,088h,071h,088h	; a5a4  .uno~ptx.}~.H.q.
	defb 093h,092h,085h,074h,086h,092h,065h,094h,050h,06ah,055h,053h,064h,052h,054h,06bh	; a5b4  ...t..e.PjUSdRTk
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05ah,000h,000h,000h,066h	; a5c4  ...........Z...f
	defb 04dh,04eh,04fh,04dh,04fh,04dh,04eh,04fh,000h,04dh,04eh,04fh,000h,04eh,04fh,04dh	; a5d4  MNOMOMNO.MNO.NOM
	defb 04fh,04dh,04eh,04fh,04dh,04eh,04fh,04dh,04eh,04fh,04dh,000h,04fh,04dh,04eh,000h	; a5e4  OMNOMNOMNOM.OMN.
	defb 052h,054h,054h,052h,067h,06dh,066h,067h,04fh,04dh,04eh,04dh,04eh,04eh,04fh,04dh	; a5f4  RTTRgmfgOMNMNNOM
	defb 052h,052h,059h,053h,060h,053h,051h,06dh,04fh,04fh,04dh,04eh,04dh,04eh,04fh,04eh	; a604  RRYS`SQmOOMNMNON
	defb 04fh,04dh,04eh,04fh,04eh,04fh,04eh,04dh,056h,055h,052h,061h,062h,051h,052h,06dh	; a614  OMNONONMVURabQRm
	defb 04dh,04fh,04fh,04fh,04fh,04fh,04dh,04fh,051h,067h,067h,061h,068h,06ah,063h,06dh	; a624  MOOOOOMOQggahjcm
	defb 04fh,04dh,04fh,04fh,04dh,04fh,04fh,04dh,05ah,051h,052h,057h,053h,05eh,051h,050h	; a634  OMOOMOOMZQRWS^QP
	defb 04fh,04dh,04fh,04fh,04fh,04fh,04fh,04dh,052h,05dh,056h,052h,064h,055h,055h,06bh	; a644  OMOOOOOMR]VRdUUk
	defb 04dh,04fh,04fh,04dh,04fh,04fh,04dh,04fh,05eh,052h,051h,061h,050h,057h,052h,053h	; a654  MOOMOOMO^RQaPWRS
	defb 04dh,04eh,04fh,04fh,04fh,04dh,04eh,04fh,04fh,04eh,04dh,04eh,04eh,04dh,04eh,04fh	; a664  MNOOOMNOONMNNMNO
	defb 059h,057h,05eh,060h,068h,051h,051h,068h,04dh,04eh,04fh,04eh,04fh,04dh,04dh,04eh	; a674  YW^`hQQhMNONOMMN
	defb 000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h,000h,0aeh,0afh,000h	; a684  .DE..DE..DE.....
	defb 000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h	; a694  .DE..DE..DE..DE.
	defb 059h,057h,05eh,060h,068h,051h,051h,068h,000h,0aah,0abh,000h,000h,044h,045h,000h	; a6a4  YW^`hQQh.....DE.
	defb 053h,059h,052h,052h,066h,051h,053h,056h,000h,0aah,0abh,000h,000h,044h,045h,000h	; a6b4  SYRRfQSV.....DE.
	defb 052h,054h,054h,052h,067h,06dh,066h,067h,000h,0aah,0abh,000h,000h,044h,045h,000h	; a6c4  RTTRgmfg.....DE.
	defb 000h,0aah,0abh,000h,000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h	; a6d4  .....DE..DE..DE.
	defb 000h,044h,045h,000h,000h,0aeh,0afh,000h,05ah,051h,052h,057h,053h,05eh,051h,050h	; a6e4  .DE.....ZQRWS^QP
	defb 000h,044h,045h,000h,000h,0aeh,0afh,000h,052h,05dh,056h,052h,064h,055h,055h,066h	; a6f4  .DE.....R]VRdUUf

; ----------------------------------------------------------------------
; DATOS bloques_A704: los 153 bloques de la fases 7, 8, 9 (del 4 al 156 del
;   mapa): 16 bytes cada uno, cuatro filas de cuatro caracteres; lo leen
;   p00:5282 (2448 bytes)
;   0xa704..0xb094  (2448 bytes)
DATA_bloques_A704:
	defb 060h,061h,062h,065h,063h,064h,065h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; a704  `abecde`........
	defb 060h,065h,062h,061h,065h,062h,065h,060h,000h,000h,000h,000h,000h,000h,000h,000h	; a714  `ebaebe`........
	defb 000h,000h,000h,000h,064h,065h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h	; a724  ....de`a........
	defb 062h,063h,064h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a734  bcde............
	defb 062h,064h,063h,065h,060h,063h,061h,062h,000h,000h,000h,000h,000h,000h,000h,000h	; a744  bdce`cab........
	defb 060h,061h,062h,065h,064h,064h,063h,061h,000h,000h,000h,000h,000h,000h,000h,000h	; a754  `abeddca........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,062h,063h,064h,061h	; a764  ............bcda
	defb 060h,061h,062h,065h,064h,064h,063h,061h,066h,066h,066h,066h,066h,066h,066h,066h	; a774  `abeddcaffffffff
	defb 060h,061h,062h,065h,063h,064h,065h,060h,066h,066h,066h,066h,066h,066h,066h,066h	; a784  `abecde`ffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,060h,061h,060h,061h	; a794  ffffffffffff`a`a
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,062h,063h,064h,061h	; a7a4  ffffffffffffbcda
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; a7b4  ffffffffffffffff
	defb 066h,066h,066h,066h,060h,061h,062h,065h,066h,066h,066h,066h,066h,066h,066h,066h	; a7c4  ffff`abeffffffff
	defb 062h,063h,063h,061h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; a7d4  bccaffffffffffff
	defb 060h,061h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7e4  `a`a............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,060h,061h	; a7f4  ............`a`a
	defb 000h,000h,000h,000h,060h,060h,065h,062h,000h,000h,000h,000h,000h,000h,000h,000h	; a804  ....``eb........
	defb 060h,061h,062h,061h,000h,062h,065h,062h,060h,065h,062h,061h,067h,062h,061h,067h	; a814  `aba.beb`ebagbag
	defb 060h,061h,062h,061h,061h,062h,065h,000h,060h,065h,062h,061h,065h,062h,061h,067h	; a824  `abaabe.`ebaebag
	defb 060h,061h,062h,061h,067h,062h,065h,000h,060h,065h,062h,061h,000h,062h,061h,067h	; a834  `abagbe.`eba.bag
	defb 062h,063h,063h,061h,066h,066h,066h,066h,000h,000h,066h,066h,000h,000h,066h,066h	; a844  bccaffff..ff..ff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,060h,061h,062h,065h,066h,066h	; a854  ffffffffff`abeff
	defb 062h,064h,063h,065h,060h,061h,067h,067h,066h,066h,066h,066h,066h,066h,066h,066h	; a864  bdce`aggffffffff
	defb 000h,000h,000h,000h,000h,000h,000h,000h,067h,062h,065h,067h,062h,063h,063h,061h	; a874  ........gbegbcca
	defb 000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,067h,067h,062h,063h,064h,065h	; a884  ........`aggbcde
	defb 000h,000h,000h,066h,000h,000h,000h,066h,000h,000h,000h,066h,000h,000h,066h,066h	; a894  ...f...f...f..ff
	defb 062h,063h,064h,065h,067h,062h,065h,067h,060h,061h,062h,065h,062h,063h,063h,061h	; a8a4  bcdegbeg`abebcca
	defb 062h,064h,063h,065h,060h,063h,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8b4  bdce`ca.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,066h,066h,066h,066h,066h,066h,066h,066h	; a8c4  ........ffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,062h,065h,060h,061h,062h,064h,061h,067h	; a8d4  ffffffffbe`abdag
	defb 066h,066h,066h,066h,060h,061h,062h,065h,000h,000h,000h,000h,000h,000h,000h,000h	; a8e4  ffff`abe........
	defb 060h,061h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; a8f4  `affffffffffffff
	defb 062h,061h,062h,065h,062h,063h,064h,065h,060h,061h,066h,066h,066h,066h,066h,066h	; a904  babebcde`affffff
	defb 066h,066h,066h,066h,066h,066h,060h,061h,062h,065h,000h,000h,000h,000h,000h,000h	; a914  ffffff`abe......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,062h,065h	; a924  ..............be
	defb 000h,000h,066h,066h,000h,066h,066h,066h,000h,066h,066h,066h,066h,066h,066h,066h	; a934  ..ff.fff.fffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,000h,066h,066h,066h,000h,000h,066h,066h	; a944  ffffffff.fff..ff
	defb 000h,000h,066h,066h,000h,000h,066h,066h,000h,000h,000h,066h,000h,000h,000h,066h	; a954  ..ff..ff...f...f
	defb 000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,062h,065h,000h,000h,000h,000h	; a964  ........`abe....
	defb 066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,060h,061h,000h,000h,000h,000h	; a974  ffffffffgg`a....
	defb 000h,000h,060h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a984  ..`e............
	defb 066h,066h,066h,066h,066h,066h,066h,066h,000h,000h,000h,000h,000h,000h,000h,000h	; a994  ffffffff........
	defb 066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,060h,061h,066h,066h,066h,066h	; a9a4  ffffffffgg`affff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,062h,065h	; a9b4  ffffffffffffffbe
	defb 060h,065h,067h,067h,062h,063h,064h,065h,067h,067h,000h,000h,000h,000h,000h,000h	; a9c4  `eggbcdegg......
	defb 000h,000h,060h,061h,000h,000h,067h,067h,067h,067h,060h,061h,062h,064h,064h,061h	; a9d4  ..`a..gggg`abdda
	defb 062h,063h,064h,065h,060h,061h,062h,061h,000h,000h,067h,067h,000h,000h,062h,065h	; a9e4  bcde`aba..gg..be
	defb 062h,063h,064h,065h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f4  bcde`a..........
	defb 000h,000h,000h,000h,062h,063h,064h,065h,000h,000h,000h,000h,000h,000h,000h,000h	; aa04  ....bcde........
	defb 060h,061h,062h,065h,000h,000h,000h,000h,000h,000h,000h,000h,066h,066h,066h,066h	; aa14  `abe........ffff
	defb 000h,000h,000h,000h,000h,000h,000h,000h,067h,060h,065h,067h,066h,066h,066h,066h	; aa24  ........g`egffff
	defb 066h,066h,060h,061h,066h,066h,067h,067h,062h,063h,064h,065h,000h,000h,000h,000h	; aa34  ff`affggbcde....
	defb 062h,063h,064h,065h,000h,000h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h	; aa44  bcde..`a........
	defb 060h,061h,062h,065h,064h,064h,063h,061h,067h,067h,066h,066h,060h,061h,066h,066h	; aa54  `abeddcaggff`aff
	defb 066h,066h,062h,065h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; aa64  ffbeffffffffffff
	defb 060h,061h,062h,065h,064h,064h,063h,061h,067h,067h,000h,000h,060h,061h,000h,000h	; aa74  `abeddcagg..`a..
	defb 066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,067h,066h,060h,061h,066h,066h	; aa84  fffgfffgffgf`aff
	defb 067h,066h,066h,066h,067h,066h,066h,066h,066h,067h,066h,066h,066h,066h,060h,066h	; aa94  gfffgffffgffff`f
	defb 000h,000h,000h,000h,000h,000h,000h,067h,000h,000h,062h,065h,060h,061h,000h,000h	; aaa4  .......g..be`a..
	defb 067h,062h,061h,000h,060h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aab4  gba.`e..........
	defb 066h,066h,066h,066h,066h,066h,066h,066h,062h,065h,060h,061h,000h,060h,063h,065h	; aac4  ffffffffbe`a.`ce
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,066h,066h,060h,061h,066h	; aad4  fffffffffggff`af
	defb 000h,000h,000h,000h,000h,000h,000h,067h,000h,000h,060h,061h,000h,000h,000h,000h	; aae4  .......g..`a....
	defb 062h,063h,065h,067h,060h,061h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; aaf4  bceg`affffffffff
	defb 062h,063h,064h,065h,066h,066h,066h,060h,066h,066h,066h,067h,066h,066h,066h,062h	; ab04  bcdefff`fffgfffb
	defb 060h,065h,062h,061h,061h,000h,000h,000h,067h,000h,000h,000h,065h,000h,000h,000h	; ab14  `ebaa...g...e...
	defb 062h,063h,064h,065h,062h,065h,000h,000h,067h,067h,000h,000h,060h,065h,000h,000h	; ab24  bcdebe..gg..`e..
	defb 060h,065h,067h,067h,000h,000h,000h,067h,000h,000h,000h,067h,000h,000h,000h,067h	; ab34  `egg...g...g...g
	defb 060h,061h,067h,067h,067h,000h,000h,000h,067h,000h,000h,000h,067h,066h,066h,066h	; ab44  `aggg...g...gfff
	defb 067h,067h,000h,000h,062h,065h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h	; ab54  gg..be`a........
	defb 000h,000h,000h,067h,060h,060h,065h,062h,000h,000h,000h,067h,000h,000h,000h,060h	; ab64  ...g``eb...g...`
	defb 067h,066h,066h,066h,061h,062h,063h,061h,067h,066h,066h,066h,065h,066h,066h,066h	; ab74  gfffabcagfffefff
	defb 000h,000h,000h,000h,062h,063h,064h,065h,066h,066h,066h,066h,066h,066h,066h,066h	; ab84  ....bcdeffffffff
	defb 000h,000h,000h,067h,000h,000h,000h,060h,000h,000h,000h,067h,000h,000h,000h,000h	; ab94  ...g...`...g....
	defb 067h,066h,066h,066h,061h,066h,066h,066h,067h,066h,066h,066h,066h,066h,066h,066h	; aba4  gfffafffgfffffff
	defb 060h,061h,000h,000h,061h,062h,065h,067h,060h,065h,062h,061h,065h,062h,061h,067h	; abb4  `a..abeg`ebaebag
	defb 000h,000h,060h,061h,000h,000h,067h,067h,000h,000h,060h,065h,062h,063h,065h,067h	; abc4  ..`a..gg..`ebceg
	defb 066h,066h,060h,065h,066h,066h,062h,061h,066h,066h,067h,067h,066h,066h,062h,065h	; abd4  ff`effbaffggffbe
	defb 000h,000h,066h,066h,000h,000h,066h,066h,000h,000h,066h,066h,000h,000h,066h,066h	; abe4  ..ff..ff..ff..ff
	defb 062h,061h,060h,061h,000h,000h,067h,067h,000h,000h,060h,061h,000h,000h,062h,061h	; abf4  ba`a..gg..`a..ba
	defb 000h,000h,060h,061h,000h,000h,000h,067h,000h,000h,000h,000h,000h,000h,000h,000h	; ac04  ..`a...g........
	defb 067h,066h,066h,066h,062h,065h,066h,066h,062h,064h,063h,065h,000h,000h,060h,061h	; ac14  gfffbeffbdce..`a
	defb 066h,066h,066h,067h,066h,066h,062h,065h,067h,062h,064h,061h,060h,065h,000h,000h	; ac24  fffgffbegbda`e..
	defb 060h,061h,000h,000h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac34  `a..g...........
	defb 067h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac44  gg..............
	defb 062h,061h,000h,000h,067h,067h,000h,000h,062h,061h,000h,000h,060h,061h,000h,000h	; ac54  ba..gg..ba..`a..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,000h,000h,067h,067h	; ac64  ..........`a..gg
	defb 066h,066h,000h,000h,066h,066h,000h,000h,066h,000h,000h,000h,066h,000h,000h,000h	; ac74  ff..ff..f...f...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,067h,060h,063h,061h,066h,066h,062h,065h	; ac84  ........g`caffbe
	defb 066h,066h,062h,065h,060h,061h,067h,067h,000h,000h,000h,000h,000h,000h,000h,000h	; ac94  ffbe`agg........
	defb 000h,000h,000h,000h,000h,000h,000h,062h,000h,067h,062h,065h,060h,063h,061h,066h	; aca4  .......b.gbe`caf
	defb 062h,061h,067h,066h,060h,061h,066h,066h,067h,066h,066h,066h,066h,066h,066h,066h	; acb4  bagf`affgfffffff
	defb 000h,000h,000h,067h,000h,000h,060h,061h,000h,000h,067h,067h,000h,067h,062h,065h	; acc4  ...g..`a..gg.gbe
	defb 067h,060h,061h,067h,062h,064h,064h,065h,067h,067h,066h,066h,060h,061h,066h,066h	; acd4  g`agbddeggff`aff
	defb 066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h,067h	; ace4  fffgfffgfffgfffg
	defb 067h,000h,000h,000h,067h,000h,000h,000h,067h,000h,000h,000h,067h,000h,000h,000h	; acf4  g...g...g...g...
	defb 062h,063h,065h,067h,067h,066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h	; ad04  bceggfffgfffgfff
	defb 062h,063h,064h,065h,066h,066h,060h,061h,066h,066h,066h,066h,066h,066h,066h,066h	; ad14  bcdeff`affffffff
	defb 066h,000h,000h,000h,066h,000h,000h,000h,066h,066h,000h,000h,066h,066h,000h,000h	; ad24  f...f...ff..ff..
	defb 066h,066h,066h,000h,066h,066h,066h,000h,066h,066h,066h,066h,066h,066h,066h,066h	; ad34  fff.fff.ffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,000h,066h,066h,066h,000h	; ad44  fffffffffff.fff.
	defb 066h,066h,000h,000h,066h,066h,000h,000h,066h,000h,000h,000h,066h,000h,000h,000h	; ad54  ff..ff..f...f...
	defb 000h,000h,000h,067h,000h,000h,000h,067h,000h,000h,000h,067h,060h,061h,060h,061h	; ad64  ...g...g...g`a`a
	defb 067h,066h,066h,066h,067h,066h,066h,066h,067h,066h,066h,066h,062h,063h,065h,067h	; ad74  gfffgfffgfffbceg
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,000h,000h,000h,000h	; ad84  ffffffffffff....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,067h,060h,061h,067h,067h	; ad94  ...........g`agg
	defb 000h,000h,062h,065h,000h,060h,061h,067h,062h,063h,065h,000h,067h,000h,000h,000h	; ada4  ..be.`agbce.g...
	defb 000h,060h,063h,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,067h,067h	; adb4  .`ca..........gg
	defb 060h,063h,065h,000h,000h,067h,060h,061h,062h,063h,064h,065h,067h,000h,000h,000h	; adc4  `ce..g`abcdeg...
	defb 000h,000h,062h,065h,067h,060h,061h,000h,067h,067h,000h,000h,062h,064h,065h,000h	; add4  ..beg`a.gg..bde.
	defb 067h,060h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade4  g`e.............
	defb 000h,000h,000h,000h,000h,000h,062h,065h,000h,000h,060h,061h,000h,000h,000h,067h	; adf4  ......be..`a...g
	defb 067h,060h,061h,000h,062h,065h,000h,000h,067h,067h,000h,000h,060h,063h,065h,067h	; ae04  g`a.be..gg..`ceg
	defb 000h,067h,067h,067h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,060h,061h	; ae14  .ggg........`a`a
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,067h,066h,066h	; ae24  ffffffffffffggff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,066h,066h,066h,067h	; ae34  fffffffffffgfffg
	defb 000h,000h,000h,000h,000h,000h,000h,000h,067h,000h,000h,000h,067h,000h,000h,000h	; ae44  ........g...g...
	defb 067h,000h,000h,000h,067h,000h,000h,000h,062h,063h,063h,065h,067h,000h,000h,000h	; ae54  g...g...bcceg...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,000h,000h,066h,066h,062h,065h	; ae64  ........`a..ffbe
	defb 066h,066h,060h,061h,060h,064h,064h,065h,067h,060h,061h,000h,060h,065h,067h,000h	; ae74  ff`a`ddeg`a.`eg.
	defb 060h,063h,061h,067h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae84  `cagg...........
	defb 000h,000h,060h,065h,062h,063h,063h,061h,066h,066h,066h,066h,066h,066h,066h,066h	; ae94  ..`ebccaffffffff
	defb 067h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; aea4  gfffffffffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,060h,061h,000h,000h,000h,000h,000h,000h	; aeb4  ffffffff`a......
	defb 060h,061h,062h,061h,067h,062h,065h,067h,060h,065h,062h,061h,066h,066h,066h,066h	; aec4  `abagbeg`ebaffff
	defb 067h,060h,063h,061h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,067h,067h	; aed4  g`ca........`agg
	defb 060h,061h,062h,061h,000h,000h,000h,000h,060h,065h,062h,061h,000h,000h,000h,000h	; aee4  `aba....`eba....
	defb 062h,063h,064h,065h,067h,062h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef4  bcdegbe.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,062h,065h,060h,061h,000h,000h	; af04  ..........be`a..
	defb 000h,000h,000h,000h,067h,000h,000h,000h,060h,063h,063h,065h,066h,066h,066h,067h	; af14  ....g...`ccefffg
	defb 000h,000h,000h,000h,000h,000h,000h,000h,062h,064h,065h,067h,066h,066h,066h,066h	; af24  ........bdegffff
	defb 000h,000h,066h,066h,000h,000h,066h,066h,000h,000h,066h,066h,067h,062h,061h,067h	; af34  ..ff..ff..ffgbag
	defb 060h,061h,000h,000h,066h,066h,062h,065h,066h,066h,066h,066h,066h,066h,066h,066h	; af44  `a..ffbeffffffff
	defb 066h,060h,064h,065h,067h,067h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; af54  f`deggffffffffff
	defb 066h,062h,064h,065h,066h,066h,062h,061h,066h,066h,067h,067h,066h,066h,062h,065h	; af64  fbdeffbaffggffbe
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,000h,000h	; af74  ............`a..
	defb 066h,066h,066h,066h,066h,066h,066h,066h,062h,065h,066h,066h,067h,067h,066h,066h	; af84  ffffffffbeffggff
	defb 067h,067h,066h,066h,062h,061h,066h,066h,067h,067h,066h,066h,060h,061h,066h,066h	; af94  ggffbaffggff`aff
	defb 060h,061h,066h,066h,067h,062h,065h,066h,000h,060h,061h,066h,000h,067h,067h,067h	; afa4  `affgbef.`af.ggg
	defb 060h,061h,066h,066h,062h,063h,064h,065h,066h,066h,066h,066h,066h,066h,066h,066h	; afb4  `affbcdeffffffff
	defb 066h,066h,067h,066h,066h,066h,067h,066h,060h,061h,066h,066h,066h,066h,066h,066h	; afc4  ffgfffgf`affffff
	defb 067h,060h,061h,067h,062h,064h,064h,065h,066h,066h,067h,067h,066h,066h,060h,061h	; afd4  g`agbddeffggff`a
	defb 000h,000h,000h,000h,060h,061h,000h,000h,066h,066h,062h,065h,066h,066h,066h,066h	; afe4  ....`a..ffbeffff
	defb 066h,066h,060h,061h,067h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aff4  ff`agg..........
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,060h,061h,062h,065h,000h,000h	; b004  ffffffffff`abe..
	defb 060h,064h,065h,067h,060h,064h,064h,065h,067h,067h,060h,065h,000h,000h,000h,000h	; b014  `deg`ddegg`e....
	defb 000h,000h,060h,061h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b024  ..`a............
	defb 062h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b034  be..............
	defb 066h,066h,066h,066h,066h,066h,067h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; b044  ffffffgfffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,066h,066h,066h,066h,066h	; b054  ffffffffffgfffff
	defb 066h,066h,066h,066h,066h,067h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h	; b064  fffffgffffffffff
	defb 066h,066h,066h,066h,066h,066h,066h,066h,066h,067h,066h,066h,066h,066h,066h,066h	; b074  fffffffffgffffff
	defb 066h,066h,060h,065h,066h,066h,062h,061h,066h,066h,054h,055h,066h,066h,054h,055h	; b084  ff`effbaffTUffTU

; ----------------------------------------------------------------------
; DATOS rachas_d_B094: [destino en la VRAM] y rachas (p00:4F79 -> p00:4F7F);
;   lo leen p00:5989 (354 bytes)
;   0xb094..0xb1f6  (354 bytes)
DATA_rachas_d_B094:
	defb 000h,02ah,018h,000h,002h,007h,003h,00fh,002h,01fh,081h,03fh,008h,0ffh,002h,0f8h	; b094  .*.........?....
	defb 003h,0f0h,003h,0e0h,07fh,000h,00dh,000h,087h,001h,003h,00fh,07fh,03fh,07fh,07fh	; b0a4  .............?..
	defb 00ah,0ffh,082h,0fch,0f0h,003h,0c0h,002h,080h,07fh,000h,083h,001h,003h,007h,003h	; b0b4  ................
	defb 00fh,081h,03fh,009h,0ffh,087h,0feh,0fch,0f8h,0f8h,0f0h,0f8h,0c0h,00bh,000h,002h	; b0c4  ..?.............
	defb 001h,083h,003h,07fh,07fh,00bh,0ffh,002h,0feh,083h,0fch,080h,080h,006h,000h,002h	; b0d4  ................
	defb 03ch,002h,078h,092h,079h,0f3h,0f7h,0ffh,01fh,03eh,07ch,0f9h,0f3h,0e3h,0c3h,087h	; b0e4  <.x.y....>|.....
	defb 01fh,07fh,0f8h,0f0h,0e0h,0e0h,003h,0c0h,084h,0f0h,0f8h,078h,078h,003h,079h,002h	; b0f4  ...........xx.y.
	defb 07fh,083h,0ffh,0f7h,0f7h,003h,0e7h,002h,00fh,003h,01eh,003h,03ch,088h,003h,007h	; b104  ............<...
	defb 00fh,00eh,01eh,03ch,038h,078h,005h,0e0h,003h,0e1h,002h,07eh,083h,0feh,0f6h,0f6h	; b114  ...<8x.....~....
	defb 003h,0eeh,002h,00fh,088h,01fh,01dh,03dh,03bh,07bh,073h,0f1h,0f1h,003h,0e3h,003h	; b124  .......=.{s.....
	defb 0c7h,002h,0e0h,003h,0c0h,003h,080h,008h,000h,003h,01fh,003h,03fh,002h,07fh,008h	; b134  ............?...
	defb 0ffh,083h,0f0h,0e0h,0e0h,003h,0c0h,002h,080h,007h,000h,087h,007h,003h,007h,007h	; b144  ................
	defb 00fh,01fh,03fh,009h,0ffh,089h,0f8h,0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h,000h,003h	; b154  ..?.............
	defb 001h,003h,003h,002h,007h,088h,0efh,0e7h,0e7h,0c7h,0c7h,0c3h,083h,083h,003h,087h	; b164  ................
	defb 003h,0c7h,092h,0e3h,0e0h,080h,080h,081h,081h,083h,0c7h,0ffh,0feh,0fbh,0f3h,0f3h	; b174  ................
	defb 0f7h,0e7h,0c7h,08fh,00fh,003h,0c7h,003h,087h,002h,007h,002h,078h,088h,079h,0f1h	; b184  ............x.y.
	defb 0f3h,0f7h,0e7h,0efh,070h,0f0h,003h,0ffh,002h,081h,081h,001h,003h,0e3h,003h,0e7h	; b194  ....p...........
	defb 002h,0efh,002h,0ceh,081h,0cfh,003h,08fh,002h,00fh,088h,0f7h,0e7h,0c7h,0cfh,08fh	; b1a4  ................
	defb 08fh,01eh,01eh,003h,08fh,003h,01eh,002h,03ch,090h,007h,008h,017h,014h,017h,014h	; b1b4  ........<.......
	defb 008h,007h,080h,040h,020h,0a0h,020h,0a0h,040h,080h,011h,000h,085h,003h,00fh,01fh	; b1c4  ...@ . .@.......
	defb 03fh,07fh,00bh,0ffh,086h,0fch,0f0h,0e0h,0c0h,080h,080h,07fh,000h,00ah,000h,003h	; b1d4  ?...............
	defb 001h,003h,003h,002h,007h,009h,0ffh,002h,0feh,003h,0fch,002h,0f8h,07fh,000h,009h	; b1e4  ................
	defb 000h,000h	; b1f4

; ----------------------------------------------------------------------
; DATOS sin_lector_B1F6: 62 bytes delante de la tabla de 0xB234, con forma de
;   coordenadas (pares que se repiten): no los lee ninguna instruccion: SIN
;   LECTOR a la vista; lo leen nadie (62 bytes)
;   0xb1f6..0xb234  (62 bytes)
DATA_sin_lector_B1F6:
	defb 07fh,090h,029h,090h,07fh,090h,029h,090h,020h,090h,020h,060h,068h,0e0h,018h,090h	; b1f6  ..)...). . `h...
	defb 020h,060h,070h,0e0h,07fh,060h,029h,060h,07fh,060h,029h,060h,000h,07fh,090h,029h	; b206   `p..`)`.`)`...)
	defb 090h,000h,07fh,090h,029h,090h,000h,020h,090h,020h,060h,068h,0e0h,000h,018h,090h	; b216  ....).. . `h....
	defb 020h,060h,070h,0e0h,000h,07fh,060h,029h,060h,000h,07fh,060h,029h,060h	; b226   `p...`)`..`)`

; ----------------------------------------------------------------------
; DATOS por_fase_B234: un byte por fase (p00:5A67: 0xB234 + fase, con A =
;   0xE241): cada cuantos cuadros avanza la animacion de caracteres (0 =
;   ninguna); las fases 8 y 9 leerian ya los dos primeros bytes de la tabla de
;   detras; el 0 no lo lee nadie; lo leen p00:5A6A (8 bytes)
;   0xb234..0xb23c  (8 bytes)
DATA_por_fase_B234:
	defb 000h,000h,000h,000h,001h,002h,002h,000h	; b234  ........

; ----------------------------------------------------------------------
; DATOS resto_B23C: lo apuntan con el banco puesto p00:5A88 (0xB23C); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:5A88 (2 bytes)
;   0xb23c..0xb23e  (2 bytes)
DATA_resto_B23C:
	defb 000h,000h	; b23c

; ----------------------------------------------------------------------
; DATOS tabla_B23C: 9 punteros, uno por fase (p00:5A88: 0xB23C + 2 x fase): la
;   animacion de caracteres; lo leen p00:5A8B (18 bytes)
;   0xb23e..0xb250  (18 bytes)
DATA_tabla_B23C:
	defw 0b250h,0b250h,0b250h,0b250h,0b319h,0b392h,0b250h,0b250h	; b23e
	defw 0b250h	; b24e  -> DATA_ficha_B250

; ----------------------------------------------------------------------
; DATOS ficha_B250: la animacion de caracteres: [pasos] y una ficha de 10
;   bytes por paso, [caracter][marcas][8 bytes] (p00:5A85: el bit 3 de las
;   marcas elige 0x0000 o 0x2000 y los bits 0-2 los tercios) (entradas 1, 2,
;   3, 4, 7, 8, 9 de la tabla 0xB23C); lo leen p00:5A8F (201 bytes)
;   0xb250..0xb319  (201 bytes)
DATA_ficha_B250:
	defb 014h,053h,007h,031h,00fh,07fh,03ch,0feh,0f0h,08ch	; b250  .S.1..<...
	defb 07eh,053h,00fh,041h,051h,071h,0f7h,071h,051h,041h	; b25a  ~S.AQq.qQA
	defb 041h,044h,007h,000h,000h,000h,000h,000h,000h,000h	; b264  AD........
	defb 000h,045h,007h,000h,000h,028h,010h,028h,000h,000h	; b26e  .E...(.(..
	defb 000h,046h,007h,010h,010h,038h,0feh,038h,010h,010h	; b278  .F...8.8..
	defb 000h,053h,007h,07fh,03ch,0feh,0f0h,08ch,07eh,031h	; b282  .S..<...~1
	defb 00fh,053h,00fh,071h,0f7h,071h,051h,041h,041h,041h	; b28c  .S.q.qQAAA
	defb 051h,044h,007h,000h,000h,028h,010h,028h,000h,000h	; b296  QD...(.(..
	defb 000h,045h,007h,010h,010h,038h,0feh,038h,010h,010h	; b2a0  .E...8.8..
	defb 000h,046h,007h,000h,000h,028h,010h,028h,000h,000h	; b2aa  .F...(.(..
	defb 000h,053h,007h,0feh,0f0h,08ch,07eh,031h,00fh,07fh	; b2b4  .S....~1..
	defb 03ch,053h,00fh,071h,051h,041h,041h,041h,051h,071h	; b2be  <S.qQAAAQq
	defb 0f7h,044h,007h,010h,010h,038h,0feh,038h,010h,010h	; b2c8  .D...8.8..
	defb 000h,045h,007h,000h,000h,028h,010h,028h,000h,000h	; b2d2  .E...(.(..
	defb 000h,046h,007h,000h,000h,000h,000h,000h,000h,000h	; b2dc  .F........
	defb 000h,053h,007h,08ch,07eh,031h,00fh,07fh,03ch,0feh	; b2e6  .S..~1..<.
	defb 0f0h,053h,00fh,041h,041h,041h,051h,071h,0f7h,071h	; b2f0  .S.AAAQq.q
	defb 051h,044h,007h,000h,000h,028h,010h,028h,000h,000h	; b2fa  QD...(.(..
	defb 000h,045h,007h,000h,000h,000h,000h,000h,000h,000h	; b304  .E........
	defb 000h,046h,007h,000h,000h,028h,010h,028h,000h,000h	; b30e  .F...(.(..
	defb 000h	; b318

; ----------------------------------------------------------------------
; DATOS ficha_B319: la animacion de caracteres: [pasos] y una ficha de 10
;   bytes por paso, [caracter][marcas][8 bytes] (p00:5A85: el bit 3 de las
;   marcas elige 0x0000 o 0x2000 y los bits 0-2 los tercios) (entrada 5 de la
;   tabla 0xB23C); lo leen p00:5A8F (121 bytes)
;   0xb319..0xb392  (121 bytes)
DATA_ficha_B319:
	defb 00ch,052h,004h,000h,000h,000h,000h,028h,06ch,05ah	; b319  .R.....(lZ
	defb 02ch,05ah,001h,034h,05ah,036h,014h,000h,000h,000h	; b323  ,Z.4Z6....
	defb 000h,057h,007h,000h,000h,010h,000h,010h,008h,00ch	; b32d  .W........
	defb 004h,05ah,004h,000h,000h,014h,015h,095h,095h,04ah	; b337  .Z.......J
	defb 034h,052h,001h,02ch,052h,0a9h,0a9h,0a8h,028h,000h	; b341  4R.,R...(.
	defb 000h,056h,007h,005h,00ah,002h,00eh,01eh,01ch,018h	; b34b  .V........
	defb 000h,052h,004h,000h,000h,028h,0a8h,0a9h,0a9h,052h	; b355  .R...(...R
	defb 02ch,05ah,001h,034h,04ah,095h,095h,015h,014h,000h	; b35f  ,Z.4J.....
	defb 000h,057h,007h,000h,000h,000h,000h,004h,000h,008h	; b369  .W........
	defb 010h,05ah,004h,000h,000h,000h,000h,014h,036h,05ah	; b373  .Z......6Z
	defb 034h,052h,001h,02ch,05ah,06ch,028h,000h,000h,000h	; b37d  4R.,Zl(...
	defb 000h,056h,007h,014h,004h,008h,018h,038h,038h,038h	; b387  .V.....888
	defb 010h	; b391

; ----------------------------------------------------------------------
; DATOS ficha_B392: la animacion de caracteres: [pasos] y una ficha de 10
;   bytes por paso, [caracter][marcas][8 bytes] (p00:5A85: el bit 3 de las
;   marcas elige 0x0000 o 0x2000 y los bits 0-2 los tercios) (entrada 6 de la
;   tabla 0xB23C); lo leen p00:5A8F (91 bytes)
;   0xb392..0xb3ed  (91 bytes)
DATA_ficha_B392:
	defb 009h,04dh,007h,03ch,05eh,05ah,03eh,02ch,018h,000h	; b392  .M.<^Z>,..
	defb 000h,04fh,007h,034h,04ah,0b4h,0d6h,05ah,05ah,034h	; b39c  .O.4J..ZZ4
	defb 000h,04dh,007h,000h,000h,000h,038h,068h,074h,05ch	; b3a6  .M....8ht\
	defb 038h,04eh,007h,03ch,05eh,05ah,03eh,02ch,018h,000h	; b3b0  8N.<^Z>,..
	defb 000h,04dh,007h,034h,04ah,0b4h,0d6h,05ah,05ah,034h	; b3ba  .M.4J..ZZ4
	defb 000h,04eh,007h,000h,000h,000h,038h,068h,074h,05ch	; b3c4  .N....8ht\
	defb 038h,04fh,007h,03ch,05eh,05ah,03eh,02ch,018h,000h	; b3ce  8O.<^Z>,..
	defb 000h,04eh,007h,034h,04ah,0b4h,0d6h,05ah,05ah,034h	; b3d8  .N.4J..ZZ4
	defb 000h,04fh,007h,000h,000h,000h,038h,068h,074h,05ch	; b3e2  .O....8ht\
	defb 038h	; b3ec

; ----------------------------------------------------------------------
; DATOS tabla_B3ED: 37 punteros (p00:5BB3/5CC5: 0xB3ED + 2 x A, con A = IX+07
;   o el byte de la lista); lo leen p00:5BB6 (74 bytes)
;   0xb3ed..0xb437  (74 bytes)
DATA_tabla_B3ED:
	defw 0b437h,0b443h,0b44fh,0b45bh,0b657h,0b65fh,0b467h,0b497h	; b3ed
	defw 0b49fh,0b4a7h,0b4afh,0b4b7h,0b4bfh,0b4c7h,0b4f7h,0b527h	; b3fd
	defw 0b533h,0b53ch,0b545h,0b54eh,0b52dh,0b557h,0b597h,0b5d7h	; b40d
	defw 0b617h,0b667h,0b6fbh,0b6e9h,0b6eah,0b707h,0b70fh,0b71fh	; b41d
	defw 0b6ebh,0b6ech,0b6f8h,0b6f9h,0b6fah	; b42d

; ----------------------------------------------------------------------
; DATOS ficha_B437: ficha que p00:5BB9 lee con IX (entrada 0 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb437..0xb443  (12 bytes)
DATA_ficha_B437:
	defb 0c5h,0c6h,0cfh,0ceh,0c3h,0c4h,0c9h,0cch,0c1h,0c2h,0cbh,0cah	; b437  ............

; ----------------------------------------------------------------------
; DATOS ficha_B443: ficha que p00:5BB9 lee con IX (entrada 1 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb443..0xb44f  (12 bytes)
DATA_ficha_B443:
	defb 0c5h,0c6h,0cfh,0ceh,0c3h,0c4h,0c9h,0cch,0c7h,0c8h,0d1h,0d0h	; b443  ............

; ----------------------------------------------------------------------
; DATOS ficha_B44F: ficha que p00:5BB9 lee con IX (entrada 2 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb44f..0xb45b  (12 bytes)
DATA_ficha_B44F:
	defb 0b0h,0b1h,0bah,0b9h,0b2h,0b3h,0b8h,0bbh,0b4h,0b5h,0beh,0bdh	; b44f  ............

; ----------------------------------------------------------------------
; DATOS ficha_B45B: ficha que p00:5BB9 lee con IX (entrada 3 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb45b..0xb467  (12 bytes)
DATA_ficha_B45B:
	defb 0b6h,0b7h,0c0h,0bfh,0b2h,0b3h,0b8h,0bbh,0b4h,0b5h,0beh,0bdh	; b45b  ............

; ----------------------------------------------------------------------
; DATOS ficha_B467: ficha que p00:5BB9 lee con IX (entrada 6 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (48 bytes)
;   0xb467..0xb497  (48 bytes)
DATA_ficha_B467:
	defb 000h,0b7h,0bdh,0dbh,0dah,0d7h,0d6h,0d5h,000h,000h,0d0h,0d1h,0ceh,0cfh,0deh,0d4h	; b467  ................
	defb 000h,000h,0e1h,0e2h,0e3h,0cch,0ddh,0e0h,000h,000h,0c7h,0c4h,0c5h,0c6h,0bbh,0bch	; b477  ................
	defb 000h,0c2h,0c3h,0c8h,0c9h,0b2h,0b0h,0b1h,000h,0beh,0bfh,0c0h,0c1h,0b8h,0b9h,0bah	; b487  ................

; ----------------------------------------------------------------------
; DATOS ficha_B497: ficha que p00:5BB9 lee con IX (entrada 7 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb497..0xb49f  (8 bytes)
DATA_ficha_B497:
	defb 000h,000h,0dch,0d9h,0d8h,0d7h,0d6h,0d5h	; b497  ........

; ----------------------------------------------------------------------
; DATOS ficha_B49F: ficha que p00:5BB9 lee con IX (entrada 8 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb49f..0xb4a7  (8 bytes)
DATA_ficha_B49F:
	defb 000h,000h,0d2h,0d3h,0d1h,0cfh,0deh,0d4h	; b49f  ........

; ----------------------------------------------------------------------
; DATOS ficha_B4A7: ficha que p00:5BB9 lee con IX (entrada 9 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb4a7..0xb4af  (8 bytes)
DATA_ficha_B4A7:
	defb 0b5h,0b6h,0cah,0cbh,0dfh,0cch,0ddh,0e0h	; b4a7  ........

; ----------------------------------------------------------------------
; DATOS ficha_B4AF: ficha que p00:5BB9 lee con IX (entrada 10 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb4af..0xb4b7  (8 bytes)
DATA_ficha_B4AF:
	defb 0b3h,0b4h,0cdh,0c4h,0c5h,0c6h,0bbh,0bch	; b4af  ........

; ----------------------------------------------------------------------
; DATOS ficha_B4B7: ficha que p00:5BB9 lee con IX (entrada 11 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb4b7..0xb4bf  (8 bytes)
DATA_ficha_B4B7:
	defb 000h,0c2h,0c3h,0c8h,0c9h,0b2h,0b0h,0b1h	; b4b7  ........

; ----------------------------------------------------------------------
; DATOS ficha_B4BF: ficha que p00:5BB9 lee con IX (entrada 12 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb4bf..0xb4c7  (8 bytes)
DATA_ficha_B4BF:
	defb 000h,0beh,0bfh,0c0h,0c1h,0b8h,0b9h,0bah	; b4bf  ........

; ----------------------------------------------------------------------
; DATOS ficha_B4C7: ficha que p00:5BB9 lee con IX (entrada 13 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (48 bytes)
;   0xb4c7..0xb4f7  (48 bytes)
DATA_ficha_B4C7:
	defb 000h,08ah,08bh,08ch,08dh,084h,085h,086h,000h,08eh,08fh,094h,095h,07eh,07ch,07dh	; b4c7  .............~|}
	defb 000h,000h,093h,090h,091h,092h,087h,088h,000h,000h,0adh,0aeh,0afh,098h,0a9h,0ach	; b4d7  ................
	defb 000h,000h,09ch,09dh,09ah,09bh,0aah,0a0h,000h,083h,089h,0a7h,0a6h,0a3h,0a2h,0a1h	; b4e7  ................

; ----------------------------------------------------------------------
; DATOS ficha_B4F7: ficha que p00:5BB9 lee con IX (entrada 14 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (48 bytes)
;   0xb4f7..0xb527  (48 bytes)
DATA_ficha_B4F7:
	defb 000h,08ah,08bh,08ch,08dh,084h,085h,086h,000h,08eh,08fh,094h,095h,07eh,07ch,07dh	; b4f7  .............~|}
	defb 07fh,080h,099h,090h,091h,092h,087h,088h,081h,082h,096h,097h,0abh,098h,0a9h,0ach	; b507  ................
	defb 000h,000h,09eh,09fh,09ah,09bh,0aah,0a0h,000h,000h,0a8h,0a5h,0a4h,0a3h,0a2h,0a1h	; b517  ................

; ----------------------------------------------------------------------
; DATOS ficha_B527: ficha que p00:5BB9 lee con IX (entrada 15 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (6 bytes)
;   0xb527..0xb52d  (6 bytes)
DATA_ficha_B527:
	defb 000h,000h,000h,000h,04ah,000h	; b527

; ----------------------------------------------------------------------
; DATOS ficha_B52D: ficha que p00:5BB9 lee con IX (entrada 20 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (6 bytes)
;   0xb52d..0xb533  (6 bytes)
DATA_ficha_B52D:
	defb 000h,000h,000h,000h,000h,000h	; b52d

; ----------------------------------------------------------------------
; DATOS ficha_B533: ficha que p00:5BB9 lee con IX (entrada 16 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (9 bytes)
;   0xb533..0xb53c  (9 bytes)
DATA_ficha_B533:
	defb 000h,000h,000h,000h,0b0h,000h,000h,000h,000h	; b533  .........

; ----------------------------------------------------------------------
; DATOS ficha_B53C: ficha que p00:5BB9 lee con IX (entrada 17 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (9 bytes)
;   0xb53c..0xb545  (9 bytes)
DATA_ficha_B53C:
	defb 000h,04bh,000h,047h,0b1h,04fh,000h,04ch,000h	; b53c  .K.G.O.L.

; ----------------------------------------------------------------------
; DATOS ficha_B545: ficha que p00:5BB9 lee con IX (entrada 18 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (9 bytes)
;   0xb545..0xb54e  (9 bytes)
DATA_ficha_B545:
	defb 048h,0bbh,050h,0b5h,0b3h,0b6h,04dh,0b4h,04eh	; b545  H.P...M.N

; ----------------------------------------------------------------------
; DATOS ficha_B54E: ficha que p00:5BB9 lee con IX (entrada 19 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (9 bytes)
;   0xb54e..0xb557  (9 bytes)
DATA_ficha_B54E:
	defb 051h,0bbh,049h,0b7h,0b8h,0b9h,0bch,0bah,0bdh	; b54e  Q.I......

; ----------------------------------------------------------------------
; DATOS ficha_B557: ficha que p00:5BB9 lee con IX (entrada 21 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (64 bytes)
;   0xb557..0xb597  (64 bytes)
DATA_ficha_B557:
	defb 0e0h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0d2h,06dh,0eah,0ebh,0eeh,0eeh,0ddh,0dch,06bh	; b557  ........m......k
	defb 000h,0e3h,0e4h,0e6h,0d8h,0d6h,0d5h,000h,000h,0e2h,0f8h,0f3h,0fah,0f5h,0d4h,000h	; b567  ................
	defb 000h,0e2h,0f2h,0f6h,0f7h,0f9h,0d4h,000h,000h,0e1h,0efh,0e5h,0d7h,0f1h,0d3h,000h	; b577  ................
	defb 000h,06ch,0fbh,0e7h,0d9h,0f0h,06ah,000h,000h,000h,069h,0e9h,0dbh,068h,000h,000h	; b587  .l....j...i..h..

; ----------------------------------------------------------------------
; DATOS ficha_B597: ficha que p00:5BB9 lee con IX (entrada 22 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (64 bytes)
;   0xb597..0xb5d7  (64 bytes)
DATA_ficha_B597:
	defb 0e0h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0d2h,06dh,0eah,0ebh,0eeh,0eeh,0ddh,0dch,06bh	; b597  ........m......k
	defb 000h,0e3h,0e4h,0e6h,0d8h,0d6h,0d5h,000h,000h,0e2h,0f8h,0f3h,0fah,0f5h,0d4h,000h	; b5a7  ................
	defb 000h,0e2h,0f2h,0ffh,0feh,0f9h,0d4h,000h,000h,0e1h,0efh,0fdh,0fch,0f1h,0d3h,000h	; b5b7  ................
	defb 000h,06ch,0fbh,0e8h,0dah,0f0h,06ah,000h,000h,000h,069h,0e9h,0dbh,068h,000h,000h	; b5c7  .l....j...i..h..

; ----------------------------------------------------------------------
; DATOS ficha_B5D7: ficha que p00:5BB9 lee con IX (entrada 23 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (64 bytes)
;   0xb5d7..0xb617  (64 bytes)
DATA_ficha_B5D7:
	defb 000h,000h,061h,0b9h,09bh,060h,000h,000h,000h,064h,0cbh,0b7h,099h,0c0h,062h,000h	; b5d7  ..a..`...d....b.
	defb 000h,0b1h,0bfh,0b5h,097h,0c1h,093h,000h,000h,0b2h,0c2h,0c6h,0c7h,0c9h,094h,000h	; b5e7  ................
	defb 000h,0b2h,0c8h,0c3h,0cah,0c5h,094h,000h,000h,0b3h,0b4h,0b6h,098h,096h,095h,000h	; b5f7  ................
	defb 065h,0bah,0bbh,0beh,0beh,09dh,09ch,063h,0b0h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,092h	; b607  e......c........

; ----------------------------------------------------------------------
; DATOS ficha_B617: ficha que p00:5BB9 lee con IX (entrada 24 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (64 bytes)
;   0xb617..0xb657  (64 bytes)
DATA_ficha_B617:
	defb 000h,000h,061h,0b9h,09bh,060h,000h,000h,000h,064h,0cbh,0b8h,09ah,0c0h,062h,000h	; b617  ..a..`...d....b.
	defb 000h,0b1h,0bfh,0cdh,0cch,0c1h,093h,000h,000h,0b2h,0c2h,0cfh,0ceh,0c9h,094h,000h	; b627  ................
	defb 000h,0b2h,0c8h,0c3h,0cah,0c5h,094h,000h,000h,0b3h,0b4h,0b6h,098h,096h,095h,000h	; b637  ................
	defb 065h,0bah,0bbh,0beh,0beh,09dh,09ch,063h,0b0h,0c4h,0c4h,0c4h,0c4h,0c4h,0c4h,092h	; b647  e......c........

; ----------------------------------------------------------------------
; DATOS ficha_B657: ficha que p00:5BB9 lee con IX (entrada 4 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb657..0xb65f  (8 bytes)
DATA_ficha_B657:
	defb 05dh,059h,079h,000h,052h,053h,07fh,000h	; b657  ]Yy.RS..

; ----------------------------------------------------------------------
; DATOS ficha_B65F: ficha que p00:5BB9 lee con IX (entrada 5 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb65f..0xb667  (8 bytes)
DATA_ficha_B65F:
	defb 05dh,059h,07ah,07bh,052h,053h,080h,081h	; b65f  ]Yz{RS..

; ----------------------------------------------------------------------
; DATOS ficha_B667: ficha que p00:5BB9 lee con IX (entrada 25 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (130 bytes)
;   0xb667..0xb6e9  (130 bytes)
DATA_ficha_B667:
	defb 000h,0a1h,000h,0a7h,0a8h,000h,000h,0a3h,000h,000h,000h,0a9h,000h,0aah,0abh,0ach	; b667  ................
	defb 0adh,0aeh,000h,000h,000h,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,000h,000h,0b7h	; b677  ................
	defb 0b8h,0e2h,0e3h,0e4h,0e5h,0b9h,0bah,000h,0bbh,0e6h,0e7h,0e8h,0e9h,0bch,09dh,0bdh	; b687  ................
	defb 0beh,0bfh,0c0h,0eah,0ebh,0ech,0edh,0eeh,09eh,09fh,0c1h,0c2h,0c3h,0efh,0f0h,0f1h	; b697  ................
	defb 0f2h,0f3h,0c4h,0c5h,0f4h,0c6h,0c7h,0f5h,0f6h,0f7h,0f8h,0f9h,04ah,04bh,0c8h,0c9h	; b6a7  ............JK..
	defb 000h,0fah,0fbh,0fch,0fdh,0feh,04ch,04dh,0cah,0cbh,000h,0cch,0cdh,0ffh,04eh,04fh	; b6b7  ......LM......NO
	defb 09ch,0ceh,0cfh,000h,000h,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,000h,000h,000h	; b6c7  ................
	defb 0d8h,0d9h,0dah,0dbh,0dch,0ddh,000h,000h,000h,0deh,000h,000h,0dfh,0e0h,000h,0e1h	; b6d7  ................
	defb 000h,000h	; b6e7

; ----------------------------------------------------------------------
; DATOS ficha_B6E9: ficha que p00:5BB9 lee con IX (entrada 27 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6e9..0xb6ea  (1 bytes)
DATA_ficha_B6E9:
	defb 0a2h	; b6e9

; ----------------------------------------------------------------------
; DATOS ficha_B6EA: ficha que p00:5BB9 lee con IX (entrada 28 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6ea..0xb6eb  (1 bytes)
DATA_ficha_B6EA:
	defb 0a3h	; b6ea

; ----------------------------------------------------------------------
; DATOS ficha_B6EB: ficha que p00:5BB9 lee con IX (entrada 32 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6eb..0xb6ec  (1 bytes)
DATA_ficha_B6EB:
	defb 0a0h	; b6eb

; ----------------------------------------------------------------------
; DATOS ficha_B6EC: ficha que p00:5BB9 lee con IX (entrada 33 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb6ec..0xb6f8  (12 bytes)
DATA_ficha_B6EC:
	defb 0a1h,0a2h,0a3h,0a0h,0a1h,0a2h,0a3h,0a0h,0a1h,0a2h,0a3h,0a0h	; b6ec  ............

; ----------------------------------------------------------------------
; DATOS ficha_B6F8: ficha que p00:5BB9 lee con IX (entrada 34 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6f8..0xb6f9  (1 bytes)
DATA_ficha_B6F8:
	defb 0a4h	; b6f8

; ----------------------------------------------------------------------
; DATOS ficha_B6F9: ficha que p00:5BB9 lee con IX (entrada 35 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6f9..0xb6fa  (1 bytes)
DATA_ficha_B6F9:
	defb 0a5h	; b6f9

; ----------------------------------------------------------------------
; DATOS ficha_B6FA: ficha que p00:5BB9 lee con IX (entrada 36 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (1 bytes)
;   0xb6fa..0xb6fb  (1 bytes)
DATA_ficha_B6FA:
	defb 0a6h	; b6fa

; ----------------------------------------------------------------------
; DATOS ficha_B6FB: ficha que p00:5BB9 lee con IX (entrada 26 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (12 bytes)
;   0xb6fb..0xb707  (12 bytes)
DATA_ficha_B6FB:
	defb 0a7h,0a4h,0a5h,0a6h,0a7h,0a4h,0a5h,0a6h,0a7h,0a4h,0a5h,0a6h	; b6fb  ............

; ----------------------------------------------------------------------
; DATOS ficha_B707: ficha que p00:5BB9 lee con IX (entrada 29 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (8 bytes)
;   0xb707..0xb70f  (8 bytes)
DATA_ficha_B707:
	defb 0a0h,0a1h,0a5h,0a4h,0a2h,0a3h,0a7h,0a6h	; b707  ........

; ----------------------------------------------------------------------
; DATOS ficha_B70F: ficha que p00:5BB9 lee con IX (entrada 30 de la tabla
;   0xB3ED); el tamano es hasta lo que apunta la entrada siguiente, no sale de
;   recorrerlo; lo leen p00:5BB9 (16 bytes)
;   0xb70f..0xb71f  (16 bytes)
DATA_ficha_B70F:
	defb 0a8h,0a9h,0adh,0ach,0a8h,0a9h,0adh,0ach,0a8h,0a9h,0adh,0ach,0a8h,0a9h,0adh,0ach	; b70f  ................

; ----------------------------------------------------------------------
; DATOS sin_lector_B71F: 4 veces 00 44 45 00, delante de la tabla de 0xB72F:
;   no los lee ninguna instruccion: SIN LECTOR a la vista; lo leen nadie (16
;   bytes)
;   0xb71f..0xb72f  (16 bytes)
DATA_sin_lector_B71F:
	defb 000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h,000h,044h,045h,000h	; b71f  .DE..DE..DE..DE.

; ----------------------------------------------------------------------
; DATOS tabla_B72F: 25 punteros (p00:5F03: 0xB72F + 2 x IX+1C); lo leen
;   p00:5F09 (50 bytes)
;   0xb72f..0xb761  (50 bytes)
DATA_tabla_B72F:
	defw 0b761h,0b765h,0b769h,0b76dh,0b771h,0b775h,0b779h,0b77dh	; b72f
	defw 0b781h,0b785h,0b789h,0b78dh,0b791h,0b795h,0b799h,0b79dh	; b73f
	defw 0b7a1h,0b7a5h,0b7a9h,0b7adh,0b7b1h,0b7b5h,0b7b9h,0b7bdh	; b74f
	defw 0b7c1h	; b75f  -> DATA_resto_B7C1

; ----------------------------------------------------------------------
; DATOS ficha_B761: ficha que p00:5F0C lee con BC = 0x0202 (entrada 0 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb761..0xb765  (4 bytes)
DATA_ficha_B761:
	defb 0a0h,0a1h,0a2h,0a3h	; b761

; ----------------------------------------------------------------------
; DATOS ficha_B765: ficha que p00:5F0C lee con BC = 0x0202 (entrada 1 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb765..0xb769  (4 bytes)
DATA_ficha_B765:
	defb 0a4h,0a5h,0a6h,0a7h	; b765

; ----------------------------------------------------------------------
; DATOS ficha_B769: ficha que p00:5F0C lee con BC = 0x0202 (entrada 2 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb769..0xb76d  (4 bytes)
DATA_ficha_B769:
	defb 0a8h,0aeh,0a9h,0afh	; b769

; ----------------------------------------------------------------------
; DATOS ficha_B76D: ficha que p00:5F0C lee con BC = 0x0202 (entrada 3 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb76d..0xb771  (4 bytes)
DATA_ficha_B76D:
	defb 0abh,0aah,0adh,0ach	; b76d

; ----------------------------------------------------------------------
; DATOS ficha_B771: ficha que p00:5F0C lee con BC = 0x0202 (entrada 4 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb771..0xb775  (4 bytes)
DATA_ficha_B771:
	defb 0d2h,0d3h,0d8h,0d9h	; b771

; ----------------------------------------------------------------------
; DATOS ficha_B775: ficha que p00:5F0C lee con BC = 0x0202 (entrada 5 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb775..0xb779  (4 bytes)
DATA_ficha_B775:
	defb 0d4h,0d7h,0dah,0ddh	; b775

; ----------------------------------------------------------------------
; DATOS ficha_B779: ficha que p00:5F0C lee con BC = 0x0202 (entrada 6 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb779..0xb77d  (4 bytes)
DATA_ficha_B779:
	defb 0d6h,0d5h,0dch,0dbh	; b779

; ----------------------------------------------------------------------
; DATOS ficha_B77D: ficha que p00:5F0C lee con BC = 0x0202 (entrada 7 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb77d..0xb781  (4 bytes)
DATA_ficha_B77D:
	defb 0eah,0ebh,0e4h,0e5h	; b77d

; ----------------------------------------------------------------------
; DATOS ficha_B781: ficha que p00:5F0C lee con BC = 0x0202 (entrada 8 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb781..0xb785  (4 bytes)
DATA_ficha_B781:
	defb 0ech,0efh,0e6h,0e9h	; b781

; ----------------------------------------------------------------------
; DATOS ficha_B785: ficha que p00:5F0C lee con BC = 0x0202 (entrada 9 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb785..0xb789  (4 bytes)
DATA_ficha_B785:
	defb 0eeh,0edh,0e8h,0e7h	; b785

; ----------------------------------------------------------------------
; DATOS ficha_B789: ficha que p00:5F0C lee con BC = 0x0202 (entrada 10 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb789..0xb78d  (4 bytes)
DATA_ficha_B789:
	defb 0d2h,0d3h,0deh,0dfh	; b789

; ----------------------------------------------------------------------
; DATOS ficha_B78D: ficha que p00:5F0C lee con BC = 0x0202 (entrada 11 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb78d..0xb791  (4 bytes)
DATA_ficha_B78D:
	defb 0d4h,0d7h,0e0h,0e3h	; b78d

; ----------------------------------------------------------------------
; DATOS ficha_B791: ficha que p00:5F0C lee con BC = 0x0202 (entrada 12 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb791..0xb795  (4 bytes)
DATA_ficha_B791:
	defb 0d6h,0d5h,0e2h,0e1h	; b791

; ----------------------------------------------------------------------
; DATOS ficha_B795: ficha que p00:5F0C lee con BC = 0x0202 (entrada 13 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb795..0xb799  (4 bytes)
DATA_ficha_B795:
	defb 0f0h,0f1h,0e4h,0e5h	; b795

; ----------------------------------------------------------------------
; DATOS ficha_B799: ficha que p00:5F0C lee con BC = 0x0202 (entrada 14 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb799..0xb79d  (4 bytes)
DATA_ficha_B799:
	defb 0f2h,0f5h,0e6h,0e9h	; b799

; ----------------------------------------------------------------------
; DATOS ficha_B79D: ficha que p00:5F0C lee con BC = 0x0202 (entrada 15 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb79d..0xb7a1  (4 bytes)
DATA_ficha_B79D:
	defb 0f4h,0f3h,0e8h,0e7h	; b79d

; ----------------------------------------------------------------------
; DATOS ficha_B7A1: ficha que p00:5F0C lee con BC = 0x0202 (entrada 16 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7a1..0xb7a5  (4 bytes)
DATA_ficha_B7A1:
	defb 068h,069h,06ah,06bh	; b7a1

; ----------------------------------------------------------------------
; DATOS ficha_B7A5: ficha que p00:5F0C lee con BC = 0x0202 (entrada 17 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7a5..0xb7a9  (4 bytes)
DATA_ficha_B7A5:
	defb 06ch,06dh,06eh,06fh	; b7a5

; ----------------------------------------------------------------------
; DATOS ficha_B7A9: ficha que p00:5F0C lee con BC = 0x0202 (entrada 18 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7a9..0xb7ad  (4 bytes)
DATA_ficha_B7A9:
	defb 0fah,0fbh,0fch,0fdh	; b7a9

; ----------------------------------------------------------------------
; DATOS ficha_B7AD: ficha que p00:5F0C lee con BC = 0x0202 (entrada 19 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7ad..0xb7b1  (4 bytes)
DATA_ficha_B7AD:
	defb 017h,018h,019h,01ah	; b7ad

; ----------------------------------------------------------------------
; DATOS ficha_B7B1: ficha que p00:5F0C lee con BC = 0x0202 (entrada 20 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7b1..0xb7b5  (4 bytes)
DATA_ficha_B7B1:
	defb 070h,071h,072h,073h	; b7b1

; ----------------------------------------------------------------------
; DATOS ficha_B7B5: ficha que p00:5F0C lee con BC = 0x0202 (entrada 21 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7b5..0xb7b9  (4 bytes)
DATA_ficha_B7B5:
	defb 050h,051h,052h,053h	; b7b5

; ----------------------------------------------------------------------
; DATOS ficha_B7B9: ficha que p00:5F0C lee con BC = 0x0202 (entrada 22 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7b9..0xb7bd  (4 bytes)
DATA_ficha_B7B9:
	defb 04ch,04dh,04eh,04fh	; b7b9

; ----------------------------------------------------------------------
; DATOS ficha_B7BD: ficha que p00:5F0C lee con BC = 0x0202 (entrada 23 de la
;   tabla 0xB72F); el tamano es hasta lo que apunta la entrada siguiente, no
;   sale de recorrerlo; lo leen p00:5F0C (4 bytes)
;   0xb7bd..0xb7c1  (4 bytes)
DATA_ficha_B7BD:
	defb 048h,049h,04ah,04bh	; b7bd

; ----------------------------------------------------------------------
; DATOS resto_B7C1: lo apuntan con el banco puesto p00:5F61 (0xB7C3); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p00:5F61 (4 bytes)
;   0xb7c1..0xb7c5  (4 bytes)
DATA_resto_B7C1:
	defb 044h,045h,046h,047h	; b7c1

; ----------------------------------------------------------------------
; DATOS tabla_B7C3: 9 punteros, uno por fase (p00:4583: 0xB7C3 + 2 x fase); lo
;   leen p00:4583 (18 bytes)
;   0xb7c5..0xb7d7  (18 bytes)
DATA_tabla_B7C3:
	defw 0b7d7h,0b800h,0b854h,0b856h,0b8aah,0b8ach,0b96eh,0b9b8h	; b7c5
	defw 0b9f9h	; b7d5  -> DATA_resto_B9F9

; ----------------------------------------------------------------------
; DATOS ficha_B7D7: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 1
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (41 bytes)
;   0xb7d7..0xb800  (41 bytes)
DATA_ficha_B7D7:
	defb 09ah,000h,012h	; b7d7
	defb 0a6h,000h,052h	; b7da
	defb 0aah,000h,024h	; b7dd
	defb 0aeh,000h,052h	; b7e0
	defb 0c4h,000h,052h	; b7e3
	defb 0c6h,000h,064h	; b7e6
	defb 0ceh,000h,0cch	; b7e9
	defb 0eah,000h,062h	; b7ec
	defb 0ech,000h,062h	; b7ef
	defb 02eh,001h,064h	; b7f2
	defb 032h,001h,066h	; b7f5
	defb 042h,001h,012h	; b7f8
	defb 044h,001h,052h	; b7fb
	defb 0ffh,0ffh	; b7fe

; ----------------------------------------------------------------------
; DATOS ficha_B800: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 2
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (84 bytes)
;   0xb800..0xb854  (84 bytes)
DATA_ficha_B800:
	defb 054h,000h,022h	; b800
	defb 05ch,000h,012h	; b803
	defb 068h,000h,022h	; b806
	defb 086h,000h,047h	; b809
	defb 09eh,000h,062h	; b80c
	defb 0aah,000h,06ch	; b80f
	defb 0bbh,000h,044h	; b812
	defb 0cbh,000h,04eh	; b815
	defb 0d1h,000h,064h	; b818
	defb 0f2h,000h,062h	; b81b
	defb 0f4h,000h,052h	; b81e
	defb 007h,001h,0ceh	; b821
	defb 00ch,001h,052h	; b824
	defb 01ah,001h,026h	; b827
	defb 02dh,001h,04eh	; b82a
	defb 03ah,001h,062h	; b82d
	defb 046h,001h,062h	; b830
	defb 04eh,001h,052h	; b833
	defb 064h,001h,02ah	; b836
	defb 068h,001h,06ah	; b839
	defb 077h,001h,048h	; b83c
	defb 092h,001h,047h	; b83f
	defb 096h,001h,02fh	; b842
	defb 0a6h,001h,00ch	; b845
	defb 0b7h,001h,003h	; b848
	defb 0b8h,001h,06ah	; b84b
	defb 0c4h,001h,062h	; b84e
	defb 0c8h,001h,064h	; b851

; ----------------------------------------------------------------------
; DATOS ficha_B854: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 3
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (2 bytes)
;   0xb854..0xb856  (2 bytes)
DATA_ficha_B854:
	defb 0ffh,0ffh	; b854

; ----------------------------------------------------------------------
; DATOS ficha_B856: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 4
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (84 bytes)
;   0xb856..0xb8aa  (84 bytes)
DATA_ficha_B856:
	defb 048h,000h,021h	; b856
	defb 056h,000h,013h	; b859
	defb 05ah,000h,053h	; b85c
	defb 074h,000h,029h	; b85f
	defb 07ah,000h,069h	; b862
	defb 0c2h,000h,061h	; b865
	defb 0cah,000h,00eh	; b868
	defb 0dah,000h,061h	; b86b
	defb 0dch,000h,053h	; b86e
	defb 0e8h,000h,053h	; b871
	defb 0fah,000h,061h	; b874
	defb 0fch,000h,028h	; b877
	defb 00ch,001h,061h	; b87a
	defb 00eh,001h,013h	; b87d
	defb 022h,001h,0e8h	; b880
	defb 038h,001h,021h	; b883
	defb 03ch,001h,053h	; b886
	defb 040h,001h,061h	; b889
	defb 042h,001h,068h	; b88c
	defb 04ah,001h,053h	; b88f
	defb 050h,001h,061h	; b892
	defb 05ah,001h,061h	; b895
	defb 05ch,001h,02ch	; b898
	defb 064h,001h,053h	; b89b
	defb 068h,001h,021h	; b89e
	defb 070h,001h,061h	; b8a1
	defb 072h,001h,013h	; b8a4
	defb 074h,001h,053h	; b8a7

; ----------------------------------------------------------------------
; DATOS ficha_B8AA: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 5
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (2 bytes)
;   0xb8aa..0xb8ac  (2 bytes)
DATA_ficha_B8AA:
	defb 0ffh,0ffh	; b8aa

; ----------------------------------------------------------------------
; DATOS ficha_B8AC: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 6
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (194 bytes)
;   0xb8ac..0xb96e  (194 bytes)
DATA_ficha_B8AC:
	defb 049h,000h,046h	; b8ac
	defb 052h,000h,0e4h	; b8af
	defb 054h,000h,00eh	; b8b2
	defb 058h,000h,04eh	; b8b5
	defb 059h,000h,024h	; b8b8
	defb 05ah,000h,00eh	; b8bb
	defb 068h,000h,052h	; b8be
	defb 06ah,000h,022h	; b8c1
	defb 06ch,000h,052h	; b8c4
	defb 070h,000h,062h	; b8c7
	defb 074h,000h,062h	; b8ca
	defb 07ch,000h,022h	; b8cd
	defb 08ah,000h,050h	; b8d0
	defb 08ch,000h,050h	; b8d3
	defb 096h,000h,050h	; b8d6
	defb 098h,000h,064h	; b8d9
	defb 09ah,000h,064h	; b8dc
	defb 0aah,000h,050h	; b8df
	defb 0ach,000h,0d0h	; b8e2
	defb 0beh,000h,024h	; b8e5
	defb 0c2h,000h,026h	; b8e8
	defb 0c2h,000h,04eh	; b8eb
	defb 0cah,000h,04eh	; b8ee
	defb 0d0h,000h,026h	; b8f1
	defb 0d2h,000h,066h	; b8f4
	defb 0d8h,000h,04eh	; b8f7
	defb 0dah,000h,00eh	; b8fa
	defb 0e0h,000h,052h	; b8fd
	defb 0e4h,000h,088h	; b900
	defb 0ech,000h,092h	; b903
	defb 0ech,000h,022h	; b906
	defb 0eeh,000h,0a2h	; b909
	defb 0f0h,000h,012h	; b90c
	defb 00ah,001h,062h	; b90f
	defb 00ch,001h,062h	; b912
	defb 018h,001h,012h	; b915
	defb 01ch,001h,0d2h	; b918
	defb 024h,001h,010h	; b91b
	defb 026h,001h,028h	; b91e
	defb 02ch,001h,048h	; b921
	defb 02eh,001h,0e4h	; b924
	defb 036h,001h,02ah	; b927
	defb 03ch,001h,064h	; b92a
	defb 03ch,001h,046h	; b92d
	defb 042h,001h,010h	; b930
	defb 04ah,001h,024h	; b933
	defb 04ch,001h,064h	; b936
	defb 04eh,001h,0d2h	; b939
	defb 054h,001h,050h	; b93c
	defb 056h,001h,010h	; b93f
	defb 066h,001h,04eh	; b942
	defb 06eh,001h,04eh	; b945
	defb 074h,001h,04eh	; b948
	defb 076h,001h,04eh	; b94b
	defb 07ch,001h,04eh	; b94e
	defb 086h,001h,026h	; b951
	defb 08eh,001h,04eh	; b954
	defb 096h,001h,066h	; b957
	defb 0a1h,001h,012h	; b95a
	defb 0a2h,001h,0ach	; b95d
	defb 0a2h,001h,088h	; b960
	defb 0a4h,001h,022h	; b963
	defb 0a6h,001h,092h	; b966
	defb 0aah,001h,024h	; b969
	defb 0ffh,0ffh	; b96c

; ----------------------------------------------------------------------
; DATOS ficha_B96E: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 7
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (74 bytes)
;   0xb96e..0xb9b8  (74 bytes)
DATA_ficha_B96E:
	defb 02ah,000h,052h	; b96e
	defb 02ah,000h,061h	; b971
	defb 02ch,000h,061h	; b974
	defb 02ch,000h,052h	; b977
	defb 02eh,000h,052h	; b97a
	defb 02eh,000h,069h	; b97d
	defb 030h,000h,069h	; b980
	defb 038h,000h,04dh	; b983
	defb 038h,000h,070h	; b986
	defb 03ah,000h,070h	; b989
	defb 048h,000h,08dh	; b98c
	defb 082h,000h,069h	; b98f
	defb 084h,000h,06ah	; b992
	defb 086h,000h,06ah	; b995
	defb 088h,000h,06ch	; b998
	defb 08ah,000h,06ch	; b99b
	defb 0c6h,000h,049h	; b99e
	defb 0c8h,000h,043h	; b9a1
	defb 0c8h,000h,066h	; b9a4
	defb 0cah,000h,066h	; b9a7
	defb 018h,001h,066h	; b9aa
	defb 01ah,001h,065h	; b9ad
	defb 01ch,001h,053h	; b9b0
	defb 01eh,001h,053h	; b9b3
	defb 0ffh,0ffh	; b9b6

; ----------------------------------------------------------------------
; DATOS ficha_B9B8: fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee
;   una a una con el contador 0xE8E7 y compara con el scroll 0xE243 (entrada 8
;   de la tabla 0xB7C3); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p00:458E (65 bytes)
;   0xb9b8..0xb9f9  (65 bytes)
DATA_ficha_B9B8:
	defb 02ah,000h,06fh	; b9b8
	defb 02ah,000h,051h	; b9bb
	defb 02ah,000h,074h	; b9be
	defb 02ch,000h,074h	; b9c1
	defb 02eh,000h,074h	; b9c4
	defb 030h,000h,074h	; b9c7
	defb 032h,000h,073h	; b9ca
	defb 048h,000h,06eh	; b9cd
	defb 04ah,000h,06eh	; b9d0
	defb 064h,000h,06dh	; b9d3
	defb 066h,000h,06dh	; b9d6
	defb 068h,000h,06dh	; b9d9
	defb 078h,000h,04ah	; b9dc
	defb 07eh,000h,050h	; b9df
	defb 0a7h,000h,074h	; b9e2
	defb 0a9h,000h,074h	; b9e5
	defb 024h,001h,04eh	; b9e8
	defb 024h,001h,06ch	; b9eb
	defb 024h,001h,065h	; b9ee
	defb 026h,001h,04fh	; b9f1
	defb 026h,001h,06bh	; b9f4
	defb 0ffh,0ffh	; b9f7

; ----------------------------------------------------------------------
; DATOS resto_B9F9: lo apuntan con el banco puesto p01:6354 (0xBA4D); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6354 (86 bytes)
;   0xb9f9..0xba4f  (86 bytes)
DATA_resto_B9F9:
	defb 028h,000h,049h,02ah,000h,049h,02ch,000h,049h,02eh,000h,061h,030h,000h,062h,030h	; b9f9  (.I*.I,.I..a0.b0
	defb 000h,048h,034h,000h,046h,034h,000h,063h,036h,000h,046h,036h,000h,063h,048h,000h	; ba09  .H4.F4.c6.F6.cH.
	defb 045h,04ah,000h,045h,04ch,000h,044h,04eh,000h,044h,070h,000h,046h,070h,000h,070h	; ba19  EJ.EL.DN.Dp.Fp.p
	defb 0ech,000h,046h,0ech,000h,069h,0eeh,000h,046h,0eeh,000h,06ah,0f0h,000h,045h,0f0h	; ba29  ..F..i..F..j..E.
	defb 000h,069h,0f2h,000h,045h,0f2h,000h,068h,0bch,001h,049h,0beh,001h,049h,0c0h,001h	; ba39  .i..E..h..I..I..
	defb 049h,0c2h,001h,049h,0ffh,0ffh	; ba49

; ----------------------------------------------------------------------
; DATOS tabla_BA4D: 9 punteros, uno por fase (p01:6354: 0xBA4D + 2 x fase); lo
;   leen p01:6357 (18 bytes)
;   0xba4f..0xba61  (18 bytes)
DATA_tabla_BA4D:
	defw 0ba61h,0ba72h,0ba98h,0bb86h,0bac7h,0bb2ch,0bb86h,0bb86h	; ba4f
	defw 0bb86h	; ba5f  -> DATA_resto_BB86

; ----------------------------------------------------------------------
; DATOS ficha_BA61: fichas de 3 bytes que p01:6364 lee con 0xE350 x 3 (entrada
;   1 de la tabla 0xBA4D); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p01:6364 (17 bytes)
;   0xba61..0xba72  (17 bytes)
DATA_ficha_BA61:
	defb 0b0h,080h,021h	; ba61
	defb 0bch,008h,001h	; ba64
	defb 0d8h,088h,021h	; ba67
	defb 0f0h,008h,001h	; ba6a
	defb 028h,009h,001h	; ba6d
	defb 0ffh,0ffh	; ba70

; ----------------------------------------------------------------------
; DATOS ficha_BA72: fichas de 3 bytes que p01:6364 lee con 0xE350 x 3 (entrada
;   2 de la tabla 0xBA4D); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p01:6364 (38 bytes)
;   0xba72..0xba98  (38 bytes)
DATA_ficha_BA72:
	defb 068h,080h,021h	; ba72
	defb 074h,008h,001h	; ba75
	defb 074h,080h,021h	; ba78
	defb 0a0h,008h,001h	; ba7b
	defb 0b4h,060h,021h	; ba7e
	defb 0c4h,080h,021h	; ba81
	defb 0d0h,080h,021h	; ba84
	defb 0e4h,080h,021h	; ba87
	defb 00ch,009h,001h	; ba8a
	defb 030h,009h,001h	; ba8d
	defb 038h,081h,021h	; ba90
	defb 0c6h,089h,021h	; ba93
	defb 0ffh,0ffh	; ba96

; ----------------------------------------------------------------------
; DATOS ficha_BA98: fichas de 3 bytes que p01:6364 lee con 0xE350 x 3 (entrada
;   3 de la tabla 0xBA4D); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p01:6364 (47 bytes)
;   0xba98..0xbac7  (47 bytes)
DATA_ficha_BA98:
	defb 088h,010h,003h	; ba98
	defb 094h,098h,023h	; ba9b
	defb 0ach,098h,023h	; ba9e
	defb 0b0h,010h,003h	; baa1
	defb 0c4h,048h,023h	; baa4
	defb 0d4h,060h,003h	; baa7
	defb 0e8h,020h,003h	; baaa
	defb 0e8h,090h,023h	; baad
	defb 0f0h,048h,023h	; bab0
	defb 0f0h,060h,003h	; bab3
	defb 044h,061h,003h	; bab6
	defb 054h,021h,003h	; bab9
	defb 054h,089h,023h	; babc
	defb 064h,049h,023h	; babf
	defb 068h,061h,003h	; bac2
	defb 0ffh,0ffh	; bac5

; ----------------------------------------------------------------------
; DATOS ficha_BAC7: fichas de 3 bytes que p01:6364 lee con 0xE350 x 3 (entrada
;   5 de la tabla 0xBA4D); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p01:6364 (101 bytes)
;   0xbac7..0xbb2c  (101 bytes)
DATA_ficha_BAC7:
	defb 075h,098h,029h	; bac7
	defb 078h,060h,065h	; baca
	defb 07ch,010h,009h	; bacd
	defb 088h,060h,065h	; bad0
	defb 091h,098h,029h	; bad3
	defb 098h,060h,065h	; bad6
	defb 099h,010h,009h	; bad9
	defb 0a8h,060h,025h	; badc
	defb 0abh,010h,009h	; badf
	defb 0b0h,010h,045h	; bae2
	defb 0b4h,098h,029h	; bae5
	defb 0b8h,060h,025h	; bae8
	defb 0c5h,010h,009h	; baeb
	defb 0c8h,010h,005h	; baee
	defb 0c8h,098h,029h	; baf1
	defb 0d1h,098h,029h	; baf4
	defb 015h,011h,009h	; baf7
	defb 01ch,099h,029h	; bafa
	defb 021h,011h,009h	; bafd
	defb 038h,011h,009h	; bb00
	defb 041h,099h,029h	; bb03
	defb 048h,061h,025h	; bb06
	defb 049h,011h,009h	; bb09
	defb 050h,011h,045h	; bb0c
	defb 058h,061h,025h	; bb0f
	defb 05ch,011h,009h	; bb12
	defb 060h,011h,045h	; bb15
	defb 064h,099h,029h	; bb18
	defb 06bh,011h,009h	; bb1b
	defb 080h,011h,045h	; bb1e
	defb 088h,061h,065h	; bb21
	defb 090h,011h,005h	; bb24
	defb 098h,061h,025h	; bb27
	defb 0ffh,0ffh	; bb2a

; ----------------------------------------------------------------------
; DATOS ficha_BB2C: fichas de 3 bytes que p01:6364 lee con 0xE350 x 3 (entrada
;   6 de la tabla 0xBA4D); el tamano es hasta lo que apunta la entrada
;   siguiente, no sale de recorrerlo; lo leen p01:6364 (90 bytes)
;   0xbb2c..0xbb86  (90 bytes)
DATA_ficha_BB2C:
	defb 074h,088h,021h	; bb2c
	defb 084h,040h,06ch	; bb2f
	defb 088h,020h,001h	; bb32
	defb 090h,060h,04ch	; bb35
	defb 09ch,088h,021h	; bb38
	defb 0aah,020h,081h	; bb3b
	defb 0bch,088h,0a1h	; bb3e
	defb 00ch,089h,021h	; bb41
	defb 010h,011h,00bh	; bb44
	defb 014h,011h,00bh	; bb47
	defb 018h,011h,001h	; bb4a
	defb 028h,069h,06ch	; bb4d
	defb 030h,029h,06ch	; bb50
	defb 038h,069h,00ch	; bb53
	defb 044h,021h,00bh	; bb56
	defb 048h,089h,021h	; bb59
	defb 050h,021h,00bh	; bb5c
	defb 054h,021h,00bh	; bb5f
	defb 058h,021h,00bh	; bb62
	defb 05ch,021h,00bh	; bb65
	defb 060h,059h,06ch	; bb68
	defb 068h,039h,00ch	; bb6b
	defb 070h,059h,04ch	; bb6e
	defb 078h,039h,00ch	; bb71
	defb 080h,039h,06ch	; bb74
	defb 088h,059h,06ch	; bb77
	defb 090h,059h,04ch	; bb7a
	defb 098h,059h,04ch	; bb7d
	defb 09ch,031h,00bh	; bb80
	defb 0d6h,031h,00ah	; bb83

; ----------------------------------------------------------------------
; DATOS resto_BB86: lo apuntan con el banco puesto p01:6B30 (0xBB86); el
;   tamano es lo que hay hasta lo siguiente, no sale de recorrerlo; lo leen
;   p01:6B30 (2 bytes)
;   0xbb86..0xbb88  (2 bytes)
DATA_resto_BB86:
	defb 0ffh,0ffh	; bb86

; ----------------------------------------------------------------------
; DATOS tabla_BB86: 9 punteros, uno por fase (p01:6B30 -> 6B72: 0xBB86 + 2 x
;   fase); lo leen p01:6B75 (18 bytes)
;   0xbb88..0xbb9a  (18 bytes)
DATA_tabla_BB86:
	defw 0bb9ah,0bba6h,0bbb6h,0bbc4h,0bbd2h,0bbe0h,0bbf0h,0bbf0h	; bb88
	defw 0bbf0h	; bb98  -> DATA_sin_lector_BBF0

; ----------------------------------------------------------------------
; DATOS ficha_BB9A: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 1 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (12 bytes)
;   0xbb9a..0xbba6  (12 bytes)
DATA_ficha_BB9A:
	defb 000h,000h,000h,000h,020h,020h,010h,020h,020h,012h,000h,000h	; bb9a  ....  .  ...

; ----------------------------------------------------------------------
; DATOS ficha_BBA6: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 2 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (16 bytes)
;   0xbba6..0xbbb6  (16 bytes)
DATA_ficha_BBA6:
	defb 000h,000h,000h,012h,000h,040h,040h,040h,040h,040h,012h,000h,040h,040h,000h,000h	; bba6  .....@@@@@..@@..

; ----------------------------------------------------------------------
; DATOS ficha_BBB6: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 3 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (14 bytes)
;   0xbbb6..0xbbc4  (14 bytes)
DATA_ficha_BBB6:
	defb 000h,000h,002h,012h,021h,012h,021h,021h,000h,012h,002h,021h,000h,000h	; bbb6  ....!.!!...!..

; ----------------------------------------------------------------------
; DATOS ficha_BBC4: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 4 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (14 bytes)
;   0xbbc4..0xbbd2  (14 bytes)
DATA_ficha_BBC4:
	defb 000h,000h,000h,021h,001h,010h,010h,001h,021h,010h,000h,000h,000h,000h	; bbc4  ...!....!.....

; ----------------------------------------------------------------------
; DATOS ficha_BBD2: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 5 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (14 bytes)
;   0xbbd2..0xbbe0  (14 bytes)
DATA_ficha_BBD2:
	defb 000h,000h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,000h	; bbd2  ..```````````.

; ----------------------------------------------------------------------
; DATOS ficha_BBE0: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 6 de la tabla 0xBB86); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (16 bytes)
;   0xbbe0..0xbbf0  (16 bytes)
DATA_ficha_BBE0:
	defb 070h,070h,070h,000h,002h,010h,010h,001h,020h,000h,002h,001h,010h,001h,000h,000h	; bbe0  ppp..... .......

; ----------------------------------------------------------------------
; DATOS sin_lector_BBF0: 16 ceros delante de la tabla de 0xBC00: no los lee
;   ninguna instruccion: SIN LECTOR a la vista; lo leen nadie (16 bytes)
;   0xbbf0..0xbc00  (16 bytes)
DATA_sin_lector_BBF0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf0  ................

; ----------------------------------------------------------------------
; DATOS tabla_BC00: 9 punteros, uno por fase (p01:6D1A: 0xBC00 + 2 x (fase -
;   1)); lo leen p01:6D1E (18 bytes)
;   0xbc00..0xbc12  (18 bytes)
DATA_tabla_BC00:
	defw 0bc12h,0bc14h,0bc3eh,0bc7ch,0bcdeh,0bd18h,0bc12h,0bc12h	; bc00
	defw 0bc12h	; bc10  -> DATA_ficha_BC12

; ----------------------------------------------------------------------
; DATOS ficha_BC12: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entradas 0, 6, 7, 8 de la tabla 0xBC00); lo leen
;   p01:6D28 (2 bytes)
;   0xbc12..0xbc14  (2 bytes)
DATA_ficha_BC12:
	defb 0ffh,0ffh	; bc12

; ----------------------------------------------------------------------
; DATOS ficha_BC14: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entrada 1 de la tabla 0xBC00); lo leen p01:6D28 (42
;   bytes)
;   0xbc14..0xbc3e  (42 bytes)
DATA_ficha_BC14:
	defb 0d0h,000h,009h,050h	; bc14
	defb 0d6h,000h,009h,060h	; bc18
	defb 0eah,000h,009h,040h	; bc1c
	defb 0eeh,000h,009h,090h	; bc20
	defb 0fah,000h,009h,020h	; bc24
	defb 004h,001h,009h,040h	; bc28
	defb 01ah,001h,009h,090h	; bc2c
	defb 024h,001h,009h,050h	; bc30
	defb 036h,001h,009h,050h	; bc34
	defb 03ah,001h,009h,050h	; bc38
	defb 0ffh,0ffh	; bc3c

; ----------------------------------------------------------------------
; DATOS ficha_BC3E: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entrada 2 de la tabla 0xBC00); lo leen p01:6D28 (62
;   bytes)
;   0xbc3e..0xbc7c  (62 bytes)
DATA_ficha_BC3E:
	defb 04fh,000h,056h,058h	; bc3e
	defb 057h,000h,016h,068h	; bc42
	defb 05fh,000h,016h,058h	; bc46
	defb 067h,000h,056h,068h	; bc4a
	defb 06fh,000h,056h,058h	; bc4e
	defb 077h,004h,016h,068h	; bc52
	defb 07fh,004h,056h,068h	; bc56
	defb 09fh,004h,016h,058h	; bc5a
	defb 014h,001h,056h,058h	; bc5e
	defb 01ah,001h,0d6h,068h	; bc62
	defb 01fh,001h,056h,058h	; bc66
	defb 027h,005h,056h,068h	; bc6a
	defb 02fh,005h,056h,058h	; bc6e
	defb 037h,005h,056h,058h	; bc72
	defb 03fh,005h,056h,068h	; bc76
	defb 0ffh,0ffh	; bc7a

; ----------------------------------------------------------------------
; DATOS ficha_BC7C: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entrada 3 de la tabla 0xBC00); lo leen p01:6D28 (98
;   bytes)
;   0xbc7c..0xbcde  (98 bytes)
DATA_ficha_BC7C:
	defb 089h,000h,00bh,010h	; bc7c
	defb 092h,000h,04bh,048h	; bc80
	defb 09dh,000h,00bh,090h	; bc84
	defb 0a4h,000h,04dh,090h	; bc88
	defb 0ach,004h,00dh,050h	; bc8c
	defb 0b6h,004h,00dh,090h	; bc90
	defb 0bbh,000h,00dh,010h	; bc94
	defb 0c3h,000h,04bh,048h	; bc98
	defb 0d0h,000h,00ch,068h	; bc9c
	defb 0d8h,000h,04bh,010h	; bca0
	defb 0deh,000h,00ch,048h	; bca4
	defb 0e4h,000h,04ch,048h	; bca8
	defb 0efh,000h,00bh,018h	; bcac
	defb 0ebh,000h,04ch,090h	; bcb0
	defb 0edh,000h,04bh,010h	; bcb4
	defb 027h,001h,04dh,010h	; bcb8
	defb 02fh,001h,04ch,090h	; bcbc
	defb 03ch,001h,00dh,050h	; bcc0
	defb 03eh,001h,04bh,040h	; bcc4
	defb 046h,001h,04dh,010h	; bcc8
	defb 047h,001h,04bh,050h	; bccc
	defb 04ah,001h,04ch,090h	; bcd0
	defb 057h,001h,00bh,010h	; bcd4
	defb 05bh,001h,04dh,080h	; bcd8
	defb 0ffh,0ffh	; bcdc

; ----------------------------------------------------------------------
; DATOS ficha_BCDE: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entrada 4 de la tabla 0xBC00); lo leen p01:6D28 (58
;   bytes)
;   0xbcde..0xbd18  (58 bytes)
DATA_ficha_BCDE:
	defb 06ch,000h,057h,090h	; bcde
	defb 074h,004h,057h,010h	; bce2
	defb 086h,000h,017h,090h	; bce6
	defb 096h,000h,017h,090h	; bcea
	defb 09eh,004h,057h,010h	; bcee
	defb 0aeh,004h,057h,010h	; bcf2
	defb 0b6h,000h,017h,090h	; bcf6
	defb 0cch,000h,057h,090h	; bcfa
	defb 0d0h,000h,017h,090h	; bcfe
	defb 01ch,005h,0d7h,010h	; bd02
	defb 01eh,001h,017h,090h	; bd06
	defb 056h,001h,017h,090h	; bd0a
	defb 066h,001h,057h,090h	; bd0e
	defb 07eh,005h,017h,010h	; bd12
	defb 0ffh,0ffh	; bd16

; ----------------------------------------------------------------------
; DATOS ficha_BD18: fichas de 4 bytes que p01:6D28 lee con el contador 0xE8E5,
;   hasta un 0xFF 0xFF (entrada 5 de la tabla 0xBC00); lo leen p01:6D28 (2
;   bytes)
;   0xbd18..0xbd1a  (2 bytes)
DATA_ficha_BD18:
	defb 0ffh,0ffh	; bd18

; ----------------------------------------------------------------------
; DATOS tabla_BD18: 9 punteros, uno por fase (p01:6BF8 -> 6B72: 0xBD18 + 2 x
;   fase); lo leen p01:6B75 (18 bytes)
;   0xbd1a..0xbd2c  (18 bytes)
DATA_tabla_BD18:
	defw 0bd2ch,0bd38h,0bd48h,0bd56h,0bd63h,0bd71h,0bd81h,0bd81h	; bd1a
	defw 0bd81h	; bd2a  -> DATA_sin_lector_BD81

; ----------------------------------------------------------------------
; DATOS ficha_BD2C: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 1 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (12 bytes)
;   0xbd2c..0xbd38  (12 bytes)
DATA_ficha_BD2C:
	defb 001h,001h,001h,004h,004h,007h,007h,004h,000h,007h,004h,000h	; bd2c  ............

; ----------------------------------------------------------------------
; DATOS ficha_BD38: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 2 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (16 bytes)
;   0xbd38..0xbd48  (16 bytes)
DATA_ficha_BD38:
	defb 001h,001h,007h,000h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,000h,000h	; bd38  ................

; ----------------------------------------------------------------------
; DATOS ficha_BD48: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 3 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (14 bytes)
;   0xbd48..0xbd56  (14 bytes)
DATA_ficha_BD48:
	defb 007h,007h,000h,007h,000h,000h,007h,000h,007h,007h,007h,007h,000h,000h	; bd48  ..............

; ----------------------------------------------------------------------
; DATOS ficha_BD56: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 4 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (13 bytes)
;   0xbd56..0xbd63  (13 bytes)
DATA_ficha_BD56:
	defb 001h,001h,007h,000h,000h,007h,000h,007h,007h,000h,007h,000h,000h	; bd56  .............

; ----------------------------------------------------------------------
; DATOS ficha_BD63: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 5 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (14 bytes)
;   0xbd63..0xbd71  (14 bytes)
DATA_ficha_BD63:
	defb 001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd63  ..............

; ----------------------------------------------------------------------
; DATOS ficha_BD71: un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 /
;   32) & 31) (entrada 6 de la tabla 0xBD18); el tamano es hasta lo que apunta
;   la entrada siguiente, no sale de recorrerlo; lo leen p01:6B8A (16 bytes)
;   0xbd71..0xbd81  (16 bytes)
DATA_ficha_BD71:
	defb 007h,007h,007h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd71  ................

; ----------------------------------------------------------------------
; DATOS sin_lector_BD81: 16 ceros: no los lee ninguna instruccion: SIN LECTOR
;   a la vista; lo leen nadie (16 bytes)
;   0xbd81..0xbd91  (16 bytes)
DATA_sin_lector_BD81:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd81  ................

; ----------------------------------------------------------------------
; DATOS relleno_ff: 623 bytes a 0xFF hasta el final del banco: relleno; lo
;   leen nadie (623 bytes)
;   0xbd91..0xc000  (623 bytes)
DATA_relleno_ff:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf01  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf11  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf21  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf31  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf41  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf51  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf61  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf71  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf81  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf91  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe1  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff1  ...............
