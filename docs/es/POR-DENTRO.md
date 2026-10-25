# Por dentro

## Empezar

Este repositorio no trae el juego. Trae las herramientas que, a partir de tu propia imagen del cartucho, vuelven a montar el listado comentado, lo reensamblan y comprueban que sale la ROM **byte a byte**.

### Lo que hace falta

- La imagen de *Parodius* (RC-759), 131.072 bytes, en la raíz con el nombre `parodius.rom`. Su sha256: `52fe4700c10f91167a5d2f0596772d1081e8d4d5b529c732b907c15b31170511`.
- `make`, `python3` y el ensamblador `pasmo`.
- Para las imágenes y la música, Python con PIL, numpy y lameenc; para los cotejos, openMSX.

### Lo que se ejecuta

    make               # traza, genera el listado, reensambla y pasa los tests
    make verify        # los dieciséis bancos contra la ROM
    make densidad      # cuántas instrucciones llevan comentario
    make sanity        # el presupuesto: ni un byte sin asignar
    python tools/imagenes.py docs/imagenes
    python tools/musica.py todas docs/audio

`make verify` tiene que decir `OK: la ROM entera reproducible byte a byte`.

### Dónde está cada cosa

- `src/parodius_pNN.asm`: el listado de cada banco (p00 a p15).
- `src/pNN.notes`: los nombres, los comentarios y los bloques de datos de cada banco. El listado se genera desde aquí.
- `tools/mapa.py`, `tools/personajes.py`, `tools/enemigos.py`, `tools/jefes.py`, `tools/repite.py`, `tools/vdp.py` y `tools/imagenes.py`: las imágenes.
- `tools/musica.py`: la música; `tools/textos.py`: los textos.
- `tools/omsx_vram.tcl` y `tools/omsx_psg.tcl`: las sondas de openMSX con las que se coteja todo.

### Las imágenes

Los mapas, los jefes, los personajes y los letreros salen de la ROM. Las pantallas fijas se rehacen repitiendo con los bytes de la ROM lo que el cartucho escribe en la VRAM (la BIOS, las rachas de `p00:4F7F`, las copias con `outi` de `p00:5ACC` y `p01:65BA`, las letras de `p00:56CB` y las rachas con máscara del fundido, `p08:8120`), y cada una es igual a la VRAM del emulador. Las animaciones son la VRAM y los registros del VDP de cada cuadro de una partida en openMSX (`VRAM_CUADROS` en `tools/omsx_vram.tcl`), pintados como los pinta el TMS9918 (`tools/vdp.py`).

## El cartucho

### La máquina

Un MSX de primera generación: el VDP TMS9918 en SCREEN 2, el PSG y el SCC que lleva el propio cartucho. Nombres en 0x3800, colores en 0x0000, dibujos en 0x2000, dibujos de sprite en 0x1800 y sus atributos en 0x3B00. La zona de juego son 22 filas; las dos de abajo son el marcador.

### El mapper

Es el de Konami con SCC: dieciséis bancos de 8 KB. El 0 está fijo en 0x4000 y los otros tres huecos se eligen en 0x7000, 0x9000 y 0xB000, con una copia en `0xF0F1`-`0xF0F3`. El juego los pone de tres en tres (`p00:4110`, `p00:4148`, `p00:4143`): 1-2-3 para el juego, 4-5-6 para el sonido, 7-8-9 para la presentación, el final y la pausa, y 11-12-13 para los gráficos. El 14 y el 15 van en 0x8000-0xBFFF para los mapas y los objetos (`p00:412C`), y en 0xA000 se ponen sueltos el 9, el 3 y el 13 (`p00:4136`, `p00:4161`, `p00:4167`) y el 10 con las partituras (`p04:6622`).

### La interrupción

INIT (`p00:4099`) prepara la RAM e instala el gancho H.KEYI (`p00:402E`): todo corre dentro de la interrupción. Primero el sonido, con los bancos 4-5-6 (`p04:6006`); después, si el cuadro anterior ha acabado (`0xE205`), un cuadro de juego, que va por pasos (`0xE200`, `p00:4AE9`): el logotipo, el título, la presentación, la elección, la partida, las vidas, el fin de partida y el final.

### El sonido

Ocho canales desde `0xE000`: tres del PSG y cinco del SCC. Son 86 sonidos; cada uno tiene una cabecera con sus canales y su prioridad (`p04:6268`) y una partitura por canal. Los efectos usan dos canales y las músicas seis, siete u ocho.

### La RAM

