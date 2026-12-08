-- Quartus II VHDL Template
-- Unidad de control (MEF) del generador de secuencias de LEDs
--
--   P0 : Lee ROM      -> la ROM toma la direccion add_rom
--   P1 : Guarda dato  -> guarda el dato de la ROM elegida (A o B)
--   P2 : Enviar RAM   -> escribe el dato en la RAM (WR = '0')
--   P3 : Ajuste       -> pasa a la siguiente posicion de ROM y de RAM
--   P4 : Leer RAM     -> recorre la RAM y la muestra en los LEDs (WR = '1')
--
-- P0 -> P1 -> P2 -> P3 se repite 16 veces (una por dato) y luego pasa a P4.
-- En P4, si select_i cambia, vuelve a P0 y copia la otra rutina.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MEF is
	port
	(
		       clk_i :  in std_logic;
		    enable_i :  in std_logic;
		    select_i :  in std_logic;		-- 0 = ROM A (verde), 1 = ROM B (amarilla)
		     pulso_i :  in std_logic;		-- pulso del divisor: velocidad de los LEDs
		data_rom_a_i :  in std_logic_vector(7 downto 0);
		data_rom_b_i :  in std_logic_vector(7 downto 0);
		   add_rom_o : out std_logic_vector(4 downto 0);
		   add_ram_o : out std_logic_vector(3 downto 0);
		  data_ram_o : out std_logic_vector(7 downto 0);
		        WR_o : out std_logic
	);
end MEF;

architecture Behavioral of MEF is

type nombres_estados is (P0, P1, P2, P3, P4);
signal estado : nombres_estados := P0;

signal add_rom : integer range 0 to 31 := 0;		-- posicion de la ROM
signal add_ram : integer range 0 to 15 := 0;		-- posicion de la RAM
signal dato    : std_logic_vector(7 downto 0) := x"00";
signal rutina  : std_logic := '0';					-- rutina cargada: 0 = A, 1 = B

begin

	process(clk_i)

	begin

		if rising_edge(clk_i) then

			if enable_i = '1' then

				if estado = P0 then		-- Lee ROM

					estado <= P1;

				elsif estado = P1 then	-- Guarda dato

					if rutina = '0' then
						dato <= data_rom_a_i;
					else
						dato <= data_rom_b_i;
					end if;

					estado <= P2;

				elsif estado = P2 then	-- Enviar RAM (WR = '0')

					estado <= P3;

				elsif estado = P3 then	-- Ajuste

					if add_ram < 15 then

						add_ram <= add_ram + 1;

						if (add_rom mod 2) = 0 then
							add_rom <= add_rom + 1;		-- 0 -> 1,  4 -> 5,  2 -> 3 ...
						else
							add_rom <= add_rom + 3;		-- 1 -> 4,  5 -> 8,  3 -> 6 ...
						end if;

						estado <= P0;

					else								-- ya se copiaron los 16 datos

						add_ram <= 0;
						estado  <= P4;

					end if;

				elsif estado = P4 then	-- Leer RAM (WR = '1')

					if select_i /= rutina then		-- se eligio otra rutina

						rutina  <= select_i;
						add_ram <= 0;

						if select_i = '0' then
							add_rom <= 0;					-- ROM A empieza en la posicion 0
						else
							add_rom <= 2;					-- ROM B empieza en la posicion 2
						end if;

						estado <= P0;

					elsif pulso_i = '1' then		-- siguiente dato hacia los LEDs

						if add_ram < 15 then
							add_ram <= add_ram + 1;
						else
							add_ram <= 0;
						end if;

					end if;

				end if;

			end if;

		end if;

	end process;

	add_rom_o  <= std_logic_vector(to_unsigned(add_rom, add_rom_o'length));
	add_ram_o  <= std_logic_vector(to_unsigned(add_ram, add_ram_o'length));
	data_ram_o <= dato;
	      WR_o <= '0' when estado = P2 else '1';		-- solo escribe en P2

end Behavioral;
