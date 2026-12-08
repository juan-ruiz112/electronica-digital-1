-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity tb_principal is
-- testbench sin puertos de entrada/salida
end tb_principal;

architecture Behavioral of tb_principal is

    -- senales para conectar al principal
    signal SW   : std_logic_vector(9 downto 0) := (others => '0');
    signal KEY  : std_logic_vector(3 downto 0) := "1111";
    signal LEDR : std_logic_vector(9 downto 0);
    signal LEDG : std_logic_vector(7 downto 0);
    signal HEX0 : std_logic_vector(6 downto 0);
    signal HEX1 : std_logic_vector(6 downto 0);
    signal HEX2 : std_logic_vector(6 downto 0);
    signal HEX3 : std_logic_vector(6 downto 0);

    -- displays de la protoboard
    signal seg_dm    : std_logic_vector(6 downto 0);   -- decenas de mil
    signal seg_signo : std_logic_vector(6 downto 0);   -- signo

begin

    -- instanciacion del principal
    UUT: entity work.principal port map
    (
        KEY         => KEY,
        SW          => SW,
        HEX0        => HEX0,
        HEX1        => HEX1,
        HEX2        => HEX2,
        HEX3        => HEX3,
        LEDR        => LEDR,
        LEDG        => LEDG,
        seg_a_dm    => seg_dm(0),
        seg_b_dm    => seg_dm(1),
        seg_c_dm    => seg_dm(2),
        seg_d_dm    => seg_dm(3),
        seg_e_dm    => seg_dm(4),
        seg_f_dm    => seg_dm(5),
        seg_g_dm    => seg_dm(6),
        seg_a_signo => seg_signo(0),
        seg_b_signo => seg_signo(1),
        seg_c_signo => seg_signo(2),
        seg_d_signo => seg_signo(3),
        seg_e_signo => seg_signo(4),
        seg_f_signo => seg_signo(5),
        seg_g_signo => seg_signo(6)
    );

    -- proceso de generacion de estimulos
    stim_proc: process
    begin
        -- PASO 1: CARGA DE LOS DATOS DE 7 BITS EN CADA REGISTRO
        -- A = 12 ("0001100") -> SW(9..7) = "000"
        SW <= "000" & "0001100";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- B = 10 ("0001010") -> SW(9..7) = "001"
        SW <= "001" & "0001010";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- C = 5 ("0000101") -> SW(9..7) = "010"
        SW <= "010" & "0000101";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- D = 20 ("0010100") -> SW(9..7) = "011"
        SW <= "011" & "0010100";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- E = 100 ("1100100") -> SW(9..7) = "100"
        SW <= "100" & "1100100";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- F = 99 ("1100011") -> SW(9..7) = "101"
        SW <= "101" & "1100011";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- PASO 2: RETENCION Y REPOSO DE SWITCHES
        SW <= "000" & "0000000";
        wait for 20 ns;

        -- PASO 3: LECTURA DE LOS REGISTROS GUARDADOS CON KEY(2)
        KEY <= "1011";

        -- leer A
        SW <= "000" & "0000000";
        wait for 30 ns;

        -- leer B
        SW <= "001" & "0000000";
        wait for 30 ns;

        -- leer C
        SW <= "010" & "0000000";
        wait for 30 ns;

        -- leer D
        SW <= "011" & "0000000";
        wait for 30 ns;

        -- leer E
        SW <= "100" & "0000000";
        wait for 30 ns;

        -- leer F
        SW <= "101" & "0000000";
        wait for 30 ns;

        -- PASO 4: LECTURA DEL RESULTADO FINAL
        -- E > F: (12 - 10) + 5 x 20 = 102
        -- sin botones
        KEY <= "1111";
        wait for 30 ns;

        -- KEY(1)
        KEY <= "1101";
        wait for 30 ns;

        -- KEY(3)
        KEY <= "0111";
        wait for 30 ns;

        -- KEY(1) y KEY(2)
        KEY <= "1001";
        wait for 30 ns;

        -- PASO 5: SE CAMBIA B = 100 Y DESPUES F = 100 (E = F, da -2200)
        KEY <= "1111";
        SW <= "001" & "1100100";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 30 ns;

        SW <= "101" & "1100100";
        wait for 20 ns;
        KEY <= "1110";
        wait for 20 ns;
        KEY <= "1111";
        wait for 20 ns;

        -- reposo
        SW <= "000" & "0000000";
        wait for 50 ns;

        -- volver a reposo
        KEY <= "1111";
        wait;
    end process;

end Behavioral;
