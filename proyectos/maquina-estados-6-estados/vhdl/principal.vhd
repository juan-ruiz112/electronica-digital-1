-- Quartus II VHDL Template
-- Maquina de estados escrita directamente con codigo (sin componentes de flip-flop)
-- Quartus arma solo los 3 flip-flops del registro 'estado'.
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
-- salida_o = codigo del estado actual (el numero de cada estado en el diagrama)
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
		clk_i, rst_i	: in std_logic;
		X_i				: in std_logic_vector(1 downto 0);		-- X_i(1) = A , X_i(0) = B
		salida_o			: out std_logic_vector(2 downto 0)
	);
end principal;


architecture Behavioral of principal is

constant S1 : std_logic_vector(2 downto 0) := "010";		-- INICIO
constant S2 : std_logic_vector(2 downto 0) := "111";		-- PREPARADO
constant S3 : std_logic_vector(2 downto 0) := "000";		-- PROCESANDO
constant S4 : std_logic_vector(2 downto 0) := "100";		-- ESPERA
constant S5 : std_logic_vector(2 downto 0) := "011";		-- COMPLETADO
constant S6 : std_logic_vector(2 downto 0) := "110";		-- ERROR

signal estado : std_logic_vector(2 downto 0) := S1;		-- arranca en S1


begin

	process (clk_i)
	begin

		if rising_edge (clk_i) then

			if rst_i = '1' then

					estado <= S1;

			elsif estado = S1 then			-- S1 INICIO

					if X_i = "00" then
						 estado <= S1;
					elsif X_i = "01" then
						 estado <= S1;
					elsif X_i = "10" then
						 estado <= S2;
					elsif X_i = "11" then
						 estado <= S6;
					end if;

			elsif estado = S2 then			-- S2 PREPARADO

					if X_i = "00" then
						 estado <= S2;
					elsif X_i = "01" then
						 estado <= S1;
					elsif X_i = "10" then
						 estado <= S3;
					elsif X_i = "11" then
						 estado <= S6;
					end if;

			elsif estado = S3 then			-- S3 PROCESANDO

					if X_i = "00" then
						 estado <= S3;
					elsif X_i = "01" then
						 estado <= S2;
					elsif X_i = "10" then
						 estado <= S5;
					elsif X_i = "11" then
						 estado <= S6;
					end if;

			elsif estado = S4 then			-- S4 ESPERA

					if X_i = "00" then
						 estado <= S1;
					elsif X_i = "01" then
						 estado <= S4;
					elsif X_i = "10" then
						 estado <= S5;
					elsif X_i = "11" then
						 estado <= S6;
					end if;

			elsif estado = S5 then			-- S5 COMPLETADO

					if X_i = "00" then
						 estado <= S1;
					elsif X_i = "01" then
						 estado <= S5;
					elsif X_i = "10" then
						 estado <= S2;
					elsif X_i = "11" then
						 estado <= S6;
					end if;

			elsif estado = S6 then			-- S6 ERROR

					if X_i = "00" then
						 estado <= S1;
					elsif X_i = "01" then
						 estado <= S6;
					elsif X_i = "10" then
						 estado <= S1;
					elsif X_i = "11" then
						 estado <= S1;
					end if;

			else										-- 001 y 101 no se usan

					estado <= S1;

			end if;

		end if;

	end process;

	salida_o <= estado;		-- la salida de cada estado es su propio codigo

end Behavioral;
