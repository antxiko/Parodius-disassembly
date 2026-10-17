#!/usr/bin/env python3
"""Reconocimiento de la ROM: cabecera, mapper, y la regla banco -> org.

Lo que mide, sobre los bytes de la ROM y sin ejecutar nada:

  1. La cabecera "AB" y el INIT del banco 0 (y si algun otro banco la lleva).
  2. Todas las escrituras `ld (nn),a` a los registros del mapper. Se miran los
     SIETE candidatos: los del mapper del cartucho (paginas.REGISTROS) y los
     del otro mapper Konami (paginas.AJENOS), que tienen que salir a cero.
  3. El valor que lleva cada escritura -el `ld a,N` inmediato de antes, el
     `inc a` encadenado del reparto de tres, o los `ld a,N / jr` que saltan
     a la escritura- y si ese banco puede ir a esa ranura segun
     tools/paginas.py. Aqui es donde la regla se comprueba, no se supone.
  4. Los bancos que no toca ningun registro, y los que son 0xFF de punta a
     punta.

Codigo de salida 1 si alguna escritura contradice la regla, si aparece una
escritura a un registro del SCC, o si la cabecera no es la esperada.

Uso: reconocimiento.py <rom>
"""
import sys

from bancos import BASE_LEN, ED_LEN4, IDX_DISP, NO_TOCA_A, ED_TOCA_A
from paginas import ORG, TAM_PAGINA, N_PAGINAS, nombre, EXCEPCIONES
from paginas import REGISTROS, AJENOS, NO_BANCO, OTRO_SLOT


def direccion(i):
    """(banco, direccion de ejecucion) del offset i de la ROM."""
    p = i // TAM_PAGINA
    return p, ORG[p] + (i % TAM_PAGINA)


def escrituras(d, reg):
    """Offsets de cada `ld (reg),a` (32 lo hi) del cartucho."""
    lo, hi = reg & 0xFF, reg >> 8
    return [i for i in range(len(d) - 2)
            if d[i] == 0x32 and d[i + 1] == lo and d[i + 2] == hi]


def toca_a(d, pc):
    """Si la instruccion de pc escribe en el acumulador."""
    op = d[pc]
    if op == 0xCB:
        o2 = d[pc + 1]
        return False if 0x40 <= o2 < 0x80 else (o2 & 7) == 7
    if op == 0xED:
        return d[pc + 1] in ED_TOCA_A
    if op in (0xDD, 0xFD):
        o2 = d[pc + 1]
        return False if o2 == 0xCB else o2 not in NO_TOCA_A
    return op not in NO_TOCA_A


def largo(d, pc):
    """Bytes de la instruccion de pc."""
    op = d[pc]
    if op == 0xCB:
        return 2
    if op == 0xED:
        return 4 if d[pc + 1] in ED_LEN4 else 2
    if op in (0xDD, 0xFD):
        o2 = d[pc + 1]
        return 1 if o2 in (0xDD, 0xFD, 0xED) else (
            4 if o2 == 0xCB else
            1 + BASE_LEN[o2] + (1 if o2 in IDX_DISP else 0))
    return BASE_LEN[op]


def llega_sin_tocar_a(d, ini, i):
    """(si, inc a) decodificando de ini a i sin que nadie pise A."""
    pc, incs = ini, 0
    while pc < i:
        if d[pc] == 0x3C:
            incs += 1
        elif toca_a(d, pc):
            return False, 0
        pc += largo(d, pc)
    return pc == i, incs


