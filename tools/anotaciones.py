#!/usr/bin/env python3
"""Lo que tools/anota.py sabe de Parodius: rutinas con nombre, RAM y los
campos de las fichas. Solo datos; la maquinaria esta en anota.py.

CADA ENTRADA SALE DE LEER SU RUTINA en el listado (la direccion es la fuente).
Lo que no se sabe no esta en la tabla.
"""

# Los bancos con codigo (los demas son datos de punta a punta).
BANCOS = (0, 1, 2, 3, 4, 7, 8, 9)

# Los registros del mapper Konami con SCC (tools/paginas.py).
REGISTROS_MAPPER = {0x5000: "0x4000", 0x7000: "0x6000", 0x9000: "0x8000", 0xB000: "0xA000"}


# Que banco se ve en cada ventana al empezar una rutina del banco b: el juego
# corre con 1-2-3, el sonido con 4-5-6 (p00:4046, p00:43B4) y los bancos 7-8-9
# con su trio (p00:4148).
def trio(b):
    if b == 0:
        return {}
    if b == 4:
        return {0x6000: 4, 0x8000: 5, 0xA000: 6}
    if b in (7, 8, 9):
        return {0x6000: 7, 0x8000: 8, 0xA000: 9}
    return {0x6000: 1, 0x8000: 2, 0xA000: 3}


# Las rutinas del banco 0 que cambian lo que se ve (cartucho.PONE_BANCOS).
CAMBIOS_DE_BANCO = {
    0x4110: {0x6000: 1, 0x8000: 2, 0xA000: 3},
    0x412C: {0x8000: 14, 0xA000: 15},
    0x4136: {0xA000: 9},
    0x4143: {0x6000: 11, 0x8000: 12, 0xA000: 13},
    0x4148: {0x6000: 7, 0x8000: 8, 0xA000: 9},
    0x414D: {0x8000: 12, 0xA000: 13},
    0x4161: {0xA000: 3},
    0x4167: {0xA000: 13},
}

_PONE = {0x4110: ("bancos_1_2_3", "los bancos 1-2-3"), 0x412C: ("bancos_14_15", "los bancos 14-15 en 0x8000-0xA000"),
         0x4136: ("banco_9_en_a000", "el banco 9 en 0xA000"), 0x4143: ("bancos_11_12_13", "los bancos 11-12-13"),
         0x4148: ("bancos_7_8_9", "los bancos 7-8-9"), 0x414D: ("bancos_12_13", "los bancos 12-13 en 0x8000-0xA000"),
         0x4161: ("banco_3_en_a000", "el banco 3 en 0xA000"), 0x4167: ("banco_13_en_a000", "el banco 13 en 0xA000")}

