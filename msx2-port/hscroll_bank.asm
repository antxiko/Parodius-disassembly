; Bank 31 carries the page-3 helper image. The game loader copies the first
; 4 KiB into D000h..DFFFh before calling the fixed D003h entry.
        org     0A000h
        incbin  "work/msx2/hscroll.bin"
        ds      0C000h-$,0FFh
        end
