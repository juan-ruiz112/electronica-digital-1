# C07 · La misma máquina de estados con flip-flops JK

| Archivo | Qué es |
|---------|--------|
| `FFJK.vhd` | Flip-flop JK, activo en flanco de subida |
| `principal.vhd` | Máquina de estados con 2 flip-flops JK (en el original se llamaba `pincipal.vhd`) |
| `principal_tb.vhd` | Testbench |

## Qué hace

Es exactamente la misma máquina de la [clase 6](../C06-maquina-estados-ff-d): 4 estados, avanza con `X = 01`, retrocede con `X = 10` y se queda quieta con `00` o `11`. La salida `salida_o` es `A & B`.

## Cómo está hecha aquí

El flip-flop JK funciona así: `00` mantiene, `01` pone en 0, `10` pone en 1 y `11` invierte. Las entradas J y K de cada flip-flop salen de la **tabla de excitación del JK**:

| Transición de Q | J | K |
|:---------------:|:-:|:-:|
| 0 → 0 | 0 | X |
| 0 → 1 | 1 | X |
| 1 → 0 | X | 1 |
| 1 → 1 | X | 0 |

En el código solo aparecen los casos en que J o K **tienen que** ser 1. Los "no importa" (X) se dejan en 0 con el `else '0'`.

- `JA` y `KA` se activan con `X = 01` o `X = 10`, uno cuando `A = 0` y el otro cuando `A = 1`. Es decir, **`A` cambia cada vez que la máquina se mueve**.
- `JB` y `KB` solo valen 1 en dos casos cada uno.

## Por qué

Al compararla con la versión de flip-flops D se ve la ventaja del JK. Aunque ahora hay cuatro ecuaciones (JA, KA, JB y KB) en vez de dos, cada una tiene **menos unos** (4 o 2, contra 8 en `FA` y `FB`). Además, los "no importa" sirven para hacer grupos más grandes en el mapa de Karnaugh. Hecho a mano, eso se traduce en expresiones más cortas y menos compuertas.