El juego usa `0xE000`-`0xEFFF`: el sonido en `0xE000`, el paso del juego en `0xE200`, la fase en `0xE241`, el scroll en `0xE243`, el personaje en `0xE24E` y el marcador en `0xE250`. El jugador es la ficha de `0xE400` y sus disparos van en `0xE470`; los 12 enemigos son fichas de 0x40 bytes en `0xE500`; los objetos de caracteres, en `0xE900`; el jefe, en `0xE980`. Los atributos de sprite se preparan en `0xEB00` y el escenario en `0xED00` (22 filas de 32), y cada cuadro se vuelcan a la VRAM (`p01:6615`, `p01:668A`).

### El otro cartucho

El *Game Master 2*: ver [Curiosidades](CURIOSIDADES.html).

## El código

### Las cifras

El **100 %** de los 131.072 bytes está explicado: 35.953 de código y 95.119 de datos. Los ocho bancos con código tienen 2.385 rutinas, y 6.853 de sus 17.087 instrucciones llevan comentario: el **40,1 %**, sin ninguna rutina por debajo del 10 %.

### Dónde está cada cosa

- banco 0: la interrupción, los repartos de bancos, la carga de gráficos, el mapa y los pasos del juego;
- bancos 1, 2 y 3: el jugador, sus armas, los enemigos, los jefes y los choques;
- banco 4: el sonido;
- banco 7: la presentación y el final;
- banco 8: la pausa, sus palabras, los sitios secretos y el fundido del final;
- banco 9: datos y la caída de la fase 3;
- bancos 5, 6, 10, 11, 12, 13, 14 y 15: solo datos (partituras, gráficos, mapas y textos).

### Los nombres

Los nombres de las rutinas y de la RAM están en `tools/anotaciones.py`, y `tools/anota.py` los lleva a cada llamada y a cada acceso del listado.

## Código compartido con otros cartuchos de Konami

Este desensamblado se ha comparado, instrucción por instrucción, con
todos los demás de Konami de la serie. Cuenta un bloque cuando las
mismas instrucciones, al menos seis desde una etiqueta hasta su `ret`
o su salto sin condición, están en los dos cartuchos; las direcciones
no se miran, porque cambian de un cartucho a otro. De los otros 57,
**50** tienen al menos un bloque en común con este; estos son los
que más comparten:

| Cartucho | Bloques | Instrucciones | Por ejemplo (aquí = allí) |
|---|---:|---:|---|
| [Nemesis 2](https://antxiko.github.io/Nemesis2-disassembly/es/) | 169 | 2.385 | `pide_sonido` (p00:43B4) = `sonido` |
| [Nemesis 3 - The Eve of Destruction](https://antxiko.github.io/Nemesis3-disassembly/es/) | 151 | 2.090 | `rachas_con_destino` (p00:4F79) = `rle_con_direccion` |
| [Salamander - Operation X](https://antxiko.github.io/Salamander-disassembly/es/) | 142 | 2.227 | `pide_sonido` (p00:43B4) |
| [King's Valley II](https://antxiko.github.io/KingsValley2-disassembly/es/) | 80 | 1.279 | `rachas_8120` (p08:8120) |
| [The Pro Yakyuu Gekitotsu Pennant Race](https://antxiko.github.io/PennantRace-disassembly/es/) | 71 | 1.189 | `pide_sonido` (p00:43B4) = `sonido` |
| [Nemesis / Gradius](https://antxiko.github.io/Nemesis-disassembly/es/) | 54 | 690 | `rachas_con_destino` (p00:4F79) = `descomprime_con_destino` |
| [Contra](https://antxiko.github.io/Contra-disassembly/es/) | 53 | 1.010 | `orden` (p04:6AE5) |
| [Gekitotsu Pennant Race 2](https://antxiko.github.io/PennantRace2-disassembly/es/) | 52 | 743 | `lista_a_vram` (p00:4F5E) = `texto` |
| [F-1 Spirit — The Way to Formula 1](https://antxiko.github.io/F1Spirit-disassembly/es/) | 51 | 881 | `rachas_con_destino` (p00:4F79) = `RLE_SIGUE_PUNTERO` |
| [Shalom: Knightmare III](https://antxiko.github.io/Shalom-disassembly/es/) | 45 | 567 | `carga_canal` (p04:6149) = `arranca_canal` |

La matriz entera, los 58 cartuchos entre sí, está en
[Las rutinas](https://antxiko.github.io/MSX-disassembly-database/es/LAS-RUTINAS.html) de la base de datos de la
serie, con el método y el programa que la mide.
