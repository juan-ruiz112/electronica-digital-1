# C04 · Sumador de 4 bits

| Archivo | Qué es |
|---------|--------|
| `semi_sumador.vhd` | Semisumador (*half adder*): suma 2 bits |
| `completo_sumador.vhd` | Sumador completo (*full adder*): suma 2 bits más el acarreo de entrada |
| `principal.vhd` | Sumador de 4 bits armado con los dos bloques anteriores |
| `principal_tb.vhd` | Testbench que prueba todas las combinaciones |

## Qué hace

Suma dos números de 4 bits (`A_i`, `B_i`) y entrega un resultado de **5 bits** (`S_o`). El bit 4 es el acarreo final, porque 15 + 15 = 30 necesita 5 bits.

```
 A(0) B(0)       A(1) B(1)       A(2) B(2)       A(3) B(3)
   │   │           │   │           │   │           │   │
 ┌─┴───┴─┐ C(0)  ┌─┴───┴─┐ C(1)  ┌─┴───┴─┐ C(2)  ┌─┴───┴─┐
 │ semi  ├──────►│complet├──────►│complet├──────►│complet├──► S(4)
 └───┬───┘       └───┬───┘       └───┬───┘       └───┬───┘
    S(0)            S(1)            S(2)            S(3)
```

- El bit 0 usa un **semisumador** porque no recibe acarreo de entrada.
- Los bits 1 a 3 usan **sumadores completos**, y cada uno recibe el acarreo del anterior (señal `Carry`).
- Los dos bloques básicos están escritos como tablas de verdad con `when … else`.

## Por qué

Es el ejemplo clásico de **diseño jerárquico**: se resuelve un problema pequeño (sumar un bit), se vuelve componente y se reutiliza. Este tipo de sumador se llama de **acarreo en cascada** (*ripple carry*), porque el acarreo tiene que pasar por todas las etapas.

## Testbench

`A_tb` aumenta en 1 cada 1 ns y `B_tb` cada 16 ns, así que en 256 ns se recorren las **256 combinaciones** posibles de A y B. Se comprobó por simulación que el resultado es correcto en todas.
