# Los jefes

Los jefes están **montados con sus piezas de la ROM** (tabla `p09:B362`) en las posiciones que tienen en la memoria durante la pelea, como los monta `p01:60B1`; cada pieza es un rectángulo de caracteres. Los GIF son varios momentos de la pelea, con las piezas cotejadas con el escenario de la RAM. El cartucho no les da nombre.

## Fase 1: un pingüino gigante (el jefe 1)

Antes, al llegar al final del recorrido, hay una espera de 600 cuadros (el «jefe 2», que no carga gráficos: `p00:446B`, `p02:8793`); luego el final se alarga y sale el pingüino.

![El jefe de la fase 1](../imagenes/jefe_1.png)

![El jefe de la fase 1 moviéndose](../imagenes/jefe_1.gif)

## Fase 2: un acorazado (el jefe 3)

![El jefe de la fase 2](../imagenes/jefe_3.png)

![El jefe de la fase 2 moviéndose](../imagenes/jefe_3.gif)

## Fase 3: un teru-teru bozu colgado (el jefe 4)

Tiene su propia música (0x2D, `p03:B7B8`).

![El jefe de la fase 3](../imagenes/jefe_4.png)

![El jefe de la fase 3 moviéndose](../imagenes/jefe_4.gif)

## Fase 4: dos cocineras (el jefe 5)

Es el único jefe con dos fichas (`0xE980` y `0xE9A0`). Antes de que salgan, el juego espera a que acabe un suceso de la fase (`0xE3E8`, `p01:70D8`).

![El jefe de la fase 4](../imagenes/jefe_5.png)

![El jefe de la fase 4 moviéndose](../imagenes/jefe_5.gif)

## Fase 5: un globo con un ojo (el jefe 6)

![El jefe de la fase 5](../imagenes/jefe_6.png)

![El jefe de la fase 5 moviéndose](../imagenes/jefe_6.gif)

## Fase 6: un cerdo (el jefe 7)

![El jefe de la fase 6](../imagenes/jefe_7.png)

![El jefe de la fase 6 moviéndose](../imagenes/jefe_7.gif)

En las partidas grabadas, las fases secretas acaban sin jefe.
