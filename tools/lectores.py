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


# ---------------------------------------------------------- los graficos
#
# Lo que cargan en la VRAM las rutinas del banco 0 al cambiar de fase, con
# 11-12-13 puestos (p00:4143). Dos indices: 0xE241, la fase (de 1 a 9: las
# tablas que se leen con p00:44EC empiezan en la entrada 1; la 0 no es un
# puntero), y 0xE24E (de 0 a 4), el personaje que se elige en p01:64C7, que p00:4807 lee
# por fichas de 12 bytes.
#
#   p00:48FE  lista de caracteres: fichas de 6 bytes [tercios][a lo hi]
#             [caracter][b lo hi]; las rachas de a van a 0x2000 + 8 x
#             caracter y las de b a 0x0000 + 8 x caracter, en cada tercio
#             marcado (bit 0: 0x1000, bit 1: 0x0800, bit 2: 0x0000); un 0
#             en el primer byte acaba.
#   p00:48B7  lista de copias VRAM -> VRAM: fichas de 4 bytes, o de 3 si los
#             dos bits altos del tercer byte no son cero; 0 acaba.
#   p00:4705  lista de rachas a la tabla de nombres: [n][puntero lo hi], las
#             rachas van a 0x1800 + 8 x n; 0 acaba.
#   p00:4755  lista de copias de la tabla de nombres: fichas de 4 bytes
#             [tipo][n][de][a]; tipo 1 copia n filas dandoles la vuelta
#             (p00:4769), otro tipo las copia tal cual (p00:47D9); un tipo 0
#             (o > 0x80: `dec a / ret m`) acaba.

def lista_caracteres(v, a, sitio):
    """p00:48FE: fichas de 6 bytes hasta un 0; declara las rachas de cada una."""
    ini = a
    k = 0
    while v(a) != 0:
        for q, que in ((v.w(a + 1), "a 0x2000"), (v.w(a + 4), "a 0x0000")):
            B.declara(v, q, rachas(v, q), "rachas_%04X" % q,
                      "rachas (p00:4F7F) que van %s + 8 x caracter desde el %d, ficha %d de la "
                      "lista de caracteres 0x%04X (p00:4925)" % (que, v(a + 3), k, ini), sitio)
        a += 6
        k += 1
    return a + 1


def lista_copias(v, a):
    """p00:48B7: fichas de 4 bytes (3 si (ix+2) >> 6 no es cero) hasta un 0."""
    while v(a) != 0:
        a += 3 if (v(a + 2) >> 6) else 4
    return a + 1


def lista_nombres(v, a, sitio):
    """p00:4705: [n][puntero] hasta un 0; declara las rachas."""
    ini = a
    while v(a) != 0:
        q = v.w(a + 1)
        B.declara(v, q, rachas(v, q), "rachas_%04X" % q,
                  "rachas (p00:4F7F) a los dibujos de sprite desde 0x1800 + 8 x %d, de la lista "
                  "0x%04X (p00:4705)" % (v(a), ini), sitio)
        a += 3
    return a + 1


def lista_filas(v, a):
    """p00:4755: fichas de 4 bytes hasta un tipo 0 o > 0x80."""
    while 0 < v(a) <= 0x80:
        a += 4
    return a + 1


def tabla(v, t, idx, nom, texto, sitio):
    """Declara la tabla de palabras t (entradas idx) y devuelve los punteros."""
    a, b = t + 2 * min(idx), t + 2 * max(idx) + 2
    B.declara(v, a, b, "tabla_%04X" % t, texto, sitio, F="w8")
    return [(k, v.w(t + 2 * k)) for k in idx]


FASES = range(1, 10)            # 0xE241
PERSONAJES = range(0, 5)        # 0xE24E, el que se elige en p01:64C7


