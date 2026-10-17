#!/usr/bin/env python3
"""Lo que el trazador de cartucho entero (tools/bancos.py) necesita saber de
ESTE cartucho: donde esta el despachador, como cambia de banco y por donde
arranca. bancos.py es maquinaria y no lleva direcciones de ningun juego; las
lee de aqui.

Parodius - Tako Saves Earth (Konami, RC-759, 1988), mapper Konami con SCC.
Todo medido sobre los bytes (tools/reconocimiento.py repasa cada escritura al
mapper).
"""

# El despachador de Konami: `pop hl / add a,a / call p00:4085 (add a,l /
# ld l,a / ret nc / inc h / ret) / ld a,(hl) / inc hl / ld h,(hl) / ld l,a /
# jp (hl)`, con la tabla de destinos pegada detras del `call`. En este
# cartucho esta en p00:408F, y es el unico `pop hl / add a,a` con `jp (hl)`
# de la ROM.
DESPACHADOR = 0x408F
DESPACHADORES = (0x408F,)

# Registro del mapper -> casilla del reparto (0x6000, 0x8000, 0xA000). El de
# 0x5000 no esta: solo lo escribe INIT (p00:40B6), con un 0 (el banco 0 se
# queda fijo).
RANURA_REG = {0x7000: 0, 0x9000: 1, 0xB000: 2}

# Las copias en RAM de los registros: 0xF0F1/0xF0F2/0xF0F3, que las rutinas
# de banco escriben junto al registro y que la interrupcion (p00:405B-406A),
# la llamada al sonido (p00:43CD-43DC) y su arranque (p00:4E52-4E61) leen
# para devolver lo que habia. 0xF0F0 es la del banco 0 y nadie la lee.
SOMBRA = {0xF0F1: 0, 0xF0F2: 1, 0xF0F3: 2}
SOMBRA_RANURA = {0: 0, 1: 1, 2: 2}
PONE_ZONA = ()
DEVUELVE_ZONA = ()

# Subrutinas del banco 0 que CAMBIAN de banco y vuelven con `ret`; sin ellas
# el trazador sigue tras el `call` con el reparto de antes. Cada una escribe
# el registro Y su copia en RAM. None = esa ranura no la toca.
PONE_BANCOS = {
    0x4110: (1, 2, 3),          # p00:4110  push af / ld a,1 / di / push hl / ld hl,0xF0F1: 0x7000 / inc a / 0x9000 / inc a / 0xB000
    0x412C: (None, 14, 15),     # p00:412C  ld a,14 / ld hl,0xF0F2 / jr p00:411E: solo 0x9000 y 0xB000
    0x4136: (None, None, 9),    # p00:4136  ld a,9 en 0xB000 y 0xF0F3
    0x4143: (11, 12, 13),       # p00:4143  push af / ld a,11 / jr p00:4113
    0x4148: (7, 8, 9),          # p00:4148  push af / ld a,7 / jr p00:4113
    0x414D: (None, 12, 13),     # p00:414D  ld a,12 en 0x9000 / inc a / 0xB000
    0x4161: (None, None, 3),    # p00:4161  ld a,3 / jr p00:4158: solo 0xB000
    0x4167: (None, None, 13),   # p00:4167  ld a,13 / jr p00:4158
}


# Los bancos que llevan codigo y el reparto con el que corre (para
# tools/huerfanas.py), medido en el trazado: el 0 y los 1-2-3 con el trio de
# arranque, el sonido con 4-5-6 y los bancos 7-8-9 con su trio (p00:4148).
CODIGO = {0: (1, 2, 3), 1: (1, 2, 3), 2: (1, 2, 3), 3: (1, 2, 3), 4: (4, 5, 6),
          7: (7, 8, 9), 8: (7, 8, 9), 9: (7, 8, 9)}


def semillas_iniciales(rom):
    """Los dos unicos puntos de entrada que el hardware garantiza.

    - INIT de la cabecera "AB" (0x4099): lo llama la BIOS al arrancar, con el
      mapper en su estado de encendido (bancos 1, 2 y 3 en 0x6000, 0x8000 y
      0xA000; INIT los vuelve a poner en p00:40B3-40C9).
    - 0x402E: lo que INIT instala en el gancho H.KEYI, con `ld a,0xC3 /
      ld (0xFD9A),a / ld hl,0x402E / ld (0xFD9B),hl` (p00:409C-40A4).
    """
    init = rom[2] | (rom[3] << 8)
    return [(init, (1, 2, 3), "cabecera AB: INIT"),
            (0x402E, (1, 2, 3),
             "gancho de interrupcion H.KEYI: INIT escribe 0xC3 en 0xFD9A y esta"
             " direccion en 0xFD9B (p00:409C-p00:40A4)")]
