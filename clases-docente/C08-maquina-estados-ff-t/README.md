# C08 · La misma máquina de estados con flip-flops T

| Archivo | Qué es |
|---------|--------|
| `FFT.vhd` | Flip-flop T, activo en **flanco de bajada**, sin reset |
| `principal.vhd` | Máquina de estados con 2 flip-flops T |
| `principal_tb.vhd` | Testbench |

## Qué hace

Es la misma máquina de la [clase 6](../C06-maquina-estados-ff-d): 4 estados, avanza con `X = 01`, retrocede con `X = 10` y se queda quieta con `00` o `11`. La salida es `A & B`.

## Cómo está hecha aquí

Un flip-flop T invierte su salida cuando `T = 1` y la mantiene cuando `T = 0`. Por eso solo hay que decidir **si cada bit cambia o no**:

- **`TA`** vale 1 en las 8 combinaciones en que `X = 01` o `X = 10`, sin importar el estado. En otras palabras, **`TA = X1 xor X0`**: el bit A cambia cada vez que la máquina se mueve.
- **`TB`** vale 1 en 4 casos: cuando `A = 0` y `X = 10`, o cuando `A = 1` y `X = 01`.

## Por qué

Es la tercera forma de implementar la misma máquina, después del D y el JK. Con el T las ecuaciones son las más fáciles de leer, porque cada una responde una sola pregunta: ¿este bit cambia?

## Detalle

Este `FFT` cambia en **flanco de bajada**, a diferencia de los flip-flops D y JK de las clases 6 y 7, que cambian en flanco de subida. El comportamiento es el mismo, pero los cambios aparecen medio ciclo de reloj antes o después en la simulación.
