; 256 KiB cartridge harness for the banked stage loader plus the existing
; SCREEN 5 scroll proof of concept. This is not the original game ROM.

CHGMOD  equ     0005Fh
WRTVDP  equ     00047h
ENASLT  equ     00024h
HSRAM   equ     0D000h

        org     04000h
        db      041h,042h
        dw      TEST_START,0,0,0
        ds      6,0

TEST_START:
        di
        ld      sp,0E000h       ; renderer + per-page caches occupy D000h+
        ld      a,5
        call    CHGMOD

        ; Display off while the selected phase is loaded.
        ld      b,022h
        ld      c,1
        call    WRTVDP

        ; C-BIOS leaves page 2 mapped to RAM after boot. Permanently expose
        ; cartridge slot 1 in 8000h..BFFFh for the 0A000h mapper window.
        ld      hl,08000h
        ld      a,1
        call    ENASLT
        di

        ; Establish the mapper shadow expected by the game-side loader.
        ld      a,1
        ld      (07000h),a
        ld      a,2
        ld      (09000h),a
        ld      a,3
        ld      (0B000h),a
        ld      (0F0F3h),a

        ; Bank 30 contains SL_LOAD_STAGE at 6000h. Load phase 1 through the
        ; 0A000h mapper window; its compressed atlas crosses bank boundaries.
        ld      a,30
        ld      (07000h),a
        ld      a,1
        call    06000h
        jr      c,TEST_STOP

        ; Copy the regular renderer to RAM and enter its scrolling demo.
        ld      hl,HELPER_IMAGE
        ld      de,HSRAM
        ld      bc,HELPER_END-HELPER_IMAGE
        ldir

        ld      hl,0
        ld      (0E321h),hl
        ld      hl,288
        ld      (0E323h),hl
        ld      hl,31
        ld      (0E243h),hl
        ld      a,1
        ld      (0E242h),a

        ; The C-BIOS system hooks are populated, while this proof-of-concept
        ; renderer intentionally installs private H.KEYI and H.TIMI handlers.
        ; Clear the two five-byte hook slots in this standalone test ROM.
        ld      hl,0FD9Ah
        ld      b,10
        ld      a,0C9h
TEST_CLEAR_HOOKS:
        ld      (hl),a
        inc     hl
        djnz    TEST_CLEAR_HOOKS
        jp      HSRAM

TEST_STOP:
        halt
        jr      TEST_STOP

HELPER_IMAGE:
        incbin  "work/msx2/hscroll.bin"
HELPER_END:
        ds      06000h-$,0FFh          ; fixed bank 0, 0x4000..0x5FFF
        end     TEST_START
