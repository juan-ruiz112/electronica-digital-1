library ieee;
use ieee.std_logic_1164.all;

entity salida_ledr is
    port
    (
        operandos_i : in  std_logic_vector(7 downto 0);
        on_i        : in  std_logic;
        ledr_o      : out std_logic_vector(7 downto 0)
    );
end salida_ledr;

architecture Behavioral of salida_ledr is

begin

    ledr_o <= operandos_i when on_i = '1' else "00000000";

end Behavioral;
