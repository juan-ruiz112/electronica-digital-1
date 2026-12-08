library ieee;
use ieee.std_logic_1164.all;

entity divisor_reloj is
	port
	(
		clk_i : in  std_logic;
		clk_o : out std_logic
	);
end divisor_reloj;

architecture Behavioral of divisor_reloj is

signal cuenta, cuenta_sig : integer range 0 to 24999999:=0;
signal clk_s,  clk_sig    : std_logic:='0';

begin

	cuenta_sig <=          0 when cuenta = 24999999 else cuenta + 1;
	clk_sig    <=  not clk_s when cuenta = 24999999 else clk_s;

	process(clk_i)

	begin

		if rising_edge(clk_i) then

			cuenta <= cuenta_sig;
			clk_s  <= clk_sig;

		end if;

	end process;

	clk_o <= clk_s;

end Behavioral;
