# C09 · La misma máquina de estados, descrita con `process`

| Archivo | Qué es |
|---------|--------|
| `principal.vhd` | Máquina de estados descrita de forma comportamental |
| `principal_tb.vhd` | Testbench |

## Qué hace

Es la misma máquina de la [clase 6](../C06-maquina-estados-ff-d): 4 estados, avanza con `X = 01`, retrocede con `X = 10` y se queda quieta con `00` o `11`. La salida tiene los mismos códigos que en las clases anteriores (E0 → `10`, E1 → `01`, E2 → `11`, E3 → `00`).

## Cómo está hecha aquí

Ya no hay flip-flops ni ecuaciones escritas a mano. Hay un solo `process` con reloj:

- El estado se guarda en la señal `estado`, un vector de 2 bits: `"00"` = E0, `"01"` = E1, `"10"` = E2 y `"11"` = E3.
- Un `if … elsif` pregunta en qué estado está. Dentro, se asigna la salida de ese estado y otro `if` decide el siguiente estado según `X_i`.
- El código es casi una copia del diagrama de estados.

## Por qué

Es el paso más importante del curso: **se describe qué hace la máquina, no cómo se construye**. Quartus saca solo las ecuaciones y los flip-flops que en las clases 6 a 8 se hacían a mano. Así se escriben las máquinas de estados en la práctica.

## Detalle

`salida_o` se asigna **dentro** del `process` con reloj, así que la salida también queda guardada en un registro: muestra el código del estado en que estaba la máquina **en el flanco anterior**, es decir, va un ciclo atrasada respecto a `estado`. Se comprobó en simulación. Si se quiere que la salida cambie junto con el estado, se asigna fuera del `process`, por ejemplo con un `with estado select`.
