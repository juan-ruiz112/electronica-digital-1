# C06 · Máquina de estados con flip-flops D

| Archivo | Qué es |
|---------|--------|
| `FFD.vhd` | Flip-flop D, activo en flanco de subida |
| `principal.vhd` | Máquina de estados con 2 flip-flops D |
| `principal_tb.vhd` | Testbench que recorre las 4 combinaciones de la entrada |

## La máquina (la misma de las clases 6 a 10)

Tiene **4 estados** (E0 a E3), una entrada de 2 bits `X` y funciona como un **contador de estados hacia arriba o hacia abajo**:

- `X = 01`: avanza, E0 → E1 → E2 → E3 → E0 …
- `X = 10`: retrocede, E0 → E3 → E2 → E1 → E0 …
- `X = 00` o `X = 11`: se queda en el mismo estado.

```
        X=01        X=01        X=01
  ┌─► E0 ──────► E1 ──────► E2 ──────► E3 ─┐
  │   10         01         11         00  │   (debajo: código AB / salida)
  └────────────────── X=01 ────────────────┘
          X=10 recorre el ciclo al revés
```

| Estado | AB (salida) | X=00 | X=01 | X=10 | X=11 |
|:------:|:-----------:|:----:|:----:|:----:|:----:|
| E0 | `10` | E0 | E1 | E3 | E0 |
| E1 | `01` | E1 | E2 | E0 | E1 |
| E2 | `11` | E2 | E3 | E1 | E2 |
| E3 | `00` | E3 | E0 | E2 | E3 |

Es una máquina de **Moore**: la salida (`A_o`, `B_o`) es directamente el código del estado.

## Cómo está hecha aquí

- El estado se guarda en dos flip-flops D (`A` y `B`).
- Las señales `FA` y `FB` son el **siguiente estado**. Se escriben como una tabla de 16 filas con `when … else`, una por cada combinación de `A B X1 X0`. El comentario de cada fila dice a qué estado pertenece.
- No tiene reset: arranca en `AB = 00` (E3), porque los registros del FPGA inician en 0.

## Por qué

En un flip-flop D la entrada es igual al siguiente estado (`Q⁺ = D`). Por eso la **tabla de excitación es la misma tabla de transiciones** y es el caso más fácil para aprender a pasar un diagrama de estados a hardware.

En las clases 7 y 8 se implementa **la misma máquina** con flip-flops JK y T para comparar cómo cambian las ecuaciones. En la 9 y la 10 se describe de forma comportamental. Se comprobó por simulación que las cinco versiones recorren los mismos estados.
