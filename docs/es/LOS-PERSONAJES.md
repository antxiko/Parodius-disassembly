# Los personajes

**Cinco**, y cada uno con sus armas. Se eligen al empezar (`p01:64C7`); en partida de dos, cada jugador el suyo.

Los personajes están **dibujados desde la ROM**: dos sprites de 16 x 16 superpuestos, con los dibujos que el cartucho carga para cada uno y los dos colores de la tabla `p02:84CA`; cada 8 cuadros cambian de dibujo (`p02:864F`). Las armas son la VRAM de cada cuadro de una partida en openMSX, con sus dibujos cotejados con la ROM.

![Los cinco personajes](../imagenes/personajes.png)

*Los cinco, con sus dos dibujos.*

<div class="galeria">
<figure><img src="../imagenes/personaje_0.gif" alt="Tako (タコ)"><figcaption>Tako (タコ)</figcaption></figure>
<figure><img src="../imagenes/personaje_1.gif" alt="Pingüino (ペンギン)"><figcaption>Pingüino (ペンギン)</figcaption></figure>
<figure><img src="../imagenes/personaje_2.gif" alt="Goemon (ゴエモン)"><figcaption>Goemon (ゴエモン)</figcaption></figure>
<figure><img src="../imagenes/personaje_3.gif" alt="Popolon (ポポロン)"><figcaption>Popolon (ポポロン)</figcaption></figure>
<figure><img src="../imagenes/personaje_4.gif" alt="Vic Viper (ビッグバイパー)"><figcaption>Vic Viper (ビッグバイパー)</figcaption></figure>
</div>

## El marcador

Siete casillas abajo, como en *Gradius*. Cada cápsula enciende la siguiente, y la M o la N se quedan con la encendida (`p00:5361`). Al lado, un letrero dice qué es (`p01:65A7`, tabla `p09:AF42`):

![Los 16 letreros del marcador](../imagenes/letreros.png)

*Los 16 letreros, del 0 al 15.*

| | Letrero | Qué es |
|---|---|---|
| 0 | 何もなし | nada |
| 1 | 速うなんで! | velocidad |
| 2 | ミサイルや! | misil |
| 3 | 上付ダブル? | doble |
| 4 | 多い日も安心 | láser |
| 5 | 分身の術や! | opción |
| 6 | 何〜やそれ! | «?» |
| 7 | バ〜リアッ! | barrera |

Los letreros 8 a 15 son los de los ocho efectos con reloj (`0xE436`): 前向レーザ!, 菊一文字や!, 時間よ止まれ, 上向レーザ!, いたずらドリル, タテワープ!, ヨコワープ! y 下付ダブル?.

## Las armas de cada uno

Cada GIF son 4 segundos con esa casilla recién pedida; las de antes siguen puestas.

### Tako

<div class="galeria">
<figure><img src="../imagenes/arma_0_misil.gif" alt="misil"><figcaption>misil</figcaption></figure>
<figure><img src="../imagenes/arma_0_doble.gif" alt="doble"><figcaption>doble</figcaption></figure>
<figure><img src="../imagenes/arma_0_laser.gif" alt="láser"><figcaption>láser</figcaption></figure>
<figure><img src="../imagenes/arma_0_opcion.gif" alt="opciones"><figcaption>opciones</figcaption></figure>
<figure><img src="../imagenes/arma_0_barrera.gif" alt="barrera"><figcaption>barrera</figcaption></figure>
<figure><img src="../imagenes/arma_0_interrogacion.gif" alt="«?»"><figcaption>«?»</figcaption></figure>
</div>

### Pingüino

<div class="galeria">
<figure><img src="../imagenes/arma_1_misil.gif" alt="misil"><figcaption>misil</figcaption></figure>
<figure><img src="../imagenes/arma_1_doble.gif" alt="doble"><figcaption>doble</figcaption></figure>
<figure><img src="../imagenes/arma_1_laser.gif" alt="láser"><figcaption>láser</figcaption></figure>
<figure><img src="../imagenes/arma_1_opcion.gif" alt="opciones"><figcaption>opciones</figcaption></figure>
<figure><img src="../imagenes/arma_1_barrera.gif" alt="barrera"><figcaption>barrera</figcaption></figure>
<figure><img src="../imagenes/arma_1_interrogacion.gif" alt="«?»"><figcaption>«?»</figcaption></figure>
</div>

### Goemon

<div class="galeria">
<figure><img src="../imagenes/arma_2_misil.gif" alt="misil"><figcaption>misil</figcaption></figure>
<figure><img src="../imagenes/arma_2_doble.gif" alt="doble"><figcaption>doble</figcaption></figure>
<figure><img src="../imagenes/arma_2_laser.gif" alt="láser"><figcaption>láser</figcaption></figure>
<figure><img src="../imagenes/arma_2_opcion.gif" alt="opciones"><figcaption>opciones</figcaption></figure>
<figure><img src="../imagenes/arma_2_barrera.gif" alt="barrera"><figcaption>barrera</figcaption></figure>
<figure><img src="../imagenes/arma_2_interrogacion.gif" alt="«?»"><figcaption>«?»</figcaption></figure>
</div>

### Popolon

<div class="galeria">
<figure><img src="../imagenes/arma_3_misil.gif" alt="misil"><figcaption>misil</figcaption></figure>
<figure><img src="../imagenes/arma_3_doble.gif" alt="doble"><figcaption>doble</figcaption></figure>
<figure><img src="../imagenes/arma_3_laser.gif" alt="láser"><figcaption>láser</figcaption></figure>
<figure><img src="../imagenes/arma_3_opcion.gif" alt="opciones"><figcaption>opciones</figcaption></figure>
<figure><img src="../imagenes/arma_3_barrera.gif" alt="barrera"><figcaption>barrera</figcaption></figure>
<figure><img src="../imagenes/arma_3_interrogacion.gif" alt="«?»"><figcaption>«?»</figcaption></figure>
</div>

### Vic Viper

<div class="galeria">
<figure><img src="../imagenes/arma_4_misil.gif" alt="misil"><figcaption>misil</figcaption></figure>
<figure><img src="../imagenes/arma_4_doble.gif" alt="doble"><figcaption>doble</figcaption></figure>
<figure><img src="../imagenes/arma_4_laser.gif" alt="láser"><figcaption>láser</figcaption></figure>
<figure><img src="../imagenes/arma_4_opcion.gif" alt="opciones"><figcaption>opciones</figcaption></figure>
<figure><img src="../imagenes/arma_4_barrera.gif" alt="barrera"><figcaption>barrera</figcaption></figure>
<figure><img src="../imagenes/arma_4_interrogacion.gif" alt="«?»"><figcaption>«?»</figcaption></figure>
</div>
