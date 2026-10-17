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
    (0, 0x4705): ("nombres_por_rachas", "la lista de HL: [n][rachas] a los dibujos de sprite desde 0x1800 + 8 x n, hasta un 0"),
    (0, 0x4755): ("copia_filas", "la lista de IX: fichas [tipo][cuantos][de][a] que copian dibujos de sprite de 16 x 16 (0x20 bytes) volteados, hasta un tipo 0"),
    (0, 0x48B7): ("copias_volteadas", "la lista de IX: copia caracteres de la VRAM dandoles la vuelta, en horizontal con 0xF000 = 0 o en vertical con 1"),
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
    # p00:4224-43B3: cada una pide un sonido fijo (ld a,N / jp pide_sonido)
    (0, 0x4224): ("sonido_01", "pide el sonido 0x01"),
    (0, 0x4229): ("sonido_02", "pide el sonido 0x02"),
    (0, 0x422E): ("sonido_03", "pide el sonido 0x03"),
    (0, 0x4233): ("sonido_04", "pide el sonido 0x04"),
    (0, 0x4238): ("sonido_05", "pide el sonido 0x05"),
    (0, 0x423D): ("sonido_06", "pide el sonido 0x06"),
    (0, 0x4242): ("sonido_07", "pide el sonido 0x07"),
    (0, 0x4247): ("sonido_08", "pide el sonido 0x08"),
    (0, 0x424C): ("sonido_09", "pide el sonido 0x09"),
    (0, 0x4251): ("sonido_0A", "pide el sonido 0x0A"),
    (0, 0x4256): ("sonido_0B", "pide el sonido 0x0B"),
    (0, 0x425B): ("sonido_0C", "pide el sonido 0x0C"),
    (0, 0x4260): ("sonido_0D", "pide el sonido 0x0D"),
    (0, 0x4265): ("sonido_0E", "pide el sonido 0x0E"),
    (0, 0x426A): ("sonido_0F", "pide el sonido 0x0F"),
    (0, 0x426F): ("sonido_10", "pide el sonido 0x10"),
    (0, 0x4274): ("sonido_11", "pide el sonido 0x11"),
    (0, 0x4279): ("sonido_12", "pide el sonido 0x12"),
    (0, 0x427E): ("sonido_13", "pide el sonido 0x13"),
    (0, 0x4283): ("sonido_14", "pide el sonido 0x14"),
    (0, 0x4288): ("sonido_15", "pide el sonido 0x15"),
    (0, 0x428D): ("sonido_16", "pide el sonido 0x16"),
    (0, 0x4292): ("sonido_17", "pide el sonido 0x17"),
    (0, 0x4297): ("sonido_18", "pide el sonido 0x18"),
    (0, 0x429C): ("sonido_19", "pide el sonido 0x19"),
    (0, 0x42A1): ("sonido_1A", "pide el sonido 0x1A"),
    (0, 0x42A6): ("sonido_1B", "pide el sonido 0x1B"),
    (0, 0x42AB): ("sonido_1C", "pide el sonido 0x1C"),
    (0, 0x42B0): ("sonido_1D", "pide el sonido 0x1D"),
    (0, 0x42B5): ("sonido_1E", "pide el sonido 0x1E"),
    (0, 0x42BA): ("sonido_1F", "pide el sonido 0x1F"),
    (0, 0x42BF): ("sonido_20", "pide el sonido 0x20"),
    (0, 0x42C4): ("sonido_21", "pide el sonido 0x21"),
    (0, 0x42C9): ("sonido_22", "pide el sonido 0x22"),
    (0, 0x42CE): ("sonido_23", "pide el sonido 0x23"),
    (0, 0x42D3): ("sonido_24", "pide el sonido 0x24"),
    (0, 0x42D8): ("sonido_25", "pide el sonido 0x25"),
    (0, 0x42DD): ("sonido_26", "pide el sonido 0x26"),
    (0, 0x42E2): ("sonido_27", "pide el sonido 0x27"),
    (0, 0x42E7): ("sonido_28", "pide el sonido 0x28"),
    (0, 0x42EC): ("sonido_29", "pide el sonido 0x29"),
    (0, 0x42F1): ("sonido_2A", "pide el sonido 0x2A"),
    (0, 0x42F6): ("sonido_2B", "pide el sonido 0x2B"),
    (0, 0x42FB): ("sonido_2C", "pide el sonido 0x2C"),
    (0, 0x4300): ("sonido_2D", "pide el sonido 0x2D"),
    (0, 0x4305): ("sonido_2E", "pide el sonido 0x2E"),
    (0, 0x430A): ("sonido_2F", "pide el sonido 0x2F"),
    (0, 0x430F): ("sonido_30", "pide el sonido 0x30"),
    (0, 0x4314): ("sonido_31", "pide el sonido 0x31"),
    (0, 0x4319): ("sonido_32", "pide el sonido 0x32"),
    (0, 0x431E): ("sonido_33", "pide el sonido 0x33"),
    (0, 0x4323): ("sonido_35", "pide el sonido 0x35"),
    (0, 0x4328): ("orden_80", "la orden 0x80 al motor (p04:619D)"),
    (0, 0x432D): ("orden_81", "la orden 0x81 al motor: fundido de salida (p04:61AF)"),
    (0, 0x4332): ("orden_82", "la orden 0x82 al motor: fundido de salida (p04:61A4)"),
    (0, 0x4337): ("orden_87", "la orden 0x87 al motor: devuelve los canales 3-4 (p04:61C6)"),
    (0, 0x433C): ("orden_88", "la orden 0x88 al motor: guarda los canales 3-4 y calla el SCC (p04:6206)"),
    (0, 0x4341): ("sonido_3E", "pide el sonido 0x3E"),
    (0, 0x4346): ("sonido_3F", "pide el sonido 0x3F"),
    (0, 0x434B): ("sonido_40", "pide el sonido 0x40"),
    (0, 0x4350): ("sonido_41", "pide el sonido 0x41"),
    (0, 0x4355): ("sonido_42", "pide el sonido 0x42"),
    (0, 0x435A): ("sonido_43", "pide el sonido 0x43"),
    (0, 0x435F): ("sonido_44", "pide el sonido 0x44"),
    (0, 0x4364): ("sonido_45", "pide el sonido 0x45"),
    (0, 0x4369): ("sonido_46", "pide el sonido 0x46"),
    (0, 0x436E): ("sonido_47", "pide el sonido 0x47"),
    (0, 0x4373): ("sonido_4B", "pide el sonido 0x4B"),
    (0, 0x4378): ("sonido_4C", "pide el sonido 0x4C"),
    (0, 0x437D): ("sonido_4D", "pide el sonido 0x4D"),
    (0, 0x4382): ("sonido_4E", "pide el sonido 0x4E"),
    (0, 0x4387): ("sonido_4F", "pide el sonido 0x4F"),
    (0, 0x438C): ("sonido_50", "pide el sonido 0x50"),
    (0, 0x4391): ("sonido_51", "pide el sonido 0x51"),
    (0, 0x4396): ("sonido_4A", "pide el sonido 0x4A"),
    (0, 0x439B): ("sonido_52", "pide el sonido 0x52"),
    (0, 0x43A0): ("sonido_53", "pide el sonido 0x53"),
    (0, 0x43A5): ("sonido_54", "pide el sonido 0x54"),
    (0, 0x43AA): ("sonido_55", "pide el sonido 0x55"),
    (0, 0x43AF): ("sonido_56", "pide el sonido 0x56"),
    # p00:43E7-4440: llaman a una rutina de otro banco y vuelven a 1-2-3 (o a 7-8-9)
    (0, 0x43E7): ("en_p09_bc00", "con el 9 en 0xA000 llama a p09:BC00 y vuelve a 1-2-3"),
    (0, 0x43F0): ("en_p09_bdb7", "con el 9 en 0xA000 llama a p09:BDB7 y vuelve a 1-2-3"),
    (0, 0x43F9): ("en_p09_bddb", "con el 9 en 0xA000 llama a p09:BDDB y vuelve a 1-2-3"),
    (0, 0x4402): ("en_p09_bdfd", "con el 9 en 0xA000 llama a p09:BDFD y vuelve a 1-2-3"),
    (0, 0x440B): ("en_p09_be55", "con el 9 en 0xA000 llama a p09:BE55 y vuelve a 1-2-3"),
    (0, 0x4414): ("en_p07_601b", "con 7-8-9 llama a la entrada p07:601B y vuelve a 1-2-3"),
    (0, 0x441D): ("en_p01_660f", "con 1-2-3 llama a p01:660F y vuelve a 7-8-9"),
    (0, 0x4426): ("en_p07_601e", "con 7-8-9 llama a la entrada p07:601E y vuelve a 1-2-3"),
    (0, 0x442F): ("en_p07_6015", "con 7-8-9 llama a la entrada p07:6015 y vuelve a 1-2-3"),
    (0, 0x4438): ("en_p07_6018", "con 7-8-9 llama a la entrada p07:6018 y vuelve a 1-2-3"),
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
    0xE1DE: ("las marcas del ruido y la envolvente del PSG (ordenes 0xE1-0xE8)", "p04:6B4E, p04:6DB7"),
    0xE1F6: ("1 si la musica va en el banco 10 (en 0xA000 en vez del 6)", "p04:606F, p04:661A"),
    0xE200: ("el paso del juego (p00:4AE9 lo despacha)", "p00:4ADF, p00:4C7D"),
    0xE201: ("el subpaso del paso en curso", "p00:4ADF, p00:4B86"),
    0xE202: ("las marcas de la partida: bit 7 el segundo jugador, bit 5 partida de dos", "p00:4CE0, p00:505E, p00:5005"),
    0xE203: ("la cuenta de cuadros del juego", "p00:4AD8"),
    0xE204: ("la cuenta de cuadros del paso en curso", "p00:4B0E, p00:4C78"),
    0xE208: ("los mandos recien pulsados", "p00:4E9D"),
    0xE209: ("los mandos (el joystick 1 y las filas 4 y 8 del teclado)", "p00:4E9A"),
    0xE21F: ("la cuenta de 0x3C cuadros del reloj", "p00:4446"),
    0xE220: ("el reloj (BCD), que baja cada 0x3C cuadros", "p00:444D"),
    0xE231: ("el record (4 bytes BCD, hasta 0xE234)", "p00:50D2, p00:5085"),
    0xE236: ("los puntos del segundo jugador (4 bytes BCD)", "p00:5063"),
    0xE23B: ("los puntos (4 bytes BCD, hasta 0xE23E)", "p00:505E"),
    0xE240: ("las vidas (BCD)", "p00:4C8D, p00:50DB"),
    0xE247: ("los puntos de la siguiente vida (BCD, hasta 0xE249)", "p00:4FFB, p00:508F"),
    0xE245: ("el paso del final de la fase", "p02:8781, p02:8874"),
    0xE327: ("1 cuando el scroll llega a 0xE325 (el final de la fase)", "p00:51F9"),
    0xE340: ("el jefe del final de la fase (1 a 7; sus graficos en p11:62C4 + 6 x n)", "p02:87A6, p00:4483, p03:AD34"),
    0xE345: ("1 cuando el jefe ha caido", "p03:AE23"),
    0xE330: ("el primer caracter del escenario que choca (el byte 0x58DF + fase)", "p00:584B, p02:82D0"),
    0xE331: ("el azar (p00:4547 le suma 3 x A)", "p00:454F"),
    0xE205: ("1 mientras corre el cuadro del juego (la interrupcion no lo repite)", "p00:406D"),
    0xE214: ("1 mientras suena el sonido en la interrupcion", "p00:403C"),
    0xE216: ("la cuenta de interrupciones (16 bits)", "p00:4031"),
    0xE241: ("la fase (de 1 a 9)", "p00:5878, p00:5241"),
    0xE243: ("la posicion del scroll (16 bits)", "p00:522A, p00:5899"),
    0xE21C: ("1 cuando se ha elegido personaje (p01:64DC)", "p01:64DC, p01:64B1"),
    0xE21D: ("1 si elige el segundo jugador", "p01:6391, p01:64CD"),
    0xE21E: ("el personaje que marca el cursor de la eleccion (0 a 4)", "p01:64E6, p01:64F7"),
    0xE221: ("1: las copias de p00:48B7 usan 0xEC00/0xEC80 en vez de 0xE500/0xE700", "p00:4A98, p00:4959"),
    0xE225: ("el personaje del primer jugador", "p01:64D9, p00:501D"),
    0xE226: ("el personaje del segundo jugador", "p01:64D9, p00:500C"),
    0xE267: ("la dificultad (16 bits; el byte alto en 0xE268): sube con cada fase y con algunas casillas, hasta 0x0F00", "p01:683A, p00:4598, p00:58B1"),
    0xE268: ("la dificultad (de 0 a 0x0F): cuanto mas alta, menos esperas", "p01:6D5E, p01:6020"),
    0xE24A: ("sube cada vez que se acaba la fase 6", "p01:6868"),
    0xE24D: ("la casilla encendida de la barra de 7 (0 ninguna)", "p01:6590, p00:5372"),
    0xE250: ("las 7 casillas de la barra (0xFF la que ya no se puede pedir)", "p01:65C9, p00:5426"),
    0xE24E: ("el personaje (de 0 a 4; se elige en p01:64C7)", "p01:64D9, p00:501D, p00:4807"),
    0xE300: ("la cuenta de cuadros del jugador tocado", "p02:875C, p02:8667"),
    0xE320: ("1 si el scroll avanzo este cuadro", "p00:520E, p00:51E3"),
    0xE321: ("el principio del recorrido del mapa (16 bits)", "p00:5885"),
    0xE323: ("el final del recorrido del mapa (16 bits)", "p00:5885"),
    0xE3F0: ("el paso de la escena de p08:8042 (1) o de la lista de p08:815E (2)", "p08:804D, p08:8167"),
    0xE3F4: ("la ficha de 6 bytes de la escena (p08:8042)", "p08:8042"),
    0xE400: ("el jugador: 0 no hay, 1 normal, 2 con barrera; bit 7 tocado (ficha de 0x10)", "p02:872D, p00:540B, p03:AA2C"),
    0xE401: ("los golpes que aguanta la barrera (0x0A, 0x14 con 0xE26F)", "p00:541B, p03:AA1F"),
    0xE402: ("la velocidad del jugador (0 a 6; la sube p00:53AF)", "p02:8502, p00:53AF"),
    0xE403: ("la y del jugador con su parte fina (16 bits)", "p02:852C, p02:8591"),
    0xE405: ("la x del jugador con su parte fina (16 bits)", "p02:8595, p02:85C4"),
    0xE40E: ("el paso del recorrido que siguen las otras dos fichas", "p02:85CE"),
    0xE404: ("la y del jugador", "p00:4537, p02:8FAB"),
    0xE406: ("la x del jugador", "p00:4537, p02:8FB1"),
    0xE410: ("la segunda ficha que dispara como el jugador", "p01:7B5C, p02:85D2"),
    0xE420: ("la tercera ficha que dispara como el jugador", "p01:7B5C, p02:85E7"),
    0xE434: ("los cuadros con el boton 1 pulsado (a 0x0F dispara otra vez)", "p01:7B51"),
    0xE436: ("el efecto en marcha (1 a 8): dura lo que el reloj 0xE220", "p01:69D9, p01:69FB"),
    0xE470: ("los disparos del jugador (9 fichas de 0x10, IY)", "p01:7AEF, p01:7CD6"),
    0xE500: ("los enemigos: 12 fichas de 0x40 bytes (p02:8B28 los crea)", "p02:8B28, p00:5EB5"),
    0xE800: ("los disparos de los enemigos: 9 fichas de 0x10 bytes, hacia el jugador (p02:8EDC)", "p02:8EFE, p00:5E6C"),
    0xE8C7: ("cuantos enemigos hay (fichas de 0xE500 en uso)", "p02:8B63, p02:8AB9"),
    0xE8D1: ("la rapidez del disparo que se calcula", "p02:8EEC"),
    0xE8D4: ("la velocidad en y calculada (16 bits)", "p02:8F94"),
    0xE8D6: ("la velocidad en x calculada (16 bits)", "p02:8FA6"),
    0xE8DA: ("la direccion hacia el jugador (0-0xFF)", "p02:9007"),
    0xE980: ("el jefe (ficha de 0x20; IX+12 sus golpes, IX+13/14 donde se le da)", "p03:AD34, p03:ADD5"),
    0xE9A0: ("la otra ficha del jefe 5", "p03:AD85"),
    0xE9E0: ("el objeto que cambia al dispararle: su valor (1 a 8; 0 no hay)", "p03:AC1B, p03:AC70"),
    0xE900: ("las 8 fichas de 0x10 bytes que se pintan en el escenario", "p00:5AE9"),
    0xEB00: ("los atributos de sprite en la RAM (32 x 4; 0xE0 fuera de la pantalla)", "p00:572D, p00:5EA7"),
    0xED00: ("el escenario en la RAM: 0x16 filas de 0x20 caracteres", "p00:5211, p00:5168"),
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

