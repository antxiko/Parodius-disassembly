#!/usr/bin/env python3
"""Las imagenes de la web, todas dibujadas con los datos de la ROM.

Cada una sale de una partida grabada en openMSX con tools/lanza_vram.ps1 (la
VRAM, la RAM y la traza de lo que el cartucho escribe en el VDP, en work/) y
de las herramientas que la rehacen con los bytes de la ROM; cada partida y su
cotejo esta en PARTIDAS. Las pantallas fijas se cotejan con la VRAM volcada en
el mismo instante (tools/repite.py: 0 bytes distintos); los mapas, los jefes y
los objetos, con el escenario de la RAM (tools/mapa.py, jefes.py,
enemigos.py).

Uso: imagenes.py <directorio>       todas
     imagenes.py <directorio> <nombre> ...   solo esas
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
RAIZ = os.path.dirname(AQUI)
W = os.path.join(RAIZ, "work")

# Las partidas (work/<dir>) y como se lanzaron (tools/lanza_vram.ps1 ...):
PARTIDAS = {
    "v3": '-tiempos "6 9 15 25 35 45 55 65 75 90 105 120" -escrituras 1 (sin teclas)',
    "v4": '-tiempos "20 40 60 80 100 117" -escrituras 1 -cuadros "8 118" (la presentacion)',
    "sel0": '-tiempos "12 13 14 20 30 40" -teclas "10:8:0x01 15:8:0x01" -escrituras 1 -cuadros "11 40" -dispara 18',
    "sel1": 'como sel0 con 1 abajo antes de elegir (12:8:0x40) y sin cuadros 11-15',
    "sel2": 'con 2 abajo', "sel3": 'con 3 abajo', "sel4": 'con 4 abajo',
    "partida1": '-tiempos "1000" -teclas "10:8:0x01 15:8:0x01" -fijo "0xE229:1" -fijo_desde 16 '
                '-dispara 18 -escrituras 1 -scroll 0x20 (las fases 1-3, intocable)',
    "fase4": 'como partida1 con -bp "0x4FFB:0xE241:4" (y fase5 ... fase9)',
    "jefe5": 'la fase 4 con -fijo "0xE229:1 0xE3E8:0" (sin el suceso del final, sale el jefe 5)',
    "final": 'la fase 6 con -fijo "0xE229:1 0xE992:1"',
    "armas0": 'tools/lanza_armas.ps1: intocable, disparando, y cada casilla encendida a mano '
              '(0xE24D) y pedida con la M: 2 a los 20 s, 3 a los 26, 4 a los 32, 5 a los 38 y 41, 7 a los 46, '
              '6 a los 52; -cuadros "18 60" (armas1-4: los otros personajes)',
    "clip2": 'la fase 2 desde el principio, -cuadros "26 40" (y clip3 ... clip9)',
    "fin": '-pokes "25:0xE200:8 25:0xE201:0 25:0xE204:1" -escrituras 1 -cuadros "25 150" '
           '(el paso 8 a mano: el final, p07:7C37)',
}


def d(nombre):
    return os.path.join(W, nombre)


def repite_png(dir_, seg, salida, escala=2):
    import repite
    import vdp
    vram, _ = repite.rehace(d(dir_), seg)
    r = None
    try:
        _, r, _ = vdp.lee(d(dir_), ("%g" % seg))
    except OSError:
        for t, _, rr in vdp.cuadros(d(dir_)):
            if t <= seg:
                r = rr
    vdp.pinta_vdp(vram, r, escala).save(salida)


PRESENTACION = [26, 39, 48, 57, 68, 78, 88, 98, 107.5]
# Las armas: (nombre, desde, hasta) en las partidas armas0-4 (la casilla se
# pide medio segundo antes; las de antes siguen puestas)
ARMAS = [("misil", 20.7, 24.7), ("doble", 26.7, 30.7), ("laser", 32.7, 36.7),
         ("opcion", 41.7, 45.7), ("barrera", 46.7, 50.7), ("interrogacion", 52.7, 56.7)]
FINAL = [32, 36, 38, 42, 46, 50, 52, 56, 60, 64, 84, 100, 114, 132, 140]
# jefe: (partida, volcados cuyas piezas casan con el escenario)
JEFES = {1: ("partida1", ["f1_j%02d" % k for k in range(4, 36, 2)]),
         3: ("partida1", ["f2_j%02d" % k for k in range(13, 37, 2)]),
         4: ("partida1", ["f3_j%02d" % k for k in range(11, 36, 2)]),
         5: ("jefe5", ["f4_j%02d" % k for k in range(3, 28)]),
         6: ("fase5", ["f5_j%02d" % k for k in range(4, 30, 2)]),
         7: ("fase6", ["f6_j%02d" % k for k in range(4, 24, 2)])}


def todas(salida, solo=None):
    import enemigos
    import jefes
    import mapa
    import personajes
    import vdp
    hechas = []

    def quiere(n):
        return not solo or n in solo

    def sale(n):
        hechas.append(n)
        return os.path.join(salida, n)
    if quiere("konami.png"):
        repite_png("v3", 6, sale("konami.png"))
    if quiere("titulo.png"):
        repite_png("v3", 9, sale("titulo.png"))
    if quiere("titulo_solo.png"):
        # el rotulo PARODIUS solo: filas 4-9 y columnas 2-29 del titulo rehecho
        from PIL import Image
        repite_png("v3", 9, sale("titulo_solo.png"))
        Image.open(os.path.join(salida, "titulo_solo.png")).crop((32, 64, 480, 160)).save(
            os.path.join(salida, "titulo_solo.png"))
    for k, t in enumerate(PRESENTACION, 1):
        n = "historia_%02d.png" % k
        if quiere(n):
            repite_png("v4", t, sale(n))
    if quiere("presentacion.gif"):
        vdp.gif(d("v4"), 8, 118, sale("presentacion.gif"), 3, 2)
    if quiere("eleccion.png"):
        repite_png("sel0", 13, sale("eleccion.png"))
    if quiere("personajes.png"):
        from PIL import Image
        vrs = [personajes.vram_de(d("sel%d" % p), 30.0) for p in range(5)]
        lado = 64
        out = Image.new("RGB", (5 * (2 * lado + 12), lado + 8), (0, 0, 0))
        for p, vr in enumerate(vrs):
            for paso in (0, 1):
                out.paste(personajes.cuadro(vr, p, paso, 4), (p * (2 * lado + 12) + paso * lado, 4))
        out.save(sale("personajes.png"))
    for p in range(5):
        n = "personaje_%d.gif" % p
        if quiere(n):
            vr = personajes.vram_de(d("sel%d" % p), 30.0)
            a, b = personajes.cuadro(vr, p, 0, 4), personajes.cuadro(vr, p, 1, 4)
            a.save(sale(n), save_all=True, append_images=[b], duration=[133, 133], loop=0)
    for f in range(1, 10):
        n = "mapa_fase%d.png" % f
        if quiere(n):
            dir_ = d("partida1") if f <= 3 else d("fase%d" % f)
            ini, fin = mapa.recorrido(f)
            mom = mapa.momentos(dir_, f)
            ts = [mapa.segundo_de(mom, s) for s in range(ini, fin)]
            cam = mapa.cambios(dir_, mom[0][1], ts[-1])
            import repite
            ep, vrams = {}, []
            for t in ts:
                e = max([c for c in cam if c <= t], default=mom[0][1])
                if e not in ep:
                    ep[e] = repite.rehace(dir_, e + 0.3)[0]
                vrams.append(ep[e])
            cols = [mapa.columna(f, s) for s in range(ini, fin)]
            mapa.pinta([[c[r] for c in cols] for r in range(mapa.FILAS)], vrams).save(sale(n))
    for j, (dir_, ets) in JEFES.items():
        n = "jefe_%d.png" % j
        if quiere(n):
            jefes.imagen(d(dir_), ets[0], 2).save(sale(n))
        n = "jefe_%d.gif" % j
        if quiere(n):
            buenos = [et for et in ets if jefes.coteja(d(dir_), et)[3] == 0]
            caja = jefes.cajas([jefes.monta(jefes.lee(d(dir_), et)[0]) for et in buenos])
            imgs = [jefes.imagen(d(dir_), et, 2, caja) for et in buenos]
            imgs[0].save(sale(n), save_all=True, append_images=imgs[1:], duration=300, loop=0)
    for f in range(1, 10):
        dir_ = d("partida1") if f <= 3 else d("fase%d" % f)
        n = "enemigos_f%d.png" % f
        if quiere(n):
            enemigos.png(dir_, f, sale(n))
        n = "explosion_f%d.png" % f
        if quiere(n):
            if not enemigos.explosion(dir_, f, sale(n)):
                hechas.pop()
    for p in range(5):
        for nom, t0, t1 in ARMAS:
            n = "arma_%d_%s.gif" % (p, nom)
            if quiere(n):
                vdp.gif(d("armas%d" % p), t0, t1, sale(n), 4, 1)
    for f in range(2, 10):
        n = "clip_fase%d.gif" % f
        if quiere(n) and os.path.exists(os.path.join(d("clip%d" % f), "cuadros.bin")):
            vdp.gif(d("clip%d" % f), 30, 36, sale(n), 4, 1)
    if quiere("clip_fase1.gif"):
        vdp.gif(d("armas0"), 18.2, 24.2, sale("clip_fase1.gif"), 4, 1)
    if quiere("letreros.png"):
        letreros(sale("letreros.png"))
    for k, t in enumerate(FINAL, 1):
        n = "final_%02d.png" % k
        if quiere(n):
            repite_png("fin", t, sale(n))
    if quiere("final.gif"):
        vdp.gif(d("fin"), 25, 146, sale("final.gif"), 4, 2)
    return hechas


def letreros(salida, escala=3):
    """Los 16 letreros del marcador (p01:65A7: la entrada A de p09:AF42, 64
    bytes, a los caracteres 0x3C-0x43 del tercio de abajo): 0 sin casilla, 1-7
    la casilla encendida, 8-15 el efecto 0xE436 + 7. Los colores, los de esos
    caracteres en la VRAM rehecha."""
    from PIL import Image
    import bloques as B
    import repite
    import vdp
    v = B.Ventana((1, 2, 9))
    vr = repite.rehace(d("sel0"), 30.0)[0]
    out = Image.new("RGB", (64 + 4, 16 * 10), (0, 0, 0))
    px = out.load()
    for k in range(16):
        a = v.w(0xAF42 + 2 * k)
        for ch in range(8):
            col = vr[0x1000 + 8 * (0x3C + ch):0x1008 + 8 * (0x3C + ch)]
            for y in range(8):
                b = v(a + 8 * ch + y)
                for x in range(8):
                    c = col[y] >> 4 if b & (0x80 >> x) else col[y] & 0x0F
                    if c:
                        px[2 + 8 * ch + x, 10 * k + 1 + y] = vdp.PALETA[c]
    out.resize((out.width * escala, out.height * escala), Image.NEAREST).save(salida)


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__)
    os.makedirs(argv[1], exist_ok=True)
    hechas = todas(argv[1], set(argv[2:]) or None)
    print("%d imagenes en %s" % (len(hechas), argv[1]))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
