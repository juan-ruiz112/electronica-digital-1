library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity binario_a_bcd is
    port
    (
        binario_i  : in  std_logic_vector(7 downto 0);
        centenas_o : out std_logic_vector(3 downto 0);
        decenas_o  : out std_logic_vector(3 downto 0);
        unidades_o : out std_logic_vector(3 downto 0)
    );
end binario_a_bcd;

architecture Behavioral of binario_a_bcd is

begin

    process (binario_i)
        variable x : integer range 0 to 255;
    begin
        x := to_integer(unsigned(binario_i));

        centenas_o <= "0000";
        if x >= 200 then
            centenas_o <= "0010";
            x := x - 200;
        end if;
        if x >= 100 then
            centenas_o <= "0001";
            x := x - 100;
        end if;

        decenas_o <= "0000";
        if x >= 90 then
            decenas_o <= "1001";
            x := x - 90;
        end if;
        if x >= 80 then
            decenas_o <= "1000";
            x := x - 80;
        end if;
        if x >= 70 then
            decenas_o <= "0111";
            x := x - 70;
        end if;
        if x >= 60 then
            decenas_o <= "0110";
            x := x - 60;
        end if;
        if x >= 50 then
            decenas_o <= "0101";
            x := x - 50;
        end if;
        if x >= 40 then
            decenas_o <= "0100";
            x := x - 40;
        end if;
        if x >= 30 then
            decenas_o <= "0011";
            x := x - 30;
        end if;
        if x >= 20 then
            decenas_o <= "0010";
            x := x - 20;
        end if;
        if x >= 10 then
            decenas_o <= "0001";
            x := x - 10;
        end if;

        unidades_o <= std_logic_vector(to_unsigned(x, 4));
    end process;

end Behavioral;