# Las fichas de 0xE900 (8 x 0x10): las crea p01:62FE (tipo, paso, y, x, la
# variante de 0xF011 en IX+0B) y las pinta p00:5BB3 (dibujo, ancho y alto).
# Las rutinas de cada tipo (p01:6F02-7AEE, salvo los objetos de 0xEB80 de
# p01:6FB8-70D7) corren con IX en la ficha.
CAMPOS_E900 = {
    0x00: "el tipo de la ficha (0: libre)",
    0x01: "el paso de la ficha",
    0x04: "la y de la ficha",
    0x06: "la x de la ficha",
    0x07: "el dibujo de la ficha (p00:5BB0)",
    0x09: "el ancho de la ficha en caracteres",
    0x0A: "el alto de la ficha en caracteres",
    0x0B: "la variante de la ficha (0xF011 al crearla)",
    0x0E: "una cuenta de cuadros de la ficha",
    0x0F: "otra cuenta de la ficha",
}
IX_E900_POR_DEFECTO = {1: ((0x6F02, 0x6FB8), (0x70D8, 0x7AEF))}

# Las de 0xE500 (12 x 0x40) y 0xE800 (9 x 0x10), con lo que lee p00:5EA7 y
# p00:5E63 para sus sprites; de momento solo donde se carga IX con ellas.
CAMPOS_E500 = {0x00: "el tipo de la ficha (0: libre)",
               0x03: "la y fina", 0x04: "la y", 0x05: "la x fina", 0x06: "la x",
               0x07: "la velocidad en y (fina)", 0x08: "la velocidad en y",
               0x09: "la velocidad en x (fina)", 0x0A: "la velocidad en x",
               0x0B: "las marcas (bit 7: se ve; bit 0: va al escenario)",
               0x0D: "los golpes que le quedan (p03:A6F6)",
               0x10: "las marcas de movimiento (bit 2: con su velocidad; bit 3: con el scroll)",
               0x15: "bit 0: cuenta en un grupo de 0xE390", 0x16: "el grupo de 0xE390",
               0x17: "bit 0: acelera en y; bit 1: acelera en x",
               0x18: "la aceleracion en y (fina)", 0x19: "la aceleracion en y",
               0x1A: "la aceleracion en x (fina)", 0x1B: "la aceleracion en x",
               0x1C: "el dibujo del sprite", 0x1D: "el color del sprite",
               0x1E: "la cuenta de la animacion", 0x1F: "el paso de la animacion"}
