# C03 · Multiplexor 4 a 1, descrito de cuatro formas

| Archivo | Qué es | Estilo de VHDL |
|---------|--------|----------------|
| `mux2x1.vhd` | Multiplexor 2 a 1 | `when … else` |
| `mux4x1_A.vhd` | Multiplexor 4 a 1 | Ecuación booleana (`and`/`or`/`not`) |
| `mux4x1_B.vhd` | Multiplexor 4 a 1 | `when … else` |
| `mux4x1_C.vhd` | Multiplexor 4 a 1 | `process` con `if … elsif` |
| `mux4x1_D.vhd` | Multiplexor 4 a 1 | Estructural: tres `mux2x1` conectados |
| `principal.vhd` | Entidad superior | Pone los cuatro multiplexores en paralelo |

## Qué hace

Un multiplexor 4 a 1 deja pasar a la salida una de sus 4 entradas de datos (`EN_i`), según el selector de 2 bits (`S_i`):

| `S_i` | Salida |
|:-----:|:------:|
| `00` | `EN_i(3)` |
| `01` | `EN_i(2)` |
| `10` | `EN_i(1)` |
| `11` | `EN_i(0)` |

`principal` conecta las **mismas entradas** a los cuatro multiplexores y saca cada resultado por una salida distinta (`x1_o` a `x4_o`). Si todo está bien, las cuatro salidas son siempre iguales.

## Por qué

El objetivo no es el multiplexor en sí, sino comparar las formas de describir un circuito en VHDL:

- **A, ecuación:** se escribe la función lógica tal cual, como en la clase 2.
- **B, `when … else`:** asignación concurrente condicional, la más cercana a una tabla de verdad.
- **C, `process`:** descripción secuencial con `if`. Es el estilo que después se usa para los circuitos con reloj.
- **D, estructural:** se arma el bloque grande uniendo bloques pequeños (`component` + `port map`). Dos `mux2x1` escogen dentro de cada pareja de entradas con `S_i(0)` y un tercero escoge entre los dos resultados con `S_i(1)`.

Las cuatro versiones producen el mismo circuito, y se comprobó por simulación que son iguales en las 64 combinaciones de entrada.

## Detalle técnico

En `mux4x1_D.vhd` se escribe `EN_i => cable1 & cable2` dentro del `port map`. Poner una expresión ahí es una característica de **VHDL-2008**. Si tu versión de Quartus marca error, actívala en `Assignments > Settings > VHDL Input` o usa una señal intermedia.
