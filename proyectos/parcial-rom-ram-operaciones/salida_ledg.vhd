library ieee;
use ieee.std_logic_1164.all;

entity salida_ledg is
    port
    (
        dato_i : in  std_logic_vector(7 downto 0);
        on_i   : in  std_logic;
        ledg_o : out std_logic_vector(7 downto 0)
    );
end salida_ledg;

architecture Behavioral of salida_ledg is

begin

    ledg_o <= dato_i when on_i = '1' else "00000000";

end Behavioral;
