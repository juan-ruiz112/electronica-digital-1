library ieee;
use ieee.std_logic_1164.all;

entity ROM_datos is
	port
	(
		add_i  : in  std_logic_vector(4 downto 0);
		data_o : out std_logic_vector(3 downto 0)
	);
end ROM_datos;

architecture Behavioral of ROM_datos is

begin

	with add_i select
		data_o <= "1000" when "00000", -- 7  posicion par
		          "1100" when "00001", -- 5  posicion impar
		          "0100" when "00010", -- 9  posicion par
		          "0110" when "00011", -- 4  posicion impar
		          "0111" when "00100", -- 6  posicion par
		          "0111" when "00101", -- 7  posicion impar
		          "1111" when "00110", -- 8  posicion par
		          "0001" when "00111", -- 3  posicion impar
		          "1011" when "01000", -- 15 posicion par
		          "0011" when "01001", -- 15 posicion impar
		          "0101" when "01010", -- 3  posicion par
		          "1000" when "01011", -- 11 posicion impar
		          "1111" when "01100", -- 15 posicion par
		          "1111" when "01101", -- 15 posicion impar
		          "0001" when "01110", -- 5  posicion par
		          "0001" when "01111", -- 5  posicion impar
		          "0011" when "10000", -- 0  posicion par
		          "1000" when "10001", -- 9  posicion impar
		          "0110" when "10010", -- 6  posicion par
		          "0110" when "10011", -- 6  posicion impar
		          "0001" when "10100", -- 0  posicion par
		          "1101" when "10101", -- 13 posicion impar
		          "0111" when "10110", -- 2  posicion par
		          "1000" when "10111", -- 14 posicion impar
		          "0101" when "11000", -- 10 posicion par
		          "0110" when "11001", -- 6  posicion impar
		          "1100" when "11010", -- 1  posicion par
		          "1111" when "11011", -- 15 posicion impar
		          "0111" when "11100", -- 12 posicion par
		          "1001" when "11101", -- 11 posicion impar
		          "1100" when "11110", -- 13 posicion par
		          "1010" when "11111", -- 12 posicion impar
		          "0000" when others;

end Behavioral;