def por_salto(d, i):
    """Bancos que llegan a la escritura i por `ld a,N` + `jr`/`jp` (hacia
    delante o hacia atras) al tramo que desemboca en ella. Solo dentro del
    mismo banco."""
    base = i - i % TAM_PAGINA
    org = ORG[i // TAM_PAGINA]
    res = []
    for k in range(base, base + TAM_PAGINA - 2):
        if d[k] != 0x3E:
            continue
        # Entre el `ld a,N` y el salto puede haber instrucciones que no
        # tocan A (`ld hl,0xF0F2` en el reparto de dos), y el salto puede ir
        # hacia atras, al tramo comun de un reparto de tres.
        j = k + 2
        while j < base + TAM_PAGINA - 2 and d[j] not in (0x18, 0xC3)                 and not toca_a(d, j) and d[j] not in (0xC9, 0xE9, 0x20, 0x28,
                                                     0x30, 0x38, 0x10):
            j += largo(d, j)
        if j >= base + TAM_PAGINA - 2 or j == i:
            continue
        if d[j] == 0x18:
            t = j + 2 + ((d[j + 1] ^ 0x80) - 0x80)
        elif d[j] == 0xC3:
            t = (d[j + 1] | d[j + 2] << 8) - org + base
        else:
            continue
        if base <= t <= i and not (k < i < j):
            ok, incs = llega_sin_tocar_a(d, t, i)
            if ok:
                res.append(((d[k + 1] + incs) & 0xFF, k))
    return res


def valor(d, i):
    """Que banco lleva la escritura de offset i, si se puede saber leyendo.

    Dos formas, las dos vistas en este cartucho:
      - `ld a,N` justo delante;
      - el reparto de tres, que encadena `inc a` entre escritura y escritura:
        `ld a,N / ld (0x6000),a / ld (hl),a / inc a / ld (0x8000),a /
        inc hl / ld (hl),a / inc a / ld (0xA000),a`.

    Se busca el `ld a,N` MAS CERCANO por detras desde el que se llegue
    DECODIFICANDO HACIA DELANTE justo a la escritura, y se cuentan los `inc a`
    del camino. Ir hacia atras byte a byte no vale: el 0x3E de un `ld a,N`
    tambien aparece como operando de otra instruccion.

    Devuelve (banco, como) o (None, motivo).
    """
    for ini in range(i - 1, max(-1, i - 21), -1):
        if d[ini] != 0x3E:
            continue
        ok, incs = llega_sin_tocar_a(d, ini + 2, i)
        if ok:
            return (d[ini + 1] + incs) & 0xFF, (
                "ld a,%d" % d[ini + 1] if not incs
                else "ld a,%d y %d inc a" % (d[ini + 1], incs))
    if i >= 3 and d[i - 3] == 0x3A:
        return None, "ld a,(%#06x): devuelve la copia en RAM" % (
            d[i - 2] | (d[i - 1] << 8))
    return None, "A calculado (%s)" % d[max(0, i - 5):i].hex(" ")


def main(rom):
    d = open(rom, "rb").read()
    fallos = 0
    print("ROM: %d bytes, %d bancos de %d" % (len(d), len(d) // TAM_PAGINA,
                                              TAM_PAGINA))

    init = d[2] | (d[3] << 8)
    print("cabecera: %s INIT=%#06x STATEMENT=%#06x DEVICE=%#06x TEXT=%#06x" % (
        d[0:2], init, d[4] | (d[5] << 8), d[6] | (d[7] << 8), d[8] | (d[9] << 8)))
    if d[0:2] != b"AB":
        print("  FALLO: el banco 0 no empieza por AB")
        fallos += 1
    for p in range(1, N_PAGINAS):
        if d[p * TAM_PAGINA:p * TAM_PAGINA + 2] == b"AB":
            print("  (el banco %d tambien lleva AB)" % p)

    print("\nregistros del OTRO mapper Konami: tienen que estar a cero")
    for reg in AJENOS:
        sitios = [direccion(i) for i in escrituras(d, reg)]
        fuera = [s for s in sitios if s in OTRO_SLOT]
        print("  %#06x: %d escrituras" % (reg, len(sitios)))
        for p, a in fuera:
            print("      %s:%04X  va a otro slot (paginas.py OTRO_SLOT)"
                  % (nombre(p), a))
        if len(sitios) > len(fuera):
            print("  FALLO: alguien escribe en %#06x" % reg)
            fallos += 1

    print("\nregistros del mapper del cartucho")
    usados = set()

    def mira(p, a, reg, banco, como):
        nonlocal fallos
        if (reg, banco) in NO_BANCO:
            print("      %s:%04X  %-8d (%s)  %s" % (nombre(p), a, banco, como,
                                                   NO_BANCO[(reg, banco)]))
            return
        usados.add(banco)
        ok = banco < N_PAGINAS and ORG[banco] == REGISTROS[reg]
        exc = EXCEPCIONES.get((banco, (p, a))) == REGISTROS[reg]
        print("      %s:%04X  banco %-2d (%s)  %s" % (
            nombre(p), a, banco, como,
            "ok" if ok else "EXCEPCION declarada en paginas.py" if exc else
            "CONTRADICE la regla: %s va a %#06x" % (nombre(banco),
                                                    ORG.get(banco, 0))))
        if not ok and not exc:
            fallos += 1

    for reg in sorted(REGISTROS):
        sitios = escrituras(d, reg)
        print("  %#06x (ranura %#06x): %d escrituras" % (
            reg, REGISTROS[reg], len(sitios)))
        for i in sitios:
            p, a = direccion(i)
            banco, como = valor(d, i)
            if banco is None:
                print("      %s:%04X  banco ?  (%s)" % (nombre(p), a, como))
            else:
                mira(p, a, reg, banco, como)
            for b, k in por_salto(d, i):
                if b != banco:
                    mira(p, a, reg, b, "ld a,%d en %04X y salto" % (
                        b, direccion(k)[1]))

    print("\nbancos que NINGUNA escritura selecciona: %s"
          % " ".join(nombre(p) for p in range(1, N_PAGINAS) if p not in usados))
    vacios = [p for p in range(N_PAGINAS)
              if set(d[p * TAM_PAGINA:(p + 1) * TAM_PAGINA]) == {0xFF}]
    print("bancos que son 0xFF de punta a punta: %s"
          % " ".join(nombre(p) for p in vacios))

    print()
    if fallos:
        print("FALLO: %d contradicciones con la regla banco -> org" % fallos)
        return 1
    print("OK: la regla banco -> org de tools/paginas.py la cumplen todas "
          "las escrituras")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
