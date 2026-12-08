library ieee;
use ieee.std_logic_1164.all;

entity principal_tb is
end principal_tb;

architecture Behavioral of principal_tb is

signal clk_tb         : std_logic := '0';
signal clk_lento_tb   : std_logic := '0';
signal add_rom_tb     : std_logic_vector(4 downto 0);
signal add_ram_tb     : std_logic_vector(3 downto 0);
signal sal_datos_tb   : std_logic_vector(3 downto 0);
signal sal_op_tb      : std_logic_vector(1 downto 0);
signal dato_par_tb    : std_logic_vector(3 downto 0);
signal dato_impar_tb  : std_logic_vector(3 downto 0);
signal operacion_tb   : std_logic_vector(1 downto 0);
signal resultado_tb   : std_logic_vector(7 downto 0);
signal dato_ram_tb    : std_logic_vector(7 downto 0);
signal ram_dato_tb    : std_logic_vector(7 downto 0);
signal WR_tb          : std_logic;
signal operandos_tb   : std_logic_vector(7 downto 0);
signal ledr_on_tb     : std_logic;
signal ledg_on_tb     : std_logic;
signal displays_on_tb : std_logic;
signal ledr_tb        : std_logic_vector(7 downto 0);
signal ledg_tb        : std_logic_vector(7 downto 0);
signal HEX0_tb        : std_logic_vector(6 downto 0);
signal HEX1_tb        : std_logic_vector(6 downto 0);
signal HEX2_tb        : std_logic_vector(6 downto 0);
signal HEX3_tb        : std_logic_vector(6 downto 0);

begin

	-- clk_tb hace de reloj de 50 MHz (RAM) y clk_lento_tb de reloj de 1 Hz (MEF)
	clk_tb       <= not clk_tb after 5 ns;
	clk_lento_tb <= not clk_lento_tb after 50 ns;

	UC: entity work.MEF port map
	(
		clk_i         => clk_lento_tb,
		data_rom_i    => sal_datos_tb,
		data_rom_op_i => sal_op_tb,
		resultado_i   => resultado_tb,
		add_rom_o     => add_rom_tb,
		add_ram_o     => add_ram_tb,
		dato_par_o    => dato_par_tb,
		dato_impar_o  => dato_impar_tb,
		operacion_o   => operacion_tb,
		data_ram_o    => dato_ram_tb,
		WR_o          => WR_tb,
		operandos_o   => operandos_tb,
		ledr_on_o     => ledr_on_tb,
		ledg_on_o     => ledg_on_tb,
		displays_on_o => displays_on_tb
	);

	MDATOS: entity work.ROM_datos port map
	(
		add_i  => add_rom_tb,
		data_o => sal_datos_tb
	);

	MOP: entity work.ROM_operaciones port map
	(
		add_i  => add_ram_tb,
		data_o => sal_op_tb
	);

	OPER: entity work.unidad_operaciones port map
	(
		A_i         => dato_par_tb,
		B_i         => dato_impar_tb,
		op_i        => operacion_tb,
		resultado_o => resultado_tb
	);

	MRAM: entity work.RAM port map
	(
		clk_i    => clk_tb,
		enable_i => '1',
		WR_i     => WR_tb,
		add_i    => add_ram_tb,
		data_i   => dato_ram_tb,
		data_o   => ram_dato_tb
	);

	LEDS_ROJOS: entity work.salida_ledr port map
	(
		operandos_i => operandos_tb,
		on_i        => ledr_on_tb,
		ledr_o      => ledr_tb
	);

	LEDS_VERDES: entity work.salida_ledg port map
	(
		dato_i => ram_dato_tb,
		on_i   => ledg_on_tb,
		ledg_o => ledg_tb
	);

	DISPLAYS: entity work.salida_displays port map
	(
		dato_i => ram_dato_tb,
		op_i   => sal_op_tb,
		on_i   => displays_on_tb,
		HEX0_o => HEX0_tb,
		HEX1_o => HEX1_tb,
		HEX2_o => HEX2_tb,
		HEX3_o => HEX3_tb
	);

end Behavioral;
