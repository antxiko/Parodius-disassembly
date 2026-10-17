#!/usr/bin/env python3
"""Los lectores de datos de Parodius y sus formatos, para tools/bloques.py.

Cada recorredor hace con los bytes lo mismo que la rutina del cartucho que
lo lee, y devuelve donde acaba. Las rutinas, con su direccion en NUESTRO
listado:

  p00:4F7F  rachas a la VRAM (HL = destino, DE = origen): n == 0 acaba;
            n < 0x80 repite el byte siguiente n veces; n == 0x80 trae otro
            destino (2 bytes, p00:4F79); n > 0x80 copia n & 0x7F bytes.
            p00:4F4E lo mismo tres veces (los tres tercios, +0x800).
  p00:4F79  igual, con el destino delante (2 bytes).
  p00:4F5E  lista a la VRAM: [destino lo hi] y bytes; 0xFE trae otro destino
            (2 bytes); 0xFF acaba. p00:4F75 lo mismo escribiendo ceros
            (C = 0: borra lo que la lista dibujaria). p00:4F66 sin el
            destino delante (lo pone quien llama en HL).
"""
import bloques as B


# ---------------------------------------------------------------- formatos

def rachas(v, a):
    """p00:4F7F. Devuelve el final (detras del 0)."""
    while True:
        n = v(a)
        a += 1
        if n == 0:
            return a
        if n < 0x80:
            a += 1
        elif n == 0x80:
            a += 2
        else:
            a += n & 0x7F


def rachas_con_destino(v, a):
    """p00:4F79: [destino lo hi] y rachas."""
    return rachas(v, a + 2)


def lista_vram(v, a, con_destino=True):
    """p00:4F5E / p00:4F75 / p00:4F66."""
    if con_destino:
        a += 2
    while True:
        x = v(a)
        a += 1
        if x == 0xFF:
            return a
        if x == 0xFE:
            a += 2


# ----------------------------------------------------------- automaticos

def automaticos():
    """Los punteros que el trazador ve llegar a cada lector."""
    B.por_lector(0x4F7F, "DE", rachas, "rachas",
                 "rachas a la VRAM (p00:4F7F: <0x80 repite, 0x80 destino, >0x80 copia, 0 acaba)")
    B.por_lector(0x4F4E, "DE", rachas, "rachas3",
                 "rachas a la VRAM en los tres tercios (p00:4F4E -> p00:4F7F)")
    B.por_lector(0x4F79, "DE", rachas_con_destino, "rachas_d",
                 "[destino en la VRAM] y rachas (p00:4F79 -> p00:4F7F)")
    for lec in (0x4F5E, 0x4F75):
        B.por_lector(lec, "DE", lista_vram, "lista",
                     "lista a la VRAM (p00:4F5E: [destino] y bytes; 0xFE otro destino; 0xFF acaba)")
    B.por_lector(0x4F66, "DE", lambda v, a: lista_vram(v, a, False), "lista_s",
                 "lista a la VRAM sin destino delante (p00:4F66; 0xFE otro destino; 0xFF acaba)")


