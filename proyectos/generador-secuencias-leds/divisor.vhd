-- Quartus II VHDL Template
-- Divisor: entrega un pulso de un ciclo de clk_i cada N ciclos.
-- Con clk_i = 50 MHz y N = 12500000 -> un pulso cada 0.25 s
-- Para SIMULAR cambie N a 4 (si no, los LEDs no cambian en la simulacion)

library ieee;
use ieee.std_logic_1164.all;

entity divisor is
	port
	(
		  clk_i :  in std_logic;
		pulso_o : out std_logic
	);
end divisor;

architecture Behavioral of divisor is

constant N : integer := 12500000;

signal contador : integer range 0 to N := 0;
signal pulso    : std_logic := '0';

begin

	process(clk_i)

	begin

		if rising_edge(clk_i) then

			if contador = N - 1 then
				contador <= 0;
				pulso    <= '1';
			else
				contador <= contador + 1;
				pulso    <= '0';
			end if;

		end if;

	end process;

	pulso_o <= pulso;

end Behavioral;
