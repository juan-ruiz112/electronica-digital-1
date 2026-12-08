-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity bcd_a_7seg is
    port
    (
        bcd_i : in  std_logic_vector(3 downto 0);
        seg_o : out std_logic_vector(6 downto 0)
    );
end bcd_a_7seg;

architecture Behavioral of bcd_a_7seg is

begin

    seg_o <= "1000000" when bcd_i = "0000" else
             "1111001" when bcd_i = "0001" else
             "0100100" when bcd_i = "0010" else
             "0110000" when bcd_i = "0011" else
             "0011001" when bcd_i = "0100" else
             "0010010" when bcd_i = "0101" else
             "0000010" when bcd_i = "0110" else
             "1111000" when bcd_i = "0111" else
             "0000000" when bcd_i = "1000" else
             "0010000" when bcd_i = "1001" else
             "1111111";

end Behavioral;
