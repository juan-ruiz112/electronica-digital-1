# Códigos de clase (docente)

Estos son los códigos que el **docente de la asignatura** desarrolló en clase durante **Electrónica Digital I (2026-II)**. La autoría es suya. Están copiados tal cual; el único cambio fue renombrar `pincipal.vhd` a `principal.vhd` en la clase 7.

Cada carpeta tiene su propio README, que explica qué hace cada archivo y por qué se hizo de esa forma.

## Índice

| Clase | Tema | Idea principal |
|-------|------|----------------|
| [C01](C01-funcion-logica-esquematico) | Función lógica con esquemático | Primer circuito en Quartus, dibujado con compuertas |
| [C02](C02-funcion-logica-vhdl) | Función lógica en VHDL | Pasar una suma de productos a código |
| [C03](C03-multiplexores) | Multiplexor 4 a 1 | El mismo circuito descrito de 4 formas distintas |
| [C04](C04-sumador-4-bits) | Sumador de 4 bits | Diseño jerárquico: semisumador + sumadores completos |
| [C05](C05-contador-0-a-68) | Contador de 0 a 68 | Contadores asíncronos con flip-flops T y divisor de reloj |
| [C06](C06-maquina-estados-ff-d) | Máquina de estados con FF D | Implementar una máquina de estados a mano |
| [C07](C07-maquina-estados-ff-jk) | La misma máquina con FF JK | Cómo cambian las ecuaciones según el flip-flop |
| [C08](C08-maquina-estados-ff-t) | La misma máquina con FF T | Ecuaciones aún más simples |
| [C09](C09-maquina-estados-process) | La misma máquina con `process` | Describir el diagrama de estados directamente |
| [C10](C10-maquina-estados-tipo-enumerado) | La misma máquina con tipo enumerado | Estados con nombre (`E0`…`E3`) |

### El recorrido del curso

1. **C01–C04, lógica combinacional:** primero con compuertas dibujadas, después con ecuaciones en VHDL, luego con los distintos estilos de VHDL (ecuación, `when … else`, `process`, estructural) y al final uniendo bloques pequeños para armar uno grande.
2. **C05, lógica secuencial:** flip-flops, contadores y un divisor de frecuencia para que el conteo se vea en la tarjeta.
3. **C06–C10, máquinas de estados:** es **la misma máquina implementada cinco veces**. Primero a mano con flip-flops D, JK y T, y después de forma comportamental, dejando que Quartus saque las ecuaciones. Comparando las carpetas se ve qué cambia y qué no.

## Convenciones que usa el docente

- La entidad de nivel superior siempre se llama `principal`.
- Las entradas terminan en `_i` y las salidas en `_o`.
- `principal_tb.vhd` es el *testbench*, es decir, el archivo de simulación. No se sintetiza ni se programa en la tarjeta.

## Cómo usarlos en Quartus II

Estas carpetas tienen solo el código fuente, sin el proyecto de Quartus. Para probar una clase:

1. `File > New Project Wizard`. En *Top-level entity* escribe `principal` y elige el FPGA de la DE1 (Cyclone II `EP2C20F484C7`).
2. Agrega todos los `.vhd` de la carpeta, **menos** `principal_tb.vhd`.
3. Compila y asigna los pines en `Assignments > Pin Planner`. Las asignaciones no vienen incluidas.
4. Para simular, usa `principal_tb.vhd` en ModelSim.

> **Nota:** en los testbench el tiempo está escrito pegado (`after 1ns`). ModelSim lo acepta, pero simuladores más estrictos como GHDL piden un espacio (`after 1 ns`).