RUTINAS = {(0, a): (n, "pone %s (y su copia en 0xF0F1-3)" % q) for a, (n, q) in _PONE.items()}
RUTINAS.update({
    # --- banco 0: arranque, interrupcion y ayudantes ---
    (0, 0x4099): ("init", "el arranque del cartucho (INIT de la cabecera AB): gancho, slots, bancos 0-1-2-3, RAM a 0 y el sonido"),
    (0, 0x402E): ("interrupcion", "la interrupcion (H.KEYI): cuenta 0xE216, el sonido con 4-5-6 y el cuadro del juego"),
    (0, 0x40F1): ("mira_slots", "guarda en 0xF0F5 el slot de este cartucho (RSLREG y EXPTBL)"),
    (0, 0x4085): ("hl_mas_a", "HL = HL + A"),
    (0, 0x408A): ("de_mas_a", "DE = DE + A"),
    (0, 0x408F): ("despacha", "salta a la entrada A de la tabla que va detras del call"),
    (0, 0x43B4): ("pide_sonido", "pide el sonido A con los bancos 4-5-6 (p04:6003) y devuelve los de antes"),
    (0, 0x44AB): ("trio_graficos", "los tres punteros de HL: lista de caracteres y dos de copias"),
    (0, 0x44EC): ("palabra_de_de", "DE = la palabra DE + 2 x A"),
    (0, 0x44F3): ("palabra_de_hl", "DE = la palabra HL + 2 x A"),
    (0, 0x44FC): ("byte_de_hl", "A = el byte HL + A"),
    (0, 0x4705): ("nombres_por_rachas", "la lista de HL: [n][rachas] a la tabla de nombres desde 0x1800 + 8 x n, hasta un 0"),
    (0, 0x4755): ("copia_filas", "la lista de IX: fichas de 4 bytes que copian filas de la tabla de nombres, hasta un tipo 0"),
    (0, 0x48B7): ("copias", "la lista de copias VRAM -> VRAM de IX (fichas de 4 o 3 bytes, hasta un 0)"),
    (0, 0x48FE): ("caracteres", "la lista de caracteres de IX (fichas de 6 bytes: rachas a 0x2000 y a 0x0000)"),
    (0, 0x4AAF): ("trio_graficos_hl", "los tres punteros de HL con 11-12-13: caracteres y dos de copias"),
    (0, 0x4E42): ("inicia_sonido_y_vram", "con los bancos 4-5-6 inicia el sonido (p04:6000), devuelve los de antes y borra los 16 KB de la VRAM (FILVRM)"),
    (0, 0x4F0D): ("borra_nombres", "borra la tabla de nombres (0x3800, 0x300 bytes) con FILVRM"),
    (0, 0x4F1A): ("puerto_vdp", "C' = el puerto de datos del VDP (0x0007 de la BIOS) tras fijar la direccion (0x0053)"),
    (0, 0x4F26): ("copia_a_vram", "copia BC bytes de DE a la VRAM HL (LDIRVM)"),
    (0, 0x4F4E): ("rachas_3", "las rachas de DE en la VRAM HL, en los tres tercios"),
    (0, 0x4F5E): ("lista_a_vram", "la lista de DE a la VRAM ([destino] y bytes, 0xFE otro destino, 0xFF acaba)"),
    (0, 0x4F66): ("lista_a_vram_aqui", "la lista de DE en la VRAM HL (sin destino delante)"),
    (0, 0x4F75): ("borra_lista", "borra lo que pintaria la lista de DE (C = 0)"),
    (0, 0x4F79): ("rachas_con_destino", "[destino] y rachas de DE a la VRAM"),
    (0, 0x4F7F): ("rachas", "descomprime las rachas de DE en la VRAM HL"),
    (0, 0x517C): ("menos_de", "DE = -DE"),
    (0, 0x5184): ("menos_hl", "HL = -HL"),
    (0, 0x522A): ("pinta_mapa", "las columnas del mapa de la fase (p14:7FFE) que caen en el scroll, bloque a bloque"),
    (0, 0x55AC): ("vecino_c0a", "llama al 0x8000 del cartucho de la otra ranura (0xF0F4) con BC = 0x010A y la cabecera PARO en 0xF000"),
    (0, 0x55D8): ("vecino_c0b", "llama al 0x8000 del cartucho de la otra ranura (0xF0F4) con C = 0x0B y la cabecera PARO en 0xF000"),
    (0, 0x5871): ("recorrido_fase", "copia el recorrido de la fase (p09:BB86 + 6 x fase) a 0xE321"),
    # --- banco 4: el sonido ---
    (4, 0x6009): ("inicia_sonido", "pone el sonido a cero: canales, 0xE1E2 y el registro 7 del PSG"),
    (4, 0x602F): ("empieza_sonido", "arranca el sonido A: cabecera de 0x6268 + 2 x A y una partitura por canal"),
    (4, 0x6149): ("carga_canal", "si el sonido A no es menos prioritario, lo pone en el canal HL con su partitura"),
    (4, 0x661A): ("sonido_cuadro", "el sonido de un cuadro: el banco 10 si toca (0xE1F6) y los canales"),
    (4, 0x66A7): ("canal", "un cuadro del canal IX si suena"),
    (4, 0x66D0): ("canal_paso", "baja la cuenta del canal y, si llega a 0, lee la partitura"),
    (4, 0x6A08): ("guarda_partitura", "IX+02/03 = HL + 1: por donde va la partitura"),
    (4, 0x6AAC): ("acaba_canal", "el 0xFF de la partitura: apaga el canal"),
    (4, 0x6AE5): ("orden", "la orden 0xE0-0xFE de la partitura por la tabla de 0x6AFA"),
    (4, 0x6D4F): ("orden_d", "la orden 0xD0-0xDF de la partitura: octava, 0xDE y 0xDF"),
    # --- bancos 7 y 8 ---
    (8, 0x8042): ("copia_escena", "copia a 0xE3F4 la ficha de 6 bytes de HL y pone 0xE3F0 = 1"),
    (8, 0x80AC): ("caracteres_e3f4", "la lista de caracteres de 0xE3F4 con las rachas de p08:8120"),
    (8, 0x810A): ("copias_e3f6", "las dos listas de copias de 0xE3F6 y 0xE3F8 (p00:48B7)"),
    (8, 0x8120): ("rachas_8120", "rachas de DE a la VRAM sin el 0x80 de otro destino"),
    (8, 0x815E): ("empieza_lista3", "0xE3F4 = HL (la lista de 3 bytes), 0xE3F1 = 0, 0xE3F0 = 2"),
})

