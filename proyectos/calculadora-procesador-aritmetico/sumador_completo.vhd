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

begin

    suma_o    <= '0' when a_i = '0' and b_i = '0' and acarreo_i = '0' else
                 '1' when a_i = '0' and b_i = '0' and acarreo_i = '1' else
                 '1' when a_i = '0' and b_i = '1' and acarreo_i = '0' else
                 '0' when a_i = '0' and b_i = '1' and acarreo_i = '1' else
                 '1' when a_i = '1' and b_i = '0' and acarreo_i = '0' else
                 '0' when a_i = '1' and b_i = '0' and acarreo_i = '1' else
                 '0' when a_i = '1' and b_i = '1' and acarreo_i = '0' else
                 '1' when a_i = '1' and b_i = '1' and acarreo_i = '1' else
                 '0';

    acarreo_o <= '0' when a_i = '0' and b_i = '0' and acarreo_i = '0' else
                 '0' when a_i = '0' and b_i = '0' and acarreo_i = '1' else
                 '0' when a_i = '0' and b_i = '1' and acarreo_i = '0' else
                 '1' when a_i = '0' and b_i = '1' and acarreo_i = '1' else
                 '0' when a_i = '1' and b_i = '0' and acarreo_i = '0' else
                 '1' when a_i = '1' and b_i = '0' and acarreo_i = '1' else
                 '1' when a_i = '1' and b_i = '1' and acarreo_i = '0' else
                 '1' when a_i = '1' and b_i = '1' and acarreo_i = '1' else
                 '0';

end Behavioral;
