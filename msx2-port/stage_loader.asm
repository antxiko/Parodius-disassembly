; Banked SCREEN 5 stage asset loader.
;
; Assemble this file at 0x6000 and place the resulting 8 KiB bank in Konami
; SCC bank 30. The generated catalog and compressed assets live in banks
; 16..29 and are read through the cartridge's 0xA000 window.
;
; Entry at 6000h: JP to SL_LOAD_STAGE (A = phase number 1..9).
; Entry at 6003h: SL_GAME_STAGE_START, called by the original game at each
; phase's L_518C graphics setup point.
; Preconditions: V9938 is in SCREEN 5, display is off, RAM is available at
; C000h for the map, and the game's mapper shadow at F0F3h is current.
; Output: map at C000h, SCREEN 5 atlas in VRAM page 2, palette loaded.
; Carry is set only for an invalid phase or truncated data stream.
; Clobbers AF, BC, DE, HL. Preserves IX/IY and the caller's interrupt state.

        org     06000h

        jp      SL_LOAD_STAGE
        jp      SL_GAME_STAGE_START
        jp      SL_HUD              ; 6006h: hscroll.asm HS_HUD_FAR, each frame

VDPDAT  equ     098h
VDPADR  equ     099h
VDPPAL  equ     09Ah
MAPREG  equ     0B000h        ; Konami SCC bank register for slot 0xA000
MAPSHDW equ     0F0F3h        ; original game's mirror of that bank
MAPRAM  equ     0C000h
VRAM_PAGE2 equ  4

; Private loader state is above the helper's current end (D000h..DA70h).
; Keep it below E000h, the original game's global/work data block.
SL_STATE        equ     0DB00h
SL_OLD_IFF      equ     SL_STATE+0
SL_OLD_BANK     equ     SL_STATE+1
SL_STATUS       equ     SL_STATE+2
SL_PHASE        equ     SL_STATE+3
SL_ATLAS_BANK   equ     SL_STATE+4
SL_ATLAS_OFF    equ     SL_STATE+5       ; word
SL_ATLAS_LEN    equ     SL_STATE+7       ; word
SL_MAP_BANK     equ     SL_STATE+9
SL_MAP_OFF      equ     SL_STATE+10      ; word
SL_MAP_LEN      equ     SL_STATE+12      ; word
SL_MAP_WIDTH    equ     SL_STATE+14      ; word
SL_STREAM_BANK  equ     SL_STATE+16
SL_STREAM_PTR   equ     SL_STATE+17      ; word
SL_STREAM_LEFT  equ     SL_STATE+19      ; word
SL_PALETTE_BUF  equ     SL_STATE+32      ; 32-byte staging buffer
SL_MAP_TRACE    equ     SL_STATE+64      ; first 16 map bytes, loader diagnostic
SL_CH_HALF      equ     SL_STATE+96      ; charset conversion: 0..5
SL_CH_K         equ     SL_STATE+97      ; character within the half, 0..127
SL_CH_BASE      equ     SL_STATE+98      ; word: VRAM address - 10000h

; HUD state, in the free RAM between the renderer's overlay tables (end
; CF98h) and the renderer (D000h).  It must survive the renderer copy.
HUD_BUF         equ     0CFA0h           ; 15 bytes: R#32..R#46, 8x8 HMMM
HUD_COL         equ     0CFB0h           ; sign colour: p01:6542/654F/655C
HUD_SIGN        equ     0CFB1h           ; sign number: p01:65A7
HUD_LAST        equ     0CFB2h           ; word: HUD_COL/HUD_SIGN converted
HUD_N           equ     0CFB4h           ; sign conversion: character
HUD_VA          equ     0CFB5h           ; word: its VRAM line (segment 7)
HUD_CUR         equ     0CFC0h           ; 64 bytes: the character in each
                                         ; HUD cell (rows 22-23); 64-aligned
HS_VDPCMD       equ     0D014h           ; hscroll.asm: jp VDPCMD

