-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity semisumador is
    port
    (
        a_i       : in  std_logic;
        b_i       : in  std_logic;
        suma_o    : out std_logic;
        acarreo_o : out std_logic
    );
end semisumador;

architecture Behavioral of semisumador is

begin

    suma_o    <= a_i xor b_i;
    acarreo_o <= a_i and b_i;

end Behavioral;
