; Bank 31: tilescroll installer.  The patched cartridge INIT (header bytes
; 4004h-400Ch, tools/msx2_patch_tiles.py) maps this bank at 6000h and jumps
; here.  The engine is copied to D000h (the game clears only E000h-EFFFh),
; and D000h maps bank 1 back and runs the original INIT at 4099h.
        org     06000h
        ld      hl,TSB_IMAGE
        ld      de,0D000h
        ld      bc,TSB_END-TSB_IMAGE
        ldir
        jp      0D000h
TSB_IMAGE:
        incbin  "work/msx2/tilescroll.bin"
TSB_END:
        ds      08000h-$,0FFh
        end
