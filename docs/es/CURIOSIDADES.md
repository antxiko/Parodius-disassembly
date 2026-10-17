# Curiosidades

## Las palabras de la pausa

En pausa (F1) se puede teclear una palabra y RETURN (`p08:9BE8`, tabla `p08:9C64`). Solo vale una por partida (`0xE26D`):

- KONAMI, BUTAKO, TAKO18TH y PARO: la campana (el objeto que cambia al dispararle, `0xE9E0`) sale siempre con el valor 8, 7, 6 o 2;
- ZENBU («todo»): la barrera, velocidad, misil, láser y opción de golpe (`p00:544F`);
- KATAI («duro»): una barrera que aguanta 20 golpes (`0xE26F`).

## Tres fases secretas

En las fases 1, 4 y 5 hay un sitio (tabla `p08:9DEB`: un scroll y una altura) por el que, si pasa el personaje, el juego lo lleva a la fase 7, 8 o 9 (`p08:9D77`), con su propia música. Cada una, una vez por partida (`0xE270`). Después sigue en la 2, la 5 o la 6.

## «Este año también, cuenten con Konami»

La fase 8 escribe 今年もコナミをよろしく con las bolas rojas del mapa ([Las fases](LAS-FASES.html)).

## Las explosiones gritan

Cada fase tiene su grito en kana para los enemigos que estallan: ほんげー, どしぇー, やめてー o ひでぶ! ([Los enemigos](LOS-ENEMIGOS.html)).

## La partida en el Game Master 2

Al arrancar, Parodius busca en las cuatro ranuras un cartucho con «YZ» en 0x4010 (`p00:5620`): el *Game Master 2*. Si está, en pausa la tecla S graba la partida en su SRAM (`p00:5532`) y la L la carga y repinta la fase (`p00:555E`), en un fichero que se llama PARO (`p00:560F`; órdenes 0x0A y 0x0B de su `p04:8000`).

Medido en openMSX con la SRAM sin formatear: sale SAVE COMPLETED aunque no se ha grabado nada (Parodius solo mira el acarreo, y el *Game Master 2* avisa del error en A, `p04:8077`), y luego LOAD FAILED.

## El escenario parpadea

En la fase 4, entre los scrolls 0x130 y 0x16F, un cuadro de cada 32 se vuelca sin los caracteres 0x53-0x95 (`p01:664A`).

## Los sueños que Tako no toca

El final no es una victoria: Tako ve que los sueños de los terrícolas son poder y dinero, piensa en reprogramarlos y al final los deja ([Las secuencias](LAS-SECUENCIAS.html)).

## Lo que queda abierto

- Qué es el «jefe 2» de la fase 1: una espera de 600 cuadros sin gráficos antes del pingüino (`p02:8793`).
- El suceso que la fase 4 espera antes de las cocineras (`0xE3E8`, `p01:70D8`): en las partidas grabadas no acabó solo.
- La grabación en el *Game Master 2* con la SRAM formateada: sin probar.
- Qué cambia cada valor de la campana, y si cada uno es uno de los ocho efectos con reloj.
- Si las opciones del título cambian la dificultad.
