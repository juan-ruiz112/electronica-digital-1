# C05 · Contador de 0 a 68 con flip-flops T

| Archivo | Qué es |
|---------|--------|
| `clk.vhd` | Divisor de frecuencia: baja el reloj de la tarjeta a algo visible |
| `FFT.vhd` | Flip-flop T con reset asíncrono, activo en **flanco de bajada** |
| `contador_9.vhd` | Contador de unidades, de 0 a 9 (4 flip-flops T) |
| `contador_6.vhd` | Contador de decenas, de 0 a 6 (3 flip-flops T) |
| `principal.vhd` | Une todo en un contador de 0 a 68 |
| `principal_tb.vhd` | Testbench |

## Qué hace

Cuenta de **0 a 68** y vuelve a 0. Saca las unidades (`contador9_o`, 4 bits) y las decenas (`contador6_o`, 3 bits) por separado, listas para mostrarse, por ejemplo, en dos displays.

```
reloj de la tarjeta ─► clk (divisor) ─► contador_9 ──R_o──► contador_6
                                         (unidades)          (decenas)
                     reset general cuando decenas = 6 y unidades = 9
```

### Cómo funciona por dentro

1. **Flip-flop T (`FFT`):** con `T = '1'` invierte su salida en cada flanco de bajada. Tiene un reset `R_i` que lo pone en 0 en cualquier momento, sin esperar al reloj.
2. **Contador asíncrono (*ripple*):** en `contador_9` y `contador_6` el primer flip-flop recibe el reloj y cada uno de los siguientes **usa como reloj la salida del anterior**. Como cambian en flanco de bajada, cada etapa avanza cuando la anterior pasa de 1 a 0, que es justo lo que hace un contador binario ascendente.
3. **Módulo del contador:** `contador_9` se reinicia apenas llega a 10 (`1010`) y `contador_6` apenas llega a 7 (`111`). Así cuentan de 0 a 9 y de 0 a 6.
4. **Unir unidades y decenas:** el pulso de reinicio de las unidades (`R_o`) es el **reloj de las decenas**. Cuando las unidades pasan de 9 a 10, se reinician, ese pulso corto termina y su flanco de bajada hace avanzar las decenas en 1.
5. **Reset general:** `principal` reinicia los dos contadores cuando las decenas valen 6 y las unidades 9. Como el reset es inmediato, el 69 casi no alcanza a verse y el conteo queda **de 0 a 68**. Se comprobó por simulación. Los comentarios del código dicen "0 a 69, reset en 68", pero lo que pasa en realidad es 0–68.

## Por qué

- Muestra cómo armar contadores con flip-flops, el paso anterior a usar `+ 1` en VHDL.
- El reinicio al llegar al valor "prohibido" (10 o 7) es la técnica clásica para hacer contadores de módulo distinto a una potencia de 2.
- Encadenar con el pulso de reinicio es la forma de construir un contador decimal de varios dígitos.

## Observaciones sobre el divisor (`clk.vhd`)

El divisor suma 1 en cada flanco y cambia la salida cuando el contador llega a 10 000 000, **pero nunca vuelve el contador a 0**:

- **En simulación,** al pasar de 10 000 000 el valor se sale del rango declarado y el simulador se detiene con error (comprobado con GHDL). Para simular los contadores conviene quitar el divisor o probar `contador_9` y `contador_6` directamente.
- **En la tarjeta,** Quartus normalmente lo implementa con 24 bits, que dan la vuelta solos al llegar a 2²⁴ = 16 777 216. Así la salida cambia cada 2²⁴ ciclos: con el reloj de 50 MHz son unos **1,5 Hz** en vez de los 2,5 Hz que se esperarían.
- **Para que divida exacto,** basta con agregar `contador <= 0;` dentro del `if contador = 10000000 then`.
