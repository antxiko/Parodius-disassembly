# La música

Las **18 músicas** del cartucho, sacadas **ejecutando su propio motor de sonido** fuera del emulador (`tools/musica.py`), a MP3. Cada una se ha cotejado con lo que el cartucho escribe de verdad en el PSG y en el SCC en openMSX: **iguales cuadro a cuadro** las 18. Solo músicas; los efectos no.

El motor (banco 4) lleva ocho canales: tres del PSG y cinco del SCC. Cada sonido tiene una cabecera con sus canales (`p04:6268`): los efectos usan dos y las músicas seis, siete u ocho. Siete músicas guardan sus partituras en el banco 10 (`p04:604E`).

### 0x31 La presentación

*La pide `p07:602A`.*

<audio controls preload="none" src="../audio/musica_31.mp3?v=3e68efab"></audio>

### 0x30 Elegido el personaje

*La pide `p00:4BEF` y `p00:4C3D`.*

<audio controls preload="none" src="../audio/musica_30.mp3?v=f1640484"></audio>

### 0x34 Empieza la fase

*La pide `p00:4185`, al principio de cada lista.*

<audio controls preload="none" src="../audio/musica_34.mp3?v=d3dd034f"></audio>

### 0x38 Fase 1

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_38.mp3?v=eaa95740"></audio>

### 0x39 Fase 2

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_39.mp3?v=763a25b5"></audio>

### 0x3A Fase 3

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_3A.mp3?v=0f3a0342"></audio>

### 0x3B Fase 4

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_3B.mp3?v=950c9538"></audio>

### 0x3C Fase 5

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_3C.mp3?v=938b993f"></audio>

### 0x3D Fase 6

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_3D.mp3?v=3a962a8e"></audio>

### 0x37 Las fases secretas

*La pide `p00:4185`, fases 7, 8 y 9.*

<audio controls preload="none" src="../audio/musica_37.mp3?v=cb2162ad"></audio>

### 0x35 Llega el jefe

*La pide `p00:4185`.*

<audio controls preload="none" src="../audio/musica_35.mp3?v=90b2b549"></audio>

### 0x36 El jefe

*La pide `p00:4185`, al final de cada lista.*

<audio controls preload="none" src="../audio/musica_36.mp3?v=ae14b8c8"></audio>

### 0x2D El jefe de la fase 3

*La pide `p03:B7B8`.*

<audio controls preload="none" src="../audio/musica_2D.mp3?v=20cd156b"></audio>

### 0x51 El viaje al sitio secreto

*La pide `p08:9D39`.*

<audio controls preload="none" src="../audio/musica_51.mp3?v=7a1210ea"></audio>

### 0x0A El jugador cae

*La pide `p02:8765`.*

<audio controls preload="none" src="../audio/musica_0A.mp3?v=8b5a3628"></audio>

### 0x0C La pieza de `p03:A768`

*La pide `p03:A768` y `p03:AF7A`.*

<audio controls preload="none" src="../audio/musica_0C.mp3?v=23240df6"></audio>

### 0x33 Fin de la partida

*La pide `p00:4D19`.*

<audio controls preload="none" src="../audio/musica_33.mp3?v=88d3c5eb"></audio>

### 0x32 El final

*La pide `p07:7C3A`.*

<audio controls preload="none" src="../audio/musica_32.mp3?v=bbad703c"></audio>

La 0x2F, que se pide al elegir personaje (`p00:4B9D`), no suena: calla también en openMSX.
