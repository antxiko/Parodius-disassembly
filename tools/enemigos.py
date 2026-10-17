#!/usr/bin/env python3
"""Los enemigos de cada fase: los sprites y los objetos del escenario.

Lo que sale en una fase se recoge de los volcados de una partida
(tools/omsx_vram.tcl con VRAM_SCROLL), mirando sus fichas en la RAM:
  - 0xE500, 12 fichas de 0x40: tipo en +00, el dibujo del sprite en +1C y su
    color en +1D (p00:5EA7 los pasa a los atributos de 0xEB28); con el bit 7
    de +0B se ve;
  - 0xE800, 9 fichas de 0x10: el dibujo en +0B y el color en +0C (p00:5E63);
  - 0xE900, 8 fichas de 0x10: objetos de caracteres que p00:5AE9 pinta en el
    escenario de la RAM: el dibujo +07 es la entrada de la tabla 0xB3ED (con
    los bancos 14-15, p00:5BB3), de +09 caracteres de ancho y +0A de alto,
    fila a fila; en (y, x) = (+04, +06). Los tipos 2 (un solo caracter
    repetido), 8, 0x0D y 0x0E tienen sus propias rutinas y no se dibujan aqui.
De los sprites se quedan fuera los del jugador y las balas (dibujos de menos de
0x14) y las explosiones: el tipo 15 (p02:8990 resta 1 y salta a p02:91ED)
anima los dibujos 0x30, 0x34, 0x38 y 0x3C, cuatro caracteres kana que cada
fase carga distintos; van en su propia imagen (explosion).
Los sprites son de 16 x 16 (R1) y sus dibujos, los de la VRAM rehecha con la
ROM (tools/repite.py) en el instante del volcado; los objetos, la tabla de la
ROM con los caracteres de ese instante.

Uso: enemigos.py png <dir> <fase> <salida.png> [--escala N]
     enemigos.py explosion <dir> <fase> <salida.png> [--escala N]
     enemigos.py coteja <dir> <fase>   los objetos contra el escenario de la RAM
"""
import glob
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bloques as B      # noqa: E402

PROPIOS = (2, 8, 0x0D, 0x0E, 9)


def volcados(dir_, fase):
    import vdp
    out = []
    for p in sorted(glob.glob(os.path.join(dir_, "vdp-f%d_*.txt" % fase))):
        et = os.path.basename(p)[4:-4]
        _, _, var = vdp.lee(dir_, et)
        if var["fase"] != fase or var["paso"] != 5:
            continue
        ram = open(os.path.join(dir_, "ram-%s.bin" % et), "rb").read()
        out.append((et, var["segundo"], ram))
    return out


EXPLOSION = 15


def sprites(ram, explosion=False):
    """(dibujo, color) de las fichas de 0xE500 que se ven: las de los
    enemigos o, con explosion, las del tipo 15."""
    out = []
    for k in range(12):
        f = 0xE500 + 0x40 * k
        if ram[f] and ram[f + 0x0B] & 0x80:
            d, c = ram[f + 0x1C] & 0xFC, ram[f + 0x1D] & 0x0F
            if (ram[f] == EXPLOSION) == explosion and (explosion or d >= 0x14):
                out.append((d, c))
    return out


def objetos(ram):
    out = []
    for k in range(8):
        f = 0xE900 + 0x10 * k
        t = ram[f]
        if t and t not in PROPIOS and ram[f + 6]:
            out.append((ram[f + 7], ram[f + 9], ram[f + 0x0A], ram[f + 4], ram[f + 6]))
    return out


def dibujo_objeto(n, an, al):
    v = B.Ventana((1, 14, 15))
    a = v.w(0xB3ED + 2 * n)
    return [[v(a + an * f + c) for c in range(an)] for f in range(al)]


def recoge(dir_, fase):
    """{(dibujo, color): (et, segundo)} y {(n, ancho, alto): (et, segundo)}
    con el primer volcado en que sale cada uno."""
    sp, ob = {}, {}
    for et, seg, ram in volcados(dir_, fase):
        for d, c in sprites(ram):
            if c:
                sp.setdefault((d & 0xFC, c), (et, seg))
        for n, an, al, y, x in objetos(ram):
            ob.setdefault((n, an, al), (et, seg))
    return sp, ob


