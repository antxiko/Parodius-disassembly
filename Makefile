# Parodius - Tako Saves Earth (Konami, RC-759, 1988, MSX)
# desensamblado
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que
# vuelve a dar la ROM byte a byte -> las comprobaciones que el reensamblado NO
# cubre.
#
# Es un MegaROM de 128 KB con el mapper Konami CON SCC, 16 bancos de 8 KB. Cada banco es un modulo (p00..p15) con su propio org -el sitio donde el
# mapper lo pone para ejecutarlo, medido en tools/paginas.py-, su trazado, sus
# notas y su listado. `make verify` reensambla los 16 y los concatena: tiene
# que salir la ROM entera, byte a byte.
#
# tools/bancos.py traza el CARTUCHO ENTERO llevando la cuenta de que banco hay
# en cada ranura. De ahi salen los src/pNN.entries -las llamadas que cruzan el
# mapper- y los src/pNN.nocode -las tablas del despachador-. `make semillas`
# los regenera.
#
# La ROM no se distribuye. Hace falta en la raiz como parodius.rom, y
# `make comprueba` verifica el sha256.

ROM      = parodius.rom
SHA      = 52fe4700c10f91167a5d2f0596772d1081e8d4d5b529c732b907c15b31170511
SRC      = src
WORK     = work
TITULO   = PARODIUS - Konami (1988) - MSX - MegaROM RC-759 de 128 KB (Konami SCC)

PAGINAS  = 00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15

# Donde se ejecuta cada banco. Es la misma tabla que `python3 tools/paginas.py
# lista` (un test lo comprueba); esta copiada aqui para no lanzar python 32
# veces por cada make.
ORG_00 = 0x4000
ORG_01 = 0x6000
ORG_02 = 0x8000
ORG_03 = 0xa000
ORG_04 = 0x6000
ORG_05 = 0x8000
ORG_06 = 0xa000
ORG_07 = 0x6000
ORG_08 = 0x8000
ORG_09 = 0xa000
ORG_10 = 0xa000
ORG_11 = 0x6000
ORG_12 = 0x8000
ORG_13 = 0xa000
ORG_14 = 0x8000
ORG_15 = 0xa000
ORG    = $(ORG_$(1))

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Parodius (Konami, RC-759, 1988) para MSX, 131072"
	@echo " bytes exactos. Ponlo aqui con ese nombre."
	@echo " Para comprobar que es el mismo:"
	@echo "     shasum -a 256 $(ROM)"
	@echo "     $(SHA)"
	@echo ""
	@echo " Sin el se puede leer el listado ya generado en $(SRC)/, y los"
	@echo " tests que no dependen del binario siguen pasando."
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | shasum -a 256 -c -

# Reconocimiento: cabecera, escrituras al mapper, y la comprobacion de que la
# regla banco -> org la cumplen todas las escrituras. Es la base sobre la que
# se apoya todo lo demas.
reconoce: $(ROM)
	@python3 tools/reconocimiento.py $(ROM)

# Los 16 bancos cortados de la ROM, uno por fichero.
$(WORK)/p00.bin: $(ROM) tools/paginas.py
	@mkdir -p $(WORK)
	python3 tools/paginas.py corta $(ROM) $(WORK)

paginas: $(WORK)/p00.bin

# Las semillas: el trazado de cartucho entero, que es el unico que sabe que
# banco hay en cada ranura. Reescribe los .entries y los .nocode.
semillas: $(ROM)
	python3 tools/bancos.py $(ROM) escribe $(SRC)

# El trazado sigue el flujo desde los puntos de entrada DE CADA BANCO.
define REGLA_TRAZA
$(WORK)/p$(1).trace.json: $(WORK)/p00.bin $(SRC)/p$(1).entries $(SRC)/p$(1).nocode tools/z80trace.py
	python3 tools/z80trace.py $(WORK)/p$(1).bin $(call ORG,$(1)) $(SRC)/p$(1).entries \
	        $(WORK)/p$(1) $(SRC)/p$(1).nocode