SL_LOAD_STAGE:
        ld      (SL_PHASE),a
        push    bc
        push    de
        push    hl
        push    ix
        push    iy

        ld      a,i
        jp      po,SL_IFF_OFF
        ld      a,1
        jr      SL_IFF_SAVED
SL_IFF_OFF:
        xor     a
SL_IFF_SAVED:
        ld      (SL_OLD_IFF),a
        di
        xor     a
        ld      (SL_STATUS),a
        ld      a,(MAPSHDW)
        ld      (SL_OLD_BANK),a

        ld      a,(SL_PHASE)
        cp      1
        jp      c,SL_BAD_PHASE
        cp      10
        jp      nc,SL_BAD_PHASE

        ; HL = stage table + (phase - 1) * 12 bytes.
        dec     a
        ld      e,a
        ld      d,0
        ld      h,d
        ld      l,e
        add     hl,hl
        add     hl,de
        add     hl,hl
        add     hl,hl
        ld      de,MSX2_STAGE_TABLE
        add     hl,de

        ld      a,(hl)                  ; atlas start bank
        ld      (SL_ATLAS_BANK),a
        inc     hl
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        inc     hl
        ld      (SL_ATLAS_OFF),de
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        inc     hl
        ld      (SL_ATLAS_LEN),de
        ld      a,(hl)                  ; map start bank
        ld      (SL_MAP_BANK),a
        inc     hl
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        inc     hl
        ld      (SL_MAP_OFF),de
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        inc     hl
        ld      (SL_MAP_LEN),de
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        ld      (SL_MAP_WIDTH),de

        ; Copy the stage's byte-per-cell map into helper RAM at C000h.
        ld      a,(SL_MAP_BANK)
        ld      hl,(SL_MAP_OFF)
        ld      bc,(SL_MAP_LEN)
        call    SL_OPEN_STREAM
        ld      de,MAPRAM
        ld      ix,SL_MAP_TRACE
        ld      b,16
SL_COPY_MAP:
        ld      hl,(SL_STREAM_LEFT)
        ld      a,h
        or      l
        jr      z,SL_MAP_DONE
        call    SL_GET_BYTE
        jr      c,SL_BAD_STREAM
        ld      (de),a
        push    af
        ld      a,b
        or      a
        jr      z,SL_MAP_NO_TRACE
        dec     b
        pop     af
        ld      (ix+0),a
        inc     ix
        jr      SL_MAP_NEXT
SL_MAP_NO_TRACE:
        pop     af
SL_MAP_NEXT:
        inc     de
        jr      SL_COPY_MAP
SL_MAP_DONE:

        ; Expand the packed atlas into VRAM page 2, byte address 0x10000.
        ld      a,(SL_ATLAS_BANK)
        ld      hl,(SL_ATLAS_OFF)
        ld      bc,(SL_ATLAS_LEN)
        call    SL_OPEN_STREAM
        call    SL_SET_PAGE2_WRITE
        call    SL_DECOMPRESS
        jp      c,SL_BAD_STREAM

        ; All phases use the same 16-entry V9938 palette.
        ld      a,(MSX2_PALETTE_RECORD)
        ld      hl,(MSX2_PALETTE_RECORD+1)
        ld      bc,(MSX2_PALETTE_RECORD+3)
        call    SL_OPEN_STREAM
        ; Initialize the palette port before consuming the stream. Read and
        ; write one byte at a time so no staging RAM can overlap the renderer
        ; state or be observed after it has been reused.
        xor     a
        out     (VDPADR),a
        ld      a,16+080h
        out     (VDPADR),a             ; R#16 = palette index 0
        ld      c,VDPPAL
        ld      b,32
SL_PALETTE_WRITE:
        call    SL_GET_BYTE
        jr      c,SL_BAD_STREAM
        out     (c),a
        djnz    SL_PALETTE_WRITE
        jr      SL_RESTORE

SL_BAD_PHASE:
SL_BAD_STREAM:
        ld      a,1
        ld      (SL_STATUS),a

SL_RESTORE:
        ld      a,(SL_OLD_BANK)
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        pop     iy
        pop     ix
        pop     hl
        pop     de
        pop     bc
        ld      a,(SL_STATUS)
        or      a
        jr      nz,SL_RETURN_ERROR
        ld      a,(SL_OLD_IFF)
        or      a
        ret     z
        ei
        ret
