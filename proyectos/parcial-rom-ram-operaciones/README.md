# Parcial: operaciones con ROM, RAM y máquina de estados

Sistema que lee **16 parejas de números** de una ROM y una **operación** para cada pareja de otra ROM. Hace la operación, guarda los 16 resultados en una **RAM** y después los muestra, primero en binario en los LEDs verdes y luego en decimal en los displays. Todo lo controla una máquina de estados que avanza **un paso por segundo**.

```
 ROM_datos (32 × 4) ──► MEF ──► unidad_operaciones ──► MEF ──► RAM (16 × 8)
 ROM_operaciones (16 × 2) ─┘                                      │
                                                                  ├─► LEDG  (resultados en binario)
 LEDR ◄── operandos (mientras calcula)                            └─► HEX3–HEX0 (resultados en decimal)
```

## Qué se ve en la tarjeta

1. **Cálculo (unos 2 min 24 s):** para cada pareja, `LEDR7`–`LEDR4` muestran el primer número y `LEDR3`–`LEDR0` el segundo. Cada pareja tarda 9 s porque pasa por 9 estados a 1 Hz.
2. **Resultados en binario (16 s):** los LEDs rojos se apagan y `LEDG7`–`LEDG0` muestran un resultado por segundo.
3. **Resultados en decimal (16 s):** `HEX2`–`HEX0` muestran cada resultado sin ceros a la izquierda, y `HEX3` muestra `−` si es negativo.
4. Vuelve a empezar.

## Las operaciones

`ROM_operaciones` le asigna a cada pareja un código de 2 bits. Se repite el patrón suma, resta, multiplicación, comparación:

| Código | Operación | Cómo queda el resultado de 8 bits |
|:------:|-----------|-----------------------------------|
| `11` | A + B | `000` & suma de 5 bits |
| `10` | A − B | signo & `000` & magnitud de 4 bits |
| `01` | A × B | producto de 8 bits |
| `00` | Comparar A y B | `00000` & mayor & igual & menor. En los displays sale **4** (A > B), **2** (A = B) o **1** (A < B) |

`unidad_operaciones` calcula las cuatro al mismo tiempo, con un sumador, un restador, un multiplicador y un comparador hechos con semisumadores, sumadores completos y compuertas. Después escoge una con `with … select`.

## La máquina de estados (`MEF.vhd`)

| Estado | Qué hace |
|:------:|----------|
| P0 / P1 | Lee el número de la posición par de `ROM_datos` y lo guarda (A) |
| P2 / P3 | Lee el número de la posición impar y lo guarda (B). Lleva la pareja a los LEDs rojos |
| P4 / P5 | Lee la operación de `ROM_operaciones` y la guarda |
| P6 | Guarda el resultado de `unidad_operaciones` |
| P7 | Escribe el resultado en la RAM (`WR = 0`) |
| P8 | Pasa a la siguiente pareja. Después de 16 parejas va a P9 |
| P9 | Recorre la RAM y muestra los resultados en `LEDG` |
| P10 | Recorre la RAM y muestra los resultados en los displays. Al terminar vuelve a P0 |

Cada lectura tiene un estado para "leer" y otro para "guardar", para darle tiempo a la memoria de entregar el dato. La MEF funciona con el reloj de 1 Hz del divisor y la RAM con los 50 MHz, así que la RAM responde casi de inmediato a cada cambio de dirección.

## Archivos

| Archivo | Qué hace |
|---------|----------|
| `principal.vhd` | Entidad superior: conecta todo a los LEDs, los displays y el reloj |
| `divisor_reloj.vhd` | Reloj de 1 Hz a partir de 50 MHz (cambia de nivel cada 25 000 000 ciclos) |
| `MEF.vhd` | Unidad de control, estados P0–P10 |
| `ROM_datos.vhd` | 32 números de 4 bits (16 parejas) |
| `ROM_operaciones.vhd` | 16 códigos de operación |
| `RAM.vhd` | 16 × 8 para guardar los resultados |
| `unidad_operaciones.vhd` | Hace las 4 operaciones y escoge una |
| `semisumador.vhd`, `sumador_completo.vhd` | Bloques básicos de suma |
| `sumador_4bit.vhd` | A + B (resultado de 5 bits) |
| `restador_4bit.vhd` | A − B en complemento a 2, con salida de magnitud y signo |
| `multiplicador_4x4.vhd` | Productos parciales con AND, sumados con `sumador_5bit`, `sumador_6bit` y `sumador_7bit` |
| `sumador_5bit.vhd` … `sumador_7bit.vhd` | Sumadores que usa el multiplicador |
| `comparador_1bit.vhd`, `comparador_4bit.vhd` | Comparador de magnitud armado con comparadores de 1 bit |
| `salida_ledr.vhd`, `salida_ledg.vhd` | Encienden o apagan los LEDs según la fase |
| `salida_displays.vhd` | Separa magnitud y signo, quita los ceros a la izquierda y maneja `HEX3` (signo) |
| `binario_a_bcd.vhd` | 8 bits a centenas, decenas y unidades (restas condicionales dentro de un `process`) |
| `bcd_a_7seg.vhd` | Una cifra a 7 segmentos |
| `principal_tb.vhd` | Testbench: conecta los bloques sin el divisor y usa dos relojes (uno rápido para la RAM y uno "lento" para la MEF) para no esperar segundos reales |
| `principal.qpf`, `principal.qsf` | Proyecto de Quartus con las asignaciones de pines |

## Verificación

Se simuló el sistema completo con un divisor rápido. Los 16 resultados que aparecen en los displays coinciden con los que se calculan a mano a partir de las ROM:

`20, −2, 49, 4, 14, −3, 225, 2, 11, 0, 13, 1, 11, −3, 63, 4`

## Observación

Los comentarios de `ROM_datos.vhd` (`-- 7 posicion par`, `-- 5 posicion impar`…) **no coinciden con los valores** que tiene cada posición. Por ejemplo, la posición 0 vale `1000` = 8, no 7. Parece que los datos se cambiaron y los comentarios quedaron de una versión anterior. Lo que cuenta es el valor binario.
