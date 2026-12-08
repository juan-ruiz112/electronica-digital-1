-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity comparador_1bit is
    port
    (
        a_i   : in  std_logic;
        b_i   : in  std_logic;
        may_o : out std_logic;
        men_o : out std_logic;
        igu_o : out std_logic
    );
end comparador_1bit;

architecture Behavioral of comparador_1bit is

    signal a_neg : std_logic;
    signal b_neg : std_logic;

begin

    a_neg <= not a_i;
    b_neg <= not b_i;

    men_o <= a_neg and b_i;
    may_o <= a_i and b_neg;
    igu_o <= not (a_i xor b_i);

end Behavioral;
