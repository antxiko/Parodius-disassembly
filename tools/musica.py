#!/usr/bin/env python3
"""La musica de Parodius (PSG y SCC), ejecutando su motor de sonido
(tools/motor_musica.py).

El motor esta en el banco 4 y tiene tres entradas: p04:6000 lo pone a cero
(el arranque, p00:4E4F), p04:6003 arranca el sonido A (pide_sonido, p00:43B4,
con los bancos 4-5-6) y p04:6006 es el cuadro (la interrupcion, p00:4053, con
los bancos 4-5-6). La cabecera de cada sonido (p04:6268 + 2 x numero) dice que
canales usa: los efectos, dos (mascara 0x30); las musicas, seis, siete u ocho
(0xCF, 0xDF, 0xFF). Las 0x2F-0x33, 0x36 y 0x3C llevan las partituras en el
banco 10, que el cuadro pone en 0xA000 (p04:6622) con 0xE1F6 = 1.

La 0x2F (p00:4B9D, al elegir personaje) calla: dos cuadros y nada, tambien en
openMSX; no se publica.

La musica de cada fase la elige p00:4185 por el scroll (la lista 0x41B6 + 2 x
fase, fichas [posicion][sonido]): 0x34 al empezar, el tema de la fase, 0x35
antes del jefe y 0x36 con el jefe.

Uso:  musica.py registros 0x38 [cuadros] | mp3 0x38 f.mp3 | todas docs/audio
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import motor_musica  # noqa: E402
from motor_musica import P  # noqa: E402

PIEZAS = [
    P(0x31, "La presentación (la historia)", "The intro (the story)", "p07:602A"),
    P(0x30, "Elegido el personaje", "Character chosen", "p00:4BEF y p00:4C3D"),
    P(0x34, "Empieza la fase", "A stage begins", "p00:4185, lista 0x41B6"),
    P(0x38, "Fase 1", "Stage 1", "p00:4185, lista de la fase 1"),
    P(0x39, "Fase 2", "Stage 2", "p00:4185, lista de la fase 2"),
    P(0x3A, "Fase 3", "Stage 3", "p00:4185, lista de la fase 3"),
    P(0x3B, "Fase 4", "Stage 4", "p00:4185, lista de la fase 4"),
    P(0x3C, "Fase 5", "Stage 5", "p00:4185, lista de la fase 5"),
    P(0x3D, "Fase 6", "Stage 6", "p00:4185, lista de la fase 6"),
    P(0x37, "Las fases secretas (7, 8 y 9)", "The secret stages (7, 8 and 9)", "p00:4185, listas de las fases 7-9"),
    P(0x35, "Llega el jefe", "The boss is coming", "p00:4185, en todas las fases menos la 5"),
    P(0x36, "El jefe", "The boss", "p00:4185, al final de cada lista"),
    P(0x2D, "El jefe de la fase 3", "The stage 3 boss", "p03:B7B8"),
    P(0x51, "El viaje al sitio secreto", "The trip to the secret place", "p08:9D39"),
    P(0x0A, "El jugador cae", "The player is hit", "p02:8765"),
    P(0x0C, "La pieza de p03:A768", "The tune at p03:A768", "p03:A768 y p03:AF7A"),
    P(0x33, "Fin de la partida", "Game over", "p00:4D19"),
    P(0x32, "El final", "The ending", "p07:7C3A"),
]

PAGINA = None

CFG = dict(rom="parodius.rom", org=0x4000, mapper="konami_scc",
           bancos0=((0x4000, 0), (0x6000, 4), (0x8000, 5), (0xA000, 6)),
           bancos_frame=((0x6000, 4), (0x8000, 5), (0xA000, 6)),
           ram0=[], init=[(0x6000, {})], frame=0x6006, pide=0x43B4, banco_frame=4, bp_frame=0x4053,
           banco_pide=0, ram=(0xE000, 0xE200), hz=60, psg0={7: 0xB8},
           romtype="KonamiSCC", max_s=180, cabeceras=(4, 0x6268), piezas=PIEZAS, pagina=PAGINA,
           maquina="C-BIOS_MSX1")

if __name__ == "__main__":
    sys.exit(motor_musica.main(CFG, sys.argv[1:]))
