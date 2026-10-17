# Parodius - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Parodius** (パロディウス, *Tako Saves Earth*; Konami, 1988, RC-759) para MSX: un MegaROM de 128 KB con el mapper de Konami con SCC, dieciséis bancos de 8 KB.

- **100 %** del binario explicado: 35.953 bytes de código y 95.119 de datos con nombre, ni un byte sin asignar.
- **40,1 %** del listado comentado, 2.385 rutinas, ninguna por debajo del 10 % de comentarios.
- El listado se reensambla en la ROM original **byte a byte**.
- Las nueve fases enteras (tres secretas), los cinco personajes y sus armas, los enemigos, los jefes, la presentación y el final están **dibujados desde la ROM** o rehechos con sus bytes, no capturados, y cotejados con la VRAM de openMSX; la música sale de ejecutar el propio motor de sonido del cartucho.

La web: <https://antxiko.github.io/Parodius-disassembly/es/>
(en inglés: <https://antxiko.github.io/Parodius-disassembly/>).

## Reproducirlo

La imagen del cartucho no se distribuye. Pon la tuya en la raíz como `parodius.rom` (sha256 `52fe4700...`) y ejecuta `make`. El detalle, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Konami y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación de aquí. Mira [AVISO-LEGAL.md](AVISO-LEGAL.md).
