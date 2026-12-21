; Standalone MSX2 cartridge used to exercise the phase-1 SCREEN 5 renderer.
; Build from the repository root after generating phase-1 assets:
;   pasmo --bin msx2-port/hscroll.asm work/msx2/hscroll.bin
;   python tools/msx2_pack_demo.py work/msx2/fase1/tiles.bin work/msx2/fase1/tiles.rle
;   pasmo --bin msx2-port/hscroll_test_rom.asm work/msx2/hscroll_test.rom

HSRAM   equ     0D000h
MAPBASE equ     0C000h
VDPDAT  equ     098h
VDPADR  equ     099h
VDPPAL  equ     09Ah
CHGMOD  equ     0005Fh
WRTVDP  equ     00047h

        org     04000h
        db      041h,042h
        dw      ROM_START,0,0,0
        ds      6,0

ROM_START:
        di
        ld      sp,0D800h
        ld      a,5
        call    CHGMOD

        ; Disable display during the atlas and palette upload.
        ld      b,022h
        ld      c,1
        call    WRTVDP

        ; Palette entry 0 is the screen-5 transparent/backdrop color.
        ; Keep the footer tile's zero pixels black instead of the BIOS default.
        ld      b,0
        ld      c,7
        call    WRTVDP

        ; Copy the resident helper to page-3 RAM at D000h.
        ld      hl,HELPER_IMAGE
        ld      de,HSRAM
        ld      bc,HELPER_END-HELPER_IMAGE
        ldir

        ; Copy the phase-1 map into the helper's C000h map buffer.
        ld      hl,MAP_IMAGE
        ld      de,MAPBASE
        ld      bc,MAP_END-MAP_IMAGE
        ldir

        ; VDP page 2 begins at byte address 10000h (R#14 = 4).
        ld      a,4
        out     (VDPADR),a
        ld      a,14+80h
        out     (VDPADR),a
        xor     a
        out     (VDPADR),a
        ld      a,040h
        out     (VDPADR),a
        ld      de,TILES_RLE
        ld      hl,08000h       ; exact expanded atlas size: 32 KiB
        call    DECOMPRESS_ATLAS

        ; Load the 16 V9938 palette entries from the converter output.
        xor     a
        out     (VDPADR),a
        ld      a,16+80h
        out     (VDPADR),a      ; R#16 = palette index 0
        ld      hl,PALETTE_IMAGE
        ld      c,VDPPAL
        ld      b,32
ROM_PAL:
        outi
        jp      nz,ROM_PAL

        ; The original stage camera begins at column 31; phase 1 spans
        ; 288 original 8-pixel columns (144 SCREEN 5 tiles).
        ld      hl,0
        ld      (0E321h),hl
        ld      hl,288
        ld      (0E323h),hl
        ld      hl,31
        ld      (0E243h),hl
        ld      a,1
        ld      (0E242h),a
        jp      HSRAM

; PackBits decoder: high-bit tokens repeat the next byte; other tokens
; copy literal bytes. The output is streamed directly into VDP page 2.
DECOMPRESS_ATLAS:
ROM_PACKET:
        ld      a,(de)
        inc     de
        bit     7,a
        jr      nz,ROM_RUN
        inc     a
        ld      b,a
ROM_LITERAL:
        ld      a,(de)
        inc     de
        out     (VDPDAT),a
        dec     hl
        ld      a,h
        or      l
        ret     z
        djnz    ROM_LITERAL
        jr      ROM_PACKET
ROM_RUN:
        and     07Fh
        inc     a
        ld      b,a
        ld      a,(de)
        inc     de
        ld      c,a
ROM_RUN_BYTE:
        out     (VDPDAT),a
        dec     hl
        ld      a,h
        or      l
        ret     z
        ld      a,c
        djnz    ROM_RUN_BYTE
        jr      ROM_PACKET

        ; Assets and relocated helper are embedded after the loader.
HELPER_IMAGE:
        incbin  "work/msx2/hscroll.bin"
HELPER_END:
MAP_IMAGE:
        incbin  "work/msx2/fase1/map.bin"
MAP_END:
PALETTE_IMAGE:
        incbin  "work/msx2/fase1/palette.bin"
TILES_RLE:
        incbin  "work/msx2/fase1/tiles.rle"
        ds      04000h-($-04000h),0FFh

        end     ROM_START
