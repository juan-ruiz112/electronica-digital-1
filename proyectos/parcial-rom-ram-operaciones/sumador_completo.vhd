-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity sumador_completo is
    port
    (
        a_i       : in  std_logic;
        b_i       : in  std_logic;
        acarreo_i : in  std_logic;
        suma_o    : out std_logic;
        acarreo_o : out std_logic
    );
end sumador_completo;

architecture Behavioral of sumador_completo is

    component semisumador is
        port
        (
            a_i       : in  std_logic;
            b_i       : in  std_logic;
            suma_o    : out std_logic;
            acarreo_o : out std_logic
        );
    end component;

    signal suma_parcial : std_logic;
    signal acarreo_1    : std_logic;
    signal acarreo_2    : std_logic;

begin

    MEDIO_1 : semisumador port map
    (
        a_i       => a_i,
        b_i       => b_i,
        suma_o    => suma_parcial,
        acarreo_o => acarreo_1
    );

    MEDIO_2 : semisumador port map
    (
        a_i       => suma_parcial,
        b_i       => acarreo_i,
        suma_o    => suma_o,
        acarreo_o => acarreo_2
    );

    acarreo_o <= acarreo_1 or acarreo_2;

end Behavioral;
