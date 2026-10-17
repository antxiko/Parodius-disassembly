#!/usr/bin/env python3
"""Los cinco personajes que se eligen, como los pinta el cartucho.

El jugador son dos sprites de 16 x 16 en el mismo sitio (p02:86C5): el
primero con el dibujo de 0xE407 y el color de 0xE408, el segundo con el
dibujo de 0xE409 y el color de 0xE40A. Los colores salen de la tabla
p02:84CA (dos bytes por personaje, p02:84B7) y los dibujos cambian cada 8
cuadros (p02:864F): 0 y 4, luego 8 y 0x0C. Los dibujos de sprite son los que
el cartucho carga en 0x1800 para ese personaje, rehechos con la ROM
(tools/repite.py) en una partida con el personaje elegido.

Uso: personajes.py png <salida.png> <dir0> ... <dir4> [--segundo S] [--escala N]
     personajes.py gif <personaje> <dir> <salida.gif> [--segundo S] [--escala N]
     personajes.py coteja <dir> <et> ...   los dibujos y colores del volcado
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import bloques as B      # noqa: E402

# Como los escribe la pantalla de elegir (en kana): タコ, ペンギン, ゴエモン, ポポロン, ビックバイパー
NOMBRES = ["Tako", "Pengin", "Goemon", "Popolon", "Vic Viper"]


def colores(p):
    v = B.Ventana((1, 2, 3))
    return v(0x84CA + 2 * p), v(0x84CB + 2 * p)


def sprite(img, vram, n, color, x0, y0, escala):
    import vdp
    px = img.load()
    for y in range(16):
        for x in range(16):
            b = vram[0x1800 + 8 * (n & 0xFC) + 16 * (x // 8) + y]
            if b >> (7 - x % 8) & 1:
                for dy in range(escala):
                    for dx in range(escala):
                        px[x0 + escala * x + dx, y0 + escala * y + dy] = vdp.PALETA[color]


def cuadro(vram, p, paso, escala=4, fondo=(0, 0, 0)):
    from PIL import Image
    img = Image.new("RGB", (16 * escala, 16 * escala), fondo)
    ca, cb = colores(p)
    sprite(img, vram, 8 * paso, ca, 0, 0, escala)
    sprite(img, vram, 8 * paso + 4, cb, 0, 0, escala)
    return img


def vram_de(dir_, segundo):
    import repite
    return repite.rehace(dir_, segundo)[0]


def main(argv):
    esc = int(argv[argv.index("--escala") + 1]) if "--escala" in argv else 4
    seg = float(argv[argv.index("--segundo") + 1]) if "--segundo" in argv else 30.0
    pos = [a for i, a in enumerate(argv) if not a.startswith("--") and not (i and argv[i - 1].startswith("--"))]
    if len(pos) >= 8 and pos[1] == "png":
        from PIL import Image
        lado = 16 * esc
        out = Image.new("RGB", (5 * (2 * lado + 3 * esc) , lado + 2 * esc), (0, 0, 0))
        for p, d in enumerate(pos[3:8]):
            vr = vram_de(d, seg)
            for paso in (0, 1):
                out.paste(cuadro(vr, p, paso, esc), (p * (2 * lado + 3 * esc) + paso * lado, esc))
        out.save(pos[2])
    elif len(pos) >= 5 and pos[1] == "gif":
        p = int(pos[2])
        vr = vram_de(pos[3], seg)
        a, b = cuadro(vr, p, 0, esc), cuadro(vr, p, 1, esc)
        a.save(pos[4], save_all=True, append_images=[b], duration=[133, 133], loop=0)
    elif len(pos) >= 4 and pos[1] == "coteja":
        import vdp
        for et in pos[3:]:
            vram, r, var = vdp.lee(pos[2], et)
            ram = open(os.path.join(pos[2], "ram-%s.bin" % et), "rb").read()
            p = ram[0xE24E]
            d1, c1, d2, c2 = ram[0xE407:0xE40B]
            mio = vram_de(pos[2], var.get("segundo", float(et)))
            dist = sum(1 for i in range(0x1800, 0x1880) if mio[i] != vram[i])
            print("%s: personaje %d (%s): sprites (%X, %X) y (%X, %X); tabla 0x84CA: colores %X y %X; "
                  "dibujos 0-15 rehechos: %d bytes distintos" % (et, p, NOMBRES[p], d1, c1, d2, c2,
                                                               *colores(p), dist))
    else:
        sys.exit(__doc__)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
