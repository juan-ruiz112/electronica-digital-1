-- Quartus II VHDL Template
-- Maquina de estados con 3 flip-flops tipo D
--
-- Codificacion de estados (Q2 Q1 Q0):
--   S1 INICIO      = 010
--   S2 PREPARADO   = 111
--   S3 PROCESANDO  = 000
--   S4 ESPERA      = 100
--   S5 COMPLETADO  = 011
--   S6 ERROR       = 110
--   001 y 101 no se usan -> van a S1
--
-- Entradas: X_i(1) = A (Variable_A), X_i(0) = B (Variable_B)
-- rst_i = '1' -> en el siguiente flanco de reloj la maquina va a S1 (INICIO)
--
-- Tabla de transiciones (documento "Especificacion y Diagrama de Estados"):
--   Estado | AB=00 | AB=01 | AB=10 | AB=11
--   S1     |  S1   |  S1   |  S2   |  S6
--   S2     |  S2   |  S1   |  S3   |  S6
--   S3     |  S3   |  S2   |  S5   |  S6
--   S4     |  S1   |  S4   |  S5   |  S6
--   S5     |  S1   |  S5   |  S2   |  S6
--   S6     |  S1   |  S6   |  S1   |  S1

library ieee;
use ieee.std_logic_1164.all;

entity principal is
	port
	(
		clk_i, rst_i		: in std_logic;
		X_i					: in std_logic_vector(1 downto 0);
		Q2_o, Q1_o, Q0_o	: out std_logic

	);
end principal;


architecture Behavioral of principal is

component FFD is
	port
	(
		clk_i, D_i :	in 	std_logic;
		       Q_o :	out	std_logic
	);
end component;

signal Q2, Q1, Q0 : std_logic:= '0';		-- estado actual (salidas de los FF)
signal F2, F1, F0 : std_logic:= '0';		-- estado siguiente (entradas D de los FF)
signal entrada : std_logic_vector(4 downto 0):= "00000";


