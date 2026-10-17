#!/usr/bin/env python3
"""Los jefes, montados con sus piezas de la ROM como los monta p01:60B1.

Un jefe es una ficha de 0x20 bytes en 0xE980 (el 5 tiene otra en 0xE9A0). El
byte 0 es el tipo; 0x6203 + (tipo & 0x0F) dice cuantas piezas tiene, y la
lista 0x61FB (0x61FE para la segunda ficha) da, para cada una, el sitio
(contado desde 0xE980, tambien en la segunda) donde acaba su posicion: la x baja un byte antes y la y baja tres antes
(con sus bytes altos detras; si no son 0, la pieza no cabe entera). El numero
de la pieza va en la ficha + 7, + 8 y + 9 (con el bit 7, no se pinta).
Cada pieza es la entrada n de la tabla p09:B362: [alto][ancho] y las filas de
caracteres (los ceros tambien se copian), que p01:66C3 copia en el escenario de la RAM (0xED00, 32 por fila)
en 0xED00 + 32 x (y / 8) + x / 8 (p00:5168).

Los dibujos y colores de los caracteres son los de la VRAM rehecha con la ROM
(tools/repite.py) en el instante del volcado.

Uso: jefes.py png <dir> <et> <salida.png> [--escala N]   el jefe del volcado
     jefes.py gif <dir> <et1,et2,...> <salida.gif> [--escala N]   varios cuadros
     jefes.py coteja <dir> <et> ...   las piezas contra el escenario de la RAM
                                      o la tabla de nombres del volcado
     jefes.py piezas                  la tabla p09:B362
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bloques as B      # noqa: E402


def pieza(n):
    """(ancho, alto, filas) de la pieza n de p09:B362 ([alto][ancho] y las filas)."""
    v = B.Ventana((1, 2, 9))
    a = v.w(0xB362 + 2 * n)
    al, an = v(a), v(a + 1)
    return an, al, [[v(a + 2 + an * f + c) for c in range(an)] for f in range(al)]


def colocadas(ram):
    """(pieza, fila, columna) de las piezas que p01:60B1 pinta enteras."""
    v = B.Ventana((1, 2, 3))
    out = []
    for ficha, lista in ((0xE980, 0x61FB), (0xE9A0, 0x61FE)):
        if ficha == 0xE9A0 and ram[0xE340] != 5:
            continue
        tipo = ram[ficha]
        if not tipo:
            continue
        cuantas = v(0x6203 + (tipo & 0x0F))
        for i in range(cuantas):
            n = ram[ficha + 7 + i]
            if n & 0x80:
                continue
            hl = 0xE980 + v(lista + i)          # p01:60E2: siempre desde 0xE980
            if ram[hl] or ram[hl - 2]:          # p01:613F: no cabe entera
                continue
            y, x = ram[hl - 3], ram[hl - 1]
            out.append((n, y // 8, x // 8))
    return out


def monta(ram):
    """Las 22 filas de 32 con solo las piezas (None donde no hay)."""
    esc = [[None] * 32 for _ in range(22)]
    for n, f0, c0 in colocadas(ram):
        an, al, filas = pieza(n)
        for f in range(al):
            for c in range(an):
                if f0 + f < 22 and c0 + c < 32:
                    esc[f0 + f][c0 + c] = filas[f][c]
    return esc


def lee(dir_, et):
    import vdp
    _, r, var = vdp.lee(dir_, et)
    ram = open(os.path.join(dir_, "ram-%s.bin" % et), "rb").read()
    return ram, var


def imagen(dir_, et, escala=1, caja=None):
    import mapa
    import repite
    ram, var = lee(dir_, et)
    esc = monta(ram)
    vram, _ = repite.rehace(dir_, var["segundo"])
    nombres = [[x or 0 for x in fila] for fila in esc]
    img = mapa.pinta(nombres, vram, 1)
    if caja is None:
        caja = cajas([esc])
    f0, c0, f1, c1 = caja
    img = img.crop((8 * c0, 8 * f0, 8 * c1, 8 * f1))
    if escala != 1:
        img = img.resize((img.width * escala, img.height * escala))
    return img


def cajas(escs):
    fs = [f for e in escs for f in range(22) for c in range(32) if e[f][c] is not None]
    cs = [c for e in escs for f in range(22) for c in range(32) if e[f][c] is not None]
    return min(fs), min(cs), max(fs) + 1, max(cs) + 1


def coteja(dir_, et):
    """Las piezas contra el escenario de la RAM y contra la tabla de nombres
    del volcado; vale la que mas casa: el jefe que se mueve se borra y se
    repinta en la RAM (p01:6116), y la tabla de nombres va un cuadro por
    detras."""
    import vdp
    ram, var = lee(dir_, et)
    vram, r, _ = vdp.lee(dir_, et)
    nom = (r[2] & 0x0F) << 10
    esc = monta(ram)
    total = d_ram = d_vram = 0
    for f in range(22):
        for c in range(32):
            if esc[f][c] is not None:
                total += 1
                d_ram += ram[0xED00 + 32 * f + c] != esc[f][c]
                d_vram += vram[nom + 32 * f + c] != esc[f][c]
    return ram[0xE340], colocadas(ram), total, min(d_ram, d_vram)


def main(argv):
    esc = int(argv[argv.index("--escala") + 1]) if "--escala" in argv else 1
    if len(argv) >= 5 and argv[1] == "png":
        imagen(argv[2], argv[3], esc).save(argv[4])
    elif len(argv) >= 5 and argv[1] == "gif":
        ets = argv[3].split(",")
        caja = cajas([monta(lee(argv[2], et)[0]) for et in ets])
        imgs = [imagen(argv[2], et, esc, caja) for et in ets]
        imgs[0].save(argv[4], save_all=True, append_images=imgs[1:], duration=200, loop=0)
    elif len(argv) >= 4 and argv[1] == "coteja":
        for et in argv[3:]:
            j, col, total, dist = coteja(argv[2], et)
            print("%s: jefe %d, piezas %s: %d de %d caracteres distintos del escenario" % (
                et, j, " ".join("%02X@%d,%d" % p for p in col), dist, total))
    elif len(argv) >= 2 and argv[1] == "piezas":
        for n in range(50):
            an, al, _ = pieza(n)
            print("%2d: %d x %d" % (n, an, al))
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
