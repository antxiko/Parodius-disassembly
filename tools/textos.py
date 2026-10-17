#!/usr/bin/env python3
"""Los textos de las pantallas (titulo, eleccion, historia y final), leidos de
la VRAM rehecha con la ROM (tools/repite.py).

Cada pagina carga sus propios caracteres (los kanji cambian de codigo de una
a otra), asi que cada letra se reconoce por su dibujo: los 8 bytes de la
tabla de dibujos de su tercio. tools/fuente_textos.py dice que letra es cada
dibujo (lo apuntado a mano mirando la hoja de `textos.py hoja`).

Uso: textos.py hoja <salida.png>     los dibujos distintos, numerados
     textos.py texto                 las pantallas, con las letras conocidas
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
RAIZ = os.path.dirname(AQUI)
W = os.path.join(RAIZ, "work")

# (nombre, partida, segundo, filas con texto)
PANTALLAS = [("titulo", "v3", 9, range(11, 24)),
             ("eleccion", "sel0", 13, range(0, 24)),
             ("historia_01", "v4", 26, range(4, 24))]
PANTALLAS += [("historia_%02d" % k, "v4", t, range(16, 24))
              for k, t in enumerate([39, 48, 57, 68, 78, 88, 98, 107.5], 2)]
PANTALLAS += [("final_%02d" % k, "fin", t, range(16, 24))
              for k, t in [(1, 32), (11, 84), (12, 100), (13, 114), (14, 132)]]
PANTALLAS += [("final_15", "fin", 140, range(0, 24))]


def vram(dir_, t):
    import repite
    return repite.rehace(os.path.join(W, dir_), t)[0]


def celdas(v, filas):
    """(fila, columna, dibujo) de las celdas que no estan vacias."""
    out = []
    for f in filas:
        t = 0x800 * (f // 8)
        for c in range(32):
            n = v[0x3800 + 32 * f + c]
            dib = bytes(v[0x2000 + t + 8 * n:0x2008 + t + 8 * n])
            if any(dib):
                out.append((f, c, dib))
    return out


def dibujos():
    vistos = {}
    for nom, dir_, t, filas in PANTALLAS:
        v = vram(dir_, t)
        for f, c, dib in celdas(v, filas):
            vistos.setdefault(dib, (nom, f, c))
    return vistos


def lineas(nom, dir_, t, filas):
    """Las filas con texto de la pantalla, con las letras de fuente_textos
    (un ? si el dibujo no esta apuntado) y un espacio por celda vacia."""
    import fuente_textos as F
    v = vram(dir_, t)
    out = []
    for f in filas:
        tt = 0x800 * (f // 8)
        txt = ""
        for c in range(32):
            n = v[0x3800 + 32 * f + c]
            dib = bytes(v[0x2000 + tt + 8 * n:0x2008 + tt + 8 * n]).hex()
            txt += " " if dib == "00" * 8 else F.LETRAS.get(dib, "?") or " "
        if txt.strip():
            out.append(txt.rstrip())
    return out


def main(argv):
    if len(argv) >= 3 and argv[1] == "hoja":
        from PIL import Image, ImageDraw
        vistos = dibujos()
        lista = list(vistos)
        print(len(lista), "dibujos distintos")
        cols = 16
        esc = 3
        out = Image.new("RGB", (cols * 40, ((len(lista) + cols - 1) // cols) * 40), (0, 0, 0))
        dr = ImageDraw.Draw(out)
        px = out.load()
        for k, dib in enumerate(lista):
            x0, y0 = (k % cols) * 40, (k // cols) * 40
            dr.text((x0 + 1, y0), str(k), fill=(255, 255, 0))
            for y in range(8):
                for x in range(8):
                    if dib[y] & (0x80 >> x):
                        for dy in range(esc):
                            for dx in range(esc):
                                px[x0 + 12 + esc * x + dx, y0 + 12 + esc * y + dy] = (255, 255, 255)
        out.save(argv[2])
    elif len(argv) >= 2 and argv[1] == "texto":
        for nom, dir_, t, filas in PANTALLAS:
            print("== %s" % nom)
            for ln in lineas(nom, dir_, t, filas):
                print(ln)
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