# ------------------------------------------------------------- el sonido
#
# p04:602F arranca el sonido A (del 1 al 0x56; 0x80-0x88 son ordenes): la
# tabla de p04:6268 + 2 x A da su cabecera [canales][prioridad] y una palabra
# por cada bit de canales (de 7 a 0: los tres del PSG y los cinco del SCC),
# que es donde empieza la partitura de ese canal (p04:6149 la pone en IX+02).
# Los sonidos 0x2F-0x33, 0x36 y 0x3C ponen 0xE1F6 = 1 (p04:606D) y los
# 0x37-0x3B y 0x3D lo ponen a 0 (p04:608D); con 0xE1F6 a 1 el motor pone el
# banco 10 en 0xA000 (p04:661A) en vez del 6. Cada cuadro p04:66D0 interpreta
# la partitura (bancos 4-5-6, o 4-5-10):
#   0xFF          acaba el canal (p04:6AAC)
#   0xD0-0xDF     p04:6D4F: 1 byte; la cifra < 6 es la octava (IX+16), 0xDE
#                 lee uno mas (IX+01) y 0xDF quita el bit 7 de IX+0E
#   0xE0-0xFE     por la tabla de p04:6AFA (p04:6AE5); su largo en
#                 LARGO_ORDEN, leido en cada destino (los `inc hl`). 0xF9
#                 [lo hi] llama a una subpartitura y 0xFA vuelve; 0xFB/0xFC
#                 [veces][lo hi] repiten; 0xFD [lo hi] salta; 0xFE [modo] pone
#                 IX+09 (y al salir del modo 1 guarda IX+0E en IX+2A y lo
#                 pone a 0; al volver al 1 lo recupera); 0xF8 [n] la forma de
#                 onda del SCC (tabla p04:70EC); 0xE0-0xE3 ponen IX+0D =
#                 orden & 3, con un byte mas si no es 0; 0xE5 lee tres bytes y
#                 0xE6 dos (p04:6B95 -> 6BAA -> 6BBA).
#   < 0xD0        una nota, cuyo largo depende del modo (IX+09): con el bit
#                 0, 1 byte (p04:6704); con el bit 1, 1 byte, o 2 si IX+0D & 3
#                 >= 2 y IX+0E no lleva los bits 6 ni 5 (p04:6769); con los
#                 bits 2-4 (bateria), 1 byte y la cifra alta elige un guion de
#                 una de las seis tablas de p04:6819 (segun el bit y la octava
#                 IX+2C), que se lee con el bit 1 hasta un 0xFF (p04:68D4).

LARGO_ORDEN = {0xE4: 2, 0xE5: 4, 0xE6: 3, 0xE7: 2, 0xE8: 1, 0xE9: 2, 0xEA: 2,
               0xEB: 3, 0xEC: 1, 0xED: 2, 0xEE: 2, 0xEF: 1, 0xF0: 1, 0xF1: 2,
               0xF2: 2, 0xF3: 1, 0xF4: 1, 0xF5: 1, 0xF6: 1, 0xF7: 2, 0xF8: 2,
               0xF9: 3, 0xFA: 1, 0xFB: 4, 0xFC: 4, 0xFD: 3, 0xFE: 2}


def largo_nota(modo, d, e):
    """Bytes de una nota con el estado del canal; None si el modo no lee."""
    if modo & 1:
        return 1
    if modo & 2:
        return 2 if (d & 3) >= 2 and not (e & 0x60) else 1
    if modo & 0x1C:
        return 1
    return None


def orden(x, q, modo, d, e, e2):
    """(largo, modo, d, e, e2) tras la orden x (0xD0-0xFE) con operando q."""
    if 0xD0 <= x < 0xE0:
        if x & 0x0F == 0x0F:
            e &= 0x7F
        return (2 if x & 0x0F == 0x0E else 1), modo, d, e, e2
    if x <= 0xE3:
        d = (d & ~3) | (x & 3)
        return (1 if x & 3 == 0 else 2), modo, d & 0xFF, e & ~0x40 & 0xFF, e2
    n = LARGO_ORDEN[x]
    if x == 0xE5:
        d = (d & ~8) | 4
    elif x in (0xE6, 0xE7):
        d |= 4
    elif x == 0xE8:
        d &= 0xF3
    elif x == 0xEE:
        e |= 2
    elif x == 0xEF:
        e &= ~2
    elif x == 0xF0:
        e &= 0xE2
    elif x == 0xF1:
        e |= 0x14
    elif x == 0xF2:
        e |= 0x0C
    elif x == 0xF3:
        e &= ~8
    elif x == 0xF4:
        e |= 0x40
    elif x == 0xF5:
        e |= 0x20
    elif x == 0xF6:
        e &= 0x9F
    elif x == 0xF7:
        e |= 0x80
    elif x == 0xFE:
        viejo, modo = modo, q
        if q == 1 and viejo != 1:
            e = e2                      # p04:6D3F: recupera IX+0E de IX+2A
        elif q != 1 and viejo == 1:
            e2, e = e, 0                # p04:6D2B: lo guarda y lo pone a 0
    return n, modo, d & 0xFF, e & 0xFF, e2 & 0xFF


