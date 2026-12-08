# C02 · Función lógica en VHDL

| Archivo | Qué es |
|---------|--------|
| `principal.vhd` | Función de 3 variables escrita como suma de productos |

## Qué hace

Implementa la función

```
x = A'B'C' + A'BC + AB'C' + ABC        (mintérminos 0, 3, 4 y 7)
```

con una sola asignación concurrente (`x_o <= ...`), usando `and`, `or` y `not`.

| A | B | C | x |
|:-:|:-:|:-:|:-:|
| 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

## Por qué

Muestra que pasar una tabla de verdad a VHDL es directo: cada fila con salida 1 es un término producto y todos se unen con `or`. Es lo mismo que el esquemático de la [clase 1](../C01-funcion-logica-esquematico), pero escrito con código.

## Observación

En la tabla se ve que `x` vale 1 justo cuando `B = C`, así que la función se simplifica a **`x = B xnor C`** y **no depende de `A`**. Es lo que daría un mapa de Karnaugh. Quartus hace esta simplificación solo al sintetizar, así que el circuito final es igual de pequeño, pero sirve para comprobar que la simplificación a mano está bien.
