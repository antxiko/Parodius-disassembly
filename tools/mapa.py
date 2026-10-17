#!/usr/bin/env python3
"""Los escenarios de las fases, dibujados desde la ROM como los dibuja p00:522A.

Cada vez que el scroll (0xE243) avanza una columna, p00:5211 corre una a la
izquierda las 22 filas del escenario de la RAM (0xED00, 32 por fila, que
p01:668A vuelca a la tabla de nombres) y p00:522A escribe la columna nueva en
la 31:
  - dentro del recorrido (p09:BB86 + 6 x fase: principio y final), la columna
    (scroll - principio) / 4 del mapa de la fase (palabra 0x7FFE + 2 x fase,
    con los bancos 14-15 en 0x8000-0xBFFF): 6 bytes, 6 bloques de 4 x 4
    caracteres de arriba abajo (el ultimo solo pone dos filas: 22 = 5 x 4 + 2);
    los bloques 0-3 son los comunes de 0x92B4 y los demas, menos 4, los de la
    fase (palabra 0x92A0 + 2 x fase), 16 bytes por bloque, fila a fila; de
    cada bloque se toma la columna scroll & 3;
  - fuera de el (p00:52AF), una estrella: el byte 0x5341 + (scroll & 0x1F) es
    la fila (de 1 a 22) y su bit 0 elige el caracter 0x24 o 0x25.
Los dibujos y los colores de los caracteres son los que el cartucho tiene en la
VRAM cuando la columna entra en la pantalla, rehechos con los bytes de la ROM
(tools/repite.py): a mitad de fase algunas rachas cambian caracteres, y cada
columna se pinta con los de su momento. El momento de cada scroll sale de los
volcados f<fase>_s<scroll> de una partida (VRAM_SCROLL), por interpolacion.
Cada fila de caracteres usa su tercio (filas 0-7, 8-15 y 16-21).

Uso: mapa.py png <fase> <dir> <salida.png> [--escala N] [--desde S] [--hasta S]
         el recorrido entero, con los volcados de la partida de work/<dir>
     mapa.py coteja <dir> <et> ...
         el escenario de la RAM del volcado (0xED00, 22 filas de 32) contra el
         que sale del mapa con el scroll y la fase del volcado (no la tabla de
         nombres: va un cuadro por detras del scroll, y en la fase 4, con el
         scroll de 0x130 a 0x16F, p01:664A la vuelca cada 32 cuadros sin los
         caracteres 0x53-0x95)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bloques as B      # noqa: E402

FILAS = 22


def v_mapa():
    return B.Ventana((1, 14, 15))


def recorrido(fase):
    v = B.Ventana((1, 2, 9))
    a = 0xBB86 + 6 * fase
    return v.w(a), v.w(a + 2)


def columna(fase, scroll):
    """Los 22 caracteres que p00:522A escribe con ese scroll."""
    ini, fin = recorrido(fase)
    if not ini <= scroll < fin:
        v0 = B.ventana_de(0)
        c = v0(0x5341 + (scroll & 0x1F))
        return [(0x24 + (c & 1)) if r == c - 1 else 0 for r in range(FILAS)]
    v = v_mapa()
    mapa = v.w(0x7FFE + 2 * fase)
    k = (scroll - ini) & 0xFFFF
    p = mapa + ((k >> 2) * 6)
    propios = v.w(0x92A0 + 2 * fase)
    col = []
    for b in range(6):
        n = v(p + b)
        base = 0x92B4 + 16 * n if n < 4 else propios + 16 * (n - 4)
        base += scroll & 3
        for f in range(4 if b < 5 else 2):
            col.append(v(base + 4 * f))
    return col


def ventana(fase, scroll):
    """Las 22 filas de 32 que se ven con ese scroll (la columna 31 es la del
    scroll; la 31 - k, la del scroll - k)."""
    cols = [columna(fase, scroll - 31 + x) for x in range(32)]
    return [[cols[x][r] for x in range(32)] for r in range(FILAS)]


def momentos(dir_, fase):
    """(segundo, scroll) de los volcados f<fase>_s* de la partida."""
    import glob
    import vdp
    out = []
    for p in glob.glob(os.path.join(dir_, "vdp-f%d_s*.txt" % fase)):
        et = os.path.basename(p)[4:-4]
        _, _, var = vdp.lee(dir_, et)
        if var["fase"] == fase and var["paso"] == 5:
            out.append((var["scroll_l"] + 256 * var["scroll_h"], var["segundo"]))
    out.sort()
    return out


def segundo_de(mom, scroll):
    """El segundo en que el scroll llega a ese valor (entre dos volcados, en
    proporcion)."""
    for (s0, t0), (s1, t1) in zip(mom, mom[1:]):
        if s0 <= scroll <= s1:
            return t0 + (t1 - t0) * (scroll - s0) / max(1, s1 - s0)
    return mom[0][1] if scroll < mom[0][0] else mom[-1][1]


def cambios(dir_, desde, hasta):
    """Los segundos en que algo escribe dibujos o colores de caracteres. No
    cuentan las animaciones: las estrellas de p00:52EC (cada cuadro), lo de
    p01:65BA y las escrituras que se repiten en el mismo sitio mas de 10 veces
    (los caracteres animados de p00:5ACC en las fases 4 y 5 y las rachas de
    0x220 en la 6); el mapa los pinta como estan al empezar."""
    import collections
    import repite
    vistas = []
    for pc, hl, de, bc, a, b, t, datos in repite.escrituras(dir_):
        if t < desde:
            continue
        if t > hasta:
            break
        d = de if pc == 0x005C else hl
        if pc == 0x004D and (d & 0x7FF) in (0x122, 0x12B):
            continue
        if pc == 0x65BA or (d & 0x3FFF) >= 0x3800 or 0x1800 <= (d & 0x3FFF) < 0x2000:
            continue
        vistas.append(((pc, d), t))
    veces = collections.Counter(k for k, _ in vistas)
    out = []
    for k, t in vistas:
        if veces[k] > 10:
            continue
        if not out or t - out[-1] > 0.5:
            out.append(t)
    return out


def pinta(nombres, vram, escala=1):
    """nombres: filas de caracteres; la tabla de colores en 0x0000 y la de
    dibujos en 0x2000, con su tercio por fila. vram puede ser una lista, una
    por columna."""
    from PIL import Image
    import vdp
    alto, ancho = len(nombres), len(nombres[0])
    img = Image.new("RGB", (8 * ancho, 8 * alto), vdp.PALETA[1])
    px = img.load()
    for r in range(alto):
        t = 0x800 * (r // 8)
        for c in range(ancho):
            ch = nombres[r][c]
            vr = vram[c] if isinstance(vram, list) else vram
            for y in range(8):
                dib = vr[0x2000 + t + 8 * ch + y]
                col = vr[t + 8 * ch + y]
                for x in range(8):
                    k = col >> 4 if dib & (0x80 >> x) else col & 0x0F
                    if k:
                        px[8 * c + x, 8 * r + y] = vdp.PALETA[k]
    if escala != 1:
        img = img.resize((img.width * escala, img.height * escala), Image.NEAREST)
    return img


def coteja(dir_, et):
    import vdp
    _, _, var = vdp.lee(dir_, et)
    ram = open(os.path.join(dir_, "ram-%s.bin" % et), "rb").read()
    fase, scroll = var["fase"], var["scroll_l"] + 256 * var["scroll_h"]
    mio = ventana(fase, scroll)
    dist = [(f, c) for f in range(FILAS) for c in range(32) if ram[0xED00 + 32 * f + c] != mio[f][c]]
    return fase, scroll, dist


def main(argv):
    esc = int(argv[argv.index("--escala") + 1]) if "--escala" in argv else 1
    if len(argv) >= 5 and argv[1] == "png":
        import repite
        fase, dir_, salida = int(argv[2]), argv[3], argv[4]
        ini, fin = recorrido(fase)
        if "--desde" in argv:
            ini = int(argv[argv.index("--desde") + 1], 0)
        if "--hasta" in argv:
            fin = int(argv[argv.index("--hasta") + 1], 0)
        mom = momentos(dir_, fase)
        ts = [segundo_de(mom, s) for s in range(ini, fin)]
        cam = cambios(dir_, mom[0][1], ts[-1])
        epocas = {}
        vrams = []
        for t in ts:
            e = max([c for c in cam if c <= t], default=mom[0][1])
            if e not in epocas:
                epocas[e] = repite.rehace(dir_, e + 0.3)[0]
            vrams.append(epocas[e])
        cols = [columna(fase, s) for s in range(ini, fin)]
        nombres = [[c[f] for c in cols] for f in range(FILAS)]
        pinta(nombres, vrams, esc).save(salida)
        print("%s: fase %d, scroll 0x%X-0x%X, %d columnas, caracteres de %s s" % (
            salida, fase, ini, fin, len(cols), ", ".join("%.1f" % e for e in sorted(epocas))))
    elif len(argv) >= 4 and argv[1] == "coteja":
        for et in argv[3:]:
            fase, scroll, dist = coteja(argv[2], et)
            print("%s: fase %d scroll 0x%03X: %d de 704 caracteres distintos%s" % (
                et, fase, scroll, len(dist), (" " + str(dist[:6])) if dist else ""))
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