SL_RETURN_ERROR:
        ld      a,(SL_OLD_IFF)
        or      a
        jr      z,SL_ERROR_IFF_OFF
        ei
SL_ERROR_IFF_OFF:
        scf
        ret

; Production phase-entry bridge. Load converted assets, copy the assembled
; SCREEN 5 engine from extension bank 31 into D000h..DFFFh, then enter its
; stable D003h API. The original phase state at E241/E321/E323 stays owned
; by the game; HS_GAME_STAGE_READY only consumes it.
SL_GAME_STAGE_START:
        di
        push    af                  ; phase: SL_STATE (DB00h) may still be
                                    ; renderer code until it is unhooked
        ; ### INVARIANT ###  on a respawn or stage reload the renderer is
        ; still resident and chained at H.KEYI.  LDIRMV below overwrites
        ; D000h and the BIOS re-enables interrupts, so unhook it first.
        ld      a,(0FD9Ah)
        cp      0C3h
        jr      nz,SL_NOT_HOOKED
        ld      a,(0FD9Ch)
        and     0F0h
        cp      0D0h
        call    z,0D009h             ; HS_GAME_UNHOOK
SL_NOT_HOOKED:
        pop     af
        ld      (SL_PHASE),a
        ; ### INVARIANT ###  while this bank sits at 6000h the game's IRQ
        ; handler must not run: it calls its own bank-1 code at 6006h and
        ; would execute SL_LOAD_STAGE instead.  LDIRMV and CHGMOD re-enable
        ; interrupts, so park H.KEYI on a RET in this bank until the end.
        ld      hl,(0FD9Bh)
        ld      a,(0FD9Ah)
        push    hl                  ; original H.KEYI (JP 402Eh)
        push    af
        ld      hl,SL_IRQ_STUB
        ld      (0FD9Bh),hl
        ld      a,0C3h
        ld      (0FD9Ah),a
        call    SL_CONVERT_CHARS
        ; CHGMOD 5 clears VRAM, so preserve the original sprite patterns
        ; from the game's mode-1 table at 1800h before changing modes.
        ld      hl,01800h
        ld      de,0D000h
        ld      bc,00800h
        call    00059h               ; BIOS LDIRMV: VRAM -> RAM
        ld      a,5
        call    0005Fh               ; BIOS CHGMOD: SCREEN 5
        ld      a,(SL_PHASE)
        call    SL_LOAD_STAGE
        jr      nc,SL_LOADED
        call    SL_RESTORE_KEYI     ; load failed: give H.KEYI back
        scf
        ret
SL_LOADED:

        ; SCREEN 5 bitmap pages occupy 00000h..17FFFh. The sprite pattern
        ; table must live in page 3, outside the two scroll pages and atlas.
        call    SL_COPY_SPRITE_PATTERNS

        ld      a,(MAPSHDW)
        push    af                  ; D600h loader state is replaced by helper
        ld      a,31
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        ld      hl,0A000h
        ld      de,0D000h
        ld      bc,01000h            ; helper is below 4 KiB, ends at E000h
        ldir
        pop     af
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        ; HUD band: new pages are black there, so every cell is redrawn and
        ; the sign is converted again (SL_CONVERT_CHARS took VRAM as it was).
        ld      hl,SL_HUD_CMD
        ld      de,HUD_BUF
        ld      bc,15
        ldir
        ld      hl,HUD_CUR
        ld      b,64
SLL_HUD:
        ld      (hl),0FFh
        inc     hl
        djnz    SLL_HUD
        ld      (HUD_LAST),hl        ; HL = D000h: no colour/sign pair
        call    SL_RESTORE_KEYI      ; the renderer chains the real handler
        call    0D003h               ; fixed HS_GAME_STAGE_READY trampoline
        or      a
        ret