endef
$(foreach p,$(PAGINAS),$(eval $(call REGLA_TRAZA,$(p))))

trace: $(foreach p,$(PAGINAS),$(WORK)/p$(p).trace.json)

# Un listado por banco: src/parodius_pNN.asm, con el org de ese banco.
define REGLA_LISTADO
$(SRC)/parodius_p$(1).asm: $(WORK)/p$(1).trace.json $(SRC)/p$(1).notes tools/mkasm.py
	python3 tools/mkasm.py $(WORK)/p$(1).bin $(call ORG,$(1)) $(WORK)/p$(1).trace.json \
	        $(SRC)/p$(1).notes $(WORK)/msx.sym $(SRC)/parodius_p$(1).asm \
	        "$(TITULO) - banco $(1) (se ejecuta en $(call ORG,$(1)))"
endef
$(foreach p,$(PAGINAS),$(eval $(call REGLA_LISTADO,$(p))))

listado: $(foreach p,$(PAGINAS),$(SRC)/parodius_p$(p).asm)

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a
# sus 8192 bytes, y los 16 concatenados dan la ROM entera.
verify: $(WORK)/p00.bin
	@for p in $(PAGINAS); do \
	  sh tools/verify_build.sh $(SRC)/parodius_p$$p.asm $(WORK)/p$$p.bin \
	     `python3 tools/paginas.py org $$p` $(WORK)/p$$p.out.bin || exit 1; \
	done
	@sh tools/verify_rom.sh $(WORK) $(ROM) $(SHA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como
# codigo. El binario sale identico igual, porque los bytes no cambian; lo unico
# que cambia es lo que decimos de ellos.
sanity: trace
	@echo "=================================================================="
	@echo " la regla banco -> org la cumplen todas las escrituras al mapper"
	@echo "=================================================================="
	@python3 tools/reconocimiento.py $(ROM) | tail -1
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo"
	@echo "=================================================================="
	@for p in $(PAGINAS); do \
	  python3 tools/check_trace.py $(WORK)/p$$p.trace.json $(SRC)/p$$p.nocode | tail -1 || exit 1; \
	done
	@python3 tools/check_datos_como_codigo.py $(WORK) $(SRC)
	@echo "=================================================================="
	@echo " el trazado por bancos y el de cartucho entero dicen lo mismo"
	@echo "=================================================================="
	@python3 tools/check_bancos.py $(ROM) $(WORK) $(SRC)
	@echo "=================================================================="
	@echo " ningun punto de entrada puede caer dentro de una zona de datos"
	@echo "=================================================================="
	@for p in $(PAGINAS); do \
	  python3 tools/check_entradas.py $(SRC)/p$$p.entries $(SRC)/p$$p.notes \
	          $(SRC)/p$$p.nocode | tail -1 || exit 1; \
	done
	@echo "=================================================================="
	@echo " ni un byte del cartucho sin asignar (los 16 bancos)"
	@echo "=================================================================="
	@python3 tools/presupuesto.py $(WORK) $(SRC)

densidad:
	@for p in $(PAGINAS); do \
	  echo "-- p$$p"; python3 tools/densidad.py $(SRC)/parodius_p$$p.asm | tail -2; \
	done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@python3 -m unittest discover -s tests -v

# Los cotejos que dibujan necesitan PIL (en esta maquina, el python de
# Programs, no el python3 de la Store).
PYIMG ?= python

# La web: en el repositorio solo van las paginas en markdown; GitHub Pages las
# convierte con Jekyll (tools/jekyll.py escribe su configuracion y plantillas).
# La portada la monta make_web.py con lo de tools/contenido_web.py. Para
# comprobar los enlaces se construye en local con el mismo Jekyll (3.10).
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web: $(ROM)
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

# Per-stage SCREEN 5 terrain assets. The all-stage atlases are separate because
# their combined tile set does not fit in one V9938 bitmap page.
PASMO ?= pasmo
MSX2_WORK = $(WORK)/msx2
MSX2_PHASES = 1 2 3 4 5 6 7 8 9
MSX2_STAGE_ASSETS = $(foreach n,$(MSX2_PHASES),$(MSX2_WORK)/stages/fase$(n)/assets.stamp)
MSX2_STAGE_PACKS = $(foreach n,$(MSX2_PHASES),$(MSX2_WORK)/stages/fase$(n)/tiles.rle)
MSX2_EXTENSION_STAMP = $(MSX2_WORK)/extension-assets.stamp
MSX2_STAGE_LOADER = $(MSX2_WORK)/stage_loader.bin
MSX2_HELPER_BANK = $(MSX2_WORK)/hscroll_bank.bin
MSX2_EXTENSION_ROM = $(MSX2_WORK)/extension.rom
MSX2_LOADER_DEMO = $(MSX2_WORK)/stage_loader_test.rom
MSX2_GAME_ROM = $(MSX2_WORK)/parodius_msx2_smooth.rom
MSX2_SCREEN5_ROM = $(MSX2_WORK)/parodius_msx2_screen5.rom
# The cartridge: parodius.rom in the root, as for the listing, else the
# dump in the folder above.
MSX2_ORIGINAL_ROM ?= $(if $(wildcard $(ROM)),$(ROM),../Parodius - Tako Saves Earth (1988)(Konami)(jp)[RC-759].rom)
MSX2_TRANS_ROM = $(MSX2_WORK)/parodius_msx2_smooth_trad.rom
MSX2_IPS ?= ../parodius.ips

$(MSX2_WORK)/stages/fase%/assets.stamp: docs/imagenes/mapa_fase%.png tools/msx2_tiles.py
	@mkdir -p $(dir $@)
	python3 tools/msx2_tiles.py $< $(dir $@)
	@touch $@

$(MSX2_WORK)/stages/fase%/tiles.rle: $(MSX2_WORK)/stages/fase%/tiles.bin tools/msx2_pack_demo.py
	python3 tools/msx2_pack_demo.py $< $@

$(MSX2_EXTENSION_STAMP): $(MSX2_STAGE_ASSETS) $(MSX2_STAGE_PACKS) tools/msx2_pack_stages.py
	python3 tools/msx2_pack_stages.py $(MSX2_WORK)/stages \
		$(MSX2_WORK)/extension.banks.bin $(MSX2_WORK)/stage_catalog.inc \
		$(MSX2_WORK)/stage_layout.json
	@touch $@

msx2-assets: $(MSX2_EXTENSION_STAMP)

$(MSX2_STAGE_LOADER): msx2-port/stage_loader.asm $(MSX2_EXTENSION_STAMP)
	$(PASMO) --bin $< $@

$(MSX2_HELPER_BANK): msx2-port/hscroll_bank.asm $(MSX2_WORK)/hscroll.bin
	$(PASMO) --bin $< $@

$(MSX2_EXTENSION_ROM): $(MSX2_WORK)/extension.banks.bin $(MSX2_STAGE_LOADER) $(MSX2_HELPER_BANK) tools/msx2_merge_extension.py
	python3 tools/msx2_merge_extension.py $(MSX2_WORK)/extension.banks.bin \
		$(MSX2_STAGE_LOADER) $(MSX2_HELPER_BANK) $@

msx2-extension: $(MSX2_EXTENSION_ROM)

$(MSX2_WORK)/stage_loader_test.bank0.bin: msx2-port/stage_loader_test_rom.asm $(MSX2_WORK)/hscroll.bin
	$(PASMO) --bin $< $@

$(MSX2_LOADER_DEMO): $(MSX2_WORK)/stage_loader_test.bank0.bin $(MSX2_EXTENSION_ROM) tools/msx2_build_loader_demo.py
	python3 tools/msx2_build_loader_demo.py $(MSX2_WORK)/stage_loader_test.bank0.bin \
		$(MSX2_EXTENSION_ROM) $@

msx2-loader-demo: $(MSX2_LOADER_DEMO)

# Smooth scroll in the game's own tile mode (msx2-port/tilescroll.asm).
# The engine and its RAM are copied to D000h and must end below E000h, where
# the game's own RAM starts.
$(MSX2_WORK)/tilescroll.bin: msx2-port/tilescroll.asm
	@mkdir -p $(MSX2_WORK)
	$(PASMO) --bin $< $@
	@python3 -c "import os,sys; n=os.path.getsize('$@'); sys.exit('$@: %d bytes, more than the 4096 below E000h' % n) if n > 4096 else print('$@: %d of 4096 bytes' % n)" || (rm -f $@; exit 1)

$(MSX2_WORK)/tilescroll_bank.bin: msx2-port/tilescroll_bank.asm $(MSX2_WORK)/tilescroll.bin
	$(PASMO) --bin $< $@

$(MSX2_GAME_ROM): $(MSX2_WORK)/tilescroll_bank.bin tools/msx2_patch_tiles.py
	python3 tools/msx2_patch_tiles.py "$(MSX2_ORIGINAL_ROM)" \
		$(MSX2_WORK)/tilescroll_bank.bin $@

msx2-game: $(MSX2_GAME_ROM)

# The same, on top of the translation patch in the folder above.
$(MSX2_TRANS_ROM): $(MSX2_WORK)/tilescroll_bank.bin tools/msx2_patch_tiles.py $(MSX2_IPS)
	python3 tools/msx2_patch_tiles.py "$(MSX2_ORIGINAL_ROM)" \
		$(MSX2_WORK)/tilescroll_bank.bin $@ --ips $(MSX2_IPS)

msx2-game-trad: $(MSX2_TRANS_ROM)

# Previous SCREEN 5 bitmap renderer (hscroll.asm + stage_loader.asm).
$(MSX2_SCREEN5_ROM): $(MSX2_EXTENSION_ROM) tools/msx2_patch_game.py
	python3 tools/msx2_patch_game.py "$(MSX2_ORIGINAL_ROM)" \
		$(MSX2_EXTENSION_ROM) $@

msx2-game-screen5: $(MSX2_SCREEN5_ROM)

$(MSX2_WORK)/fase1/assets.stamp: docs/imagenes/mapa_fase1.png tools/msx2_tiles.py
	@mkdir -p $(MSX2_WORK)/fase1
	python3 tools/msx2_tiles.py $< $(MSX2_WORK)/fase1
	@touch $@

$(MSX2_WORK)/fase1/tiles.bin $(MSX2_WORK)/fase1/map.bin \
$(MSX2_WORK)/fase1/palette.bin: $(MSX2_WORK)/fase1/assets.stamp
	@test -f $@

$(MSX2_WORK)/fase1/tiles.rle: $(MSX2_WORK)/fase1/tiles.bin tools/msx2_pack_demo.py
	python3 tools/msx2_pack_demo.py $< $@

$(MSX2_WORK)/hscroll.bin: msx2-port/hscroll.asm
	@mkdir -p $(MSX2_WORK)
	$(PASMO) --bin $< $@

$(MSX2_WORK)/hscroll_test.rom: msx2-port/hscroll_test_rom.asm \
		$(MSX2_WORK)/hscroll.bin $(MSX2_WORK)/fase1/map.bin \
		$(MSX2_WORK)/fase1/palette.bin $(MSX2_WORK)/fase1/tiles.rle
	$(PASMO) --bin $< $@

msx2-demo: $(MSX2_WORK)/hscroll_test.rom

clean:
	rm -f $(WORK)/p*.trace.json $(WORK)/p*.blocks $(WORK)/p*.out.bin \
	      $(WORK)/parodius_reensamblada.rom $(WORK)/pasmo.err


PYMUS ?= python      # el que tenga numpy y lameenc
# La musica: el motor del cartucho ejecutado (tools/musica.py) a MP3
musica: $(ROM)
	$(PYMUS) tools/musica.py todas docs/audio

.PHONY: musica all comprueba reconoce paginas semillas trace listado verify \
        sanity densidad test web msx2-assets msx2-extension msx2-loader-demo msx2-game msx2-game-trad msx2-game-screen5 msx2-demo clean