class Partituras:
    """Recorre canales apuntando cada byte leido (y con que largo)."""

    def __init__(self, v):
        self.v = v
        self.usados = {}           # direccion -> (inicio de la instruccion, largo)
        self.dos = set()           # bytes leidos con dos largos distintos
        self.golpes = set()
        self.ondas = set()
        self.avisos = []
        self.memo = {}

    def apunta(self, a, n):
        for k in range(n):
            if a + k in self.usados and self.usados[a + k] != (a, n):
                self.dos.add(a + k)
            self.usados[a + k] = (a, n)

    def recorre(self, a, estado, hondo=0):
        """Estados con los que se sale por un 0xFA (vacio si acaba en 0xFF)."""
        clave = (a, estado)
        if clave in self.memo:
            return self.memo[clave]
        self.memo[clave] = set()
        salidas = set()
        pila = [(a, estado)]
        vistos = set()
        v = self.v
        while pila:
            a, (modo, d, e, e2) = pila.pop()
            while True:
                if (a, (modo, d, e, e2)) in vistos:
                    break
                vistos.add((a, (modo, d, e, e2)))
                x = v(a)
                if x == 0xFF:
                    self.apunta(a, 1)
                    break
                if x == 0xFA:
                    self.apunta(a, 1)
                    salidas.add((modo, d, e, e2))
                    break
                if x >= 0xD0:
                    q = v(a + 1)
                    n, modo, d, e, e2 = orden(x, q, modo, d, e, e2)
                    self.apunta(a, n)
                    if x == 0xF8:
                        self.ondas.add(q)
                    if x == 0xFD:
                        a = v.w(a + 1)
                        continue
                    if x == 0xF9:
                        tras = self.recorre(v.w(a + 1), (modo, d, e, e2), hondo + 1) if hondo < 8 else set()
                        for est in tras:
                            pila.append((a + 3, est))
                        break
                    a += n
                    continue
                n = largo_nota(modo, d, e)
                if n is None:
                    self.avisos.append("%04X: nota con el modo %02X" % (a, modo))
                    break
                if modo & 0x1C and not modo & 3:
                    self.golpes.add((modo & 0x1C, x >> 4))
                self.apunta(a, n)
                a += n
        self.memo[clave] = salidas
        return salidas


def tramos(conjunto):
    """[(ini, fin)] de un conjunto de direcciones."""
    out = []
    for x in sorted(conjunto):
        if out and out[-1][1] == x and x & 0x1FFF:
            out[-1][1] = x + 1
        else:
            out.append([x, x + 1])
    return [tuple(t) for t in out]


N_SONIDOS = 0x56
CON_BANCO_10 = (0x2F, 0x30, 0x31, 0x32, 0x33, 0x36, 0x3C)     # p04:604E-6068
# Las seis tablas de guiones de bateria (p04:6819): modo con el bit 2, 3 o 4
# y la octava IX+2C a 0 (o cualquier otra que no sea 1) o a 1.
TABLAS_GOLPES = {(0x04, 0): 0x75D2, (0x04, 1): 0x76B9, (0x08, 0): 0x7798,
                 (0x08, 1): 0x78AC, (0x10, 0): 0x79C0, (0x10, 1): 0x7A24}


def palabras_hasta_lo_apuntado(v, t):
    """Palabras de la tabla t hasta la primera direccion que apunta una de
    ellas (la tabla va seguida de lo que apunta)."""
    dirs = []
    a = t
    while not dirs or a < min(d for d in dirs if d > t):
        dirs.append(v.w(a))
        a += 2
    return dirs, a


