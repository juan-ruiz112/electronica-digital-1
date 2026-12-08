# Calculadora: procesador aritmético condicional

Práctica de laboratorio de Electrónica Digital I: *Diseño e implementación de circuitos aritméticos y sistemas de visualización multi-display*. Tarjeta DE1, Quartus II, VHDL.

## Qué hace

Guarda seis números de 7 bits (**A, B, C, D, E, F**, cada uno de 0 a 127) y calcula un resultado **X** que depende de cómo se comparan E y F:

| Condición | Operación |
|-----------|-----------|
| E = F | X = (A − B) · (C + D) |
| E < F | X = A · B − (C + D) |
| E > F | X = (A − B) + C · D |

El resultado puede ser negativo y llegar hasta ±32 258. Se muestra en decimal con signo en los displays y en binario en los LEDs.

**Regla de la práctica:** no se pueden usar los operadores aritméticos de VHDL (`+`, `-`, `*`, `<`, `>`). Todas las sumas, restas, multiplicaciones y comparaciones están armadas con **semisumadores, sumadores completos y compuertas**.

## Cómo se usa en la tarjeta

| Elemento | Función |
|----------|---------|
| `SW6`–`SW0` | Valor que se va a cargar (0–127) |
| `SW9`–`SW7` | Registro donde se guarda: `000`=A, `001`=B, `010`=C, `011`=D, `100`=E, `101`=F |
| `KEY0` | Guarda el valor en el registro elegido |
| `KEY2` | Mientras está presionado (y `KEY1`, `KEY3` no), los displays muestran el registro elegido en vez del resultado |
| `LEDR6`–`LEDR0` | Valor del registro elegido con `SW9`–`SW7` |
| `LEDR7` / `LEDR8` / `LEDR9` | E = F / E < F / E > F |
| `LEDG7`–`LEDG0` | Los 8 bits bajos del valor que se está mostrando |
| `HEX3`–`HEX0` | Unidades de mil, centenas, decenas y unidades |
| Display externo en GPIO_0 (pines `A13`…`A16`) | Decenas de mil |
| Display externo en GPIO_0 (pines `B16`…`B19`) | Signo: enciende el segmento del medio (−) si X es negativo |

Se agregaron **dos displays externos** porque el resultado puede tener 5 cifras más el signo y la DE1 solo tiene 4 displays. Las asignaciones de pines están en `principal.qsf`.

## Cómo está armado

`principal.vhd` conecta los bloques en seis columnas, de la entrada a la salida:

```
 SW, KEY0 ─► demux1x6 ─► A B C D E F
                           │
     ┌─────────────────────┼──────────────────────────┐
     ▼                     ▼                          ▼
 comparador_7bit     restador_7bit (A−B)        multiplicador_7x7 (A·B y C·D)
   (E vs F)          sumador_7bit  (C+D)
     │                     │                          │
     │       multiplicador_8x8 |A−B|·(C+D)   restador_16bit A·B − (C+D)
     │       sumador_16bit / restador_16bit  C·D ± |A−B|
     │                     │
     └──────────► mux_resultados (escoge el caso y el signo)
                           │
                  selector_salida (resultado o registro, LEDs)
                           │
                  binario_a_bcd ─► decodificador_displays ─► HEX y displays externos
```

### Detalles que vale la pena entender

- **Restas con signo y magnitud.** Los restadores calculan `A + not B + 1` (complemento a 2). Si el resultado es negativo, lo vuelven a complementar para obtener la magnitud. Por eso entregan **magnitud + bit de signo**, justo lo que necesitan los displays.
- **(A − B) + C·D cuando A < B.** En ese caso la operación es en realidad `C·D − |A − B|`. Por eso se calculan las dos cosas, la suma y la resta, y `mux_resultados` escoge según el signo de A − B.
- **Evitar el "−0".** En el caso E = F, el producto solo es negativo si A < B **y** el resultado no es 0. `mux_resultados` revisa si algún bit del producto vale 1 (cadena de OR) antes de poner el signo.
- **Multiplicadores.** Cada fila de productos parciales sale de compuertas AND. Las filas se suman en cascada, corridas un bit cada vez, con sumadores cada vez más anchos (8, 9, 10… bits). Así resultan las 7 sumas del multiplicador 8×8 y las 6 del 7×7.
- **Binario a BCD por restas sucesivas.** Es uno de los métodos vistos en clase. Para cada cifra se resta 60 000, 50 000… 10 000 en paralelo y se toma el mayor que no dé negativo. Ese número es la cifra y lo que sobra pasa a la siguiente cifra (miles, centenas, decenas).

## Archivos

| Archivo | Qué hace |
|---------|----------|
| `principal.vhd` | Entidad superior: conecta todos los bloques a los pines de la tarjeta |
| `demux1x6.vhd` | Guarda `SW6`–`SW0` en uno de los 6 registros (A–F) al presionar `KEY0` |
| `comparador_1bit.vhd` | Compara 2 bits: mayor, menor, igual (XNOR) |
| `comparador_7bit.vhd` | Compara E y F con 7 comparadores de 1 bit, dando prioridad del bit más significativo al menos significativo |
| `semisumador.vhd` | Suma 2 bits |
| `sumador_completo.vhd` | Suma 2 bits más el acarreo de entrada |
| `sumador_7bit.vhd` … `sumador_16bit.vhd` | Sumadores de N bits en cascada (un semisumador + N−1 sumadores completos). Los de 8 a 15 bits los usan los multiplicadores |
| `restador_7bit.vhd`, `restador_16bit.vhd` | Resta en complemento a 2 con salida de magnitud y signo |
| `multiplicador_7x7.vhd` | A·B y C·D (resultado de 14 bits) |
| `multiplicador_8x8.vhd` | \|A − B\|·(C + D) (C + D ocupa 8 bits; resultado de 16 bits) |
| `mux_resultados.vhd` | Escoge el resultado y el signo según E vs F |
| `selector_salida.vhd` | Decide qué se ve: el resultado o un registro. Maneja `LEDR` y `LEDG` |
| `binario_a_bcd.vhd` | Convierte el valor de 16 bits en 5 cifras decimales |
| `bcd_a_7seg.vhd` | Una cifra a 7 segmentos (ánodo común: `0` enciende) |
| `decodificador_displays.vhd` | Las 5 cifras a los displays y el signo al display externo |
| `tb_principal.vhd` | Testbench: carga A–F con los pulsadores y prueba los casos |
| `simular.do` | Script de ModelSim: compila todo, corre el testbench y arma las ondas (`do simular.do`) |
| `principal.qpf`, `principal.qsf` | Proyecto de Quartus con las asignaciones de pines |

## Verificación

Se simuló el diseño completo con 600 combinaciones aleatorias de A–F, incluyendo valores extremos (0 y 127). Hubo unos 200 casos de cada condición, y el número que aparece en los displays, con su signo, coincidió siempre con la fórmula.

## Observaciones

- Los registros A–F de `demux1x6` están hechos con asignaciones del tipo `valor <= dato when carga = '1' else valor`. Quartus los sintetiza como **latches**, no como flip-flops, y muestra advertencias. Aquí funcionan, pero lo habitual es usar un `process` con reloj.
- Los displays muestran los ceros a la izquierda; por ejemplo, 42 aparece como `00042`.
