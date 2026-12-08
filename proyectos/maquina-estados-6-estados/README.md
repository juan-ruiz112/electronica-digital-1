# Máquina de estados de 6 estados (D, JK, T y VHDL)

Ejercicio de diseño de máquinas de estados: la **misma máquina** implementada cuatro veces, como se hizo en las [clases 6 a 10](../../clases-docente/C06-maquina-estados-ff-d), pero con una máquina más grande. Está pensado para simular; los proyectos no tienen pines asignados.

| Carpeta | Implementación |
|---------|----------------|
| [`ff-d/`](ff-d) | 3 flip-flops **D**: ecuaciones del siguiente estado |
| [`ff-jk/`](ff-jk) | 3 flip-flops **JK**: ecuaciones de J y K |
| [`ff-t/`](ff-t) | 3 flip-flops **T**: ecuaciones de T (este FF cambia en flanco de bajada) |
| [`vhdl/`](vhdl) | Descripción comportamental con `process`; Quartus arma los flip-flops |

Cada carpeta trae `principal.vhd` (la máquina), `principal_tb.vhd` (testbench) y, en las de flip-flops, el componente `FFD.vhd`, `FFJK.vhd` o `FFT.vhd`.

## La máquina

**Entradas:** `X_i(1)` = A y `X_i(0)` = B, más un reset síncrono `rst_i`, que lleva a INICIO en el siguiente flanco.

| Estado | Nombre | Código (Q2 Q1 Q0) | AB=00 | AB=01 | AB=10 | AB=11 |
|:------:|--------|:-----------------:|:-----:|:-----:|:-----:|:-----:|
| S1 | INICIO | `010` | S1 | S1 | S2 | S6 |
| S2 | PREPARADO | `111` | S2 | S1 | S3 | S6 |
| S3 | PROCESANDO | `000` | S3 | S2 | S5 | S6 |
| S4 | ESPERA | `100` | S1 | S4 | S5 | S6 |
| S5 | COMPLETADO | `011` | S1 | S5 | S2 | S6 |
| S6 | ERROR | `110` | S1 | S6 | S1 | S1 |

- Los códigos `001` y `101` no se usan. En las ecuaciones se mandan a S1, así que si la máquina llegara a caer en alguno (por ruido, por ejemplo), se recupera sola.
- La salida es el código del estado: `Q2_o Q1_o Q0_o` en las versiones con flip-flops y `salida_o` en la versión VHDL.

## Cómo se diseñó cada versión

1. **Flip-flop D:** `D = Q⁺`, así que las ecuaciones son directamente la tabla de transiciones. Hay una ecuación por bit, con la entrada `Q2 Q1 Q0 A B` (5 bits) y el reset con prioridad.
2. **Flip-flop JK:** de la tabla de transiciones sale la tabla de excitación del JK (`0→1`: J=1, `1→0`: K=1; los demás casos dan igual). Quedan seis ecuaciones (J y K por bit), más cortas gracias a los "no importa".
3. **Flip-flop T:** `T = 1` cuando el bit tiene que cambiar. Para el reset, los T se calculan de modo que cualquier estado vaya a `010`: `T2 = Q2`, `T1 = not Q1`, `T0 = Q0`.
4. **VHDL comportamental:** el estado se guarda en un vector y un `if … elsif` copia la tabla. Los códigos de los estados se declaran como constantes (`S1 = "010"`, …), así que el código se lee igual que el diagrama.

## Verificación

Se simularon las cuatro versiones contra la tabla de transiciones, con 3000 pasos de entradas aleatorias después del reset, y las cuatro siguieron la tabla sin errores.

## Observación: S4 (ESPERA) no se puede alcanzar

Según la tabla, **ninguna transición llega a S4** desde otro estado; S4 solo se mantiene en S4. Así que, después del reset, la máquina nunca pasa por ESPERA. Los testbench también lo indican. Si la especificación original quería que S4 fuera alcanzable, falta alguna flecha en el diagrama.