; Put the saved H.KEYI back.  Preserves the carry flag.
SL_RESTORE_KEYI:
        di
        pop     de                   ; our return address
        pop     bc                   ; B = saved first byte (JP)
        pop     hl                   ; saved target
        ld      (0FD9Bh),hl
        ld      a,b
        ld      (0FD9Ah),a
        push    de
        ret

SL_IRQ_STUB:
        ret

SL_HUD_CMD:
        db      0,0,0,3,0,0,0,0,8,0,8,0,0,0,0D0h

;======================================================================
; SL_HUD -- the original mode-2 HUD, name-table rows 22-23 (3AC0h-3AFFh),
; rebuilt every frame from the game's RAM and drawn with the page-3
; charset (bank 2: y = 896 + 8*(n/32)) into lines 176-191 of both scroll
; pages.  hscroll.asm resets R#18 at that band, so it does not scroll.
;   row 22: power-up bar (p01:65C9) at 1-14, sign 3Ch-43h at 20-27,
;           effect timer E220h at 29-30 while E436h runs (p01:69EE)
;   row 23: lives icon 2Eh at 1, lives E240h at 3-4 (p00:5127),
;           1P/2P at 6-7, score at 9-17, HI at 19-20, record at 22-30
;           (p00:50EA, lists p01:691C/692F/6934)
; Called by HS_HUD_FAR with this bank at 6000h and bank 0 at 4000h.
;======================================================================
SL_HUD:
        ld      hl,(HUD_COL)         ; L = colour, H = sign
        ld      de,(HUD_LAST)
        or      a
        sbc     hl,de
        jr      z,SLH_CELLS
        add     hl,de
        ld      (HUD_LAST),hl
        call    SLH_SIGN
        ld      hl,HUD_CUR+20        ; redraw the eight sign cells
        ld      b,8
SLH_FORGET:
        ld      (hl),0FFh
        inc     hl
        djnz    SLH_FORGET
SLH_CELLS:
        ld      hl,HUD_CUR
        call    SLH_BLANK
        ld      de,0E250h            ; the 7 boxes: 26h, 28h lit; +4 when
        ld      c,1                  ; it can no longer be taken (FFh)
SLH_BAR:
        ld      a,(0E24Dh)
        cp      c
        ld      a,026h
        jr      nz,SLH_BAR1
        ld      a,028h
SLH_BAR1:
        ld      b,a
        ld      a,(de)
        inc     a
        ld      a,b
        jr      nz,SLH_BAR2
        add     a,4
SLH_BAR2:
        call    SLH_EMIT
        inc     a
        call    SLH_EMIT
        inc     de
        inc     c
        ld      a,c
        cp      8
        jr      c,SLH_BAR
        ld      b,5
        call    SLH_BLANKS
        ld      a,03Ch
SLH_SIGNC:
        call    SLH_EMIT
        inc     a
        cp      044h
        jr      c,SLH_SIGNC
        call    SLH_BLANK
        ld      a,(0E436h)
        or      a
        jr      z,SLH_NOTIMER
        ld      de,0E220h
        call    SLH_HI
        call    SLH_LO
        jr      SLH_ROW23
SLH_NOTIMER:
        call    SLH_BLANK
        call    SLH_BLANK
SLH_ROW23:
        call    SLH_BLANK            ; row 22 column 31
        call    SLH_BLANK
        ld      a,02Eh
        call    SLH_EMIT
        call    SLH_BLANK
        ld      de,0E240h
        ld      a,(de)
        and     0F0h
        jr      nz,SLH_LIVES2
        call    SLH_BLANK
        jr      SLH_LIVES1
SLH_LIVES2:
        call    SLH_HI
SLH_LIVES1:
        call    SLH_LO
        call    SLH_BLANK
        ld      a,(0E202h)           ; bit 7: second player
        add     a,a
        ld      a,033h
        adc     a,0
        call    SLH_EMIT
        ld      a,02Fh
        call    SLH_EMIT
        call    SLH_BLANK
        ld      de,0E23Eh
        ld      a,(0E202h)
        add     a,a
        jr      nc,SLH_P1
        ld      e,039h