# Las crea p02:8B28, las mueve p02:897C-8B1F y cada tipo tiene su rutina
# (tabla de p02:8994) en p02:91ED-9FFF y p03:A000-A67F, con IX en la ficha.
IX_E500_POR_DEFECTO = {2: ((0x897C, 0x8C4A), (0x91ED, 0xA000)), 3: ((0xA000, 0xA680),)}
CAMPOS_E800 = {0x04: "la y", 0x06: "la x", 0x0B: "el dibujo del sprite", 0x0C: "el color del sprite"}

# Los disparos del jugador (0xE470, 9 x 0x10): los crea p01:7BCC-7EFD y los
# pinta en el escenario p02:8049-816F; donde se cargan en IX.
CAMPOS_E470 = {0x00: "el tipo del disparo (0: libre)", 0x01: "el paso del disparo",
               0x03: "la y del disparo", 0x05: "la x del disparo",
               0x06: "el caracter del disparo", 0x0A: "el largo del disparo",
               0x0E: "su sitio en el escenario (bajo)", 0x0F: "su sitio en el escenario (alto)"}

# El jefe (0xE980, y 0xE9A0 en el jefe 5): p01:60B1 lo pinta en tres piezas
# (la lista de 0x61FB); p03:AD34 choca los disparos con
# su punto y le resta golpes; sus rutinas, p03:B077-BFFF, corren con IX en
# su ficha (solo se carga con 0xE980 o 0xE9A0; los pop ix devuelven la suya).
CAMPOS_JEFE = {0x03: "la y del jefe (16 bits; pieza 1)", 0x05: "la x del jefe (16 bits; pieza 1)",
               0x07: "el dibujo de la pieza 1 (p01:60B1, de p09:B362; bit 7 no se pinta)",
               0x08: "el dibujo de la pieza 2", 0x09: "el dibujo de la pieza 3",
               0x0A: "la y de la pieza 2", 0x0C: "la x de la pieza 2",
               0x0E: "la y de la pieza 3", 0x10: "la x de la pieza 3",
               0x12: "los golpes que le quedan al jefe", 0x13: "la y del punto donde se le da",
               0x14: "la x del punto donde se le da"}
IX_JEFE_POR_DEFECTO = {3: ((0xAD34, 0xAFF7), (0xB077, 0xC000))}

FICHAS = ((CARGAS_CANAL, IX_CANAL_POR_DEFECTO, CAMPOS_CANAL),
          ((0xE900,), IX_E900_POR_DEFECTO, CAMPOS_E900),
          ((0xE500,), IX_E500_POR_DEFECTO, CAMPOS_E500),
          ((0xE800,), {}, CAMPOS_E800),
          ((0xE470,), {}, CAMPOS_E470),
          ((0xE980, 0xE9A0), IX_JEFE_POR_DEFECTO, CAMPOS_JEFE))

# Los registros del SCC que escribe el motor de sonido (banco 4).
SCC_BANCOS = (4,)
SCC = {0x988A + k: "el volumen del canal %d del SCC" % (k + 1) for k in range(5)}
SCC.update({0x9880 + 2 * k: "el periodo del canal %d del SCC (bajo)" % (k + 1) for k in range(5)})
SCC.update({0x9881 + 2 * k: "el periodo del canal %d del SCC (alto)" % (k + 1) for k in range(5)})
