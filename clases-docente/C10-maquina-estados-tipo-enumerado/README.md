# C10 · La misma máquina de estados, con tipo enumerado

| Archivo | Qué es |
|---------|--------|
| `principal.vhd` | Máquina de estados con estados con nombre |
| `principal_tb.vhd` | Testbench |

## Qué hace

Es la misma máquina de la [clase 6](../C06-maquina-estados-ff-d) y prácticamente el mismo código de la [clase 9](../C09-maquina-estados-process). El único cambio es cómo se representa el estado.

## Cómo está hecha aquí

En lugar de un vector de 2 bits, se crea un **tipo propio**:

```vhdl
type estado_t is (E0, E1, E2, E3);
signal estado_actual : estado_t := E0;
```

y en el resto del código se usan los nombres `E0`…`E3` en vez de `"00"`…`"11"`.

## Por qué

- **Se lee mejor:** el código usa los mismos nombres del diagrama de estados.
- **Quartus decide la codificación:** el programador ya no escoge qué bits le tocan a cada estado. Quartus reconoce la máquina de estados y puede usar la codificación que más le convenga, por ejemplo *one-hot*. Además se puede ver el diagrama en `Tools > Netlist Viewers > State Machine Viewer`.
- Es la forma recomendada de escribir máquinas de estados en VHDL.

## Detalles

- La señal `estado` (un vector de 2 bits) quedó declarada de la versión anterior, pero no se usa.
- Igual que en la clase 9, `salida_o` se asigna dentro del `process` con reloj, así que va **un ciclo atrasada** respecto a `estado_actual`.
