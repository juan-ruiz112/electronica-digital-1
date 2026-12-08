# Generador de secuencias de LEDs (ROM → MEF → RAM → LEDs)

Muestra en los LEDs una de dos animaciones guardadas en memoria. Una **máquina de estados** copia la animación elegida de una **ROM** a una **RAM** y luego recorre la RAM para mostrarla.

```
           ┌─────────┐
           │  ROM_A  │──┐
           └─────────┘  │    ┌─────────────┐     ┌─────────┐
                        ├──► │ MEF (unidad │ ──► │   RAM   │ ──► LEDR7–LEDR0
           ┌─────────┐  │    │ de control) │     │ 16 × 8  │
           │  ROM_B  │──┘    └─────────────┘     └─────────┘
           └─────────┘              ▲
                                    │ pulso cada 0,25 s
                               ┌─────────┐
                               │ divisor │
                               └─────────┘
```

## Cómo se usa en la tarjeta

| Elemento | Función |
|----------|---------|
| `SW0` (`select_i`) | `0` = rutina A (verde), `1` = rutina B (amarilla) |
| `SW1` (`enable_i`) | Habilita el circuito (debe estar en `1`) |
| `LEDR7`–`LEDR0` | Animación |
| Reloj de 50 MHz | `clk_i` |

## Las dos rutinas

Las dos ROM son de 32 × 8 y están organizadas como la figura de la guía: en cada fila de 4 posiciones, las 2 primeras son de la rutina verde y las 2 últimas de la amarilla. La MEF solo lee las posiciones de la rutina elegida: A usa 0, 1, 4, 5, 8, 9…; B usa 2, 3, 6, 7, 10, 11…

- **Rutina A:** un LED recorre de derecha a izquierda (`01 02 04 … 80`), luego **dos** LEDs regresan (`C0 60 30 … 03`) y termina con `81`.
- **Rutina B:** una barra se llena (`01 03 07 … FF`) y luego se vacía por la derecha (`FE FC … 80 00`).

Cada paso dura 0,25 s.

## La máquina de estados (`MEF.vhd`)

| Estado | Qué hace |
|:------:|----------|
| P0 | Pone la dirección en la ROM |
| P1 | Guarda el dato de la ROM elegida (la ROM entrega el dato un flanco después) |
| P2 | Escribe ese dato en la RAM (`WR = 0`) |
| P3 | Avanza: +1 en la RAM y en la ROM +1 o +3 (para saltarse las posiciones de la otra rutina). Después de 16 datos pasa a P4 |
| P4 | Recorre la RAM con cada pulso del divisor y la muestra en los LEDs. Si cambia `SW0`, vuelve a P0 y copia la otra rutina |

**Por qué hay estados separados para "leer" y "guardar":** la ROM y la RAM son **síncronas**, así que el dato aparece un flanco de reloj después de poner la dirección. Si se leyera y guardara en el mismo estado, se guardaría el dato de la dirección anterior.

La MEF trabaja con los 50 MHz. El divisor solo da un **pulso de un ciclo** cada 12 500 000 ciclos para avanzar la animación. Así la copia de ROM a RAM es instantánea y solo la visualización va lenta.

## Archivos

| Archivo | Qué hace |
|---------|----------|
| `principal.vhd` | Entidad superior: conecta divisor, ROMs, MEF y RAM |
| `MEF.vhd` | Unidad de control (estados P0–P4), con tipo enumerado |
| `ROM_A.vhd`, `ROM_B.vhd` | Memorias de solo lectura de 32 × 8 con las dos rutinas |
| `RAM.vhd` | Memoria de 16 × 8. Con `WR = 1` lee y con `WR = 0` escribe |
| `divisor.vhd` | Pulso de un ciclo cada 0,25 s (50 MHz / 12 500 000) |
| `principal_tb.vhd` | Testbench: muestra la rutina A y a los 400 ns cambia a la B |
| `principal.qpf`, `principal.qsf` | Proyecto de Quartus con las asignaciones de pines |

## Notas

- **Para simular**, cambia `N` en `divisor.vhd` a un valor pequeño, por ejemplo 4. Con 12 500 000 los LEDs no alcanzan a cambiar en la simulación. Así se comprobaron las dos rutinas.
- En `RAM.vhd`, el atributo `ramstyle = "logic"` hace que Quartus arme la RAM con registros y no con los bloques de memoria internos del FPGA (`altsyncram`).
- Hubo una versión anterior en la que la velocidad se pasaba como `generic` (`N_g`). Esta versión usa una constante.