begin

	FFD2: FFD port map
	(
		clk_i => clk_i,
		D_i   =>    F2,
		Q_o 	=>    Q2
	);

	FFD1: FFD port map
	(
		clk_i => clk_i,
		D_i   =>    F1,
		Q_o 	=>    Q1
	);

	FFD0: FFD port map
	(
		clk_i => clk_i,
		D_i   =>    F0,
		Q_o 	=>    Q0
	);

	--          Q2   Q1   Q0   A  B
	entrada <= Q2 & Q1 & Q0 & X_i;

	F2 <= '0' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3
			'1' when entrada = "00001" else -- S3, AB=01 -> S2
			'0' when entrada = "00010" else -- S3, AB=10 -> S5
			'1' when entrada = "00011" else -- S3, AB=11 -> S6
			'0' when entrada = "00100" else -- 001 (no usado) -> S1
			'0' when entrada = "00101" else -- 001 (no usado) -> S1
			'0' when entrada = "00110" else -- 001 (no usado) -> S1
			'0' when entrada = "00111" else -- 001 (no usado) -> S1
			'0' when entrada = "01000" else -- S1, AB=00 -> S1
			'0' when entrada = "01001" else -- S1, AB=01 -> S1
			'1' when entrada = "01010" else -- S1, AB=10 -> S2
			'1' when entrada = "01011" else -- S1, AB=11 -> S6
			'0' when entrada = "01100" else -- S5, AB=00 -> S1
			'0' when entrada = "01101" else -- S5, AB=01 -> S5
			'1' when entrada = "01110" else -- S5, AB=10 -> S2
			'1' when entrada = "01111" else -- S5, AB=11 -> S6
			'0' when entrada = "10000" else -- S4, AB=00 -> S1
			'1' when entrada = "10001" else -- S4, AB=01 -> S4
			'0' when entrada = "10010" else -- S4, AB=10 -> S5
			'1' when entrada = "10011" else -- S4, AB=11 -> S6
			'0' when entrada = "10100" else -- 101 (no usado) -> S1
			'0' when entrada = "10101" else -- 101 (no usado) -> S1
			'0' when entrada = "10110" else -- 101 (no usado) -> S1
			'0' when entrada = "10111" else -- 101 (no usado) -> S1
			'0' when entrada = "11000" else -- S6, AB=00 -> S1
			'1' when entrada = "11001" else -- S6, AB=01 -> S6
			'0' when entrada = "11010" else -- S6, AB=10 -> S1
			'0' when entrada = "11011" else -- S6, AB=11 -> S1
			'1' when entrada = "11100" else -- S2, AB=00 -> S2
			'0' when entrada = "11101" else -- S2, AB=01 -> S1
			'0' when entrada = "11110" else -- S2, AB=10 -> S3
			'1' when entrada = "11111" else -- S2, AB=11 -> S6
			'0';                            -- cualquier otro caso -> S1

	F1 <= '1' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3
			'1' when entrada = "00001" else -- S3, AB=01 -> S2
			'1' when entrada = "00010" else -- S3, AB=10 -> S5
			'1' when entrada = "00011" else -- S3, AB=11 -> S6
			'1' when entrada = "00100" else -- 001 (no usado) -> S1
			'1' when entrada = "00101" else -- 001 (no usado) -> S1
			'1' when entrada = "00110" else -- 001 (no usado) -> S1
			'1' when entrada = "00111" else -- 001 (no usado) -> S1
			'1' when entrada = "01000" else -- S1, AB=00 -> S1
			'1' when entrada = "01001" else -- S1, AB=01 -> S1
			'1' when entrada = "01010" else -- S1, AB=10 -> S2
			'1' when entrada = "01011" else -- S1, AB=11 -> S6
			'1' when entrada = "01100" else -- S5, AB=00 -> S1
			'1' when entrada = "01101" else -- S5, AB=01 -> S5
			'1' when entrada = "01110" else -- S5, AB=10 -> S2
			'1' when entrada = "01111" else -- S5, AB=11 -> S6
			'1' when entrada = "10000" else -- S4, AB=00 -> S1
			'0' when entrada = "10001" else -- S4, AB=01 -> S4
			'1' when entrada = "10010" else -- S4, AB=10 -> S5
			'1' when entrada = "10011" else -- S4, AB=11 -> S6
			'1' when entrada = "10100" else -- 101 (no usado) -> S1
			'1' when entrada = "10101" else -- 101 (no usado) -> S1
			'1' when entrada = "10110" else -- 101 (no usado) -> S1
			'1' when entrada = "10111" else -- 101 (no usado) -> S1
			'1' when entrada = "11000" else -- S6, AB=00 -> S1
			'1' when entrada = "11001" else -- S6, AB=01 -> S6
			'1' when entrada = "11010" else -- S6, AB=10 -> S1
			'1' when entrada = "11011" else -- S6, AB=11 -> S1
			'1' when entrada = "11100" else -- S2, AB=00 -> S2
			'1' when entrada = "11101" else -- S2, AB=01 -> S1
			'0' when entrada = "11110" else -- S2, AB=10 -> S3
			'1' when entrada = "11111" else -- S2, AB=11 -> S6
			'1';                            -- cualquier otro caso -> S1

	F0 <= '0' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3
			'1' when entrada = "00001" else -- S3, AB=01 -> S2
			'1' when entrada = "00010" else -- S3, AB=10 -> S5
			'0' when entrada = "00011" else -- S3, AB=11 -> S6
			'0' when entrada = "00100" else -- 001 (no usado) -> S1
			'0' when entrada = "00101" else -- 001 (no usado) -> S1
			'0' when entrada = "00110" else -- 001 (no usado) -> S1
			'0' when entrada = "00111" else -- 001 (no usado) -> S1
			'0' when entrada = "01000" else -- S1, AB=00 -> S1
			'0' when entrada = "01001" else -- S1, AB=01 -> S1
			'1' when entrada = "01010" else -- S1, AB=10 -> S2
			'0' when entrada = "01011" else -- S1, AB=11 -> S6
			'0' when entrada = "01100" else -- S5, AB=00 -> S1
			'1' when entrada = "01101" else -- S5, AB=01 -> S5
			'1' when entrada = "01110" else -- S5, AB=10 -> S2
			'0' when entrada = "01111" else -- S5, AB=11 -> S6
			'0' when entrada = "10000" else -- S4, AB=00 -> S1
			'0' when entrada = "10001" else -- S4, AB=01 -> S4
			'1' when entrada = "10010" else -- S4, AB=10 -> S5
			'0' when entrada = "10011" else -- S4, AB=11 -> S6
			'0' when entrada = "10100" else -- 101 (no usado) -> S1
			'0' when entrada = "10101" else -- 101 (no usado) -> S1
			'0' when entrada = "10110" else -- 101 (no usado) -> S1
			'0' when entrada = "10111" else -- 101 (no usado) -> S1
			'0' when entrada = "11000" else -- S6, AB=00 -> S1
			'0' when entrada = "11001" else -- S6, AB=01 -> S6
			'0' when entrada = "11010" else -- S6, AB=10 -> S1
			'0' when entrada = "11011" else -- S6, AB=11 -> S1
			'1' when entrada = "11100" else -- S2, AB=00 -> S2
			'0' when entrada = "11101" else -- S2, AB=01 -> S1
			'0' when entrada = "11110" else -- S2, AB=10 -> S3
			'0' when entrada = "11111" else -- S2, AB=11 -> S6
			'0';                            -- cualquier otro caso -> S1

		Q2_o <= Q2;
		Q1_o <= Q1;
		Q0_o <= Q0;

end Behavioral;
