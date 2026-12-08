-- Quartus II VHDL Template
-- ROM A (32 x 8) - Rutina VERDE (select_i = '0')
-- La secuencia esta en las posiciones verdes de la Figura 2:
-- 0, 1, 4, 5, 8, 9, 12, 13, 16, 17, 20, 21, 24, 25, 28, 29

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_Std.all;


entity ROM_A is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
		   add_i	:  in std_logic_vector(4 downto 0);
		  data_o	: out std_logic_vector(7 downto 0)
	);
end ROM_A;

architecture Behavioral of ROM_A is

subtype DATOS is std_logic_vector(7 downto 0);
type rom_type is array (0 to 31) of DATOS;

-- Cada renglon es un renglon de la Figura 2:
--                        verde   verde   amarillo amarillo
signal MEM: rom_type := (  x"01", x"02",  x"00",   x"00",		--  0  1 |  2  3
									x"04", x"08",  x"00",   x"00",		--  4  5 |  6  7
									x"10", x"20",  x"00",   x"00",		--  8  9 | 10 11
									x"40", x"80",  x"00",   x"00",		-- 12 13 | 14 15
									x"C0", x"60",  x"00",   x"00",		-- 16 17 | 18 19
									x"30", x"18",  x"00",   x"00",		-- 20 21 | 22 23
									x"0C", x"06",  x"00",   x"00",		-- 24 25 | 26 27
									x"03", x"81",  x"00",   x"00");	-- 28 29 | 30 31

begin

	process(clk_i, enable_i)

	begin

		if enable_i = '1' then

			if rising_edge(clk_i) then

				data_o <= MEM(to_integer(unsigned(add_i)));

			end if;

		end if;

	end process;

end Behavioral;
