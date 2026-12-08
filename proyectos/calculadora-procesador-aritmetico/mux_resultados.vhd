-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity mux_resultados is
    port
    (
        es_igual_i          : in  std_logic;
        es_menor_i          : in  std_logic;
        signo_AB_i          : in  std_logic;
        caso_iguales_i      : in  std_logic_vector(15 downto 0);
        caso_menor_i        : in  std_logic_vector(15 downto 0);
        signo_menor_i       : in  std_logic;
        caso_mayor_suma_i   : in  std_logic_vector(15 downto 0);
        caso_mayor_resta_i  : in  std_logic_vector(15 downto 0);
        signo_mayor_resta_i : in  std_logic;
        resultado_o         : out std_logic_vector(15 downto 0);
        signo_o             : out std_logic
    );
end mux_resultados;

architecture Behavioral of mux_resultados is

    signal bit_or_acumulado : std_logic_vector(15 downto 0);
    signal signo_iguales    : std_logic;
    signal caso_mayor       : std_logic_vector(15 downto 0);
    signal signo_mayor      : std_logic;

begin

    bit_or_acumulado(0)  <= caso_iguales_i(0);
    bit_or_acumulado(1)  <= bit_or_acumulado(0)  or caso_iguales_i(1);
    bit_or_acumulado(2)  <= bit_or_acumulado(1)  or caso_iguales_i(2);
    bit_or_acumulado(3)  <= bit_or_acumulado(2)  or caso_iguales_i(3);
    bit_or_acumulado(4)  <= bit_or_acumulado(3)  or caso_iguales_i(4);
    bit_or_acumulado(5)  <= bit_or_acumulado(4)  or caso_iguales_i(5);
    bit_or_acumulado(6)  <= bit_or_acumulado(5)  or caso_iguales_i(6);
    bit_or_acumulado(7)  <= bit_or_acumulado(6)  or caso_iguales_i(7);
    bit_or_acumulado(8)  <= bit_or_acumulado(7)  or caso_iguales_i(8);
    bit_or_acumulado(9)  <= bit_or_acumulado(8)  or caso_iguales_i(9);
    bit_or_acumulado(10) <= bit_or_acumulado(9)  or caso_iguales_i(10);
    bit_or_acumulado(11) <= bit_or_acumulado(10) or caso_iguales_i(11);
    bit_or_acumulado(12) <= bit_or_acumulado(11) or caso_iguales_i(12);
    bit_or_acumulado(13) <= bit_or_acumulado(12) or caso_iguales_i(13);
    bit_or_acumulado(14) <= bit_or_acumulado(13) or caso_iguales_i(14);
    bit_or_acumulado(15) <= bit_or_acumulado(14) or caso_iguales_i(15);

    signo_iguales <= signo_AB_i and bit_or_acumulado(15);

    caso_mayor  <= caso_mayor_suma_i when signo_AB_i = '0' else caso_mayor_resta_i;
    signo_mayor <= '0'               when signo_AB_i = '0' else signo_mayor_resta_i;

    resultado_o <= caso_iguales_i when es_igual_i = '1' else
                   caso_menor_i   when es_menor_i = '1' else
                   caso_mayor;

    signo_o <= signo_iguales when es_igual_i = '1' else
               signo_menor_i when es_menor_i = '1' else
               signo_mayor;

end Behavioral;
