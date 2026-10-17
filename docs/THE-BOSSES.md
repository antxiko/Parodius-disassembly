# The bosses

The bosses are **built from their pieces in the ROM** (table `p09:B362`) at the positions they have in memory during the fight, as `p01:60B1` builds them; each piece is a rectangle of characters. The GIFs are several moments of the fight, with the pieces checked against the scenery in RAM. The cartridge gives them no names.

## Stage 1: a giant penguin (boss 1)

Before it, at the end of the route, there is a 600-frame wait (“boss 2”, which loads no graphics: `p00:446B`, `p02:8793`); then the end moves on and the penguin comes out.

![The boss of stage 1](imagenes/jefe_1.png)

![The boss of stage 1 moving](imagenes/jefe_1.gif)

## Stage 2: a battleship (boss 3)

![The boss of stage 2](imagenes/jefe_3.png)

![The boss of stage 2 moving](imagenes/jefe_3.gif)

## Stage 3: a hanging teru-teru bozu (boss 4)

It has its own tune (0x2D, `p03:B7B8`).

![The boss of stage 3](imagenes/jefe_4.png)

![The boss of stage 3 moving](imagenes/jefe_4.gif)

## Stage 4: two cooks (boss 5)

The only boss with two records (`0xE980` and `0xE9A0`). Before they come out, the game waits for a stage event to end (`0xE3E8`, `p01:70D8`).

![The boss of stage 4](imagenes/jefe_5.png)

![The boss of stage 4 moving](imagenes/jefe_5.gif)

## Stage 5: a balloon with one eye (boss 6)

![The boss of stage 5](imagenes/jefe_6.png)

![The boss of stage 5 moving](imagenes/jefe_6.gif)

## Stage 6: a pig (boss 7)

![The boss of stage 6](imagenes/jefe_7.png)

![The boss of stage 6 moving](imagenes/jefe_7.gif)

In the recorded games, the secret stages end with no boss.
