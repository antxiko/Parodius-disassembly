# The stages

**Six stages** in a row and **three secret ones**. After stage 6 comes the ending, and the game starts again from stage 1, harder.

The maps are **drawn from the bytes of the ROM**, column by column as the cartridge writes them, and checked against openMSX's memory along the way. The clips are the VRAM of every frame of a game in openMSX.

## The order

1 → 2 → 3 → 4 → 5 → 6 → ending, and again from 1. The difficulty rises with each stage and with each loop (`0xE267`).

Stages 7, 8 and 9 are only reached by going through a particular spot of stages 1, 4 and 5 (see [Curiosities](CURIOSITIES.html)). After 7 comes stage 2; after 8, stage 5; after 9, stage 6.

## How a map is drawn

Each stage map is a list of columns of 4 x 4 character blocks (`p00:522A`; maps at `0x7FFE` + 2 x stage, blocks at `0x92A0`). Every time the screen moves one character, the cartridge shifts the scenery in RAM (`0xED00`, 22 rows) one column and writes the new one on the right; outside the route it only puts one star per column (`p00:52AF`). Character enemies, bells and shots are painted on top, in that same scenery.

In stages 1 and 6 some characters change halfway, and stages 4, 5 and 6 have animated characters: the map shows them as they are when each column comes in.

## Stage 1

Ice clouds and a huge stone head lying on its side.

![The map of stage 1](imagenes/mapa_fase1.png)

![Stage 1 running](imagenes/clip_fase1.gif)

*A few seconds of stage 1.*

## Stage 2

Floating rock islands with grass.

![The map of stage 2](imagenes/mapa_fase2.png)

![Stage 2 running](imagenes/clip_fase2.gif)

*A few seconds of stage 2.*

## Stage 3

A rock cave with flowers. At the end, the characters of the ceiling and the floor fall column by column (`p09:BC00`).

![The map of stage 3](imagenes/mapa_fase3.png)

![Stage 3 running](imagenes/clip_fase3.gif)

*A few seconds of stage 3.*

## Stage 4

Cakes with candles and strawberries, and spiral columns. Between scrolls 0x130 and 0x16F the scenery flickers: one frame in 32 is sent without its characters (`p01:664A`).

![The map of stage 4](imagenes/mapa_fase4.png)

![Stage 4 running](imagenes/clip_fase4.gif)

*A few seconds of stage 4.*

## Stage 5

Red rock with skulls, plants and drops of lava; the statues are character enemies.

![The map of stage 5](imagenes/mapa_fase5.png)

![Stage 5 running](imagenes/clip_fase5.gif)

*A few seconds of stage 5.*

## Stage 6

A fortress of machines with pistons, among rock.

![The map of stage 6](imagenes/mapa_fase6.png)

![Stage 6 running](imagenes/clip_fase6.gif)

*A few seconds of stage 6.*

## Stage 7

Secret: grey rock and red balls that break when shot. Reached from stage 1; the game then goes on in stage 2.

![The map of stage 7](imagenes/mapa_fase7.png)

![Stage 7 running](imagenes/clip_fase7.gif)

*A few seconds of stage 7.*

## Stage 8

Secret, like 7. Its balls spell a message: 今年もコナミをよろしく (“this year too, count on Konami”). Reached from stage 4; then stage 5.

![The map of stage 8](imagenes/mapa_fase8.png)

![Stage 8 running](imagenes/clip_fase8.gif)

*A few seconds of stage 8.*

## Stage 9

Secret, like 7. Reached from stage 5; then stage 6.

![The map of stage 9](imagenes/mapa_fase9.png)

![Stage 9 running](imagenes/clip_fase9.gif)

*A few seconds of stage 9.*

## The music of each stage

The scroll picks it (`p00:4185`, list `0x41B6`): one tune at the start, the stage theme, another one before the boss (except in stage 5) and the boss tune. The three secret stages share a theme. All of them, in [The music](THE-MUSIC.html).
