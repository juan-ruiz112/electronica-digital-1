-- Quartus II VHDL Template
-- ROM B (32 x 8) - Rutina AMARILLA (select_i = '1')
-- La secuencia esta en las posiciones amarillas de la Figura 2:
-- 2, 3, 6, 7, 10, 11, 14, 15, 18, 19, 22, 23, 26, 27, 30, 31

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_Std.all;


entity ROM_B is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
		   add_i	:  in std_logic_vector(4 downto 0);
		  data_o	: out std_logic_vector(7 downto 0)
	);
end ROM_B;

architecture Behavioral of ROM_B is

subtype DATOS is std_logic_vector(7 downto 0);
type rom_type is array (0 to 31) of DATOS;

-- Cada renglon es un renglon de la Figura 2:
--                        verde   verde   amarillo amarillo
signal MEM: rom_type := (  x"00", x"00",  x"01",   x"03",		--  0  1 |  2  3
									x"00", x"00",  x"07",   x"0F",		--  4  5 |  6  7
									x"00", x"00",  x"1F",   x"3F",		--  8  9 | 10 11
									x"00", x"00",  x"7F",   x"FF",		-- 12 13 | 14 15
									x"00", x"00",  x"FE",   x"FC",		-- 16 17 | 18 19
									x"00", x"00",  x"F8",   x"F0",		-- 20 21 | 22 23
									x"00", x"00",  x"E0",   x"C0",		-- 24 25 | 26 27
									x"00", x"00",  x"80",   x"00");	-- 28 29 | 30 31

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