def graficos():
    v = B.Ventana((11, 12, 13))
    # p00:488E: por fase, lista de caracteres (0x5FFE + 2 x fase) y dos de
    # copias (0x6010 y 0x6022 + 2 x fase).
    for t, que, sitio, f in ((0x5FFE, "lista de caracteres", "p00:4891", "car"),
                             (0x6010, "lista de copias (0xF000 = 0)", "p00:48A1", "cop"),
                             (0x6022, "lista de copias (0xF000 = 1)", "p00:48AB", "cop")):
        for k, q in tabla(v, t, FASES, "fase", "9 punteros, uno por fase (0xE241 de 1 a 9): "
                          "su %s (p00:44EC: 0x%04X + 2 x fase)" % (que, t), sitio):
            if f == "car":
                B.declara(v, q, lista_caracteres(v, q, sitio), "caracteres_%04X" % q,
                          "lista de caracteres de la fase %d (p00:48FE)" % k, sitio)
            else:
                B.declara(v, q, lista_copias(v, q), "copias_%04X" % q,
                          "%s de la fase %d (p00:48B7)" % (que, k), sitio)
    B.declara(v, 0x6036, lista_caracteres(v, 0x6036, "p00:4800"), "caracteres_6036",
              "lista de caracteres comun a todas las fases (p00:4800)", "p00:4800")
    # p00:4807: 0x65CB + 12 x personaje, seis rachas a los tres tercios.
    for e in PERSONAJES:
        f = 0x65CB + 12 * e
        B.declara(v, f, f + 12, "personaje_%04X" % f, "6 punteros del personaje %d (0xE24E): rachas "
                  "a los tres tercios en 0x20B8, 0x00B8 y, desde la fase 7, la primera otra vez "
                  "en 0x2220-0x2280 y las otras cuatro en 0x0220-0x0280 (p00:4807-488B)" % e,
                  "p00:480F", F="w6")
        for j in range(6):
            q = v.w(f + 2 * j)
            B.declara(v, q, rachas(v, q), "rachas_%04X" % q, "rachas (p00:4F7F) a los tres "
                      "tercios (p00:4F4E), puntero %d del personaje %d" % (j, e), "p00:4820")
    # p00:44AB: tres punteros (caracteres, copias, copias) por 0xE340 en
    # 0x62C4 + 6 x n (n de 1 a 7; p00:4483), y la de 0x62F4 (p00:445B).
    for n in range(1, 9):
        f = 0x62C4 + 6 * n
        B.declara(v, f, f + 6, "trio_%04X" % f, "tres punteros: lista de caracteres y dos de "
                  "copias (p00:44AB), %s" % ("de 0xE340 = %d (p00:4483: 0x62C4 + 6 x n)" % n
                                             if n < 8 else "la que pone p00:445B"),
                  "p00:4483" if n < 8 else "p00:445B", F="w6")
        a, b, c = v.w(f), v.w(f + 2), v.w(f + 4)
        B.declara(v, a, lista_caracteres(v, a, "p00:44B3"), "caracteres_%04X" % a,
                  "lista de caracteres (p00:44B3 -> 48FE) del trio 0x%04X" % f, "p00:44B3")
        for q in (b, c):
            B.declara(v, q, lista_copias(v, q), "copias_%04X" % q,
                      "lista de copias (p00:44C3/44D2 -> 48B7) del trio 0x%04X" % f, "p00:44C3")
    # p00:469E-474F: la tabla de nombres.
    for t, idx, que, sitio in ((0xB96D, PERSONAJES, "rachas", "p00:46A1"),
                               (0xBD2D, PERSONAJES, "rachas", "p00:46CF"),
                               (0x8941, PERSONAJES, "nombres", "p00:46B0"),
                               (0x8613, FASES, "nombres", "p00:46EA"),
                               (0x85C1, FASES, "nombres", "p00:46FE"),
                               (0x8682, FASES, "filas", "p00:4749")):
        ix = "personaje (0xE24E de 0 a 4)" if idx is PERSONAJES else "fase (0xE241 de 1 a 9)"
        txt = {"rachas": "rachas a los dibujos de sprite (0x1800)",
               "nombres": "lista de rachas a los dibujos de sprite (p00:4705)",
               "filas": "lista de copias volteadas de dibujos de sprite (p00:4755)"}[que]
        for k, q in tabla(v, t, idx, que, "%d punteros, uno por %s: %s (p00:44EC: 0x%04X + 2 x "
                          "indice)" % (len(idx), ix, txt, t), sitio):
            if que == "rachas":
                fin = rachas(v, q)
            elif que == "nombres":
                fin = lista_nombres(v, q, sitio)
            else:
                fin = lista_filas(v, q)
            B.declara(v, q, fin, "%s_%04X" % (que, q), "%s de la %s %d" % (txt, ix.split()[0], k),
                      sitio)
    # p00:4A72: con el scroll (0xE243) en 0x100 de la fase 1 el trio de 0xB947, y
    # en 0x1D6 de la fase 6 el de 0xB94D; p00:4AA5/4AAA los ponen sin esperar.
    for f, cuando in ((0xB947, "la fase 1, al llegar el scroll a 0x100"),
                      (0xB94D, "la fase 6, al llegar el scroll a 0x1D6")):
        B.declara(v, f, f + 6, "trio_%04X" % f, "tres punteros de %s (p00:4A72; p00:4AA5/4AAA "
                  "lo ponen directamente): lista de caracteres y dos de copias (p00:4AAF)" % cuando,
                  "p00:4AAF", F="w6")
        a, b, c = v.w(f), v.w(f + 2), v.w(f + 4)
        B.declara(v, a, lista_caracteres(v, a, "p00:4AB6"), "caracteres_%04X" % a,
                  "lista de caracteres (p00:4AB6 -> 48FE) del trio 0x%04X" % f, "p00:4AB6")
        for q in (b, c):
            B.declara(v, q, lista_copias(v, q), "copias_%04X" % q, "lista de copias (p00:4AC6 -> "
                      "48B7) del trio 0x%04X" % f, "p00:4AC6")
    B.declara(v, 0x86B6, lista_filas(v, 0x86B6), "filas_86B6", "lista de copias de filas "
              "(p00:4755) que p00:46F4 pone detras de la de la fase", "p00:46F4")
    v0 = B.Ventana((1, 2, 3))
    B.declara(v0, 0x471E, lista_filas(v0, 0x471E), "filas_471E", "lista de copias de filas "
              "(p00:4755) de p00:473F", "p00:473F")


