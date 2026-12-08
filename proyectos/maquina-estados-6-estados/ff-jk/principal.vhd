-- Quartus II VHDL Template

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

component FFJK is
	port
	(
		clk_i, J_i, K_i :	in 	std_logic;
		            Q_o :	out	std_logic
	);
end component;

signal Q2, Q1, Q0 : std_logic:= '0';		-- estado actual (salidas de los FF)
signal J2, K2, J1, K1, J0, K0 : std_logic:= '0';		-- entradas J y K de los FF
signal entrada : std_logic_vector(4 downto 0):= "00000";


begin

	FFJK2: FFJK port map
	(
		clk_i => clk_i,
		J_i   =>    J2,
		K_i   =>    K2,
		Q_o 	=>    Q2
	);

	FFJK1: FFJK port map
	(
		clk_i => clk_i,
		J_i   =>    J1,
		K_i   =>    K1,
		Q_o 	=>    Q1
	);

	FFJK0: FFJK port map
	(
		clk_i => clk_i,
		J_i   =>    J0,
		K_i   =>    K0,
		Q_o 	=>    Q0
	);

	--          Q2   Q1   Q0   A  B
	entrada <= Q2 & Q1 & Q0 & X_i;

	-- ===== Flip-flop 2 (Q2) =====
	J2 <= '0' when rst_i   = '1'     else -- reset -> S1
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
			'0' when entrada = "10000" else -- S4, AB=00 -> S1  (X)
			'0' when entrada = "10001" else -- S4, AB=01 -> S4  (X)
			'0' when entrada = "10010" else -- S4, AB=10 -> S5  (X)
			'0' when entrada = "10011" else -- S4, AB=11 -> S6  (X)
			'0' when entrada = "10100" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10101" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10110" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10111" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "11000" else -- S6, AB=00 -> S1  (X)
			'0' when entrada = "11001" else -- S6, AB=01 -> S6  (X)
			'0' when entrada = "11010" else -- S6, AB=10 -> S1  (X)
			'0' when entrada = "11011" else -- S6, AB=11 -> S1  (X)
			'0' when entrada = "11100" else -- S2, AB=00 -> S2  (X)
			'0' when entrada = "11101" else -- S2, AB=01 -> S1  (X)
			'0' when entrada = "11110" else -- S2, AB=10 -> S3  (X)
			'0' when entrada = "11111" else -- S2, AB=11 -> S6  (X)
			'0';                            -- cualquier otro caso -> S1

	K2 <= '1' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3  (X)
			'0' when entrada = "00001" else -- S3, AB=01 -> S2  (X)
			'0' when entrada = "00010" else -- S3, AB=10 -> S5  (X)
			'0' when entrada = "00011" else -- S3, AB=11 -> S6  (X)
			'0' when entrada = "00100" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00101" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00110" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00111" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "01000" else -- S1, AB=00 -> S1  (X)
			'0' when entrada = "01001" else -- S1, AB=01 -> S1  (X)
			'0' when entrada = "01010" else -- S1, AB=10 -> S2  (X)
			'0' when entrada = "01011" else -- S1, AB=11 -> S6  (X)
			'0' when entrada = "01100" else -- S5, AB=00 -> S1  (X)
			'0' when entrada = "01101" else -- S5, AB=01 -> S5  (X)
			'0' when entrada = "01110" else -- S5, AB=10 -> S2  (X)
			'0' when entrada = "01111" else -- S5, AB=11 -> S6  (X)
			'1' when entrada = "10000" else -- S4, AB=00 -> S1
			'0' when entrada = "10001" else -- S4, AB=01 -> S4
			'1' when entrada = "10010" else -- S4, AB=10 -> S5
			'0' when entrada = "10011" else -- S4, AB=11 -> S6
			'1' when entrada = "10100" else -- 101 (no usado) -> S1
			'1' when entrada = "10101" else -- 101 (no usado) -> S1
			'1' when entrada = "10110" else -- 101 (no usado) -> S1
			'1' when entrada = "10111" else -- 101 (no usado) -> S1
			'1' when entrada = "11000" else -- S6, AB=00 -> S1
			'0' when entrada = "11001" else -- S6, AB=01 -> S6
			'1' when entrada = "11010" else -- S6, AB=10 -> S1
			'1' when entrada = "11011" else -- S6, AB=11 -> S1
			'0' when entrada = "11100" else -- S2, AB=00 -> S2
			'1' when entrada = "11101" else -- S2, AB=01 -> S1
			'1' when entrada = "11110" else -- S2, AB=10 -> S3
			'0' when entrada = "11111" else -- S2, AB=11 -> S6
			'1';                            -- cualquier otro caso -> S1

	-- ===== Flip-flop 1 (Q1) =====
	J1 <= '1' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3
			'1' when entrada = "00001" else -- S3, AB=01 -> S2
			'1' when entrada = "00010" else -- S3, AB=10 -> S5
			'1' when entrada = "00011" else -- S3, AB=11 -> S6
			'1' when entrada = "00100" else -- 001 (no usado) -> S1
			'1' when entrada = "00101" else -- 001 (no usado) -> S1
			'1' when entrada = "00110" else -- 001 (no usado) -> S1
			'1' when entrada = "00111" else -- 001 (no usado) -> S1
			'0' when entrada = "01000" else -- S1, AB=00 -> S1  (X)
			'0' when entrada = "01001" else -- S1, AB=01 -> S1  (X)
			'0' when entrada = "01010" else -- S1, AB=10 -> S2  (X)
			'0' when entrada = "01011" else -- S1, AB=11 -> S6  (X)
			'0' when entrada = "01100" else -- S5, AB=00 -> S1  (X)
			'0' when entrada = "01101" else -- S5, AB=01 -> S5  (X)
			'0' when entrada = "01110" else -- S5, AB=10 -> S2  (X)
			'0' when entrada = "01111" else -- S5, AB=11 -> S6  (X)
			'1' when entrada = "10000" else -- S4, AB=00 -> S1
			'0' when entrada = "10001" else -- S4, AB=01 -> S4
			'1' when entrada = "10010" else -- S4, AB=10 -> S5
			'1' when entrada = "10011" else -- S4, AB=11 -> S6
			'1' when entrada = "10100" else -- 101 (no usado) -> S1
			'1' when entrada = "10101" else -- 101 (no usado) -> S1
			'1' when entrada = "10110" else -- 101 (no usado) -> S1
			'1' when entrada = "10111" else -- 101 (no usado) -> S1
			'0' when entrada = "11000" else -- S6, AB=00 -> S1  (X)
			'0' when entrada = "11001" else -- S6, AB=01 -> S6  (X)
			'0' when entrada = "11010" else -- S6, AB=10 -> S1  (X)
			'0' when entrada = "11011" else -- S6, AB=11 -> S1  (X)
			'0' when entrada = "11100" else -- S2, AB=00 -> S2  (X)
			'0' when entrada = "11101" else -- S2, AB=01 -> S1  (X)
			'0' when entrada = "11110" else -- S2, AB=10 -> S3  (X)
			'0' when entrada = "11111" else -- S2, AB=11 -> S6  (X)
			'1';                            -- cualquier otro caso -> S1

	K1 <= '0' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3  (X)
			'0' when entrada = "00001" else -- S3, AB=01 -> S2  (X)
			'0' when entrada = "00010" else -- S3, AB=10 -> S5  (X)
			'0' when entrada = "00011" else -- S3, AB=11 -> S6  (X)
			'0' when entrada = "00100" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00101" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00110" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00111" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "01000" else -- S1, AB=00 -> S1
			'0' when entrada = "01001" else -- S1, AB=01 -> S1
			'0' when entrada = "01010" else -- S1, AB=10 -> S2
			'0' when entrada = "01011" else -- S1, AB=11 -> S6
			'0' when entrada = "01100" else -- S5, AB=00 -> S1
			'0' when entrada = "01101" else -- S5, AB=01 -> S5
			'0' when entrada = "01110" else -- S5, AB=10 -> S2
			'0' when entrada = "01111" else -- S5, AB=11 -> S6
			'0' when entrada = "10000" else -- S4, AB=00 -> S1  (X)
			'0' when entrada = "10001" else -- S4, AB=01 -> S4  (X)
			'0' when entrada = "10010" else -- S4, AB=10 -> S5  (X)
			'0' when entrada = "10011" else -- S4, AB=11 -> S6  (X)
			'0' when entrada = "10100" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10101" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10110" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10111" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "11000" else -- S6, AB=00 -> S1
			'0' when entrada = "11001" else -- S6, AB=01 -> S6
			'0' when entrada = "11010" else -- S6, AB=10 -> S1
			'0' when entrada = "11011" else -- S6, AB=11 -> S1
			'0' when entrada = "11100" else -- S2, AB=00 -> S2
			'0' when entrada = "11101" else -- S2, AB=01 -> S1
			'1' when entrada = "11110" else -- S2, AB=10 -> S3
			'0' when entrada = "11111" else -- S2, AB=11 -> S6
			'0';                            -- cualquier otro caso -> S1

	-- ===== Flip-flop 0 (Q0) =====
	J0 <= '0' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3
			'1' when entrada = "00001" else -- S3, AB=01 -> S2
			'1' when entrada = "00010" else -- S3, AB=10 -> S5
			'0' when entrada = "00011" else -- S3, AB=11 -> S6
			'0' when entrada = "00100" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00101" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00110" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "00111" else -- 001 (no usado) -> S1  (X)
			'0' when entrada = "01000" else -- S1, AB=00 -> S1
			'0' when entrada = "01001" else -- S1, AB=01 -> S1
			'1' when entrada = "01010" else -- S1, AB=10 -> S2
			'0' when entrada = "01011" else -- S1, AB=11 -> S6
			'0' when entrada = "01100" else -- S5, AB=00 -> S1  (X)
			'0' when entrada = "01101" else -- S5, AB=01 -> S5  (X)
			'0' when entrada = "01110" else -- S5, AB=10 -> S2  (X)
			'0' when entrada = "01111" else -- S5, AB=11 -> S6  (X)
			'0' when entrada = "10000" else -- S4, AB=00 -> S1
			'0' when entrada = "10001" else -- S4, AB=01 -> S4
			'1' when entrada = "10010" else -- S4, AB=10 -> S5
			'0' when entrada = "10011" else -- S4, AB=11 -> S6
			'0' when entrada = "10100" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10101" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10110" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "10111" else -- 101 (no usado) -> S1  (X)
			'0' when entrada = "11000" else -- S6, AB=00 -> S1
			'0' when entrada = "11001" else -- S6, AB=01 -> S6
			'0' when entrada = "11010" else -- S6, AB=10 -> S1
			'0' when entrada = "11011" else -- S6, AB=11 -> S1
			'0' when entrada = "11100" else -- S2, AB=00 -> S2  (X)
			'0' when entrada = "11101" else -- S2, AB=01 -> S1  (X)
			'0' when entrada = "11110" else -- S2, AB=10 -> S3  (X)
			'0' when entrada = "11111" else -- S2, AB=11 -> S6  (X)
			'0';                            -- cualquier otro caso -> S1

	K0 <= '1' when rst_i   = '1'     else -- reset -> S1
			'0' when entrada = "00000" else -- S3, AB=00 -> S3  (X)
			'0' when entrada = "00001" else -- S3, AB=01 -> S2  (X)
			'0' when entrada = "00010" else -- S3, AB=10 -> S5  (X)
			'0' when entrada = "00011" else -- S3, AB=11 -> S6  (X)
			'1' when entrada = "00100" else -- 001 (no usado) -> S1
			'1' when entrada = "00101" else -- 001 (no usado) -> S1
			'1' when entrada = "00110" else -- 001 (no usado) -> S1
			'1' when entrada = "00111" else -- 001 (no usado) -> S1
			'0' when entrada = "01000" else -- S1, AB=00 -> S1  (X)
			'0' when entrada = "01001" else -- S1, AB=01 -> S1  (X)
			'0' when entrada = "01010" else -- S1, AB=10 -> S2  (X)
			'0' when entrada = "01011" else -- S1, AB=11 -> S6  (X)
			'1' when entrada = "01100" else -- S5, AB=00 -> S1
			'0' when entrada = "01101" else -- S5, AB=01 -> S5
			'0' when entrada = "01110" else -- S5, AB=10 -> S2
			'1' when entrada = "01111" else -- S5, AB=11 -> S6
			'0' when entrada = "10000" else -- S4, AB=00 -> S1  (X)
			'0' when entrada = "10001" else -- S4, AB=01 -> S4  (X)
			'0' when entrada = "10010" else -- S4, AB=10 -> S5  (X)
			'0' when entrada = "10011" else -- S4, AB=11 -> S6  (X)
			'1' when entrada = "10100" else -- 101 (no usado) -> S1
			'1' when entrada = "10101" else -- 101 (no usado) -> S1
			'1' when entrada = "10110" else -- 101 (no usado) -> S1
			'1' when entrada = "10111" else -- 101 (no usado) -> S1
			'0' when entrada = "11000" else -- S6, AB=00 -> S1  (X)
			'0' when entrada = "11001" else -- S6, AB=01 -> S6  (X)
			'0' when entrada = "11010" else -- S6, AB=10 -> S1  (X)
			'0' when entrada = "11011" else -- S6, AB=11 -> S1  (X)
			'0' when entrada = "11100" else -- S2, AB=00 -> S2
			'1' when entrada = "11101" else -- S2, AB=01 -> S1
			'1' when entrada = "11110" else -- S2, AB=10 -> S3
			'1' when entrada = "11111" else -- S2, AB=11 -> S6
			'1';                            -- cualquier otro caso -> S1

		Q2_o <= Q2;
		Q1_o <= Q1;
		Q0_o <= Q0;

end Behavioral;