SLH_P1:
        call    SLH_NUM9
        call    SLH_BLANK
        ld      a,030h
        call    SLH_EMIT
        inc     a
        call    SLH_EMIT
        call    SLH_BLANK
        ld      de,0E234h
        call    SLH_NUM9
        ; row 23 column 31
SLH_BLANK:
        xor     a
        jr      SLH_EMIT
SLH_BLANKS:
        call    SLH_BLANK
        djnz    SLH_BLANKS
        ret
; Nine digits of a 5-byte BCD number ending at DE (p00:511C).
SLH_NUM9:
        call    SLH_LO
        ld      b,4
SLH_N9:
        dec     de
        call    SLH_HI
        call    SLH_LO
        djnz    SLH_N9
        ret
SLH_HI:
        ld      a,(de)
        rrca
        rrca
        rrca
        rrca
        jr      SLH_DIGIT
SLH_LO:
        ld      a,(de)
SLH_DIGIT:
        and     00Fh
        add     a,032h
; SLH_EMIT: A = character for the HUD cell at HL.  Draws it on both pages
; when it changed.  Preserves A, BC, DE; HL moves to the next cell.
SLH_EMIT:
        cp      (hl)
        jr      z,SLHE_SAME
        ld      (hl),a
        push    af
        push    bc
        push    de
        push    hl
        ld      b,a
        add     a,a
        add     a,a
        add     a,a
        ld      (HUD_BUF+0),a        ; SX = 8*(n AND 31)
        ld      a,b
        and     0E0h
        rrca
        rrca
        add     a,128
        ld      (HUD_BUF+2),a        ; SY = 896 + 8*(n/32): bank 2
        ld      a,l
        add     a,a
        add     a,a
        add     a,a
        ld      (HUD_BUF+4),a        ; DX = 8*column (HUD_CUR is 64-aligned)
        ld      a,l
        and     020h
        rrca
        rrca
        add     a,176
        ld      (HUD_BUF+6),a        ; DY = 176 or 184
        xor     a
        ld      (HUD_BUF+7),a
        ld      hl,HUD_BUF
        call    HS_VDPCMD
        ld      a,1
        ld      (HUD_BUF+7),a
        ld      hl,HUD_BUF
        call    HS_VDPCMD
        pop     hl
        pop     de
        pop     bc
        pop     af
SLHE_SAME:
        inc     hl
        ret

; Convert the effect sign (p01:65A7: 64 pattern bytes from the table at
; p09:AF42, colour from FILVRM 11E0h) into characters 3Ch-43h of the
; page-3 charset, bank 2, like SL_CONVERT_CHARS.
SLH_SIGN:
        di
        ld      a,(MAPSHDW)
        push    af
        ld      a,9
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        ld      de,0AF42h
        ld      a,(HUD_SIGN)
        call    044ECh               ; DE = word at AF42h + 2*sign
        ex      de,hl
        ld      a,03Ch
SLHS_CHAR:
        ld      (HUD_N),a
        ld      e,a
        and     01Fh
        add     a,a
        add     a,a
        ld      (HUD_VA),a           ; 4*(n AND 31)
        ld      a,e
        and     0E0h
        rrca
        rrca
        rrca
        ld      (HUD_VA+1),a         ; + 400h*(n/32); segment 7 = 1C000h
        ld      b,8
SLHS_LINE:
        push    bc
        push    hl
        ld      hl,(HUD_VA)
        ld      a,7
        out     (VDPADR),a
        ld      a,14+80h
        out     (VDPADR),a
        ld      a,l
        out     (VDPADR),a
        ld      a,h
        or      040h
        out     (VDPADR),a
        ld      de,128
        add     hl,de
        ld      (HUD_VA),hl
        pop     hl
        ld      c,(hl)
        inc     hl
        ld      a,(HUD_LAST)
        ld      e,a
        ld      b,4
SLHS_PX:
        sla     c
        call    SLHS_NIB
        add     a,a
        add     a,a
        add     a,a
        add     a,a
        ld      d,a
        sla     c
        call    SLHS_NIB
        or      d
        out     (VDPDAT),a
        djnz    SLHS_PX
        pop     bc
        djnz    SLHS_LINE
        ld      a,(HUD_N)
        inc     a
        cp      044h
        jr      c,SLHS_CHAR
        pop     af
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        ei
        ret
