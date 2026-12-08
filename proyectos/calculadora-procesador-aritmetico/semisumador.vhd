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

    suma_o    <= '0' when a_i = '0' and b_i = '0' else
                 '1' when a_i = '0' and b_i = '1' else
                 '1' when a_i = '1' and b_i = '0' else
                 '0' when a_i = '1' and b_i = '1' else
                 '0';

    acarreo_o <= '0' when a_i = '0' and b_i = '0' else
                 '0' when a_i = '0' and b_i = '1' else
                 '0' when a_i = '1' and b_i = '0' else
                 '1' when a_i = '1' and b_i = '1' else
                 '0';

end Behavioral;