def sonido():
    v = B.Ventana((4, 5, 6))
    v10 = B.Ventana((4, 5, 10))
    lec = "p04:60A0"
    B.declara(v, 0x626A, 0x626A + 2 * N_SONIDOS, "sonidos", "%d punteros, uno por sonido del 1 al "
              "0x%02X (A en p04:602F, tabla en 0x6268 + 2 x A): su cabecera [canales][prioridad]"
              "[una palabra por canal]. La entrada 0 serian los dos ultimos bytes del codigo de "
              "delante: no hay sonido 0" % (N_SONIDOS, N_SONIDOS), lec, F="w8")
    cab = [v.w(0x6268 + 2 * k) for k in range(N_SONIDOS + 1)]
    P = {6: Partituras(v), 10: Partituras(v10)}
    de_quien = {6: {}, 10: {}}
    for k, c in enumerate(cab):
        if k == 0:
            continue
        m = v(c)
        canales = [b for b in range(7, -1, -1) if m >> b & 1]
        B.declara(v, c, c + 2 + 2 * len(canales), "cabecera_%02X" % k,
                  "cabecera del sonido 0x%02X: canales 0x%02X, prioridad 0x%02X y %d "
                  "partituras (p04:60B0 copia 18 bytes a 0xE1C4)" % (k, m, v(c + 1), len(canales)),
                  lec, F=2 + 2 * len(canales))
        q = 10 if k in CON_BANCO_10 else 6
        for j, b in enumerate(canales):
            ini = v.w(c + 2 + 2 * j)
            antes = set(P[q].usados)
            P[q].recorre(ini, (0, 0, 0, 0))
            for x in set(P[q].usados) - antes:
                de_quien[q][x] = k
    # Los guiones de bateria, que viven en p04 (0x75D2-0x7FFF).
    for (bit, octava), t in sorted(TABLAS_GOLPES.items()):
        dirs, fin = palabras_hasta_lo_apuntado(v, t)
        otras = [n for n, g in enumerate(dirs) if g in TABLAS_GOLPES.values()]
        B.declara(v, t, fin, "golpes_%04X" % t, "%d punteros a los guiones de bateria del modo con "
                  "el bit %d y la octava %s (p04:6819: la cifra alta de la nota)%s" % (
                      len(dirs), bit.bit_length() - 1, "1" if octava else "distinta de 1",
                      "; las entradas %s apuntan a la tabla de 0x%04X, no a un guion" % (
                          ", ".join(str(n) for n in otras), dirs[otras[0]]) if otras else ""),
                  "p04:67F3", F="w8")
        otras = [n for n, g in enumerate(dirs) if g in TABLAS_GOLPES.values()]
        if otras:
            B.AVISOS.append("sonido: las entradas %s de la tabla 0x%04X apuntan a otra tabla de "
                            "golpes: no son guiones" % (otras, t))
        for n, g in enumerate(dirs):
            if n in otras:
                continue
            antes = set(P[6].usados)
            P[6].recorre(g, (0x02, 0, 0, 0))
            for x in set(P[6].usados) - antes:
                de_quien[6][x] = "golpe %d de 0x%04X" % (n, t)
    # Lo que leen los sonidos de los dos repartos, junto por banco de verdad:
    # lo de 0x6000-0x9FFF (bancos 4 y 5) lo comparten.
    quien, dos, todos = {}, set(), set()
    for q in (6, 10):
        vq = v if q == 6 else v10
        for x in P[q].usados:
            k = (vq.banco(x), x)
            todos.add(k)
            quien.setdefault(k, set()).add(de_quien[q][x])
        dos |= {(vq.banco(x), x) for x in P[q].dos}
    for b in sorted({b for b, _ in todos}):
        vb = v if b != 10 else v10
        for ini, fin in tramos({x for bb, x in todos if bb == b}):
            ks = sorted(set().union(*(quien[(b, x)] for x in range(ini, fin))), key=str)
            s = ", ".join("0x%02X" % x if isinstance(x, int) else x for x in ks[:6])
            nd = len([x for x in range(ini, fin) if (b, x) in dos])
            B.declara(vb, ini, fin, "partitura_%04X" % ini,
                      "partitura (p04:66D0: ordenes 0xD0-0xFF y notas) de %s%s%s" % (
                          "los sonidos " if isinstance(ks[0], int) else "", s + (" y otros" if len(ks) > 6 else ""),
                          "; %d bytes los leen dos canales con distinto largo de nota" % nd
                          if nd else ""),
                      "p04:66DC", F=16)
    # Los huecos entre partituras del mismo banco: se recorren como partitura
    # desde su primer byte para decir que son, pero no los lee nadie.
    for b in sorted({b for b, _ in todos}):
        vb = v if b != 10 else v10
        tr = tramos({x for bb, x in todos if bb == b})
        ya = {x for k in B.BLOQUES if k["p"] == b for x in range(k["ini"], k["fin"])}
        huecos = []
        for (i0, f0), (i1, f1) in zip(tr, tr[1:]):
            huecos += [(x0, x1) for x0, x1 in tramos(set(range(f0, i1)) - ya)]
        for f0, i1 in huecos:
            bs = [vb(x) for x in range(f0, i1)]
            if all(x == 0xFF for x in bs):
                txt = ("%d byte%s 0xFF de cierre que no se alcanza%s" % (
                    len(bs), "" if len(bs) == 1 else "s",
                    ": la partitura de delante acaba saltando con 0xFD" if vb(f0 - 3) == 0xFD else ""))
            else:
                a, trozos, fuera = f0, 0, False
                while a < i1:
                    Q = Partituras(vb)
                    Q.recorre(a, (0, 0, 0, 0))
                    hasta = [x for x in Q.usados if a <= x]
                    if not hasta or Q.avisos or max(hasta) >= i1 or min(Q.usados) < f0:
                        fuera = True
                        break
                    a = max(hasta) + 1
                    trozos += 1
                if fuera:
                    txt = "%d bytes entre partituras que no lee nadie" % len(bs)
                else:
                    txt = ("%d partitura%s completa%s (acaba%s en 0xFF o 0xFA) que no arranca ninguna "
                           "cabecera ni llama ninguna orden 0xF9: sin lector a la vista" % (
                               trozos, "s" if trozos > 1 else "", "s" if trozos > 1 else "",
                               "n" if trozos > 1 else ""))
            B.declara(vb, f0, i1, "suelto_%04X" % f0, txt, "nadie", F=16)
    ptr_ondas, fin = palabras_hasta_lo_apuntado(v, 0x70EC)
    ondas = set(P[6].ondas) | set(P[10].ondas)
    B.declara(v, 0x70EC, fin, "ondas", "%d punteros a las formas de onda del SCC (orden 0xF8 de la "
              "partitura, p04:6CBA: 0x70EC + 2 x n); apuntan a las de detras" % len(ptr_ondas),
              "p04:6CC6", F="w8")
    usadas = {ptr_ondas[n] for n in ondas if n < len(ptr_ondas)}
    bytes_ondas = {o + k for o in ptr_ondas for k in range(0x20)}
    for ini, fin in tramos(bytes_ondas):
        aqui = sorted({o for o in ptr_ondas if ini <= o < fin})
        sin = [o for o in aqui if o not in usadas]
        B.declara(v, ini, fin, "ondas_%04X" % ini,
                  "%d formas de onda del SCC de 32 muestras con signo, que empiezan en %s%s%s" % (
                      len(aqui), ", ".join("0x%04X" % o for o in aqui),
                      "; se solapan: una onda empieza dentro de otra" if fin - ini < 0x20 * len(aqui) else "",
                      "; ninguna partitura pide %s" % ", ".join("0x%04X" % o for o in sin) if sin else ""),
                  "p04:6CC6", F=16)
    B.declara(v, 0x6AFA, 0x6B38, "ordenes", "31 destinos, uno por orden de la partitura de 0xE0 "
              "a 0xFE (p04:6AE5: HL = 0x6AFA + 2 x (orden & 0x1F); jp (hl) en p04:6AF9); el 0xFF "
              "no llega aqui (lo mira antes p04:66DD)", "p04:6AF9", F="w8")
    B.declara(v, 0x675C, 0x6769, "notas_psg", "13 bytes: el divisor de cada nota (de do a do) que "
              "p04:6727 lee con el indice < 12 (p04:6723) y dobla por la octava (p04:6738); el "
              "13 no lo lee nadie", "p04:6727", F=13)
    for P_ in P.values():
        for c in P_.avisos:
            B.AVISOS.append("sonido: " + c)
    print("sonido: %d bytes de partitura (banco 6) y %d (banco 10), golpes %s, ondas %s, "
          "%d leidos de dos maneras" % (len(P[6].usados), len(P[10].usados),
                                         sorted(P[6].golpes | P[10].golpes), sorted(ondas),
                                         len(P[6].dos) + len(P[10].dos)))
    return todos


def todo():
    automaticos()
    sonido()