SLHS_NIB:
        ld      a,e
        jr      nc,SLHN_BG
        rrca
        rrca
        rrca
        rrca
SLHN_BG:
        and     00Fh
        ret

; Convert the phase's mode-2 character set into SCREEN 5 pixels before
; CHGMOD.  Some enemies are not sprites: the game draws them as 2x2
; characters into its ED00h playfield (p02:8DC2/8E06), and the renderer
; copies those characters onto the scrolled bitmap from here.
; Bank b (screen rows 8b..8b+7) character n becomes the 8x8 block at
; page-3 x = (n AND 31)*8, y = 768 + 64b + (n/32)*8, i.e. VRAM
; 18000h..1DFFFh.  Pattern table 2000h, colour table 0000h (R#3=7Fh,
; R#4=07h); colour 0 becomes palette 0, which is black here.
; ### INVARIANT ###  must run in the game's mode 2, before CHGMOD, and
; nothing else may use page-3 lines 0..191 (sprites start at 1F000h).
; Uses D000h..D7FFh as a buffer, like the sprite-pattern copy after it.
SL_CONVERT_CHARS:
        push    ix                   ; the game's caller keeps state in IX/IY
        push    iy
        xor     a
SLC_HALF:
        ld      (SL_CH_HALF),a
        add     a,a
        add     a,a                  ; half * 400h
        ld      h,a
        ld      l,0
        push    hl
        add     a,020h
        ld      h,a
        ld      de,0D000h
        ld      bc,00400h
        call    00059h               ; BIOS LDIRMV: 128 patterns
        pop     hl
        ld      de,0D400h
        ld      bc,00400h
        call    00059h               ; and their colours
        di
        ld      ix,0D000h
        ld      iy,0D400h
        ld      a,(SL_CH_HALF)
        add     a,a
        add     a,a
        add     a,a
        add     a,a                  ; half * 1000h
        add     a,080h               ; 18000h - 10000h
        ld      h,a
        ld      l,0
        ld      (SL_CH_BASE),hl
        xor     a
        ld      (SL_CH_K),a
SLC_CHAR:
        ld      a,(SL_CH_K)          ; + (k AND 31)*4 + (k/32)*400h
        and     01Fh
        add     a,a
        add     a,a
        ld      l,a
        ld      a,(SL_CH_K)
        and     060h
        rrca
        rrca
        rrca
        ld      h,a
        ld      de,(SL_CH_BASE)
        add     hl,de
        ld      b,8
SLC_LINE:
        push    bc
        ld      a,h                  ; R#14 = bits 16..14 (+ 10000h)
        rlca
        rlca
        and     003h
        or      004h
        out     (VDPADR),a
        ld      a,14+080h
        out     (VDPADR),a
        ld      a,l
        out     (VDPADR),a
        ld      a,h
        and     03Fh
        or      040h
        out     (VDPADR),a
        push    hl
        ld      a,(iy+0)
        ld      e,a
        and     0F0h
        ld      d,a                  ; D = fg << 4
        rrca
        rrca
        rrca
        rrca
        ld      h,a                  ; H = fg
        ld      a,e
        and     00Fh
        ld      e,a                  ; E = bg
        rlca
        rlca
        rlca
        rlca
        ld      b,a                  ; B = bg << 4
        ld      l,(ix+0)             ; L = pattern line
        ld      c,4
SLC_PAIR:
        sla     l
        ld      a,b
        jr      nc,SLC_HI
        ld      a,d
SLC_HI:
        sla     l
        jr      c,SLC_LOF
        or      e
        jr      SLC_OUT
SLC_LOF:
        or      h
SLC_OUT:
        out     (VDPDAT),a
        dec     c
        jr      nz,SLC_PAIR
        pop     hl
        inc     ix
        inc     iy
        ld      de,128
        add     hl,de
        pop     bc
        djnz    SLC_LINE
        ld      hl,SL_CH_K
        inc     (hl)
        ld      a,(hl)
        cp      128
        jr      c,SLC_CHAR
        xor     a                    ; R#14 = 0 again for the BIOS
        out     (VDPADR),a
        ld      a,14+080h
        out     (VDPADR),a
        ld      a,(SL_CH_HALF)
        inc     a
        cp      6
        jp      c,SLC_HALF
        pop     iy
        pop     ix
        ret

SL_COPY_SPRITE_PATTERNS:
        ld      a,7
        out     (VDPADR),a
        ld      a,14+080h
        out     (VDPADR),a           ; R#14 = 7, VRAM address 1C000h base
        xor     a
        out     (VDPADR),a           ; address low = 3000h
        ld      a,070h
        out     (VDPADR),a           ; write address 1F000h
        ld      hl,0D000h
        ld      bc,00800h
SL_COPY_SPRITE_BYTE:
        ld      a,(hl)
        out     (VDPDAT),a
        inc     hl
        dec     bc
        ld      a,b
        or      c
        jr      nz,SL_COPY_SPRITE_BYTE
        ret

; Open a stream at A = bank, HL = 0..1FFF offset, BC = byte length.
SL_OPEN_STREAM:
        ld      (SL_STREAM_LEFT),bc
        ld      (SL_STREAM_BANK),a
        ld      (MAPREG),a
        ld      (MAPSHDW),a
        ld      de,0A000h
        add     hl,de
        ld      (SL_STREAM_PTR),hl
        ret

; Read one byte from the stream, switching banks at each 8 KiB boundary.
; Returns A = byte, carry set only if the declared stream length is exhausted.
SL_GET_BYTE:
        ld      hl,(SL_STREAM_LEFT)
        ld      a,h
        or      l
        jr      z,SL_GET_EMPTY
        ld      hl,(SL_STREAM_PTR)
        ld      a,(hl)
        inc     hl
        ld      (SL_STREAM_PTR),hl
        push    af
        ld      hl,(SL_STREAM_LEFT)
        dec     hl
        ld      (SL_STREAM_LEFT),hl
        ld      a,h
        or      l
        jr      z,SL_GET_LAST
        ld      hl,(SL_STREAM_PTR)
        ld      a,h
        cp      0C0h
        jr      nz,SL_GET_LAST
        ld      hl,0A000h
        ld      (SL_STREAM_PTR),hl
        ld      a,(SL_STREAM_BANK)
        inc     a
        ld      (SL_STREAM_BANK),a
        ld      (MAPREG),a
        ld      (MAPSHDW),a
SL_GET_LAST:
        pop     af
        or      a                       ; clear carry, preserve byte in A
        ret
SL_GET_EMPTY:
        scf
        ret

SL_SET_PAGE2_WRITE:
        ld      a,VRAM_PAGE2
        out     (VDPADR),a
        ld      a,14+080h
        out     (VDPADR),a             ; R#14 = 4
        xor     a
        out     (VDPADR),a             ; address low byte
        ld      a,040h
        out     (VDPADR),a             ; write address 0x10000
        ret

; Decode the demo's PackBits stream; every packet is checked against its
; declared input length by SL_GET_BYTE before it reaches the VDP.
SL_DECOMPRESS:
SL_DEC_PACKET:
        ld      hl,(SL_STREAM_LEFT)
        ld      a,h
        or      l
        ret     z
        call    SL_GET_BYTE
        ret     c
        bit     7,a
        jr      nz,SL_DEC_RUN
        inc     a
        ld      b,a
SL_DEC_LITERAL:
        call    SL_GET_BYTE
        ret     c
        out     (VDPDAT),a
        djnz    SL_DEC_LITERAL
        jr      SL_DEC_PACKET
SL_DEC_RUN:
        and     07Fh
        inc     a
        ld      b,a
        call    SL_GET_BYTE
        ret     c
        ld      c,a
SL_DEC_RUN_BYTE:
        ld      a,c
        out     (VDPDAT),a
        djnz    SL_DEC_RUN_BYTE
        jr      SL_DEC_PACKET

        include "work/msx2/stage_catalog.inc"
        ds      08000h-$,0FFh
        end
