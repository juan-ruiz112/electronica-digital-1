-- Quartus II VHDL Template
-- Generador de secuencias de LEDs (Figura 1):
-- 2 ROM 32 x 8  ->  Unidad de control (MEF)  ->  RAM 16 x 8  ->  LEDs

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_Std.all;

entity principal is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
		select_i :  in std_logic;		-- 0 = rutina A (verde), 1 = rutina B (amarilla)
		  leds_o : out std_logic_vector(7 downto 0)
	);
end principal;


architecture Behavioral of principal is

component divisor is
	port
	(
		  clk_i :  in std_logic;
		pulso_o : out std_logic
	);
end component;

component ROM_A is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
		   add_i	:  in std_logic_vector(4 downto 0);
		  data_o	: out std_logic_vector(7 downto 0)
	);
end component;

component ROM_B is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
		   add_i	:  in std_logic_vector(4 downto 0);
		  data_o	: out std_logic_vector(7 downto 0)
	);
end component;

component RAM is
	port
	(
		   clk_i :  in std_logic;
		enable_i :  in std_logic;
	 	    WR_i :  in std_logic;
		   add_i	:  in std_logic_vector(3 downto 0);
		  data_i	:  in std_logic_vector(7 downto 0);
		  data_o	: out std_logic_vector(7 downto 0)
	);
end component;

component MEF is
	port
	(
		       clk_i :  in std_logic;
		    enable_i :  in std_logic;
		    select_i :  in std_logic;
		     pulso_i :  in std_logic;
		data_rom_a_i :  in std_logic_vector(7 downto 0);
		data_rom_b_i :  in std_logic_vector(7 downto 0);
		   add_rom_o : out std_logic_vector(4 downto 0);
		   add_ram_o : out std_logic_vector(3 downto 0);
		  data_ram_o : out std_logic_vector(7 downto 0);
		        WR_o : out std_logic
	);
end component;

signal pulso		: std_logic := '0';
signal add_rom		: std_logic_vector(4 downto 0):= "00000";
signal add_ram		: std_logic_vector(3 downto 0):= "0000";
signal data_rom_a	: std_logic_vector(7 downto 0):= x"00";
signal data_rom_b	: std_logic_vector(7 downto 0):= x"00";
signal data_ram	: std_logic_vector(7 downto 0):= x"00";
signal WR			: std_logic := '1';

begin

	DIV: divisor port map
	(
		  clk_i => clk_i,
		pulso_o => pulso
	);

	MROM_A: ROM_A port map
	(
		   clk_i => clk_i,
		enable_i => enable_i,
		   add_i	=> add_rom,
		  data_o => data_rom_a
	);

	MROM_B: ROM_B port map
	(
		   clk_i => clk_i,
		enable_i => enable_i,
		   add_i	=> add_rom,
		  data_o => data_rom_b
	);

	MRAM: RAM port map
	(
		   clk_i => clk_i,
		enable_i => enable_i,
			 WR_i => WR,
		   add_i	=> add_ram,
		  data_i => data_ram,
		  data_o => leds_o
	);

	UC: MEF port map
	(
		       clk_i => clk_i,
		    enable_i => enable_i,
		    select_i => select_i,
		     pulso_i => pulso,
		data_rom_a_i => data_rom_a,
		data_rom_b_i => data_rom_b,
		   add_rom_o => add_rom,
		   add_ram_o => add_ram,
		  data_ram_o => data_ram,
		        WR_o => WR
	);

end Behavioral;
