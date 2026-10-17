# Las fases

**Seis fases** seguidas y **tres secretas**. Al acabar la 6 sale el final y la partida vuelve a la 1, más difícil.

Los mapas están **dibujados desde los bytes de la ROM**, columna a columna como los escribe el cartucho, y cotejados con la memoria de openMSX en cada tramo. Los clips son la VRAM de cada cuadro de una partida en openMSX.

## El orden

1 → 2 → 3 → 4 → 5 → 6 → final, y otra vez desde la 1. La dificultad sube con cada fase y con cada vuelta (`0xE267`).

Las fases 7, 8 y 9 solo se ven pasando por un sitio concreto de las fases 1, 4 y 5 (ver [Curiosidades](CURIOSIDADES.html)). De la 7 se sigue en la 2; de la 8, en la 5; de la 9, en la 6.

## Cómo se dibuja un mapa

El mapa de cada fase es una lista de columnas de bloques de 4 x 4 caracteres (`p00:522A`; mapas en `0x7FFE` + 2 x fase, bloques en `0x92A0`). Cada vez que la pantalla avanza un carácter, el cartucho corre una columna el escenario de la RAM (`0xED00`, 22 filas) y escribe la nueva por la derecha; fuera del recorrido solo pone una estrella por columna (`p00:52AF`). Los enemigos de caracteres, las campanas y los disparos se pintan encima, en ese mismo escenario.

En las fases 1 y 6 algunos caracteres cambian a mitad de camino, y en las 4, 5 y 6 hay caracteres animados: el mapa los pinta como están al entrar cada columna.

## Fase 1

Nubes de hielo y una gran cabeza de piedra tumbada.

![El mapa de la fase 1](../imagenes/mapa_fase1.png)

![La fase 1 en marcha](../imagenes/clip_fase1.gif)

*Unos segundos de la fase 1.*

## Fase 2

Islas de roca con hierba, flotando.

![El mapa de la fase 2](../imagenes/mapa_fase2.png)

![La fase 2 en marcha](../imagenes/clip_fase2.gif)

*Unos segundos de la fase 2.*

## Fase 3

Una cueva de roca con flores. Al final, los caracteres del techo y del suelo caen columna a columna (`p09:BC00`).

![El mapa de la fase 3](../imagenes/mapa_fase3.png)

![La fase 3 en marcha](../imagenes/clip_fase3.gif)

*Unos segundos de la fase 3.*

## Fase 4

Tartas con velas y fresas, y columnas en espiral. Entre los scrolls 0x130 y 0x16F el escenario parpadea: uno de cada 32 cuadros se vuelca sin sus caracteres (`p01:664A`).

![El mapa de la fase 4](../imagenes/mapa_fase4.png)

![La fase 4 en marcha](../imagenes/clip_fase4.gif)

*Unos segundos de la fase 4.*

## Fase 5

Roca roja con calaveras, plantas y gotas de lava; las estatuas son enemigos de caracteres.

![El mapa de la fase 5](../imagenes/mapa_fase5.png)

![La fase 5 en marcha](../imagenes/clip_fase5.gif)

*Unos segundos de la fase 5.*

## Fase 6

Una fortaleza de máquinas con pistones, entre roca.

![El mapa de la fase 6](../imagenes/mapa_fase6.png)

![La fase 6 en marcha](../imagenes/clip_fase6.gif)

*Unos segundos de la fase 6.*

## Fase 7

Secreta: roca gris y bolas rojas que se rompen a tiros. Se llega desde la fase 1 y se sigue en la 2.

![El mapa de la fase 7](../imagenes/mapa_fase7.png)

![La fase 7 en marcha](../imagenes/clip_fase7.gif)

*Unos segundos de la fase 7.*

## Fase 8

Secreta, como la 7. Con las bolas escribe un mensaje: 今年もコナミをよろしく («este año también, cuenten con Konami»). Se llega desde la 4 y se sigue en la 5.

![El mapa de la fase 8](../imagenes/mapa_fase8.png)

![La fase 8 en marcha](../imagenes/clip_fase8.gif)

*Unos segundos de la fase 8.*

## Fase 9

Secreta, como la 7. Se llega desde la 5 y se sigue en la 6.

![El mapa de la fase 9](../imagenes/mapa_fase9.png)

![La fase 9 en marcha](../imagenes/clip_fase9.gif)

*Unos segundos de la fase 9.*

## La música de cada fase

La elige el scroll (`p00:4185`, lista `0x41B6`): una pieza al empezar, el tema de la fase, otra antes del jefe (menos en la 5) y la del jefe. Las tres secretas comparten tema. Todas, en [La música](LA-MUSICA.html).
