#!/usr/bin/env python3
"""Lo que se ha MEDIDO del cartucho, clavado para que no se deshaga solo.

Estas comprobaciones necesitan la ROM, y si no esta **fallan**: no se saltan.
Un test que se salta no comprueba nada y en verde daria la impresion
contraria. Quien clone esto sin poner su copia del cartucho vera fallar este
fichero con un mensaje que dice exactamente que falta.

Cada una corresponde a una afirmacion de la web o de las notas, y todas leen
el binario: ninguna compara una constante contra si misma.
"""
import hashlib
import os
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = os.path.join(RAIZ, "tools")
sys.path.insert(0, TOOLS)

from paginas import ORG, OTRO_SLOT   # noqa: E402

ROM = os.path.join(RAIZ, "parodius.rom")
SHA = "52fe4700c10f91167a5d2f0596772d1081e8d4d5b529c732b907c15b31170511"

FALTA = ("falta parodius.rom en la raiz del repo. Son los 131.072 bytes de "
         "Parodius (Konami, RC-759, 1988, MSX) y no se distribuyen aqui: pon tu "
         "copia. El sha256 tiene que ser %s" % SHA)


def leer_rom():
    if not os.path.exists(ROM):
        raise AssertionError(FALTA)
    with open(ROM, "rb") as f:
        return f.read()


def b(rom, banco, a, n=1):
    """n bytes del banco en la direccion a (con su org)."""
    o = banco * 0x2000 + (a - ORG[banco])
    return rom[o:o + n]


class Cartucho(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.rom = leer_rom()

    def test_es_la_misma_rom(self):
        self.assertEqual(len(self.rom), 131072)
        self.assertEqual(hashlib.sha256(self.rom).hexdigest(), SHA)

    def test_cabecera_ab(self):
        """0x4000 'AB', INIT 0x4099 y los otros tres vectores a cero."""
        self.assertEqual(self.rom[0:2], b"AB")
        self.assertEqual(self.rom[2] | (self.rom[3] << 8), 0x4099)
        self.assertEqual(self.rom[4:10], b"\x00" * 6)

    def test_segunda_cabecera_del_game_master(self):
        """0x4010: 'CD', 0x07 y 0x59, o sea RC-759."""
        self.assertEqual(self.rom[0x10:0x14], bytes([0x43, 0x44, 0x07, 0x59]))

    def test_mapper_konami_con_scc(self):
        """Escrituras a 0x7000, 0x9000 y 0xB000 y ni una a 0x6000 ni a 0xA000."""
        for reg in (0x7000, 0x9000, 0xB000):
            self.assertIn(bytes([0x32, reg & 0xFF, reg >> 8]), self.rom)
        for reg in (0x6000, 0xA000):
            self.assertNotIn(bytes([0x32, reg & 0xFF, reg >> 8]), self.rom)

    def test_0x8000_solo_en_otro_cartucho(self):
        """Las cuatro escrituras a 0x8000 (p00:55B9, 55CB, 55E5, 55F6) son las
        de OTRO_SLOT; las dos primeras de cada pareja van tras un ENASLT
        (`ld h,0x80 / call 0x0024`) que pone en 0x8000 la ranura de 0xF0F4."""
        sitios = set()
        i = self.rom.find(bytes([0x32, 0x00, 0x80]))
        while i >= 0:
            sitios.add((i // 0x2000, ORG[i // 0x2000] + i % 0x2000))
            i = self.rom.find(bytes([0x32, 0x00, 0x80]), i + 1)
        self.assertEqual(sitios, OTRO_SLOT)
        for a in (0x55B2, 0x55DE):
            self.assertEqual(b(self.rom, 0, a, 10), bytes([
                0x26, 0x80, 0xCD, 0x24, 0x00, 0x3E, 0x04, 0x32, 0x00, 0x80]))

    def test_regla_banco_org(self):
        """tools/reconocimiento.py: toda escritura con banco conocido lo pone en
        la ranura que dice tools/paginas.py (exit 0), y no queda ningun banco
        sin seleccionar."""
        r = subprocess.run([sys.executable, os.path.join(TOOLS, "reconocimiento.py"), ROM],
                           capture_output=True, text=True, cwd=TOOLS)
        self.assertEqual(r.returncode, 0, r.stdout)
        self.assertIn("OK: la regla banco -> org", r.stdout)
        self.assertIn("bancos que NINGUNA escritura selecciona: \n", r.stdout)

    def test_trio_11_12_13(self):
        """p00:4143 `push af / ld a,11 / jr p00:4113`, y p00:4113 pone A en
        0x7000, A+1 en 0x9000 y A+2 en 0xB000."""
        self.assertEqual(b(self.rom, 0, 0x4143, 5), bytes([0xF5, 0x3E, 0x0B, 0x18, 0xCB]))
        self.assertEqual(b(self.rom, 0, 0x4113, 8), bytes([
            0xF3, 0xE5, 0x21, 0xF1, 0xF0, 0x32, 0x00, 0x70]))
        self.assertEqual((ORG[11], ORG[12], ORG[13]), (0x6000, 0x8000, 0xA000))

    def test_bancos_14_y_15(self):
        """p00:412C `ld a,14 / ld hl,0xF0F2 / jr p00:411E`: 14 en 0x9000 y 15
        en 0xB000."""
        self.assertEqual(b(self.rom, 0, 0x412C, 10), bytes([
            0xF3, 0xF5, 0xE5, 0x3E, 0x0E, 0x21, 0xF2, 0xF0, 0x18, 0xE8]))
        self.assertEqual(b(self.rom, 0, 0x411E, 3), bytes([0x32, 0x00, 0x90]))
        self.assertEqual((ORG[14], ORG[15]), (0x8000, 0xA000))

    def test_banco_10_en_0xa000(self):
        """p04:6622: `ld a,10 / ld (0xB000),a`, la unica escritura del 10."""
        self.assertEqual(b(self.rom, 4, 0x6620, 5), bytes([0x3E, 0x0A, 0x32, 0x00, 0xB0]))
        self.assertEqual(ORG[10], 0xA000)

    def test_gancho_de_interrupcion(self):
        """INIT engancha 0x402E en H.KEYI (0xFD9A)."""
        self.assertEqual(b(self.rom, 0, 0x409C, 11), bytes([
            0x3E, 0xC3, 0x32, 0x9A, 0xFD, 0x21, 0x2E, 0x40, 0x22, 0x9B, 0xFD]))

    def test_un_solo_despachador(self):
        """`pop hl / add a,a / call 0x4085 / ld a,(hl) / inc hl / ld h,(hl) /
        ld l,a / jp (hl)` solo en p00:408F."""
        firma = bytes([0xE1, 0x87, 0xCD, 0x85, 0x40, 0x7E, 0x23, 0x66, 0x6F, 0xE9])
        self.assertEqual(self.rom.find(firma), 0x008F)
        self.assertEqual(self.rom.count(firma), 1)


if __name__ == "__main__":
    unittest.main()
