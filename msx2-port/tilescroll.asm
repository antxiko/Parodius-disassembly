;======================================================================
;  tilescroll.asm -- smooth horizontal scrolling for Parodius on MSX2
;
;  The game keeps its own MSX1 tiles and every original VRAM table and
;  routine.  During play the VDP runs GRAPHIC 3 (GRAPHIC 2 + sprite mode
;  2: 8 sprites a line instead of 4); the playfield name table and the
;  sprite tables are double-buffered, and R#18 (horizontal adjust) moves
;  the picture 0..7 pixels between the 8-pixel column steps of the
;  original scroll.  22 black sprites (11 a side, highest priority) mask
;  8 pixels at each edge so the picture edges do not wobble with R#18;
;  the game's visible sprites get the other 10 slots, 6 a line.
;
;  The game's column step (p00:51E2) runs when the one-hot byte E242h,
;  rotated left every game frame, shifts out its bit.  The position of that
;  bit is therefore the pixel phase inside the column: E242h = 01h right
;  after a step (phase 0) ... 80h just before the next one (phase 7).
;
;  VRAM:
;    3800h  name table 0: playfield rows 0-21 and, always, the HUD rows
;           22-23 that the original routines write
;    3C00h  name table 1: playfield rows 0-21 only
;    3B00h  the game's sprite mode-1 table, kept current for the fallback
;    4000h/4200h  sprite mode-2 colours/attributes, pair 0  (R#5 = 87h)
;    4400h/4600h  the same, pair 1                          (R#5 = 8Fh)
;    1FE0h  sprite pattern FCh: the solid 16x16 mask
;  A line interrupt just above the HUD selects name table 0 and R#18 = 0,
;  so the HUD neither scrolls nor needs a copy in name table 1.
;
;  Hooks (tools/msx2_patch_tiles.py):
;    cartridge INIT -> bank 31 installer -> D000h: back to the game's INIT
;    p01:67B1  CALL L_664A (playfield upload)  -> CALL D003h  TS_FRAME
;    p01:6717  CALL L_660F (sprite upload)     -> CALL D006h  TS_KEEP
;    p00:52EC  LD A,(E242h) (star pattern)     -> LD A,01h
;  Everything else in the original ROM is untouched.
;
;  Technique after the MSX2 conversion of Nemesis ("Nemesis-smooth
;  scroll.rom"); this code is written from scratch for Parodius.
;  Hardware sequencing constraints are marked  ### INVARIANT ###.
;======================================================================

        org     0D000h
        jp      TS_BOOT             ; D000: from the bank-31 installer
        jp      TS_FRAME            ; D003: p01:67B1
        jp      TS_KEEP             ; D006: p01:6717
        jp      TS_CELL             ; D009: p00:5168
        jp      TS_OBJON            ; D00C: p01:67A5
        jp      TS_OBJOFF           ; D00F: p01:67C0
        jp      TS_GNDX             ; D012: p00:5EDE
        jp      TS_CHOBJ            ; D015: p00:5ECC
        jp      TS_SPRB             ; D018: p00:5EA7

;---------------------------------------------------------------- ports
VDPDAT  equ     098h
VDPADR  equ     099h

;------------------------------------------------ BIOS work area & hooks
H_KEYI  equ     0FD9Ah          ; hook: every VDP interrupt
RG0SAV  equ     0F3DFh          ; mirror of R#0
RG18SA  equ     0FFF1h          ; mirror of R#18 (the user's SET ADJUST)

;--------------------------------------------------------- game state
G_INIT  equ     04099h          ; the original cartridge INIT
G_FRAME equ     0E203h          ; frame counter (bit 5: phase-4 blink)
G_SPRMODE equ   0E400h          ; FFh: sprites uploaded in table order
G_SPRROT  equ   0E21Ah          ; first sprite of the 5th-sprite rotation
G_PAUSE equ     0E22Ah          ; 1 while the game is paused
G_PHASE equ     0E241h          ; stage number 1..9
G_SUB   equ     0E242h          ; one-hot pixel phase inside the column
G_SCROLL equ    0E243h          ; column position of the scroll (16 bits)
PFIELD  equ     0ED00h          ; playfield: 22 rows x 32 characters
SPRRAM  equ     0EB00h          ; sprite attributes: 32 x 4 bytes

;------------------------------------------------------------- tuning
NT0     equ     03800h
NT1     equ     03C00h
SAT1M   equ     03B00h          ; the game's sprite mode-1 table
SAT0    equ     04200h          ; sprite mode 2: attributes, pair 0
COL0    equ     04000h          ;   and their colour lines (SAT - 200h)
SAT1    equ     04600h          ; pair 1
COL1    equ     04400h
SPPAT   equ     01800h          ; the game's sprite patterns
MASKPAT equ     0FCh            ; free 16x16 pattern (the game uses <= F7h)
GMAX    equ     32-11           ; game sprite slots at most (V9958)
R2NT0   equ     00Eh            ; R#2 for 3800h
R5SAT1M equ     076h            ; R#5 for 3B00h (sprite mode 1)
R5SAT0  equ     087h            ; R#5 for 4200h (sprite mode 2 ignores
R5SAT1  equ     08Fh            ; bits 0-1; bit 2 must be 1); 4600h
HUDLN   equ     170             ; R#19: line interrupt, early enough for
                                ; any latency; it arms the HUD switch
HUDLN2  equ     175             ; last playfield line: the switch happens
                                ; in its retrace, before line 176 (HUD)
CHPAT   equ     02000h          ; the game's character patterns (R#4 = 07h)
CHCOL   equ     00000h          ;   and colours (R#3 = 7Fh), 800h a third
NENT    equ     16              ; character-sprite cache entries
LIVEMAX equ     8              ; VBlanks without TS_FRAME before falling
                                ; back to the original single tables

;======================================================================
;  RAM
;======================================================================
FRONT:  db      0               ; table pair on screen: 0 = 3800h/3B00h
BACK:   db      0               ; pair being written by TS_FRAME
PEND:   db      0               ; 1: BACK becomes FRONT at the next VBlank
PHASE:  db      0               ; phase for the BACK pair
CURPH:  db      0               ; phase on screen
LIVE:   db      0               ; VBlanks left in smooth mode, 0 = off
OLDKEYI: dw     0               ; the game's H.KEYI target (402Eh)
CELLON: db      0               ; 1 while character objects are drawn
NGAME:  db      0               ; game sprites in LST
ROTE:   db      0               ; rotation index while collecting
COLAD:  dw      0               ; colour-table address being written
V58:    db      0               ; 1: V9958 (MSX2+), hardware scroll
MSN:    db      22              ; mask sprites: 22 (V9938), 11 (V9958)
GSN:    db      10              ; game sprite slots: 32 - MSN
CSH:    ds      2*GMAX          ; colour of each game slot, per pair
LST:    ds      4*GMAX          ; visible game sprites of this frame
; character enemies as sprites (V9958 only)
FRC:    db      0               ; TS_FRAME counter
LSTG:   db      0               ; stage the cache was built for
KEY:    ds      5               ; 4 characters + thirds of the object
OUTB:   ds      4               ; its sprite: Y, X, pattern, colour
TMPP:   ds      32              ; its 4 characters: patterns
TMPC:   ds      32              ;   and colours
SLT:    ds      12*9            ; per E500h slot: type, seen, x, t, P, INC, ACC
DMAP:   ds      256             ; cache: drawing -> entry + 1 (0: none)
EDID:   ds      NENT            ; cache: drawing of each entry
EVLD:   ds      NENT            ;   0: invalid
EIDX:   ds      NENT            ;   its pattern this frame, FFh = none
CHN:    db      0               ; character sprites this frame (0/1)
CHC:    db      0               ; character sprites in CHL (TS_CHOBJ)
CHL:    ds      12*4            ;   Y, X, pattern, colour 40h + entry
ASTP:   db      0               ; TS_SPRITES pass number, never 0
ACNT:   db      0               ; TS_TAKECH: patterns left to look at
ASCP:   dw      0               ;   the next one in USED
ALN:    db      0               ;   entries given a pattern this frame
ALST:   ds      NENT            ;   and which
USED:   ds      64              ; per 16x16 pattern: ASTP of the pass that took it
EUSE:   ds      NENT            ;   FRC when last used
ECOL:   ds      NENT*16         ;   colour of each line
EPAT:   ds      NENT*32         ;   the pattern written at EIDX

;======================================================================
;======================================================================
;  Character objects.  Some enemies (the moai of stage 1, pieces, shots,
;  objects) are drawn as characters into ED00h, at screen columns.  R#18
;  drags them left with the scenery during a column, and they jump back
;  8 pixels at the step.  Between p01:67A5 and 67C0 the game saves the
;  playfield under them, draws them, uploads, and puts the playfield back,
;  all within the frame (the column step, p00:51D9, comes earlier); every
;  cell goes through p00:5168.  In that window the cell of pixel x is
;  that of x + phase + 4: the column whose shown position, column*8 -
;  phase, is nearest to x: the error is -3..+4 pixels instead of 0..-7.
;  The snap stays 8 pixels (whole columns), now at phase 4.
;======================================================================
TS_OBJON:
        ld      a,(G_SUB)       ; phase (as TS_FRAME will show it) + 4
        ld      b,8
        ld      c,4
TSO_1:
        rrca
        jr      c,TSO_2
        inc     c
        djnz    TSO_1
        ld      c,0             ; no phase bit: no correction
TSO_2:
        ld      a,c
        ld      (TSC_ADD+1),a
        sub     4               ; the phase itself, for TS_GNDX
        jr      nc,TSO_3
        xor     a
TSO_3:
        ld      (TSG_SUB+1),a
        ld      a,1
        ld      (CELLON),a
        jp      08049h          ; the call this entry replaces

TS_OBJOFF:
        xor     a
        ld      (CELLON),a
        jp      05AE0h          ; the call this entry replaces

; p00:5168: H = x, L = y pixel -> HL = ED00h cell.  Same result as the
; original outside the window.
TS_CELL:
        ld      a,(CELLON)
        or      a
        jr      z,TSC_GO
        ld      a,h
TSC_ADD:
        add     a,0             ; phase + 4 (self-modified)
        jr      c,TSC_GO        ; would leave the row: keep the column
        ld      h,a
TSC_GO:
        ld      a,l             ; the original routine from here on
        rra
        rra
        rra
        rra
        rr      h
        rra
        rr      h
        rra
        rr      h
        ld      l,h
        and     003h
        add     a,0EDh
        ld      h,a
        ret

;======================================================================
;  Sprite enemies that go with the scenery (E500h list, IX+10h bit 3, the
;  ground enemies) keep their x for a whole column and lose 8 at the step,
;  as the scenery did on MSX1.  Now the scenery slides 1 pixel a frame, so
;  they slid on it and jumped back.  p00:5ED9 copies their x into the
;  sprite table; there the sprite gets x - phase, which is where the
;  scenery under them is shown (R#18 moves sprites but TS_TAKE gives the
;  phase back; R#26/R#27 do not move them).  The game's own x, used for
;  collisions, is untouched.
;======================================================================
TS_GNDX:
        ld      a,(ix+010h)
        and     008h
        ld      a,(ix+006h)     ; the instruction this call replaces
        ret     z
TSG_SUB:
        sub     0               ; phase (self-modified by TS_OBJON)
        ret     nc
        xor     a               ; at the left edge: under the mask
        ret

;======================================================================
;  Character enemies as sprites (V9958 only).  The E500h enemies with
;  IX+0Bh bit 0 (the blue 2 x 2 ones of stage 1) are drawn as characters
;  by p00:5EF0, at columns, and their own x moves 8 pixels at a time; with
;  the scenery sliding 1 pixel a frame they jumped about 9 pixels once a
;  column.  p00:5ECC calls here instead: on V9958 the 2 x 2 characters
;  become one 16x16 sprite in CHL, which TS_SPRITES puts after the
;  game's sprites; ED00h no longer gets them and their EB28h slots stay
;  empty, as for the characters.
;   - Pattern: the 4 characters' patterns from VRAM, cached per drawing
;     (NENT entries, EPAT).  Each frame an entry gets a sprite pattern no
;     game sprite of the frame uses (TS_TAKECH), in the VDP's copy of the
;     game's pattern table (TS_COPY, TS_OVERLAY).
;   - Colour: one per line (sprite mode 2); where the two characters of a
;     line differ, the one with more pixels.  Kept in ECOL, written by
;     TS_SPRITES for sprites whose colour byte is 40h + cache entry.
;   - X: the enemy's x (screen coordinates, as the game moves it) steps
;     dW every P frames; between steps the sprite goes on at dW / P a
;     frame (8.8 fixed point, INC), so it moves smoothly and the next step lands where it
;     already is.  One fixed to the scenery steps 8 a column, 1 a frame,
;     with the scenery.  The game's own x and y (collisions) are
;     untouched.
;  Nothing found (no free pattern): the original drawing, as characters.
;======================================================================
TS_CHOBJ:
        ld      a,(V58)
        or      a
        jp      z,05EF0h        ; V9938: as characters, as before
        ld      a,(ix+004h)     ; off the playfield: nothing (as p00:5EF0)
        cp      0B8h
        ret     nc
        ld      a,(ix+006h)
        cp      0F8h
        ret     nc
        call    TS_FIND
        jp      c,05EF0h        ; no pattern for it: as characters
        ld      c,a             ; cache entry k
        ld      b,0
        ld      hl,EUSE
        add     hl,bc
        ld      a,(FRC)
        ld      (hl),a
        push    bc
        call    TS_SMOOTH
        pop     bc
        ret     c               ; off the screen: not shown
        ld      e,a
        ld      hl,CHC          ; into CHL; its EB28h slot stays empty
        ld      a,(hl)          ; (Y = E0h), as for the characters
        cp      12
        ret     nc
        inc     (hl)
        add     a,a
        add     a,a
        ld      l,a
        ld      h,b
        push    de
        ld      de,CHL
        add     hl,de
        pop     de
        ld      a,(ix+004h)
        dec     a
        ld      (hl),a          ; Y
        inc     hl
        ld      (hl),e          ; X
        inc     hl
        inc     hl              ; pattern: TS_TAKECH, each frame
        ld      a,c
        or      040h
        ld      (hl),a
        ret

; p00:5EA7, the game's enemy sprites into EB28h: a new list.
TS_SPRB:
        xor     a
        ld      (CHC),a
        ld      a,(V58)
        or      a
        jr      z,TSP_9
        ld      a,(G_PHASE)     ; a new stage: new characters, new cache
        ld      hl,LSTG
        cp      (hl)
        ld      (hl),a
        call    nz,TS_CLRC
TSP_9:
        ld      de,0EB28h       ; the instruction replaced
        ret

; Shown x of the enemy at IX (carry: off the left edge).
TS_SMOOTH:
        push    ix              ; slot k = (IX - E500h) / 40h
        pop     hl
        ld      a,h
        sub     0E5h
        add     a,a
        add     a,a
        ld      b,a
        ld      a,l
        rlca
        rlca
        and     003h
        or      b
        ld      l,a             ; HL = SLT + 9k
        add     a,a
        add     a,a
        add     a,a
        add     a,l
        ld      l,a
        ld      h,0
        ld      de,SLT
        add     hl,de
        ld      c,(ix+006h)     ; C = x
        ld      a,(FRC)         ; seen in the previous frame, same type?
        ld      b,a
        inc     hl
        sub     (hl)            ; seen
        ld      (hl),b
        dec     hl
        cp      2
        jr      nc,TSM_NEW
        ld      a,(ix+000h)
        cp      (hl)
        jr      nz,TSM_NEW
        inc     hl
        inc     hl              ; x
        ld      a,c
        sub     (hl)            ; d = x - last x
        jr      z,TSM_SAME
        ld      b,a
        add     a,24            ; |d| > 24: a new enemy in the slot
        cp      49
        jr      nc,TSM_NEW2
        ; a step: P = t + 1 (0 when longer than 32), t = 0, ACC = 0 and
        ; INC = d * 256 / P (8.8), added each frame while t < P
        ld      (hl),c
        inc     hl
        ld      a,(hl)
        ld      (hl),0
        inc     hl
        inc     a
        cp      33
        jr      c,TSM_P
        xor     a
TSM_P:
        ld      (hl),a          ; P
        inc     hl
        push    hl
        ld      e,a
        ld      d,0
        ld      hl,RCP
        add     hl,de
        ld      e,(hl)          ; 256 / P
        ld      a,b             ; |d| x that
        bit     7,a
        jr      z,TSM_A
        neg
TSM_A:
        ld      hl,0
TSM_MUL:
        add     hl,de
        dec     a
        jr      nz,TSM_MUL
        bit     7,b
        jr      z,TSM_PS
        ld      a,l             ; with the sign of d
        cpl
        ld      l,a
        ld      a,h
        cpl
        ld      h,a
        inc     hl
TSM_PS:
        ex      de,hl
        pop     hl
        ld      (hl),e          ; INC
        inc     hl
        ld      (hl),d
        xor     a
        inc     hl
        ld      (hl),a          ; ACC
        inc     hl
        ld      (hl),a
        jr      TSM_POS
TSM_SAME:
        inc     hl
        inc     (hl)            ; t + 1, at most 255
        jr      nz,TSM_S1
        dec     (hl)
TSM_S1:
        ld      e,(hl)          ; t
        inc     hl
        ld      a,(hl)          ; P
        or      a
        jr      z,TSM_POS       ; (A = 0) no step seen yet
        ld      b,a
        add     a,a
        cp      e
        jr      c,TSM_ZERO      ; t > 2P: the enemy stopped
        ld      a,e
        cp      b               ; t < P: ACC + INC
        inc     hl
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        inc     hl
        jr      nc,TSM_HOLD
        ld      a,(hl)
        add     a,e
        ld      (hl),a
        ld      e,a
        inc     hl
        ld      a,(hl)
        adc     a,d
        ld      (hl),a
        jr      TSM_RND
TSM_HOLD:
        ld      e,(hl)
        inc     hl
        ld      a,(hl)
TSM_RND:
        bit     7,e             ; offset = ACC, rounded
        jr      z,TSM_POS
        inc     a
        jr      TSM_POS
TSM_NEW2:
        dec     hl
        dec     hl
TSM_NEW:
        ld      a,(ix+000h)
        ld      (hl),a          ; type
        inc     hl
        inc     hl
        ld      (hl),c          ; x
        xor     a
        ld      b,6
TSM_N1:
        inc     hl
        ld      (hl),a          ; t, P, INC, ACC
        djnz    TSM_N1
TSM_ZERO:
        xor     a
TSM_POS:
        ; x + offset; carry when it leaves the screen
        ld      c,a
        ld      a,(ix+006h)
        bit     7,c
        jr      nz,TSM_NEG
        add     a,c
        ret                     ; (carry beyond the right: rare)
TSM_NEG:
        add     a,c             ; a negative offset must carry
        ccf
        ret

; 256 / P, rounded (P = 0, 1: never used)
RCP:    db      0,0,128,85,64,51,43,37,32,28,26,23,21,20,18,17
        db      16,15,14,13,13,12,12,11,11,10,10,9,9,9,9,8,8

; Cache entry for drawing IX+1Ch in A (carry: none to be had).  DMAP
; gives drawing -> entry + 1; a new drawing gets an invalid entry, else the
; one unused for longest (not one used in this frame).
TS_FIND:
        ld      e,(ix+01Ch)
        ld      d,0
        ld      hl,DMAP
        add     hl,de
        ld      a,(hl)
        or      a               ; (NC)
        jr      z,TSF_MISS
        dec     a
        ret
TSF_MISS:
        push    hl
        ld      hl,EVLD
        ld      c,0
        ld      b,NENT
TSF_E:
        ld      a,(hl)
        or      a
        jr      z,TSF_BUILD
        inc     hl
        inc     c
        djnz    TSF_E
        ld      hl,EUSE
        ld      c,0
        ld      b,NENT
        ld      e,0             ; best age so far (0: used this frame)
TSF_U:
        ld      a,(FRC)
        sub     (hl)
        cp      e
        jr      c,TSF_U1
        jr      z,TSF_U1
        ld      e,a
        ld      a,NENT
        sub     b
        ld      c,a
TSF_U1:
        inc     hl
        djnz    TSF_U
        ld      a,e
        or      a
        jr      nz,TSF_EVICT
        pop     hl
        scf                     ; all used this frame
        ret
TSF_EVICT:
        ld      b,0             ; its drawing loses the entry
        ld      hl,EDID
        add     hl,bc
        ld      e,(hl)
        ld      d,b
        ld      hl,DMAP
        add     hl,de
        ld      (hl),b
TSF_BUILD:
        ld      b,0
        ld      hl,EVLD
        add     hl,bc
        ld      (hl),b          ; invalid until built
        push    bc
        call    TS_KEY
        pop     bc
        call    TS_BUILD        ; EPAT/ECOL of entry C from VRAM; keeps C
        ld      b,0
        ld      hl,EVLD
        add     hl,bc
        ld      (hl),1
        ld      hl,EDID
        add     hl,bc
        ld      a,(ix+01Ch)
        ld      (hl),a
        pop     hl              ; DMAP slot
        ld      a,c
        inc     a
        ld      (hl),a
        push    bc
        call    TS_CSHX         ; colour lines must be written again
        pop     bc
        ld      a,c
        or      a
        ret

; KEY = the 4 characters of drawing IX+1Ch and the thirds of its rows.
TS_KEY:
        ; table B72Fh, as p00:5F03
        ld      l,(ix+01Ch)
        ld      h,0
        add     hl,hl
        ld      de,0B72Fh
        add     hl,de
        ld      a,(hl)
        inc     hl
        ld      h,(hl)
        ld      l,a
        ld      de,KEY
        ld      bc,4
        ldir
        ld      a,(ix+004h)
        rlca
        rlca
        and     003h
        add     a,a
        add     a,a
        ld      b,a
        ld      a,(ix+004h)
        add     a,8
        rlca
        rlca
        and     003h
        or      b
        ld      (de),a          ; KEY+4 = top third * 4 + bottom third
        ret

; EPAT and ECOL of entry C from the characters in KEY.
TS_BUILD:
        push    bc
        ld      de,TMPP
        ld      hl,KEY
        ld      b,4
TSB_1:
        push    bc
        push    hl
        ld      a,b             ; char 0, 1 (top row) or 2, 3 (bottom)
        cp      3
        ld      a,(KEY+4)
        jr      nc,TSB_TOP
        and     003h            ; bottom third
        jr      TSB_TH
TSB_TOP:
        rrca
        rrca
        and     003h
TSB_TH:
        add     a,a
        add     a,a
        add     a,a
        ld      c,a             ; third * 800h, high byte
        ld      l,(hl)
        ld      h,0
        add     hl,hl
        add     hl,hl
        add     hl,hl
        ld      a,h
        add     a,c
        ld      h,a
        push    hl
        ld      a,h
        add     a,CHPAT/256
        ld      h,a
        call    TS_SETRD
        call    TSB_8
        pop     hl
        push    de
        ld      a,e
        add     a,TMPC-TMPP-8
        ld      e,a
        ld      a,d
        adc     a,(TMPC-TMPP-8)/256
        ld      d,a
        ld      a,h
        add     a,CHCOL/256
        ld      h,a
        call    TS_SETRD
        call    TSB_8
        pop     de
        pop     hl
        inc     hl
        pop     bc
        djnz    TSB_1
        pop     bc
        ; EPAT + 32C: TL, BL, TR, BR (16x16 sprite order)
        ld      l,c
        ld      h,0
        add     hl,hl
        add     hl,hl
        add     hl,hl
        add     hl,hl
        push    hl
        add     hl,hl
        ld      de,EPAT
        add     hl,de
        ex      de,hl
        ld      hl,TMPP
        call    TSB_C8
        ld      hl,TMPP+16
        call    TSB_C8
        ld      hl,TMPP+8
        call    TSB_C8
        ld      hl,TMPP+24
        call    TSB_C8
        ; ECOL + 16C: line r from chars (0,1) then (2,3)
        pop     hl
        ld      de,ECOL
        add     hl,de
        ex      de,hl
        ld      hl,0            ; L = offset in TMPP of the left char row
        ld      b,16
TSB_L:
        push    bc
        push    hl
        ld      bc,TMPP
        add     hl,bc           ; left pattern byte
        ld      a,(hl)
        ld      bc,8
        add     hl,bc
        ld      c,(hl)          ; right pattern byte
        ld      b,a
        push    hl
        ld      a,l
        add     a,TMPC-TMPP-8   ; left colour byte
        ld      l,a
        ld      a,h
        adc     a,(TMPC-TMPP-8)/256
        ld      h,a
        ld      a,(hl)
        rrca
        rrca
        rrca
        rrca
        and     00Fh
        ld      (OUTB),a        ; (scratch) left foreground
        ld      a,l
        add     a,8
        ld      l,a
        jr      nc,TSB_L1
        inc     h
TSB_L1:
        ld      a,(hl)
        rrca
        rrca
        rrca
        rrca
        and     00Fh
        ld      h,a             ; right foreground
        pop     af              ; (discard)
        ld      a,c
        or      a
        ld      a,(OUTB)
        jr      z,TSB_PUT       ; nothing on the right: left
        ld      a,b
        or      a
        ld      a,h
        jr      z,TSB_PUT       ; nothing on the left: right
        push    hl
        ld      a,b
        call    TSB_POP
        ld      l,a
        ld      a,c
        call    TSB_POP
        cp      l
        pop     hl
        ld      a,h
        jr      nc,TSB_PUT      ; more (or as many) on the right: right
        ld      a,(OUTB)
TSB_PUT:
        ld      (de),a
        inc     de
        pop     hl
        inc     l
        ld      a,l
        cp      8               ; after line 7, the bottom characters
        jr      nz,TSB_L2
        ld      l,16
TSB_L2:
        pop     bc
        djnz    TSB_L
        ret

TSB_8:
        ld      b,8
TSB_81:
        in      a,(VDPDAT)
        ld      (de),a
        inc     de
        djnz    TSB_81
        ret
TSB_C8:
        push    bc
        ld      bc,8
        ldir
        pop     bc
        ret
TSB_POP:                        ; A = number of bits set in A
        push    bc
        ld      b,8
        ld      c,0
TSB_P1:
        rlca
        jr      nc,TSB_P2
        inc     c
TSB_P2:
        djnz    TSB_P1
        ld      a,c
        pop     bc
        ret

;----------------------------------------------------------------------
; V9958 sprite patterns.  The game's table (1800h) is full, and it may
; use any pattern in some stage, so the character sprites cannot live in
; it.  In smooth mode the VDP shows a copy instead, double-buffered with
; the other tables: 4800h (R#6 = 09h) for pair 0, 5000h (R#6 = 0Ah) for
; pair 1.  Each frame the VDP copies 1800h to the BACK copy (HMMM; R#25
; CMD lets commands run in GRAPHIC 3, addressed as GRAPHIC 7: 256 bytes a
; line), and the character sprites go on top, at patterns that no game
; sprite of this frame uses.  The game's table is never touched.

; Character sprites get, each frame, a pattern that no game sprite in
; LST uses.  TS_TAKE marks the game sprites' patterns in USED with the
; number of this pass (ASTP), so USED never has to be cleared; a number
; left from 256 passes ago only hides one choice.  TS_TAKECH then gives
; each cache entry one pattern, from F8h down (TS_CHPAT), or Y = E0h if
; none is left.
TS_ASGPRE:
        ld      hl,ASTP
        inc     (hl)
        jr      nz,TSP_1
        inc     (hl)
TSP_1:
        xor     a
        ld      (CHN),a
        ld      (ALN),a
        ld      a,0F8h/4+1
        ld      (ACNT),a
        ld      hl,USED+0F8h/4
        ld      (ASCP),hl
        ld      hl,EIDX
        ld      b,NENT
TSP_2:
        ld      (hl),0FFh
        inc     hl
        djnz    TSP_2
        ret

; DE -> just past a character sprite in LST: its pattern.
TS_CHPAT:
        push    hl
        push    bc
        dec     de
        ld      a,(de)          ; 40h + entry
        and     NENT-1
        ld      c,a
        ld      b,0
        ld      hl,EIDX
        add     hl,bc
        dec     de              ; DE -> pattern
        ld      a,(hl)
        cp      0FFh
        jr      nz,TCP_SET      ; the entry has one already
        push    de
        ex      de,hl           ; DE -> EIDX of the entry
        ld      a,(ALN)         ; one more entry for TS_OVERLAY
        ld      hl,ALST
        add     a,l
        ld      l,a
        jr      nc,TCP_0
        inc     h
TCP_0:
        ld      (hl),c
        ld      a,(ASTP)
        ld      c,a
        ld      hl,(ASCP)
TCP_1:
        ld      a,(ACNT)
        or      a
        jr      z,TCP_NONE
        dec     a
        ld      (ACNT),a
        ld      a,(hl)
        dec     hl
        cp      c
        jr      z,TCP_1         ; a game sprite's
        ld      (ASCP),hl
        ld      hl,ALN
        inc     (hl)
        ld      a,(ACNT)
        add     a,a
        add     a,a
        ld      (de),a
        pop     de
TCP_SET:
        ld      (de),a
        inc     de
        inc     de
        pop     bc
        pop     hl
        ret
TCP_NONE:
        pop     de              ; none left: not shown
        dec     de
        dec     de
        ld      a,0E0h
        ld      (de),a
        inc     de
        inc     de
        inc     de
        inc     de
        pop     bc
        pop     hl
        ret

; After the tables: the patterns of this frame's character sprites into
; the BACK copy, once the VDP has finished copying 1800h there.
TS_OVERLAY:
        ld      a,(CHN)
        or      a
        ret     z
        ld      a,(ALN)
        or      a
        ret     z
        call    TS_CEWAIT
        ld      a,(ALN)
        ld      hl,ALST
TSO_E:
        push    af
        ld      c,(hl)          ; entry
        inc     hl
        push    hl
        ld      b,0
        ld      hl,EIDX
        add     hl,bc
        ld      l,(hl)          ; its pattern, 8 bytes a unit
        ld      h,b
        add     hl,hl
        add     hl,hl
        add     hl,hl
        ld      a,(BACK)
        or      a
        ld      de,04800h
        jr      z,TSO_B
        ld      de,05000h
TSO_B:
        add     hl,de
        call    TS_SETWRT
        ld      l,c
        ld      h,b
        add     hl,hl
        add     hl,hl
        add     hl,hl
        add     hl,hl
        add     hl,hl
        ld      de,EPAT
        add     hl,de
        ld      bc,32*256+VDPDAT
TSO_W:
        outi                    ; 29 cycles a byte, as TS_UPLOAD_NT
        jp      nz,TSO_W
        pop     hl
        pop     af
        dec     a
        jr      nz,TSO_E
        ret

; VDP: copy the game's sprite patterns (1800h) to the copy of pair A
; (HMMM).  Started at the VBlank that shows a pair, for the other one: it
; runs while the game computes its next frame, not while TS_FRAME writes
; VRAM (in openMSX a running copy made those writes much slower).
TS_COPY:
        or      a
        ld      a,048h          ; destination line: 4800h or 5000h
        jr      z,TSC_1
        ld      a,050h
TSC_1:
        ld      d,a             ; (interrupts off: the caller)
        ld      a,32
        out     (VDPADR),a
        ld      a,17+80h
        out     (VDPADR),a      ; R#17 = 32, auto-increment
        ld      c,09Bh
        xor     a
        out     (c),a           ; SX = 0
        out     (c),a
        ld      e,018h
        out     (c),e           ; SY = 18h (1800h)
        out     (c),a
        out     (c),a           ; DX = 0
        out     (c),a
        out     (c),d           ; DY
        out     (c),a
        out     (c),a           ; NX = 256
        ld      e,1
        out     (c),e
        ld      e,8
        out     (c),e           ; NY = 8 lines (2 KB)
        out     (c),a
        out     (c),a           ; CLR
        out     (c),a           ; ARG
        ld      e,0D0h
        out     (c),e           ; HMMM
        ret

; Wait (interrupts on between reads) until S#2 CE = 0.
TS_CEWAIT:
        ld      de,0
TSW_1:
        di
        ld      a,2
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a
        in      a,(VDPADR)
        ld      b,a
        xor     a
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a
        ei
        rr      b
        ret     nc
        dec     de
        ld      a,d
        or      e
        jr      nz,TSW_1
        ret
; Forget the cache (new stage, or smooth mode starting again).
TS_CLRC:
        ld      hl,EVLD
        ld      b,NENT
TSX_1:
        ld      (hl),0
        inc     hl
        djnz    TSX_1
        ld      hl,DMAP         ; (B = 0) 256 bytes
        xor     a
TSX_3:
        ld      (hl),a
        inc     hl
        djnz    TSX_3
        ret

; Every game slot's colour shadow invalid.
TS_CSHX:
        ld      hl,CSH
        ld      b,2*GMAX
TSX_2:
        ld      (hl),0FFh
        inc     hl
        djnz    TSX_2
        ret

;======================================================================
TS_BOOT:
        ld      a,1             ; bank 1 back at 6000h, then the game
        ld      (07000h),a
        jp      G_INIT

;======================================================================
;  TS_FRAME -- replaces the game's playfield upload at p01:67B1.  Runs in
;  the game frame (inside its interrupt, with interrupts enabled), after
;  the sprite table (EB00h) and the playfield (ED00h) of this frame are
;  complete.  Writes both into the hidden tables; the next VBlank shows
;  them together with the matching R#18.
;======================================================================
TS_FRAME:
        call    TS_HOOK
        ; ### INVARIANT ###  the hidden tables may be rewritten only after
        ; the VBlank has shown the previous ones.  The game frame normally
        ; takes two VBlanks, so this wait is almost always zero.
        ld      bc,0
TSF_WAIT:
        ld      a,(PEND)
        or      a
        jr      z,TSF_GO
        dec     bc
        ld      a,b
        or      c
        jr      nz,TSF_WAIT     ; give up after ~0.3 s (interrupts off?)
TSF_GO:
        ld      hl,FRC
        inc     (hl)
        ; phase = index of the bit set in E242h
        ld      a,(G_SUB)
        ld      bc,0800h
TSF_PH:
        rrca
        jr      c,TSF_PHOK
        inc     c
        djnz    TSF_PH
        ld      c,0
TSF_PHOK:
        ld      a,c
        ld      (PHASE),a
        ld      hl,V58          ; R#18 moves sprites with the picture,
        dec     (hl)            ; R#26/R#27 do not
        inc     (hl)
        jr      z,TSF_SX
        xor     a
TSF_SX:
        ld      (TSS_ADD+1),a   ; sprite X correction (self-modified)

        ld      a,(FRONT)
        xor     1
        ld      (BACK),a
        ld      a,(V58)         ; entering smooth mode: no copy made yet
        or      a
        jr      z,TSF_NC
        ld      a,(LIVE)
        or      a
        jr      nz,TSF_NC
        call    TS_CEWAIT
        ld      a,(BACK)
        di
        call    TS_COPY
        ei
TSF_NC:
        ld      a,(BACK)
        or      a
        ld      hl,NT0
        jr      z,TSF_NT
        ld      hl,NT1
TSF_NT:
        call    TS_UPLOAD_NT
        ld      a,(LIVE)
        or      a
        call    z,TS_INIT2      ; entering smooth mode
        call    TS_SPRITES

        di
        ld      a,1
        ld      (PEND),a
        ld      a,LIVEMAX
        ld      (LIVE),a
        ei
        ret

;======================================================================
;  TS_KEEP -- replaces the game's sprite upload at p01:6717, which runs
;  every game frame before the pause check.  While paused TS_FRAME is not
;  called; keep the smooth display (and its tables) as they are.
;======================================================================
TS_KEEP:
        ld      a,(G_PAUSE)
        or      a
        ret     z
        ld      a,(LIVE)
        or      a
        ret     z
        ld      a,LIVEMAX
        ld      (LIVE),a
        ret

;----------------------------------------------------------------------
; Install TS_IRQ at H.KEYI unless it is there already.
TS_HOOK:
        ld      hl,(H_KEYI+1)
        ld      de,TS_IRQ
        or      a
        sbc     hl,de
        ret     z
        di
        ; ### INVARIANT ###  S#1 bits 1-5 identify the VDP: 0 = V9938,
        ; 2 = V9958.  Read once, with R#15 back to 0 at once.
        ld      a,1
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a
        in      a,(VDPADR)
        ld      b,a
        xor     a
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a
        ld      a,b
        rrca
        and     01Fh
        cp      2
        ld      a,0
        ld      bc,22*256+10    ; V9938: masks on both sides
        jr      nz,TSH_VDP
        inc     a
        ld      bc,11*256+21    ; V9958: R#25 MSK masks the left side
TSH_VDP:
        ld      (V58),a
        ld      a,b
        ld      (MSN),a
        ld      a,c
        ld      (GSN),a
        ld      hl,(H_KEYI+1)
        ld      (OLDKEYI),hl
        xor     a
        ld      (FRONT),a
        ld      (PEND),a
        ld      (LIVE),a
        ld      hl,TS_IRQ
        ld      (H_KEYI+1),hl
        ld      a,0C3h
        ld      (H_KEYI),a
        ei
        ret

;----------------------------------------------------------------------
; VRAM write address HL (below 10000h).  Sets R#14; the game assumes 0,
; so the last write of each frame goes below 4000h.
TS_SETWRT:
        di
        ld      a,h
        rlca
        rlca
        and     003h
        out     (VDPADR),a
        ld      a,14+80h
        out     (VDPADR),a      ; R#14 = A15..A14
        ld      a,l
        out     (VDPADR),a
        ld      a,h
        and     03Fh
        or      040h
        out     (VDPADR),a
        ei
        ret

; VRAM read address HL (below 4000h: R#14 = 0).
TS_SETRD:
        di
        xor     a
        out     (VDPADR),a
        ld      a,14+80h
        out     (VDPADR),a
        ld      a,l
        out     (VDPADR),a
        ld      a,h
        and     03Fh
        out     (VDPADR),a
        ei
        ret

;----------------------------------------------------------------------
; ED00h (22 rows) to the name table at HL, like p01:664A: in stage 4,
; scroll 130h..16Fh, characters 53h-95h blink every 32 frames.
TS_UPLOAD_NT:
        call    TS_SETWRT
        call    TS_BLINK
        ld      hl,PFIELD
        ld      c,VDPDAT
        jr      nz,TSU_FILTER
        ld      b,0             ; 256 + 256 + 192 = 704 bytes
TSU_1:
        outi
        jp      nz,TSU_1
TSU_2:
        outi
        jp      nz,TSU_2
        ld      b,0C0h
TSU_3:
        outi
        jp      nz,TSU_3
        ret
TSU_FILTER:
        ld      b,0
        call    TSU_F
        call    TSU_F
        ld      b,0C0h
TSU_F:
        ld      a,(hl)
        inc     hl
        cp      053h
        jr      c,TSU_F1
        cp      096h
        jr      nc,TSU_F1
        xor     a
TSU_F1:
        out     (c),a
        djnz    TSU_F
        ret

; NZ when the stage-4 blink hides characters 53h-95h this frame.
TS_BLINK:
        ld      a,(G_PHASE)
        cp      4
        jr      nz,TSB_NO
        ld      hl,(G_SCROLL)
        ld      de,0130h
        or      a
        sbc     hl,de
        jr      c,TSB_NO
        ld      a,h
        or      a
        jr      nz,TSB_NO
        ld      a,l
        cp      040h
        jr      nc,TSB_NO
        ld      a,(G_FRAME)
        and     020h
        ret
TSB_NO:
        xor     a
        ret

;----------------------------------------------------------------------
; Sprites.  One pass over EB00h in the game's order (with the 5th-sprite
; rotation of p01:660F) writes the plain mode-1 table at 3B00h, shown
; whenever the smooth mode falls back, and collects the visible sprites,
; X + phase, into LST.  The mode-2 table of the BACK pair then gets the
; edge masks first (highest priority), then up to GSN game sprites.
TS_SPRITES:
        ld      a,(V58)
        or      a
        call    nz,TS_ASGPRE    ; a new pass for USED
        ; V9958: the mode-1 table only in one frame of 4 (TST_RAW skips
        ; it in the others); it is shown only after a fall back, when the
        ; game frames stop, and then it is at most 3 frames old
        ld      hl,0D37Eh       ; TST_RAW as assembled: LD A,(HL) / OUT
        ld      a,(V58)
        or      a
        jr      z,TSS_W
        ld      a,(FRC)
        and     3
        jr      z,TSS_W
        ld      hl,256*(TST_SKIP-TST_RAW-2)+018h ; JR TST_SKIP
TSS_W:
        ld      (TST_RAW),hl
        ld      hl,SAT1M
        call    TS_SETWRT
        ld      de,LST
        ld      a,(GSN)
        ld      c,a
        ld      a,(G_SPRMODE)
        inc     a
        jr      z,TSS_STRAIGHT
        ld      hl,G_SPRROT
        ld      a,(hl)
        add     a,01Ch
        and     07Ch
        ld      (hl),a
        ld      b,32
TSS_ROT:
        ld      (ROTE),a
        ld      h,SPRRAM/256
        ld      l,a
        call    TS_TAKE
        ld      a,(ROTE)        ; three sprites further on
        add     a,00Ch
        and     07Ch
        djnz    TSS_ROT
        jr      TSS_MODE2
TSS_STRAIGHT:
        ld      hl,SPRRAM
        ld      b,32
TSS_S1:
        call    TS_TAKE
        djnz    TSS_S1

TSS_MODE2:
        ld      a,(V58)
        or      a
        call    nz,TS_TAKECH    ; the character sprites, last
        ld      a,(GSN)
        sub     c
        ld      (NGAME),a
        ld      a,(BACK)
        or      a
        ld      hl,SAT0
        jr      z,TSS_M1
        ld      hl,SAT1
TSS_M1:
        call    TS_SETWRT
        ; ### INVARIANT ###  V9938: R#18 moves the picture (and sprites) p
        ; pixels left.  The left mask (EC: X - 32) covers picture x = p-8 ..
        ; p+7, the right one x = 248+p .. 255, so the visible edges stay at
        ; monitor x = 8 and 248 whatever the phase.
        ; V9958: R#26/R#27 scroll the picture inside a fixed window and
        ; wrap it; R#25 MSK blanks x = 0..7, and a right mask at the fixed
        ; X = 248 hides the wrapped pixels (sprites do not scroll).
        ld      a,(V58)
        or      a
        ld      a,248
        jr      nz,TSS_RMASK
        ld      a,(PHASE)
        add     a,24
        call    TS_MASKCOL
        ld      a,(PHASE)
        add     a,248
TSS_RMASK:
        call    TS_MASKCOL
        ld      hl,LST
        ld      a,(NGAME)
        or      a
        jr      z,TSS_END
        add     a,a
        add     a,a
        ld      b,a
        ld      c,VDPDAT
TSS_G:
        outi                    ; 29 cycles a byte, as TS_UPLOAD_NT
        jp      nz,TSS_G
TSS_END:
        ld      a,(GSN)
        ld      b,a
        ld      a,(NGAME)
        cp      b
        ld      a,0D8h          ; mode-2 end of the table
        call    nz,TS_OUT

        ; colour table: 16 lines per sprite, rewritten only when it changed
        ld      a,(MSN)         ; first game slot's colour lines
        ld      l,a
        ld      h,0
        add     hl,hl
        add     hl,hl
        add     hl,hl
        add     hl,hl
        ld      a,(BACK)
        or      a
        ld      de,COL0
        jr      z,TSS_C0
        ld      de,COL1
TSS_C0:
        add     hl,de
        ld      (COLAD),hl
        ld      de,CSH
        jr      z,TSS_C5
        ld      de,CSH+GMAX
TSS_C5:
        ld      hl,LST+3
        ld      a,(NGAME)
        ld      c,a
TSS_C1:
        ld      a,c
        or      a
        jr      z,TSS_PAT
        ld      a,(de)
        cp      (hl)
        jr      z,TSS_C2
        ld      a,(hl)
        ld      (de),a
        push    hl
        push    bc
        ld      hl,(COLAD)
        call    TS_SETWRT
        ld      a,(de)
        ld      b,16
        ld      c,VDPDAT
        bit     6,a
        jr      nz,TSS_CH
TSS_C3:
        out     (c),a
        djnz    TSS_C3
TSS_C6:
        pop     bc
        pop     hl
TSS_C2:
        inc     de
        inc     hl
        inc     hl
        inc     hl
        inc     hl
        push    hl
        ld      hl,(COLAD)
        ld      a,l
        add     a,16
        ld      l,a
        jr      nc,TSS_C4
        inc     h
TSS_C4:
        ld      (COLAD),hl
        pop     hl
        dec     c
        jr      TSS_C1
TSS_CH:                         ; a character sprite: its 16 line colours
        and     NENT-1
        add     a,a
        add     a,a
        add     a,a
        add     a,a
        ld      l,a
        ld      h,0
        push    de
        ld      de,ECOL
        add     hl,de
        pop     de
TSS_C7:
        outi                    ; 29 cycles a byte, as TS_UPLOAD_NT
        jp      nz,TSS_C7
        jr      TSS_C6

TSS_PAT:
        ld      a,(V58)
        or      a
        call    nz,TS_OVERLAY   ; character sprites into the BACK copy
        ; the mask pattern, every frame: stage loads may clear it.  Being
        ; below 4000h, this also leaves R#14 = 0 for the game.
        ld      hl,SPPAT+MASKPAT*8
        call    TS_SETWRT
        ld      b,32
        ld      a,0FFh
TSS_P1:
        call    TS_OUT
        djnz    TSS_P1
        ret

; 11 mask sprites, Y = -1, 15, 31 ... 159 (lines 0-175), X = A.
TS_MASKCOL:
        ld      d,a
        ld      e,0FFh
        ld      b,11
TSM_1:
        ld      a,e
        call    TS_OUT
        ld      a,d
        call    TS_OUT
        ld      a,MASKPAT
        call    TS_OUT
        call    TS_OUT
        ld      a,e
        add     a,16
        ld      e,a
        djnz    TSM_1
        ret

; A to VRAM.  The call keeps the writes far enough apart for the VDP.
TS_OUT:
        out     (VDPDAT),a
        ret

; One game sprite: HL -> Y, X, pattern, colour (HL += 4), written as is
; to the mode-1 table.  While C > 0 a visible one is also appended at DE
; (X + phase, colour as mode-2 EC + colour) and C counts down.  Y = D0h
; ends the list as it does on the hardware.  Keeps B.
TS_TAKE:
        ld      a,c
        or      a
        jr      z,TST_RAW
        ld      a,(hl)
        cp      0D0h
        jr      nz,TST_1
        ld      c,0
        jr      TST_RAW
TST_1:
        sub     0C0h            ; Y = C0h..EFh: entirely off the screen
        cp      030h
        jr      c,TST_RAW
        inc     hl
        ld      a,(hl)
        dec     hl
TSS_ADD:
        add     a,0             ; + phase (self-modified)
        jr      c,TST_RAW       ; past the right edge: under the mask anyway
        push    af
        ld      a,(hl)
        ld      (de),a
        inc     de
        pop     af
        ld      (de),a
        inc     de
        inc     hl
        inc     hl
        ld      a,(hl)
        ld      (de),a
        inc     de
        inc     hl              ; colour
        ld      a,(hl)
        and     08Fh            ; the game's flag bits 4-6 off
        ld      (de),a
        inc     de
        dec     hl
        dec     hl
        dec     hl
        dec     c
TST_RAW:                        ; (self-modified by TS_SPRITES)
        ld      a,(hl)
        out     (VDPDAT),a
        inc     hl
        ld      a,(hl)
        out     (VDPDAT),a
        inc     hl
        ld      a,(hl)
        out     (VDPDAT),a
        inc     hl
        ld      a,(hl)
        out     (VDPDAT),a
        inc     hl
        ret
TST_SKIP:
        inc     hl
        inc     hl
        inc     hl
        inc     hl
        ret
; V9958: the character sprites (CHL) after the game's sprites, in a
; fixed order.  They have the lowest priority, and as most of them share
; one cache entry (one colour key), the colour lines of their slots
; seldom change; the game's rotation would move them every frame.  The
; game's sprites in LST first mark their patterns as taken (USED).
TS_TAKECH:
        ld      a,(CHC)
        or      a
        ret     z
        ld      b,a
        ld      a,c
        or      a
        ret     z
        push    bc
        push    de
        ld      a,(GSN)         ; the game's sprites in LST
        sub     c
        jr      z,TTC_M2
        ld      e,a
        ld      a,(ASTP)
        ld      c,a
        ld      hl,LST+2
TTC_M:
        ld      a,(hl)          ; pattern / 4
        rrca
        rrca
        and     03Fh
        push    hl
        ld      hl,USED
        add     a,l
        ld      l,a
        jr      nc,TTC_U
        inc     h
TTC_U:
        ld      (hl),c
        pop     hl
        inc     hl
        inc     hl
        inc     hl
        inc     hl
        dec     e
        jr      nz,TTC_M
TTC_M2:
        pop     de
        pop     bc
        ld      a,1
        ld      (CHN),a
        ld      hl,CHL
TTC_1:
        push    bc
        ldi                     ; Y, X, pattern, colour 40h + entry
        ldi
        ldi
        ldi
        call    TS_CHPAT
        pop     bc
        dec     c
        ret     z
        djnz    TTC_1
        ret

; First frame in smooth mode: mask colours in both colour tables, and
; the game-slot colour shadows invalid.
TS_INIT2:
        ld      hl,COL0
        call    TSI2_1
        ld      hl,COL1
        call    TSI2_1
        call    TS_CLRC         ; sprite patterns may have been reloaded
        jp      TS_CSHX
TSI2_1:
        call    TS_SETWRT
        ld      c,VDPDAT
        ld      a,(V58)
        or      a
        ld      a,001h          ; V9958: only the right column
        jr      nz,TSI2_2
        ld      a,081h          ; left: EC, black
        call    TSI2_2
        ld      a,001h          ; right: black
TSI2_2:
        ld      d,11
TSI2_3:
        ld      b,16
TSI2_4:
        out     (c),a
        djnz    TSI2_4
        dec     d
        jr      nz,TSI2_3
        ret

;======================================================================
;  TS_IRQ -- at H.KEYI.  S#0 bit 7 tells VBlank from the line interrupt.
;  The game's own handler (402Eh: timer, sound and the whole game frame)
;  is chained on VBlank only.
;======================================================================
TS_IRQ:
        push    af
        push    bc
        push    de
        push    hl
        xor     a
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a      ; status = S#0
        in      a,(VDPADR)
        rlca
        jr      nc,TSI_LINE
        call    TS_VBLANK
        ld      hl,(OLDKEYI)
        call    TSI_CALL
        di                      ; the game's handler enables interrupts
        jr      TSI_DONE

TSI_LINE:
        ld      a,1
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a      ; status = S#1 (reading it clears FH)
        in      a,(VDPADR)
        rrca
        jr      nc,TSI_DONE
        ld      a,(LIVE)
        or      a
        jr      z,TSI_DONE
        ; ### INVARIANT ###  the interrupt latency varies by several lines
        ; (BIOS entry, DI sections of the game), so it only arms the
        ; switch, with FH polled in S#1 and interrupts off.
        ;  - R#18 is taken at the start of a line: written while line 175
        ;    is drawn, it holds from line 176.  Written in the retrace
        ;    after 175, as R#2 is, it came a line late and the HUD's first
        ;    line kept the scroll phase.  So: FH of line 174, then R#18.
        ;  - R#2 is read during the line: FH of line 175, then R#2.
        ld      a,HUDLN2-1
        call    TSI_ARM
        ld      a,(V58)
        or      a
        jr      nz,TSI_58
        ld      a,(RG18SA)
        out     (VDPADR),a
        ld      a,18+80h
        out     (VDPADR),a      ; HUD without the scroll phase, from 176
        ld      a,HUDLN2
        call    TSI_ARM
        ld      a,R2NT0
        out     (VDPADR),a
        ld      a,2+80h
        out     (VDPADR),a      ; HUD rows from name table 3800h
        jr      TSI_DONE
TSI_58:
        ; V9958: R#26/R#27 written in line 175 delayed the FH of that line
        ; in openMSX, so all of it follows that FH, the scroll first: it
        ; must be in place when line 176 starts, R#2 only when its names
        ; are read.
        ld      a,HUDLN2
        call    TSI_ARM
        xor     a
        out     (VDPADR),a
        ld      a,26+80h
        out     (VDPADR),a
        xor     a
        out     (VDPADR),a
        ld      a,27+80h
        out     (VDPADR),a      ; HUD without the scroll
        ld      a,R2NT0
        out     (VDPADR),a
        ld      a,2+80h
        out     (VDPADR),a      ; HUD rows from name table 3800h
        ld      a,040h          ; CMD stays: a copy may still run
        out     (VDPADR),a
        ld      a,25+80h
        out     (VDPADR),a      ; and without the left mask
        jr      TSI_DONE

; R#19 = A, then wait (up to about six lines) for FH; S#1 is selected.
TSI_ARM:
        out     (VDPADR),a
        ld      a,19+80h
        out     (VDPADR),a
        ld      b,40
TSI_FH:
        in      a,(VDPADR)
        rrca
        ret     c
        djnz    TSI_FH
        ret

TSI_DONE:
        xor     a               ; ### INVARIANT ###  leave R#15 = 0: the
        out     (VDPADR),a      ; BIOS and the game read S#0 unselected
        ld      a,15+80h
        out     (VDPADR),a
        pop     hl
        pop     de
        pop     bc
        pop     af
        ei
        ret

TSI_CALL:
        jp      (hl)

;----------------------------------------------------------------------
; VBlank: show the pair TS_FRAME prepared, with its phase.
TS_VBLANK:
        ld      a,(LIVE)
        or      a
        ret     z               ; smooth mode is off
        dec     a
        ld      (LIVE),a
        jp      z,TSV_OFF
        ld      a,(PEND)
        or      a
        jr      z,TSV_REGS
        xor     a
        ld      (PEND),a
        ld      a,(BACK)
        ld      (FRONT),a
        ld      a,(PHASE)
        ld      (CURPH),a
        ld      a,(V58)
        or      a
        jr      z,TSV_REGS
        ld      a,2             ; V9958: the other pair's sprite patterns,
        out     (VDPADR),a      ; if the VDP is free (S#2 CE)
        ld      a,15+80h
        out     (VDPADR),a
        in      a,(VDPADR)
        ld      b,a
        xor     a
        out     (VDPADR),a
        ld      a,15+80h
        out     (VDPADR),a
        rr      b
        jr      c,TSV_REGS
        ld      a,(FRONT)
        xor     1
        call    TS_COPY
TSV_REGS:
        ld      a,(FRONT)
        ld      c,a
        add     a,R2NT0         ; 0Eh: 3800h, 0Fh: 3C00h
        ld      b,2
        call    TS_REG
        ld      a,c
        or      a
        ld      a,R5SAT0
        jr      z,TSV_R5
        ld      a,R5SAT1
TSV_R5:
        ld      b,5
        call    TS_REG
        ld      a,(V58)
        or      a
        jr      nz,TSV_58
        ld      a,(RG18SA)
        and     0F0h            ; keep the user's vertical adjust
        ld      hl,CURPH
        or      (hl)            ; phase p moves the picture p pixels left
        ld      b,18
        call    TS_REG
        jr      TSV_COMMON
TSV_58:
        ; V9958: left by p = 8*R#26 - R#27, so R#26 = 1, R#27 = 8 - p
        ; (both 0 for p = 0); R#25 MSK hides the left 8 pixels.
        ld      a,(CURPH)
        or      a
        jr      z,TSV_58A
        neg
        add     a,8
TSV_58A:
        ld      b,27
        call    TS_REG
        ld      a,(CURPH)
        or      a
        jr      z,TSV_58B
        ld      a,1
TSV_58B:
        ld      b,26
        call    TS_REG
        ld      a,042h          ; MSK, and CMD for TS_COPY
        ld      b,25
        call    TS_REG
        ld      a,(FRONT)
        add     a,009h          ; sprite patterns: 4800h or 5000h
        ld      b,6
        call    TS_REG
TSV_COMMON:
        xor     a
        ld      b,11
        call    TS_REG          ; R#11 = 0: sprite tables in 0-7FFFh
        ld      a,HUDLN
        ld      b,19
        call    TS_REG
        ld      a,(RG0SAV)
        and     0F1h            ; GRAPHIC 2 (M3) becomes GRAPHIC 3 (M4):
        or      014h            ; sprite mode 2; IE1 for the HUD
        ld      b,0
        jr      TS_REG

; Back to the original screen (left the game, or a long stop): GRAPHIC 2,
; name table 3800h, sprites 3B00h, no phase, no line interrupt.
TSV_OFF:
        xor     a
        ld      (FRONT),a
        ld      (PEND),a
        ld      (CURPH),a
        ld      a,R2NT0
        ld      b,2
        call    TS_REG
        ld      a,R5SAT1M
        ld      b,5
        call    TS_REG
        ld      a,(RG18SA)
        ld      b,18
        call    TS_REG
        ld      a,(V58)
        or      a
        jr      z,TSV_OFF2
        xor     a
        ld      b,25
        call    TS_REG
        xor     a
        ld      b,26
        call    TS_REG
        xor     a
        ld      b,27
        call    TS_REG
        ld      a,003h          ; the game's sprite patterns, 1800h
        ld      b,6
        call    TS_REG
TSV_OFF2:
        ld      a,(RG0SAV)
        ld      b,0
; TS_REG: A = value, B = register.  Interrupts off.
TS_REG:
        out     (VDPADR),a
        ld      a,b
        or      080h
        out     (VDPADR),a
        ret

TS_END:
        end
