library ieee;
use ieee.std_logic_1164.all;

entity principal is
	port
	(
		clk_i  : in  std_logic;
		ledr_o : out std_logic_vector(7 downto 0);
		ledg_o : out std_logic_vector(7 downto 0);
		HEX0_o : out std_logic_vector(6 downto 0);
		HEX1_o : out std_logic_vector(6 downto 0);
		HEX2_o : out std_logic_vector(6 downto 0);
		HEX3_o : out std_logic_vector(6 downto 0)
	);
end principal;


architecture Behavioral of principal is

component divisor_reloj is
	port
	(
		clk_i : in  std_logic;
		clk_o : out std_logic
	);
end component;

component MEF is
	port
	(
		clk_i         : in  std_logic;
		data_rom_i    : in  std_logic_vector(3 downto 0);
		data_rom_op_i : in  std_logic_vector(1 downto 0);
		resultado_i   : in  std_logic_vector(7 downto 0);
		add_rom_o     : out std_logic_vector(4 downto 0);
		add_ram_o     : out std_logic_vector(3 downto 0);
		dato_par_o    : out std_logic_vector(3 downto 0);
		dato_impar_o  : out std_logic_vector(3 downto 0);
		operacion_o   : out std_logic_vector(1 downto 0);
		data_ram_o    : out std_logic_vector(7 downto 0);
		WR_o          : out std_logic;
		operandos_o   : out std_logic_vector(7 downto 0);
		ledr_on_o     : out std_logic;
		ledg_on_o     : out std_logic;
		displays_on_o : out std_logic
	);
end component;

component ROM_datos is
	port
	(
		add_i  : in  std_logic_vector(4 downto 0);
		data_o : out std_logic_vector(3 downto 0)
	);
end component;

component ROM_operaciones is
	port
	(
		add_i  : in  std_logic_vector(3 downto 0);
		data_o : out std_logic_vector(1 downto 0)
	);
end component;

component unidad_operaciones is
	port
	(
		A_i         : in  std_logic_vector(3 downto 0);
		B_i         : in  std_logic_vector(3 downto 0);
		op_i        : in  std_logic_vector(1 downto 0);
		resultado_o : out std_logic_vector(7 downto 0)
	);
end component;

component RAM is
	port
	(
		clk_i    : in  std_logic;
		enable_i : in  std_logic;
		WR_i     : in  std_logic;
		add_i    : in  std_logic_vector(3 downto 0);
		data_i   : in  std_logic_vector(7 downto 0);
		data_o   : out std_logic_vector(7 downto 0)
	);
end component;

component salida_ledr is
	port
	(
		operandos_i : in  std_logic_vector(7 downto 0);
		on_i        : in  std_logic;
		ledr_o      : out std_logic_vector(7 downto 0)
	);
end component;

component salida_ledg is
	port
	(
		dato_i : in  std_logic_vector(7 downto 0);
		on_i   : in  std_logic;
		ledg_o : out std_logic_vector(7 downto 0)
	);
end component;

component salida_displays is
	port
	(
		dato_i : in  std_logic_vector(7 downto 0);
		op_i   : in  std_logic_vector(1 downto 0);
		on_i   : in  std_logic;
		HEX0_o : out std_logic_vector(6 downto 0);
		HEX1_o : out std_logic_vector(6 downto 0);
		HEX2_o : out std_logic_vector(6 downto 0);
		HEX3_o : out std_logic_vector(6 downto 0)
	);
end component;

signal clk_1Hz     : std_logic;
signal add_rom     : std_logic_vector(4 downto 0);
signal add_ram     : std_logic_vector(3 downto 0);
signal sal_datos   : std_logic_vector(3 downto 0);
signal sal_op      : std_logic_vector(1 downto 0);
signal dato_par    : std_logic_vector(3 downto 0);
signal dato_impar  : std_logic_vector(3 downto 0);
signal operacion   : std_logic_vector(1 downto 0);
signal resultado   : std_logic_vector(7 downto 0);
signal dato_ram    : std_logic_vector(7 downto 0);
signal ram_dato    : std_logic_vector(7 downto 0);
signal WR          : std_logic;
signal operandos   : std_logic_vector(7 downto 0);
signal ledr_on     : std_logic;
signal ledg_on     : std_logic;
signal displays_on : std_logic;

begin

	DIV: divisor_reloj port map
	(
		clk_i => clk_i,
		clk_o => clk_1Hz
	);

	UC: MEF port map
	(
		clk_i         => clk_1Hz,
		data_rom_i    => sal_datos,
		data_rom_op_i => sal_op,
		resultado_i   => resultado,
		add_rom_o     => add_rom,
		add_ram_o     => add_ram,
		dato_par_o    => dato_par,
		dato_impar_o  => dato_impar,
		operacion_o   => operacion,
		data_ram_o    => dato_ram,
		WR_o          => WR,
		operandos_o   => operandos,
		ledr_on_o     => ledr_on,
		ledg_on_o     => ledg_on,
		displays_on_o => displays_on
	);

	MDATOS: ROM_datos port map
	(
		add_i  => add_rom,
		data_o => sal_datos
	);

	MOP: ROM_operaciones port map
	(
		add_i  => add_ram,
		data_o => sal_op
	);

	OPER: unidad_operaciones port map
	(
		A_i         => dato_par,
		B_i         => dato_impar,
		op_i        => operacion,
		resultado_o => resultado
	);

	MRAM: RAM port map
	(
		clk_i    => clk_i,
		enable_i => '1',
		WR_i     => WR,
		add_i    => add_ram,
		data_i   => dato_ram,
		data_o   => ram_dato
	);

	LEDS_ROJOS: salida_ledr port map
	(
		operandos_i => operandos,
		on_i        => ledr_on,
		ledr_o      => ledr_o
	);

	LEDS_VERDES: salida_ledg port map
	(
		dato_i => ram_dato,
		on_i   => ledg_on,
		ledg_o => ledg_o
	);

	DISPLAYS: salida_displays port map
	(
		dato_i => ram_dato,
		op_i   => sal_op,
		on_i   => displays_on,
		HEX0_o => HEX0_o,
		HEX1_o => HEX1_o,
		HEX2_o => HEX2_o,
		HEX3_o => HEX3_o
	);

end Behavioral;