RAM = {
    0xE000: ("los 8 canales de sonido (0x2D bytes cada uno)", "p04:6648"),
    0xE1C2: ("el estado del sonido (bits)", "p04:662B"),
    0xE1C3: ("el sonido que se esta arrancando", "p04:6091"),
    0xE1C4: ("la cabecera del sonido que se arranca (18 bytes)", "p04:60AD"),
    0xE1DA: ("la copia del registro 7 del PSG", "p04:6024"),
    0xE1DB: ("el bit del canal que se interpreta (1, 2, 4... 0x80)", "p04:6645"),
    0xE1F6: ("1 si la musica va en el banco 10 (en 0xA000 en vez del 6)", "p04:606F, p04:661A"),
    0xE205: ("1 mientras corre el cuadro del juego (la interrupcion no lo repite)", "p00:406D"),
    0xE214: ("1 mientras suena el sonido en la interrupcion", "p00:403C"),
    0xE216: ("la cuenta de interrupciones (16 bits)", "p00:4031"),
    0xE241: ("la fase (de 1 a 9)", "p00:5878, p00:5241"),
    0xE243: ("la posicion del scroll (16 bits)", "p00:522A, p00:5899"),
    0xE24E: ("la escena (de 0 a 4)", "p00:4807, p00:46A1"),
    0xE321: ("el principio del recorrido del mapa (16 bits)", "p00:5885"),
    0xE323: ("el final del recorrido del mapa (16 bits)", "p00:5885"),
    0xE3F0: ("el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)", "p08:804D, p08:8167"),
    0xE3F4: ("la ficha de 6 bytes de la escena (p08:8042)", "p08:8042"),
    0xF0F0: ("la copia del banco de 0x4000 (0)", "p00:40B3"),
    0xF0F1: ("la copia del banco de 0x6000", "p00:4115"),
    0xF0F2: ("la copia del banco de 0x8000", "p00:4131"),
    0xF0F3: ("la copia del banco de 0xA000", "p00:413D"),
    0xF0F4: ("el slot del cartucho vecino (0xFF si no hay)", "p00:55AC"),
    0xF0F5: ("el slot de este cartucho", "p00:410C"),
}

RAM16 = {}

# Los campos del canal de sonido (IX = 0xE000 + 0x2D x k), del interprete de
# p04:66D0 y de cada orden.
CAMPOS_CANAL = {
    0x00: "el canal en marcha (su sonido)",
    0x01: "la prioridad (y el operando de la orden 0xDE)",
    0x02: "por donde va la partitura (bajo)",
    0x03: "por donde va la partitura (alto)",
    0x04: "la cuenta de la nota",
    0x05: "la cuenta de la repeticion 0xFB",
    0x06: "la cuenta de la repeticion 0xFC",
    0x07: "la vuelta de la subpartitura 0xF9 (bajo)",
    0x08: "la vuelta de la subpartitura 0xF9 (alto)",
    0x09: "el modo del canal (orden 0xFE)",
    0x0D: "IX+0D (bits 0-1 de las ordenes 0xE0-0xE3)",
    0x0E: "IX+0E (marcas de las ordenes 0xEE-0xF7)",
    0x13: "la duracion de la nota (orden 0xE0-0xE3)",
    0x14: "el operando de la orden 0xE9",
    0x15: "el operando de la orden 0xEA",
    0x16: "la octava (ordenes 0xD0-0xD5)",
    0x17: "por donde va el guion de bateria (bajo)",
    0x18: "por donde va el guion de bateria (alto)",
    0x19: "la cuenta del guion de bateria",
    0x29: "el operando de la orden 0xF7",
    0x2A: "IX+0E guardado al salir del modo 1 (orden 0xFE)",
    0x2B: "IX+0F guardado al salir del modo 1 (orden 0xFE)",
    0x2C: "la octava que eligen los guiones de bateria",
}
CARGAS_CANAL = tuple(0xE000 + 0x2D * k for k in range(8))
IX_CANAL_POR_DEFECTO = {4: ((0x66A7, 0x6D6E),)}

FICHAS = ((CARGAS_CANAL, IX_CANAL_POR_DEFECTO, CAMPOS_CANAL),)

# Los registros del SCC que escribe el motor de sonido (banco 4).
SCC_BANCOS = (4,)
SCC = {0x988A + k: "el volumen del canal %d del SCC" % (k + 1) for k in range(5)}
SCC.update({0x9880 + 2 * k: "el periodo del canal %d del SCC (bajo)" % (k + 1) for k in range(5)})
SCC.update({0x9881 + 2 * k: "el periodo del canal %d del SCC (alto)" % (k + 1) for k in range(5)})