# ------------------------------------------------------------- el mapa
#
# p00:522A saca de p14:7FFE + 2 x fase (0xE241) el mapa de la fase, con 14 y
# 15 puestos en 0x8000-0xBFFF (p00:412C). Cada byte es un bloque de 4 x 4
# caracteres: del 0 al 3 los comunes de p14:92B4 (p00:5278), del 4 en
# adelante los de la fase, que saca de p14:92A0 + 2 x fase (p00:5264). Un
# bloque son 16 bytes, cuatro filas de cuatro. Cada columna del mapa son 6
# bytes (6 bloques de alto, p00:525D). El recorrido va de 0xE321 a 0xE323,
# que p00:587F copia de p09:BB86 (6 bytes por fase): la columna es
# (0xE243 - 0xE321) / 4, y solo se lee mientras 0xE243 < 0xE323.

def mapa():
    m = B.Ventana((1, 14, 15))
    r = B.Ventana((1, 2, 9))
    ps = {s: m.w(0x7FFE + 2 * s) for s in FASES}
    bl = {s: m.w(0x92A0 + 2 * s) for s in FASES}
    B.declara(m, 0x8000, 0x8012, "mapas", "9 punteros, uno por fase (0xE241 de 1 a 9): el "
              "mapa de cada fase (p00:5241: 0x7FFE + 2 x fase)", "p00:5247", F="w9")
    B.declara(m, 0x92A2, 0x92B4, "bloques_por_fase", "9 punteros, uno por fase: los bloques "
              "de 4 x 4 caracteres de cada fase (p00:5264: 0x92A0 + 2 x fase)", "p00:5267", F="w9")
    B.declara(m, 0x92B4, 0x92F4, "bloques_comunes", "los bloques 0 a 3, comunes a todas las "
              "fases: 16 bytes cada uno, cuatro filas de cuatro caracteres (p00:5278)",
              "p00:5278", F=16)
    B.declara(r, 0xBB8C, 0xBB8C + 6 * 9, "recorridos", "6 bytes por fase (0xE241 de 1 a 9): "
              "donde empieza y donde acaba el mapa (palabras que p00:5885 copia a 0xE321 y "
              "0xE323) y otra palabra que va a 0xE325 (p00:587F: 0xBB86 + 6 x fase)",
              "p00:5882", F=6)
    fines = sorted(set(ps.values()) | {0x92A2})
    usa = {}
    for p in sorted(set(ps.values())):
        fs = [s for s in FASES if ps[s] == p]
        leido = 0
        for s in fs:
            ini, fin = r.w(0xBB86 + 6 * s), r.w(0xBB88 + 6 * s)
            leido = max(leido, ((fin - 1 - ini) // 4 + 1) * 6)
        nom = "fase%s %s" % ("s" if len(fs) > 1 else "", ", ".join(str(s) for s in fs))
        sig = fines[fines.index(p) + 1]
        B.declara(m, p, p + leido, "mapa_%04X" % p,
                  "mapa de la %s: columnas de 6 bloques, %d columnas, las que cubre el "
                  "recorrido (p09:BB86)" % (nom, leido // 6), "p00:526D", F=6)
        if p + leido < sig:
            B.declara(m, p + leido, sig, "mapa_%04X_cola" % p,
                      "%d bytes detras del mapa de la %s, donde ya no llega el recorrido: "
                      "SIN LECTOR a la vista" % (sig - p - leido, nom), "nadie", F=6)
        for s in fs:
            usa.setdefault(bl[s], []).append((s, max(m(a) for a in range(p, p + leido))))
    for b, xs in sorted(usa.items()):
        n = max(x for _, x in xs) - 3
        fs = sorted(s for s, _ in xs)
        nom = "fase%s %s" % ("s" if len(fs) > 1 else "", ", ".join(str(s) for s in fs))
        B.declara(m, b, b + 16 * n, "bloques_%04X" % b,
                  "los %d bloques de la %s (del 4 al %d del mapa): 16 bytes cada uno, "
                  "cuatro filas de cuatro caracteres" % (n, nom, n + 3), "p00:5282", F=16)


# ------------------------------------------------------------- el banco 9
#
# Con el 9 en 0xA000 (p00:4136): copias de tamano fijo a la VRAM, tablas por
# personaje (0xE24E de 0 a 3: p00:4642 sale si es 4) y por fase, y sprites.

def lista_bytes(v, a):
    """p00:56D0: bytes hasta uno con el bit 7 (`and a / ret m`)."""
    while v(a) < 0x80:
        a += 1
    return a + 1


def parejas_ff(v, a):
    """p00:5951: parejas [cuenta][valor] hasta una cuenta 0xFF. Tras el 0xFF
    tambien lee un valor, que ya es el primer byte de lo de detras."""
    while v(a) != 0xFF:
        a += 2
    return a + 1


def banco9():
    v = B.Ventana((1, 2, 9))
    B.declara(v, 0xA000, 0xA068, "dibujos_A000", "0x68 bytes que p00:5708 copia a la VRAM "
              "(0x2008, 0x2808 y 0x3008) con LDIRVM; p00:56BE copia los 0x50 primeros a 0x3190",
              ["p00:570B", "p00:56BE"], F=8)
    v0 = B.Ventana((1, 2, 3))
    n = 0
    for a in (0x56E7, 0x56EB):
        fin = lista_bytes(v0, a)
        n = max([n] + [v0(x) for x in range(a, fin - 1)])
        B.declara(v0, a, fin, "letras_%04X" % a, "lista de caracteres de 0xA068 (8 bytes cada uno) "
                  "que p00:56CA escribe seguidos en la VRAM, hasta uno con el bit 7 (p00:56D3)",
                  "p00:56C4" if a == 0x56E7 else "p00:5698", F=16)
    B.declara(v, 0xA068, 0xA068 + 8 * (n + 1), "letras_A068", "%d caracteres de 8 bytes (p00:56D7: "
              "0xA068 + 8 x n, n de las listas de p00:56E7 y 56EB, que llegan al %d)" % (n + 1, n),
              "p00:56D7", F=8)
    B.declara(v0, 0x5494, lista_caracteres(v, 0x5494, "p00:5485"), "caracteres_5494",
              "lista de caracteres (p00:5481 -> 48FE, con el 9 en 0xA000)", "p00:5481")
    B.declara(v0, 0x549B, lista_copias(v0, 0x549B), "copias_549B", "lista de copias (p00:548C -> "
              "48B7)", "p00:548C", F=4)
    B.declara(v, 0xA070, 0xA148, "dibujos_A070", "0xD8 bytes que p00:571B copia a la VRAM (0x50 "
              "detras de donde copia los de 0xA000)", "p00:571B", F=8)
    B.declara(v, 0xA140, 0xA140 + 6 * 28, "ventana_A140", "6 filas de 28 caracteres que p00:44D5 "
              "copia a la tabla de nombres desde 0x3882, una fila cada 0x20 (p00:54A6)",
              ["p00:54A6", "p00:54C7"], F=28)
    for e in range(4):
        f = 0xA488 + 4 * e
        B.declara(v, f, f + 4, "personaje9_%04X" % f, "2 punteros del personaje %d (0xE24E): rachas "
                  "a los tres tercios en 0x20D8 y 0x00D8 (p00:4648: 0xA488 + 4 x personaje)" % e,
                  "p00:464C", F="w2")
        for j, dst in enumerate((0x20D8, 0x00D8)):
            q = v.w(f + 2 * j)
            B.declara(v, q, rachas(v, q), "rachas_%04X" % q, "rachas (p00:4F7F) a los tres "
                      "tercios desde 0x%04X (p00:4F4E), personaje %d" % (dst, e), "p00:4653")
    for k, q in tabla(v, 0xA53B, range(4), "e", "4 punteros, uno por personaje (0xE24E de 0 a 3): "
                      "rachas a los dibujos de sprite desde 0x18E0 (p00:4664)", "p00:4667"):
        B.declara(v, q, rachas(v, q), "rachas_%04X" % q, "rachas (p00:4F7F) a los dibujos de sprite "
                  "desde 0x18E0, personaje %d" % k, "p00:466D")
    for k, q in tabla(v, 0xA95D, range(1, 6), "f", "5 punteros, de la fase 1 a la 5 (0xE241; "
                      "p00:595B: 0xA95D + 2 x fase; la demo solo pasa por esas, p00:5909); la palabra 0 es 0xFFFF y la que seria la de "
                      "la fase 6 ya es el principio de la lista de la 1", "p00:595E"):
        B.declara(v, q, parejas_ff(v, q), "parejas_%04X" % q, "los mandos de la demo de la fase %d: "
                  "parejas [cuenta][mandos] que p00:5951 lee una a una (0xE20D es el numero de "
                  "pareja) y p00:5943 pone en 0xE209/0xE208 durante cuenta cuadros, hasta una "
                  "cuenta 0xFF; el valor que lee tras el 0xFF es el primer byte de lo de detras" % k, "p00:5966", F=2)
    for k, q in tabla(v, 0xAF42, range(16), "s", "16 punteros a sprites de 64 bytes (p01:65B3: "
                      "0xAF42 + 2 x A; p01:65BA los copia con outi a 0x31E0, 8 x 8 bytes)",
                      "p01:65B6"):
        B.declara(v, q, q + 64, "sprite_%04X" % q, "sprite %d: 64 bytes (cuatro de 16 x 16) que "
                  "p01:65BE copia a la tabla de dibujos de sprites desde 0x31E0" % k, "p01:65BE", F=16)
    dirs, fin = palabras_hasta_lo_apuntado(v, 0xB362)
    B.declara(v, 0xB362, fin, "tabla_B362", "%d punteros (p01:6107: 0xB362 + 2 x A) a fichas que "
              "p01:610E empieza a leer por dos bytes" % len(dirs), "p01:610A", F="w8")
    sig = sorted(set(dirs)) + [None]
    for i, q in enumerate(sorted(set(dirs))):
        f = sig[i + 1] if sig[i + 1] else q
        if f > q:
            B.declara(v, q, f, "ficha_%04X" % q, "ficha de la tabla 0xB362 (p01:610E lee los dos "
                      "primeros bytes); el tamano es hasta la siguiente ficha, no sale de recorrerla",
                      "p01:610E", F=16)


# ------------------------------------------------------------ el banco 15
#
# Con 14-15 puestos (p00:412C), las tablas de la partida: casi todas por
# fase (0xE241) y con fichas que se leen con un contador.

def fichas4_ff(v, a):
    """p01:6D19: fichas de 4 bytes hasta un 0xFF 0xFF (p01:6D2B-6D33 mira los
    dos primeros bytes y para: el cierre son esos dos)."""
    while not (v(a) == 0xFF and v(a + 1) == 0xFF):
        a += 4
    return a + 2


def tabla_fichas(v, t, idx, texto, sitio, texto_ficha, sitio_ficha, recorre=None, F=16):
    """Tabla de palabras t (entradas idx) y lo que apunta cada una: recorrido
    con `recorre`, o hasta lo siguiente que apunta la tabla (y entonces lo
    dice). La ultima sin recorrer no se declara: queda para mirarla."""
    ps = tabla(v, t, idx, "t", texto, sitio)
    unicos = sorted({q for _, q in ps})
    for i, q in enumerate(unicos):
        ks = [k for k, x in ps if x == q]
        de = "%s %s" % ("entradas" if len(ks) > 1 else "entrada", ", ".join(str(k) for k in ks))
        if recorre:
            B.declara(v, q, recorre(v, q), "ficha_%04X" % q, "%s (%s de la tabla 0x%04X)" % (
                texto_ficha, de, t), sitio_ficha, F=F)
        elif i + 1 < len(unicos):
            B.declara(v, q, unicos[i + 1], "ficha_%04X" % q, "%s (%s de la tabla 0x%04X); el "
                      "tamano es hasta lo que apunta la entrada siguiente, no sale de recorrerlo"
                      % (texto_ficha, de, t), sitio_ficha, F=F)
    return ps


def banco15():
    v = B.Ventana((1, 14, 15))
    B.declara(v, 0xB234, 0xB23C, "por_fase_B234", "un byte por fase (p00:5A67: 0xB234 + fase, "
              "con A = 0xE241): cada cuantos cuadros avanza la animacion de caracteres (0 = "
              "ninguna); las fases 8 y 9 leerian ya los dos primeros bytes de la tabla de "
              "detras; el 0 no lo lee nadie", "p00:5A6A", F=8)
    tabla_fichas(v, 0xB23C, FASES, "9 punteros, uno por fase (p00:5A88: 0xB23C + 2 x fase): la "
                 "animacion de caracteres", "p00:5A8B", "la animacion de caracteres: [pasos] y "
                 "una ficha de 10 bytes por paso, [caracter][marcas][8 bytes] (p00:5A85: el bit "
                 "3 de las marcas elige 0x0000 o 0x2000 y los bits 0-2 los tercios)", "p00:5A8F",
                 recorre=lambda v, a: a + 1 + 10 * v(a), F=10)
    dirs, _ = palabras_hasta_lo_apuntado(v, 0xB3ED)
    tabla_fichas(v, 0xB3ED, range(len(dirs)), "%d punteros (p00:5BB3/5CC5: 0xB3ED + 2 x A, con A "
                 "= IX+07 o el byte de la lista)" % len(dirs), "p00:5BB6", "ficha que p00:5BB9 "
                 "lee con IX", "p00:5BB9")
    dirs, _ = palabras_hasta_lo_apuntado(v, 0xB72F)
    tabla_fichas(v, 0xB72F, range(len(dirs)), "%d punteros (p00:5F03: 0xB72F + 2 x IX+1C)"
                 % len(dirs), "p00:5F09", "ficha que p00:5F0C lee con BC = 0x0202", "p00:5F0C")
    tabla_fichas(v, 0xB7C3, FASES, "9 punteros, uno por fase (p00:4583: 0xB7C3 + 2 x fase)",
                 "p00:4583", "fichas de 3 bytes [posicion lo hi][dato] que p00:458E lee una a "
                 "una con el contador 0xE8E7 y compara con el scroll 0xE243", "p00:458E", F=3)
    tabla_fichas(v, 0xBA4D, FASES, "9 punteros, uno por fase (p01:6354: 0xBA4D + 2 x fase)",
                 "p01:6357", "fichas de 3 bytes que p01:6364 lee con 0xE350 x 3", "p01:6364", F=3)
    tabla_fichas(v, 0xBB86, FASES, "9 punteros, uno por fase (p01:6B30 -> 6B72: 0xBB86 + 2 x fase)",
                 "p01:6B75", "un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 / 32) & 31)",
                 "p01:6B8A", F=16)
    tabla_fichas(v, 0xBC00, range(0, 9), "9 punteros, uno por fase (p01:6D1A: 0xBC00 + 2 x "
                 "(fase - 1))", "p01:6D1E", "fichas de 4 bytes que p01:6D28 lee con el contador "
                 "0xE8E5, hasta un 0xFF 0xFF", "p01:6D28", recorre=fichas4_ff, F=4)
    tabla_fichas(v, 0xBD18, FASES, "9 punteros, uno por fase (p01:6BF8 -> 6B72: 0xBD18 + 2 x fase)",
                 "p01:6B75", "un byte por cada 32 de scroll (p01:6B78-6B8A: (0xE243 / 32) & 31)",
                 "p01:6B8A", F=16)


# ------------------------------------------------------- los bancos 7 y 8
#
# Con 7-8-9 puestos (p00:4148). p07:7E80 copia a 0xE3F4 la ficha de 6 bytes
# de p08:8245 + 6 x 0xE312 (0xE312 de 0 a 9; p07:7EC9 acaba en 10): una lista
# de caracteres (p08:80AC, como p00:48FE pero con sus rachas por p08:8120) y
# dos de copias (p08:810A -> p00:48B7); y saca de p07:7EE7 + 2 x 0xE312 unas
# rachas a 0x3800 (p07:7EA6). p07:7ECD le pasa a p08:815E la lista de 3
# bytes de p08:82BC [n][m][tercios], que p08:816B recorre hasta un 0.

def rachas_8120(v, a):
    """p08:8120: n == 0 acaba; n < 0x80 repite el byte siguiente; si no,
    copia n & 0x7F bytes (256 si sale 0: djnz). Sin el 0x80 de destino."""
    while True:
        n = v(a)
        a += 1
        if n == 0:
            return a
        if n < 0x80:
            a += 1
        else:
            a += (n & 0x7F) or 256


def lista_caracteres_8120(v, a, sitio):
    """p08:80AC: fichas de 6 bytes hasta un 0, con las rachas de p08:8120."""
    ini, k = a, 0
    while v(a) != 0:
        for q, que in ((v.w(a + 1), "a 0x2000"), (v.w(a + 4), "a 0x0000")):
            B.declara(v, q, rachas_8120(v, q), "rachas_%04X" % q,
                      "rachas (p08:8120, sin el 0x80 de destino) que van %s + 8 x caracter "
                      "desde el %d, ficha %d de la lista 0x%04X (p08:80D7)" % (que, v(a + 3), k, ini),
                      sitio)
        a += 6
        k += 1
    return a + 1


def lista3(v, a):
    """p08:816B: fichas de 3 bytes hasta un 0."""
    while v(a) != 0:
        a += 3
    return a + 1


def bancos78():
    v = B.Ventana((7, 8, 9))
    B.declara(v, 0x8245, 0x8245 + 6 * 10, "escenas_8245", "10 fichas de 6 bytes (p07:7E80: "
              "0x8245 + 6 x 0xE312, de 0 a 9), que p08:8042 copia a 0xE3F4: lista de caracteres "
              "(p08:80AC) y dos listas de copias (p08:810A)", "p07:7E8A", F=6)
    for k in range(10):
        f = 0x8245 + 6 * k
        a, b, c = v.w(f), v.w(f + 2), v.w(f + 4)
        B.declara(v, a, lista_caracteres_8120(v, a, "p08:80AC"), "caracteres_%04X" % a,
                  "lista de caracteres (p08:80AC) de la ficha %d de 0x8245" % k, "p08:80AC")
        for q in (b, c):
            B.declara(v, q, lista_copias(v, q), "copias_%04X" % q, "lista de copias (p08:810A -> "
                      "p00:48B7) de la ficha %d de 0x8245" % k, "p08:8112")
    for k, q in tabla(v, 0x7EE7, range(10), "e", "10 punteros, uno por 0xE312 (p07:7E9D: 0x7EE7 + "
                      "2 x 0xE312): rachas a 0x3800", "p07:7EA0"):
        B.declara(v, q, rachas(v, q), "rachas_%04X" % q, "rachas (p00:4F7F) a 0x3800 de la ficha "
                  "%d (p07:7EA6)" % k, "p07:7EA6")
    B.declara(v, 0x82BC, lista3(v, 0x82BC), "lista3_82BC", "fichas de 3 bytes [n][m][tercios] "
              "que p08:816B recorre hasta un 0 (p07:7ECD -> p08:815E)", "p08:8180", F=3)
    # p07:6256: trio [caracteres][copias][copias] de 0x6311 + 6 x 0xE223 (0xE223
    # de 1 a 4: la entrada 0 caeria en el codigo de p07:6311) o, con 0xE222 =
    # 2, de 0x632F + 6 x 0xE223 (de 0 a 5).
    for t, ks in ((0x6311, range(1, 5)), (0x632F, range(0, 6))):
        for k in ks:
            f = t + 6 * k
            B.declara(v, f, f + 6, "trio_%04X" % f, "tres punteros de 0xE223 = %d (p07:6263: 0x%04X + "
                      "6 x 0xE223%s): lista de caracteres y dos de copias" % (
                          k, t, ", con 0xE222 = 2" if t == 0x632F else ""),
                      "p07:626A", F="w6")
            a, b, c = v.w(f), v.w(f + 2), v.w(f + 4)
            B.declara(v, a, lista_caracteres(v, a, "p07:6275"), "caracteres_%04X" % a,
                      "lista de caracteres (p07:6275 -> p00:48FE) del trio 0x%04X" % f, "p07:6275")
            for q in (b, c):
                B.declara(v, q, lista_copias(v, q), "copias_%04X" % q, "lista de copias (p07:6285/"
                          "6294 -> p00:48B7) del trio 0x%04X" % f, "p07:6285")
    for k, q in tabla(v, 0x62A7, range(5), "e", "5 punteros, uno por 0xE223 (de 0 a 4; p07:629B: "
                      "0x62A7 + 2 x 0xE223): rachas a 0x3800", "p07:629E"):
        B.declara(v, q, rachas(v, q), "rachas_%04X" % q, "rachas (p00:4F7F) a 0x3800 de 0xE223 = %d "
                  "(p07:62A4)" % k, "p07:62A4")
    for t, sitio in ((0x6190, "p07:6185"), (0x7E27, "p07:7E1C")):
        B.declara(v, t, t + 12, "tiempos_%04X" % t, "6 palabras, una por 0xE223 (de 0 a 5; %s: "
                  "0x%04X + 2 x 0xE223): el tiempo con el que se compara el contador 0xE216 "
                  "(rst 20h)" % (sitio, t), sitio, F="w6")
    B.declara(v, 0x7E54, 0x7E58, "relleno_7E54", "4 bytes, uno por 0xE309 (de 0 a 3; p07:7E41: "
              "0x7E54 + 0xE309): el valor con el que FILVRM llena 0x120 bytes desde 0x0808",
              "p07:7E47", F=4)


# ------------------------------------------------------- tablas sueltas
#
# Las que el codigo indexa desde 1 con la base dos bytes antes (`ld de,
# tabla - 2` / p00:44EC), o un byte antes (p00:44FC), y lo que no lee nadie.

def fichas3_ffff(v, a):
    """p00:4190: fichas de 3 bytes [posicion lo hi][dato] hasta una con la
    posicion 0xFFFF (que tambien lleva su dato)."""
    while not (v(a) == 0xFF and v(a + 1) == 0xFF):
        a += 3
    return a + 3


def sueltas():
    v0 = B.Ventana((1, 2, 3))
    for k, q in tabla(v0, 0x41B6, FASES, "f", "9 punteros, uno por fase (p00:4188: 0x41B6 + 2 x "
                      "fase): las listas que p00:4190 va comparando con el scroll 0xE243",
                      "p00:418B"):
        B.declara(v0, q, fichas3_ffff(v0, q), "fichas_%04X" % q, "fichas de 3 bytes [posicion lo "
                  "hi][dato] de la fase %d hasta una con la posicion 0xFFFF (p00:4190)" % k, "p00:4190", F=3)
    B.declara(v0, 0x8946, 0x894D, "por_A_8946", "7 bytes, uno por A de 1 a 7 (p02:87BC: 0x8945 + A; "
              "p02:87B6 sale con 8 o mas y con 2): el valor de 0xE330", "p02:87BF", F=7)
    B.declara(v0, 0x8D12, 0x8DC2, "fichas_8D12", "fichas de 4 bytes por tipo (p03:A794: 0x8D11 + 4 x "
              "IX+00); p03:A798 lee el primero y mira los bits 4 y 5; el tamano es lo que hay hasta "
              "el codigo de detras", "p03:A798", F=4)
    B.declara(v0, 0xAB69, 0xAB77, "puntos_AB69", "7 palabras en BCD (0x0001, 0x0002, 0x0005, "
              "0x0010, 0x0020, 0x0050, 0x0100), una por 0xE336 + 1 (p03:AB53: 0xAB67 + 2 x A), que "
              "p03:AB59 pasa a p00:5053", "p03:AB56", F="w7")
    B.declara(v0, 0xACB4, 0xACBC, "por_A_ACB4", "8 bytes, uno por 0xE9E0 de 1 a 8 (p03:AC7C: 0xACB3 + "
              "A); un 0 salta a p00:45C3", "p03:AC82", F=8)
    B.declara(v0, 0xAF13, 0xAF19, "tabla_AF13", "3 palabras, una por IX+1B de 1 a 3 (p03:AEE5: "
              "0xAF11 + 2 x A, la cuenta que baja p03:AEDD)", "p03:AEE8", F="w3")
    B.declara(v0, 0x70F7, 0x7107, "tabla_70F7", "8 palabras, una por B de 8 a 1 (p01:70E1: 0x70F5 + 2 x "
              "B, el bucle de p01:70DD)", "p01:70E4", F="w8")
    for a, b in ((0x8C8D, 0x8C8F), (0x8F49, 0x8F4B)):
        B.declara(v0, a, b, "ld_a_80_%04X" % a, "`ld a,80h` (3E 80) que cae en el codigo de detras; "
                  "ninguna instruccion salta aqui: sin lector a la vista", "nadie", F=2)
    for a, b, txt in ((0x68C8, 0x68D6, "14 bytes que acaban en 0xFF, con forma de texto en los "
                       "codigos de caracter del juego (0x21-0x3A)"),
                      (0x6976, 0x69A8, "50 bytes en tres trozos que acaban en 0xFF, con la misma "
                       "cabecera (xx 3A 0n 92 68 00)"),
                      (0x847F, 0x848B, "12 codigos de caracter seguidos (0x44-0x4D)")):
        B.declara(v0, a, b, "sin_lector_%04X" % a, txt + ": no los lee ninguna instruccion "
                  "(ni direccion cargada ni tabla que apunte): SIN LECTOR a la vista", "nadie", F=16)
    v9 = B.Ventana((1, 2, 9))
    B.declara(v9, 0xBBC2, 0xBC00, "relleno_BBC2", "62 bytes a 0xFF entre los recorridos y lo de "
              "detras: relleno", "nadie", F=16)
    B.declara(v9, 0xBE4D, 0xBE55, "tabla_BE4D", "el principio de las 8 palabras que p09:BE36 lee con B "
              "de 8 a 1 (0xBE4B + 2 x B); las 4 de detras ya son codigo", "p09:BE39", F="w4")
    v13 = B.Ventana((11, 12, 13))
    B.declara(v13, 0xB064, 0xB07E, "sin_lector_B064", "26 bytes entre dos bloques de graficos que no "
              "apunta nadie: SIN LECTOR a la vista", "nadie", F=16)
    for a, b in ((0xB50D, 0xB57C), (0xB57C, 0xB5CF)):
        assert rachas(v13, a) == b
        B.declara(v13, a, b, "rachas_%04X" % a, "rachas completas (el formato de p00:4F7F, recorrido: "
                  "acaba justo en 0x%04X) que no apunta ninguna lista ni instruccion: SIN LECTOR a "
                  "la vista" % b, "nadie", F=16)
    v15 = B.Ventana((1, 14, 15))
    for a, b, txt in ((0xB1F6, 0xB234, "62 bytes delante de la tabla de 0xB234, con forma de "
                       "coordenadas (pares que se repiten)"),
                      (0xB71F, 0xB72F, "4 veces 00 44 45 00, delante de la tabla de 0xB72F"),
                      (0xBBF0, 0xBC00, "16 ceros delante de la tabla de 0xBC00"),
                      (0xBD81, 0xBD91, "16 ceros")):
        B.declara(v15, a, b, "sin_lector_%04X" % a, txt + ": no los lee ninguna instruccion: SIN "
                  "LECTOR a la vista", "nadie", F=16)


def todo():
    automaticos()
    sonido()
    graficos()
    mapa()
    banco9()
    banco15()
    bancos78()
    sueltas()
