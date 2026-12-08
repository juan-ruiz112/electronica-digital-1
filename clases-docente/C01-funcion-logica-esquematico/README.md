# C01 · Función lógica con esquemático

| Archivo | Qué es |
|---------|--------|
| `principal.bdf` | Diagrama de bloques de Quartus (*Block Diagram File*) |

## Qué hace

Es un circuito combinacional con tres entradas (`A_i`, `B_i`, `C_i`) y una salida (`x_o`), dibujado con compuertas en el **Block Editor** de Quartus. Usa:

- 6 compuertas **NOT**, que dan las entradas negadas;
- 4 compuertas **AND de 3 entradas**, una por cada término producto;
- 1 compuerta **OR de 4 entradas**, que suma los cuatro términos.

Es la forma gráfica de una función en **suma de productos**.

## Por qué

Es el primer contacto con Quartus. Antes de escribir código se arma el circuito dibujando compuertas, igual que en papel, y se ve el flujo completo: crear el proyecto, dibujar, compilar y programar la tarjeta. En la [clase 2](../C02-funcion-logica-vhdl) se describe una función de este mismo tipo, pero con VHDL.

## Cómo abrirlo

Ábrelo en Quartus con `File > Open`. El `.bdf` también se puede usar como entidad de nivel superior de un proyecto.
