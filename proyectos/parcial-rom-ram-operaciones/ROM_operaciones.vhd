library ieee;
use ieee.std_logic_1164.all;

entity ROM_operaciones is
	port
	(
		add_i  : in  std_logic_vector(3 downto 0);
		data_o : out std_logic_vector(1 downto 0)
	);
end ROM_operaciones;

architecture Behavioral of ROM_operaciones is

begin

	
	with add_i select
		data_o <= "11" when "0000",		
		          "10" when "0001",		
		          "01" when "0010",		
		          "00" when "0011",		
		          "11" when "0100",		
		          "10" when "0101",		
		          "01" when "0110",		
		          "00" when "0111",		
		          "11" when "1000",		
		          "10" when "1001",		
		          "01" when "1010",		
		          "00" when "1011",		
		          "11" when "1100",		
		          "10" when "1101",		
		          "01" when "1110",		
		          "00" when "1111",		
		          "00" when others;

end Behavioral;
