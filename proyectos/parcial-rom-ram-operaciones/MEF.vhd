library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MEF is
	port
	(
		           clk_i :  in std_logic;
		      data_rom_i :  in std_logic_vector(3 downto 0);
		   data_rom_op_i :  in std_logic_vector(1 downto 0);
		     resultado_i :  in std_logic_vector(7 downto 0);
		       add_rom_o : out std_logic_vector(4 downto 0);
		       add_ram_o : out std_logic_vector(3 downto 0);
		      dato_par_o : out std_logic_vector(3 downto 0);
		    dato_impar_o : out std_logic_vector(3 downto 0);
		     operacion_o : out std_logic_vector(1 downto 0);
		      data_ram_o : out std_logic_vector(7 downto 0);
		            WR_o : out std_logic;
		     operandos_o : out std_logic_vector(7 downto 0);
		       ledr_on_o : out std_logic;
		       ledg_on_o : out std_logic;
		   displays_on_o : out std_logic
	);
end MEF;

architecture Behavioral of MEF is

type nombres_estados is (P0, P1, P2, P3, P4, P5, P6, P7, P8, P9, P10);
signal estado : nombres_estados := P0;

signal add_rom    : integer range 0 to 31 := 0;
signal add_ram    : integer range 0 to 15 := 0;
signal dato_par   : std_logic_vector(3 downto 0) := "0000";
signal dato_impar : std_logic_vector(3 downto 0) := "0000";
signal operacion  : std_logic_vector(1 downto 0) := "00";
signal resultado  : std_logic_vector(7 downto 0) := x"00";
signal operandos  : std_logic_vector(7 downto 0) := x"00";

begin

	process(clk_i)

	begin

		if rising_edge(clk_i) then

			if estado = P0 then			-- Lee ROM datos (posicion par)

				estado <= P1;

			elsif estado = P1 then		-- Guarda dato par

				dato_par <= data_rom_i;
				add_rom  <= add_rom + 1;

				estado <= P2;

			elsif estado = P2 then		-- Lee ROM datos (posicion impar)

				estado <= P3;

			elsif estado = P3 then		-- Guarda dato impar

				dato_impar <= data_rom_i;
				operandos  <= dato_par & data_rom_i;

				estado <= P4;

			elsif estado = P4 then		-- Lee ROM operaciones

				estado <= P5;

			elsif estado = P5 then		-- Guarda operacion

				operacion <= data_rom_op_i;

				estado <= P6;

			elsif estado = P6 then		-- Opera

				resultado <= resultado_i;

				estado <= P7;

			elsif estado = P7 then		-- Enviar RAM (WR = '0')

				estado <= P8;

			elsif estado = P8 then		-- Ajuste

				if add_ram < 15 then
					add_ram <= add_ram + 1;
					add_rom <= add_rom + 1;
					estado  <= P0;
				else
					add_ram <= 0;
					add_rom <= 0;
					estado  <= P9;
				end if;

			elsif estado = P9 then		-- Leer RAM: resultados en los LEDs verdes

				if add_ram < 15 then
					add_ram <= add_ram + 1;
				else
					add_ram <= 0;
					estado  <= P10;
				end if;

			elsif estado = P10 then		-- Leer RAM: resultados en los displays

				if add_ram < 15 then
					add_ram <= add_ram + 1;
				else
					add_ram   <= 0;
					operandos <= x"00";
					estado    <= P0;
				end if;

			end if;

		end if;

	end process;

	    add_rom_o <= std_logic_vector(to_unsigned(add_rom, add_rom_o'length));
	    add_ram_o <= std_logic_vector(to_unsigned(add_ram, add_ram_o'length));
	   dato_par_o <= dato_par;
	 dato_impar_o <= dato_impar;
	  operacion_o <= operacion;
	   data_ram_o <= resultado;
	  operandos_o <= operandos;
	         WR_o <= '0' when estado = P7  else '1';
	    ledr_on_o <= '0' when estado = P9 or estado = P10 else '1';
	    ledg_on_o <= '1' when estado = P9  else '0';
	displays_on_o <= '1' when estado = P10 else '0';

end Behavioral;
