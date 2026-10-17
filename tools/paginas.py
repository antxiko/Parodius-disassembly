#!/usr/bin/env python3
"""La regla banco -> direccion del MegaROM, compartida por todas las herramientas.

Parodius - Tako Saves Earth (Konami, RC-759, 1988) es un cartucho de 128 KB con
el mapper Konami CON SCC: 16 bancos de 8 KB que se eligen escribiendo el numero
de banco en 0x5000 (para 0x4000-0x5FFF), 0x7000 (0x6000-0x7FFF), 0x9000
(0x8000-0x9FFF) y 0xB000 (0xA000-0xBFFF). Escribir 0x3F en 0x9000 no pone un
banco: enciende el SCC en 0x9800-0x9FFF.

Lo que dice la ROM (tools/reconocimiento.py lo vuelve a medir cada vez):
  - 0x5000 solo lo escribe INIT (p00:40B6), con un 0: el banco 0 se queda fijo
    en 0x4000.
  - Los trios se meten con `ld a,N` / `inc a` / `inc a` (p00:4110..4127):
    1-2-3 (p00:4110), 4-5-6 (p00:4046, 43BD, 4E44), 7-8-9 (p00:4148) y
    11-12-13 (p00:4143) llenan de golpe 0x6000-0xBFFF.
  - Sueltos: 14-15 en 0x8000-0xBFFF (p00:412C), 12-13 (p00:414D), y en 0xA000
    el 9 (p00:4136), el 3 (p00:4161), el 13 (p00:4167) y el 10 (p04:6622).
    Nadie pone un banco en dos ranuras distintas.

Uso como programa:
    paginas.py org <n>               imprime el org del banco n
    paginas.py lista                 imprime "n org" para los 16
    paginas.py corta <rom> <dir>     escribe <dir>/pNN.bin con cada banco
"""
import os
import sys

TAM_PAGINA = 0x2000
N_PAGINAS = 16

# banco -> direccion de ejecucion. Medido, no supuesto: ver reconocimiento.py.
ORG = {0: 0x4000,
       1: 0x6000, 2: 0x8000, 3: 0xA000,
       4: 0x6000, 5: 0x8000, 6: 0xA000,
       7: 0x6000, 8: 0x8000, 9: 0xA000,
       10: 0xA000,                      # p04:6622, solo en 0xA000
       11: 0x6000, 12: 0x8000, 13: 0xA000,
       14: 0x8000, 15: 0xA000}          # p00:412C

# Registro del mapper -> ranura que gobierna (Konami con SCC).
REGISTROS = {0x5000: 0x4000, 0x7000: 0x6000, 0x9000: 0x8000, 0xB000: 0xA000}

# Los registros del OTRO mapper Konami: nadie de este cartucho escribe en
# ellos, salvo las escrituras de OTRO_SLOT.
AJENOS = (0x6000, 0x8000, 0xA000)

# Escrituras a un registro ajeno que van a otro slot: p00:55AC y p00:55D8
# hacen ENASLT (0x0024) con H = 0x80 y la ranura de 0xF0F4, escriben en el
# 0x8000 de ESE cartucho y lo vuelven a quitar con la de 0xF0F5. (banco, pc).
OTRO_SLOT = {(0, 0x55B9), (0, 0x55CB), (0, 0x55E5), (0, 0x55F6)}

# Valores escritos en un registro que no son un banco: (registro, valor).
NO_BANCO = {(0x9000, 0x3F): "enciende el SCC en 0x9800"}

# Escrituras al mapper que ponen un banco fuera de su ranura, medidas en
# reconocimiento.py: (banco, pc de la escritura) -> ranura.
EXCEPCIONES = {}

NUNCA_MAPEADOS = ()


def org(p):
    """Direccion en la que se ejecuta el banco p."""
    return ORG[p]


def nombre(p):
    """Nombre del modulo del banco p: p00..p15."""
    return "p%02d" % p


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__)
    if argv[1] == "org":
        print("%#06x" % org(int(argv[2], 10)))
    elif argv[1] == "lista":
        for p in range(N_PAGINAS):
            print("%d %#06x" % (p, org(p)))
    elif argv[1] == "corta":
        rom, dst = argv[2], argv[3]
        d = open(rom, "rb").read()
        if len(d) != TAM_PAGINA * N_PAGINAS:
            sys.exit("la ROM mide %d bytes y no %d" % (len(d), TAM_PAGINA * N_PAGINAS))
        os.makedirs(dst, exist_ok=True)
        for p in range(N_PAGINAS):
            with open(os.path.join(dst, nombre(p) + ".bin"), "wb") as f:
                f.write(d[p * TAM_PAGINA:(p + 1) * TAM_PAGINA])
        print("16 bancos de %d bytes en %s/" % (TAM_PAGINA, dst))
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
