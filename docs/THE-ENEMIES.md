# The enemies

The enemies of each stage, collected from their records in memory during a game in openMSX and **painted with the graphics of the ROM**: sprites with the pattern and colour of their record (`0xE500`), and character enemies with their entry in the table at `p15:B3ED`, checked against the scenery. They can be seen moving in the clips of [The stages](THE-STAGES.html).

## Stage 1

![The enemies of stage 1](imagenes/enemigos_f1.png)

## Stage 2

![The enemies of stage 2](imagenes/enemigos_f2.png)

## Stage 3

![The enemies of stage 3](imagenes/enemigos_f3.png)

## Stage 4

![The enemies of stage 4](imagenes/enemigos_f4.png)

## Stage 5

![The enemies of stage 5](imagenes/enemigos_f5.png)

## Stage 6

![The enemies of stage 6](imagenes/enemigos_f6.png)

## Stage 7

![The enemies of stage 7](imagenes/enemigos_f7.png)

## Stage 8

![The enemies of stage 8](imagenes/enemigos_f8.png)

## Stage 9

![The enemies of stage 9](imagenes/enemigos_f9.png)

## The explosions shout

When an enemy blows up, a word in kana comes out, letter by letter (record type 15, `p02:91ED`, which steps through patterns 0x30, 0x34, 0x38 and 0x3C). Each stage loads its own:

| Stage | Shout |
|---|---|
| 1 and 6 | ほんげー |
| 2 | どしぇー |
| 3 | やめてー (“stop it!”) |
| 4, 5 and 8 | ひでぶ! |

<div class="galeria">
<figure><img src="imagenes/explosion_f1.png" alt="Stage 1"><figcaption>Stage 1</figcaption></figure>
<figure><img src="imagenes/explosion_f2.png" alt="Stage 2"><figcaption>Stage 2</figcaption></figure>
<figure><img src="imagenes/explosion_f3.png" alt="Stage 3"><figcaption>Stage 3</figcaption></figure>
<figure><img src="imagenes/explosion_f4.png" alt="Stage 4"><figcaption>Stage 4</figcaption></figure>
<figure><img src="imagenes/explosion_f5.png" alt="Stage 5"><figcaption>Stage 5</figcaption></figure>
<figure><img src="imagenes/explosion_f6.png" alt="Stage 6"><figcaption>Stage 6</figcaption></figure>
<figure><img src="imagenes/explosion_f8.png" alt="Stage 8"><figcaption>Stage 8</figcaption></figure>
</div>
