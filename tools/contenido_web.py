#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de
ningun juego: lo leen de aqui.

Todas las cifras de aqui estan medidas sobre este cartucho, con las
herramientas de tools/: CODIGO y DATOS los imprime tools/presupuesto.py
(make sanity) y RUTINAS, INSTRUCCIONES y COMENTARIOS los da
tools/densidad_total.py.
"""

NOMBRE = "Parodius"
CATALOGO = "RC-759"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/Parodius-disassembly"

CODIGO = 35953
DATOS = 95119
RUTINAS = 2385
INSTRUCCIONES = 17087
COMENTARIOS = 6853

BANCOS_CON_CODIGO = ("00", "01", "02", "03", "04", "07", "08", "09")


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Parodius</em> (パロディウス, <em>Tako Saves Earth</em>) lo public&oacute; "
          "Konami para MSX en 1988; su n&uacute;mero de cat&aacute;logo es RC-759 y son "
          "128 KB. Todos los derechos sobre el juego siguen siendo de sus titulares. "
          "Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, "
          "y la imagen del cartucho no se distribuye.",
    "en": "<em>Parodius</em> (パロディウス, <em>Tako Saves Earth</em>) was published by "
          "Konami for the MSX in 1988; its catalogue number is RC-759 and it is 128 KB. "
          "All rights in the game remain with their holders. This is preservation, "
          "study and documentation work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Parodius - desensamblado comentado",
        claim="Las nueve fases enteras (tres de ellas secretas), los cinco "
              "personajes con todas sus armas, los jefes, los enemigos, la "
              "presentaci&oacute;n y el final animados, las palabras de la pausa, "
              "la partida grabada en el <em>Game Master 2</em> y la m&uacute;sica "
              "sacada de su propio motor.",
        ficha=["Konami - <b>(c) Konami 1988</b>",
               "Cartucho <b>RC-759</b>, MegaROM de 128 KB (Konami con SCC)",
               "<b>MSX</b>", "Volcado <b>2220363a...</b>"],
        aviso="<b>Aqu&iacute; no hay ninguna captura.</b> Los mapas, los jefes, "
              "los personajes y los letreros est&aacute;n <b>dibujados desde los "
              "bytes de la ROM</b>; las pantallas de la presentaci&oacute;n y del "
              "final, <b>rehechas con los bytes de la ROM</b> e iguales, byte a "
              "byte, a la VRAM de openMSX; las animaciones son la VRAM de cada "
              "cuadro de una partida en openMSX, con sus dibujos cotejados con la ROM.",
    ),
    "en": dict(
        titulo="Parodius - commented disassembly",
        claim="All nine stages in full (three of them secret), the five "
              "characters with every weapon, the bosses, the enemies, the intro "
              "and the ending animated, the pause words, the game saved on the "
              "<em>Game Master 2</em> and the music taken from its own engine.",
        ficha=["Konami - <b>(c) Konami 1988</b>",
               "Cartridge <b>RC-759</b>, 128 KB MegaROM (Konami with SCC)",
               "<b>MSX</b>", "Dump <b>2220363a...</b>"],
        aviso="<b>There are no screenshots here.</b> The maps, the bosses, the "
              "characters and the labels are <b>drawn from the bytes of the "
              "ROM</b>; the intro and ending screens are <b>rebuilt from the "
              "bytes of the ROM</b> and match openMSX's VRAM byte for byte; the "
              "animations are the VRAM of every frame of a game in openMSX, with "
              "their graphics checked against the ROM.",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
# (en, es, titulo en, titulo es, que hay en, que hay es)
PAGINAS = [
    [("THE-STAGES.html", "LAS-FASES.html", "The stages", "Las fases",
      "the nine stages, every map whole and a clip of each",
      "las nueve fases, cada mapa entero y un clip de cada una"),
     ("THE-CHARACTERS.html", "LOS-PERSONAJES.html", "The characters", "Los personajes",
      "the five characters, the power-up bar and every weapon firing",
      "los cinco personajes, el marcador y cada arma disparando"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "The enemies", "Los enemigos",
      "the enemies of each stage and the explosions that shout",
      "los enemigos de cada fase y las explosiones que gritan"),
     ("THE-BOSSES.html", "LOS-JEFES.html", "The bosses", "Los jefes",
      "the six bosses, built from their pieces",
      "los seis jefes, montados con sus piezas"),
     ("THE-SEQUENCES.html", "LAS-SECUENCIAS.html", "The sequences", "Las secuencias",
      "the intro, the story, the character select and the ending, animated",
      "la presentaci&oacute;n, la historia, la elecci&oacute;n y el final, animados"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the 18 tunes, from its own sound engine",
      "las 18 m&uacute;sicas, de su propio motor de sonido"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text of the cartridge, in Japanese and translated",
      "todos los textos del cartucho, en japon&eacute;s y traducidos")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the pause words, the secret stages, the Game Master 2, what is still open",
      "las palabras de la pausa, las fases secretas, el Game Master 2, lo que queda abierto")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM, the mapper, the interrupt, the RAM and the code",
      "rehacer la ROM, el mapper, la interrupci&oacute;n, la RAM y el c&oacute;digo")],
]

# Repositorio nuevo: no hay paginas viejas que redirigir.
VIEJAS = {}

LOGOTIPO = "titulo_solo.png"
