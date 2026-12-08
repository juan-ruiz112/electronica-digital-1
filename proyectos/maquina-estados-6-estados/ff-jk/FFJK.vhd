-- Quartus II VHDL Template
-- Flip-flop JK (flanco de subida)
--   J K | Q siguiente
--   0 0 | Q        (mantiene)
--   0 1 | 0        (reset)
--   1 0 | 1        (set)
--   1 1 | not Q    (complementa)

library ieee;
use ieee.std_logic_1164.all;

entity FFJK is
	port
	(
		clk_i, J_i, K_i :	in 	std_logic;
		            Q_o :	out	std_logic
	);
end FFJK;


architecture Behavioral of FFJK is

signal Q : std_logic;		-- copia interna de la salida (un puerto out no se puede leer)

begin

	process(clk_i, J_i, K_i)

	begin

		if rising_edge(clk_i) then

			if    J_i = '0' and K_i = '0' then Q <= Q;			-- mantiene
			elsif J_i = '0' and K_i = '1' then Q <= '0';			-- reset
			elsif J_i = '1' and K_i = '0' then Q <= '1';			-- set
			elsif J_i = '1' and K_i = '1' then Q <= not Q;		-- complementa
			end if;

		end if;

	end process;

	Q_o <= Q;

end Behavioral;
