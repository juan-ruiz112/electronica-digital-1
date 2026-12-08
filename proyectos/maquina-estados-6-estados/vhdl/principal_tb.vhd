-- Quartus II VHDL Template
-- Testbench de la maquina de estados (S1..S6) escrita directamente con codigo
-- Reloj de 2 ns. Flancos de subida en 1, 3, 5, ... ns;
-- las entradas cambian en ns pares, lejos del flanco de subida.
-- Recorre las 4 combinaciones de AB en S1, S2, S3, S5 y S6.
-- S4 no se puede alcanzar (ninguna flecha llega a S4), por eso no aparece.
-- Simular unos 76 ns.

library ieee;
use ieee.std_logic_1164.all;

entity principal_tb is
	-- port (	);
end principal_tb;

architecture Behavioral of principal_tb is

signal  clk_tb : std_logic := '0';
signal  rst_tb : std_logic := '1';
signal    X_tb : std_logic_vector(1 downto 0) := "00";	-- X_tb(1) = A , X_tb(0) = B
signal salida_tb : std_logic_vector(2 downto 0) := "000";

begin

	clk_tb <= not clk_tb after 1 ns;

	estimulos: process
	begin
		rst_tb <= '1'; X_tb <= "00"; wait for 2 ns; -- reset       -> S1 (010)
		X_tb <= "00"; wait for 2 ns;                -- reset       -> S1 (010)
		rst_tb <= '0'; X_tb <= "00"; wait for 2 ns; -- S1, AB=00   -> S1 (010) (se queda)
		X_tb <= "01"; wait for 2 ns;                -- S1, AB=01   -> S1 (010) (se queda)
		X_tb <= "10"; wait for 2 ns;                -- S1, AB=10   -> S2 (111)
		X_tb <= "00"; wait for 2 ns;                -- S2, AB=00   -> S2 (111) (se queda)
		X_tb <= "10"; wait for 2 ns;                -- S2, AB=10   -> S3 (000)
		X_tb <= "00"; wait for 2 ns;                -- S3, AB=00   -> S3 (000) (se queda)
		X_tb <= "01"; wait for 2 ns;                -- S3, AB=01   -> S2 (111)
		X_tb <= "01"; wait for 2 ns;                -- S2, AB=01   -> S1 (010)
		X_tb <= "10"; wait for 2 ns;                -- S1, AB=10   -> S2 (111)
		X_tb <= "10"; wait for 2 ns;                -- S2, AB=10   -> S3 (000)
		X_tb <= "10"; wait for 2 ns;                -- S3, AB=10   -> S5 (011)
		X_tb <= "01"; wait for 2 ns;                -- S5, AB=01   -> S5 (011) (se queda)
		X_tb <= "10"; wait for 2 ns;                -- S5, AB=10   -> S2 (111)
		X_tb <= "10"; wait for 2 ns;                -- S2, AB=10   -> S3 (000)
		X_tb <= "10"; wait for 2 ns;                -- S3, AB=10   -> S5 (011)
		X_tb <= "00"; wait for 2 ns;                -- S5, AB=00   -> S1 (010)
		X_tb <= "11"; wait for 2 ns;                -- S1, AB=11   -> S6 (110)
		X_tb <= "01"; wait for 2 ns;                -- S6, AB=01   -> S6 (110) (se queda)
		X_tb <= "00"; wait for 2 ns;                -- S6, AB=00   -> S1 (010)
		X_tb <= "10"; wait for 2 ns;                -- S1, AB=10   -> S2 (111)
		X_tb <= "11"; wait for 2 ns;                -- S2, AB=11   -> S6 (110)
		X_tb <= "10"; wait for 2 ns;                -- S6, AB=10   -> S1 (010)
		X_tb <= "10"; wait for 2 ns;                -- S1, AB=10   -> S2 (111)
		X_tb <= "10"; wait for 2 ns;                -- S2, AB=10   -> S3 (000)
		X_tb <= "11"; wait for 2 ns;                -- S3, AB=11   -> S6 (110)
		X_tb <= "11"; wait for 2 ns;                -- S6, AB=11   -> S1 (010)
		X_tb <= "10"; wait for 2 ns;                -- S1, AB=10   -> S2 (111)
		X_tb <= "10"; wait for 2 ns;                -- S2, AB=10   -> S3 (000)
		X_tb <= "10"; wait for 2 ns;                -- S3, AB=10   -> S5 (011)
		X_tb <= "11"; wait for 2 ns;                -- S5, AB=11   -> S6 (110)
		rst_tb <= '1'; X_tb <= "01"; wait for 2 ns; -- reset       -> S1 (010)
		rst_tb <= '0'; X_tb <= "00"; wait for 2 ns; -- S1, AB=00   -> S1 (010) (se queda)
		X_tb <= "00"; wait for 2 ns;                -- S1, AB=00   -> S1 (010) (se queda)
		wait;
	end process;

	principal_tb: entity work.principal port map
	(
		clk_i => clk_tb,
		rst_i => rst_tb,
		X_i	=>	  X_tb,
		salida_o => salida_tb
	);

end Behavioral;
