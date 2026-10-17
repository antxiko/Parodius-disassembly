# The characters

**Five**, each with its own weapons. They are chosen at the start (`p01:64C7`); in a two-player game, each player picks one.

The characters are **drawn from the ROM**: two overlapping 16 x 16 sprites, with the patterns the cartridge loads for each one and the two colours of the table at `p02:84CA`; every 8 frames they switch patterns (`p02:864F`). The weapons are the VRAM of every frame of a game in openMSX, with their graphics checked against the ROM.

![The five characters](imagenes/personajes.png)

*The five, with their two frames.*

<div class="galeria">
<figure><img src="imagenes/personaje_0.gif" alt="Tako (タコ)"><figcaption>Tako (タコ)</figcaption></figure>
<figure><img src="imagenes/personaje_1.gif" alt="Penguin (ペンギン)"><figcaption>Penguin (ペンギン)</figcaption></figure>
<figure><img src="imagenes/personaje_2.gif" alt="Goemon (ゴエモン)"><figcaption>Goemon (ゴエモン)</figcaption></figure>
<figure><img src="imagenes/personaje_3.gif" alt="Popolon (ポポロン)"><figcaption>Popolon (ポポロン)</figcaption></figure>
<figure><img src="imagenes/personaje_4.gif" alt="Vic Viper (ビッグバイパー)"><figcaption>Vic Viper (ビッグバイパー)</figcaption></figure>
</div>

## The power-up bar

Seven boxes at the bottom, as in *Gradius*. Each capsule lights the next one, and M or N take the lit one (`p00:5361`). Next to it, a label says what it is (`p01:65A7`, table `p09:AF42`):

![The 16 labels of the bar](imagenes/letreros.png)

*The 16 labels, 0 to 15.*

| | Label | What it is |
|---|---|---|
| 0 | 何もなし | nothing |
| 1 | 速うなんで! | speed |
| 2 | ミサイルや! | missile |
| 3 | 上付ダブル? | double |
| 4 | 多い日も安心 | laser |
| 5 | 分身の術や! | option |
| 6 | 何〜やそれ! | “?” |
| 7 | バ〜リアッ! | barrier |

Labels 8 to 15 belong to the eight timed effects (`0xE436`): 前向レーザ!, 菊一文字や!, 時間よ止まれ, 上向レーザ!, いたずらドリル, タテワープ!, ヨコワープ! and 下付ダブル?.

## Everyone's weapons

Each GIF is 4 seconds with that box just taken; the earlier ones stay on.

### Tako

<div class="galeria">
<figure><img src="imagenes/arma_0_misil.gif" alt="missile"><figcaption>missile</figcaption></figure>
<figure><img src="imagenes/arma_0_doble.gif" alt="double"><figcaption>double</figcaption></figure>
<figure><img src="imagenes/arma_0_laser.gif" alt="laser"><figcaption>laser</figcaption></figure>
<figure><img src="imagenes/arma_0_opcion.gif" alt="options"><figcaption>options</figcaption></figure>
<figure><img src="imagenes/arma_0_barrera.gif" alt="barrier"><figcaption>barrier</figcaption></figure>
<figure><img src="imagenes/arma_0_interrogacion.gif" alt="“?”"><figcaption>“?”</figcaption></figure>
</div>

### Penguin

<div class="galeria">
<figure><img src="imagenes/arma_1_misil.gif" alt="missile"><figcaption>missile</figcaption></figure>
<figure><img src="imagenes/arma_1_doble.gif" alt="double"><figcaption>double</figcaption></figure>
<figure><img src="imagenes/arma_1_laser.gif" alt="laser"><figcaption>laser</figcaption></figure>
<figure><img src="imagenes/arma_1_opcion.gif" alt="options"><figcaption>options</figcaption></figure>
<figure><img src="imagenes/arma_1_barrera.gif" alt="barrier"><figcaption>barrier</figcaption></figure>
<figure><img src="imagenes/arma_1_interrogacion.gif" alt="“?”"><figcaption>“?”</figcaption></figure>
</div>

### Goemon

<div class="galeria">
<figure><img src="imagenes/arma_2_misil.gif" alt="missile"><figcaption>missile</figcaption></figure>
<figure><img src="imagenes/arma_2_doble.gif" alt="double"><figcaption>double</figcaption></figure>
<figure><img src="imagenes/arma_2_laser.gif" alt="laser"><figcaption>laser</figcaption></figure>
<figure><img src="imagenes/arma_2_opcion.gif" alt="options"><figcaption>options</figcaption></figure>
<figure><img src="imagenes/arma_2_barrera.gif" alt="barrier"><figcaption>barrier</figcaption></figure>
<figure><img src="imagenes/arma_2_interrogacion.gif" alt="“?”"><figcaption>“?”</figcaption></figure>
</div>

### Popolon

<div class="galeria">
<figure><img src="imagenes/arma_3_misil.gif" alt="missile"><figcaption>missile</figcaption></figure>
<figure><img src="imagenes/arma_3_doble.gif" alt="double"><figcaption>double</figcaption></figure>
<figure><img src="imagenes/arma_3_laser.gif" alt="laser"><figcaption>laser</figcaption></figure>
<figure><img src="imagenes/arma_3_opcion.gif" alt="options"><figcaption>options</figcaption></figure>
<figure><img src="imagenes/arma_3_barrera.gif" alt="barrier"><figcaption>barrier</figcaption></figure>
<figure><img src="imagenes/arma_3_interrogacion.gif" alt="“?”"><figcaption>“?”</figcaption></figure>
</div>

### Vic Viper

<div class="galeria">
<figure><img src="imagenes/arma_4_misil.gif" alt="missile"><figcaption>missile</figcaption></figure>
<figure><img src="imagenes/arma_4_doble.gif" alt="double"><figcaption>double</figcaption></figure>
<figure><img src="imagenes/arma_4_laser.gif" alt="laser"><figcaption>laser</figcaption></figure>
<figure><img src="imagenes/arma_4_opcion.gif" alt="options"><figcaption>options</figcaption></figure>
<figure><img src="imagenes/arma_4_barrera.gif" alt="barrier"><figcaption>barrier</figcaption></figure>
<figure><img src="imagenes/arma_4_interrogacion.gif" alt="“?”"><figcaption>“?”</figcaption></figure>
</div>