def coteja(dir_, fase):
    """Cada objeto contra el escenario de la RAM y contra la tabla de nombres
    del volcado (p00:5AE9 los borra con 0xF000 = 0 y los vuelve a pintar, y la
    tabla de nombres va un cuadro por detras): cuenta la que mas casa."""
    import vdp
    total = dist = cuantos = iguales = 0
    for et, seg, ram in volcados(dir_, fase):
        vr, r, _ = vdp.lee(dir_, et)
        nom = (r[2] & 0x0F) << 10
        for n, an, al, y, x in objetos(ram):
            if x >= 0xB8 or y // 8 + al > 22:
                continue                 # recortado (p01:66C3) o fuera
            fil = dibujo_objeto(n, an, al)
            cuantos += 1
            d1 = d2 = 0
            for f in range(al):
                for c in range(an):
                    k = 32 * (y // 8 + f) + x // 8 + c
                    d1 += ram[0xED00 + k] != fil[f][c]
                    d2 += vr[nom + k] != fil[f][c]
            total += an * al
            dist += min(d1, d2)
            iguales += min(d1, d2) == 0
    return cuantos, iguales, total, dist


def explosion(dir_, fase, salida, escala=2):
    """Los cuatro dibujos de la explosion de la fase, con los colores con que
    salen (una fila por color)."""
    from PIL import Image
    import personajes
    import repite
    vistos = {}
    for et, seg, ram in volcados(dir_, fase):
        for d, c in sprites(ram, True):
            vistos.setdefault(c, seg)
    if not vistos:
        return 0
    cols = sorted(vistos)
    out = Image.new("RGB", (4 * 20, 20 * len(cols)), (0, 0, 0))
    vr = repite.rehace(dir_, vistos[cols[0]])[0]
    for i, c in enumerate(cols):
        for k in range(4):
            img = Image.new("RGB", (16, 16), (0, 0, 0))
            personajes.sprite(img, vr, 0x30 + 4 * k, c, 0, 0, 1)
            out.paste(img, (20 * k + 2, 20 * i + 2))
    out = out.resize((out.width * escala, out.height * escala), Image.NEAREST)
    out.save(salida)
    return len(cols)


def png(dir_, fase, salida, escala=2):
    from PIL import Image
    import mapa
    import personajes
    import repite
    sp, ob = recoge(dir_, fase)
    vrams = {}

    def vram(seg):
        if seg not in vrams:
            vrams[seg] = repite.rehace(dir_, seg)[0]
        return vrams[seg]
    piezas = []
    for (d, c), (et, seg) in sorted(sp.items()):
        img = Image.new("RGB", (16, 16), (0, 0, 0))
        personajes.sprite(img, vram(seg), d, c, 0, 0, 1)
        piezas.append(img)
    for (n, an, al), (et, seg) in sorted(ob.items()):
        piezas.append(mapa.pinta(dibujo_objeto(n, an, al), vram(seg)))
    ancho = 512
    x = y = alto_fila = 0
    sitios = []
    for im in piezas:
        if x + im.width > ancho:
            x, y = 0, y + alto_fila + 4
            alto_fila = 0
        sitios.append((x, y))
        x += im.width + 4
        alto_fila = max(alto_fila, im.height)
    out = Image.new("RGB", (ancho, y + alto_fila), (0, 0, 0))
    for im, s in zip(piezas, sitios):
        out.paste(im, s)
    if escala != 1:
        out = out.resize((out.width * escala, out.height * escala), Image.NEAREST)
    out.save(salida)
    return len(sp), len(ob)


def main(argv):
    esc = int(argv[argv.index("--escala") + 1]) if "--escala" in argv else 2
    if len(argv) >= 5 and argv[1] == "png":
        n_sp, n_ob = png(argv[2], int(argv[3]), argv[4], esc)
        print("%s: %d sprites y %d objetos" % (argv[4], n_sp, n_ob))
    elif len(argv) >= 5 and argv[1] == "explosion":
        print("%s: %d colores" % (argv[4], explosion(argv[2], int(argv[3]), argv[4], esc)))
    elif len(argv) >= 4 and argv[1] == "coteja":
        cuantos, iguales, total, dist = coteja(argv[2], int(argv[3]))
        print("fase %s: %d objetos vistos, %d identicos; %d de %d caracteres distintos" % (
            argv[3], cuantos, iguales, dist, total))
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
