# Electrónica Digital I

Proyectos y prácticas de la asignatura **Electrónica Digital I** (UPTC), desarrollados en **VHDL** con **Quartus II** e implementados en la tarjeta FPGA **Altera DE1 (Cyclone II)**.

Cada carpeta corresponde a un proyecto o práctica y tiene su propio README, que explica qué hace cada archivo, por qué se diseñó así y cómo se conectan las partes entre sí.

## Contenido

| Carpeta | Descripción |
|---------|-------------|
| [`clases-docente/`](clases-docente) | Códigos hechos en clase por el docente (C01–C10): lógica combinacional, sumador, contadores y la misma máquina de estados implementada de cinco formas |

### Proyectos propios

| Carpeta | Descripción |
|---------|-------------|
| [`proyectos/calculadora-procesador-aritmetico/`](proyectos/calculadora-procesador-aritmetico) | Práctica de laboratorio: seis operandos de 7 bits, operación elegida comparando E y F, todo con sumadores y compuertas (sin `+`, `-`, `*`), resultado con signo en 6 displays |
| [`proyectos/maquina-estados-6-estados/`](proyectos/maquina-estados-6-estados) | Una máquina de 6 estados (INICIO, PREPARADO, …, ERROR) implementada con flip-flops D, JK, T y en VHDL |
| [`proyectos/generador-secuencias-leds/`](proyectos/generador-secuencias-leds) | Dos animaciones de LEDs en ROM; una máquina de estados las copia a RAM y las muestra |
| [`proyectos/parcial-rom-ram-operaciones/`](proyectos/parcial-rom-ram-operaciones) | Parcial: 16 parejas de números y sus operaciones en ROM, resultados en RAM, mostrados en LEDs y displays |

## Herramientas

- **Lenguaje:** VHDL
- **Entorno:** Intel/Altera Quartus II
- **Tarjeta:** Altera DE1 (FPGA Cyclone II)

## Cómo abrir un proyecto

1. Descarga o clona el repositorio.
2. En Quartus II, abre el archivo `.qpf` que está dentro de la carpeta del proyecto.
3. Compila (`Processing > Start Compilation`). Las carpetas `db/`, `incremental_db/` y `output_files/` se generan al compilar, por eso no están en el repositorio.
4. Programa la tarjeta con `Tools > Programmer` usando el archivo `.sof` generado en `output_files/`.

## Autor

Juan Camilo Ruiz Hernández
