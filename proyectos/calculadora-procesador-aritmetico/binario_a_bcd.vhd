-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity binario_a_bcd is
    port 
    (
        binario_i      : in  std_logic_vector(15 downto 0);
        decenas_mil_o  : out std_logic_vector(3 downto 0);
        unidades_mil_o : out std_logic_vector(3 downto 0);
        centenas_o     : out std_logic_vector(3 downto 0);
        decenas_o      : out std_logic_vector(3 downto 0);
        unidades_o     : out std_logic_vector(3 downto 0)
    );
end binario_a_bcd;

architecture Behavioral of binario_a_bcd is

    component restador_16bit is
        port
        (
            A_i        : in  std_logic_vector(15 downto 0);
            B_i        : in  std_logic_vector(15 downto 0);
            magnitud_o : out std_logic_vector(15 downto 0);
            signo_o    : out std_logic
        );
    end component;

    signal resta_dm1 : std_logic_vector(15 downto 0);
    signal resta_dm2 : std_logic_vector(15 downto 0);
    signal resta_dm3 : std_logic_vector(15 downto 0);
    signal resta_dm4 : std_logic_vector(15 downto 0);
    signal resta_dm5 : std_logic_vector(15 downto 0);
    signal resta_dm6 : std_logic_vector(15 downto 0);
    signal signo_dm  : std_logic_vector(6 downto 1);
    signal resto_dm  : std_logic_vector(15 downto 0);

    signal resta_um1 : std_logic_vector(15 downto 0);
    signal resta_um2 : std_logic_vector(15 downto 0);
    signal resta_um3 : std_logic_vector(15 downto 0);
    signal resta_um4 : std_logic_vector(15 downto 0);
    signal resta_um5 : std_logic_vector(15 downto 0);
    signal resta_um6 : std_logic_vector(15 downto 0);
    signal resta_um7 : std_logic_vector(15 downto 0);
    signal resta_um8 : std_logic_vector(15 downto 0);
    signal resta_um9 : std_logic_vector(15 downto 0);
    signal signo_um  : std_logic_vector(9 downto 1);
    signal resto_um  : std_logic_vector(15 downto 0);

    signal resta_c1  : std_logic_vector(15 downto 0);
    signal resta_c2  : std_logic_vector(15 downto 0);
    signal resta_c3  : std_logic_vector(15 downto 0);
    signal resta_c4  : std_logic_vector(15 downto 0);
    signal resta_c5  : std_logic_vector(15 downto 0);
    signal resta_c6  : std_logic_vector(15 downto 0);
    signal resta_c7  : std_logic_vector(15 downto 0);
    signal resta_c8  : std_logic_vector(15 downto 0);
    signal resta_c9  : std_logic_vector(15 downto 0);
    signal signo_c   : std_logic_vector(9 downto 1);
    signal resto_c   : std_logic_vector(15 downto 0);

    signal resta_d1  : std_logic_vector(15 downto 0);
    signal resta_d2  : std_logic_vector(15 downto 0);
    signal resta_d3  : std_logic_vector(15 downto 0);
    signal resta_d4  : std_logic_vector(15 downto 0);
    signal resta_d5  : std_logic_vector(15 downto 0);
    signal resta_d6  : std_logic_vector(15 downto 0);
    signal resta_d7  : std_logic_vector(15 downto 0);
    signal resta_d8  : std_logic_vector(15 downto 0);
    signal resta_d9  : std_logic_vector(15 downto 0);
    signal signo_d   : std_logic_vector(9 downto 1);
    signal resto_d   : std_logic_vector(15 downto 0);

begin

    -- decenas de mil
    RESTADOR_DM6 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "1110101001100000", -- 60000
        magnitud_o => resta_dm6,
        signo_o    => signo_dm(6)
    );

    RESTADOR_DM5 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "1100001101010000", -- 50000
        magnitud_o => resta_dm5,
        signo_o    => signo_dm(5)
    );

    RESTADOR_DM4 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "1001110001000000", -- 40000
        magnitud_o => resta_dm4,
        signo_o    => signo_dm(4)
    );

    RESTADOR_DM3 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "0111010100110000", -- 30000
        magnitud_o => resta_dm3,
        signo_o    => signo_dm(3)
    );

    RESTADOR_DM2 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "0100111000100000", -- 20000
        magnitud_o => resta_dm2,
        signo_o    => signo_dm(2)
    );

    RESTADOR_DM1 : restador_16bit port map
    (
        A_i        => binario_i,
        B_i        => "0010011100010000", -- 10000
        magnitud_o => resta_dm1,
        signo_o    => signo_dm(1)
    );

    decenas_mil_o <= "0110" when signo_dm(6) = '0' else
                     "0101" when signo_dm(5) = '0' else
                     "0100" when signo_dm(4) = '0' else
                     "0011" when signo_dm(3) = '0' else
                     "0010" when signo_dm(2) = '0' else
                     "0001" when signo_dm(1) = '0' else
                     "0000";

    resto_dm <= resta_dm6 when signo_dm(6) = '0' else
                resta_dm5 when signo_dm(5) = '0' else
                resta_dm4 when signo_dm(4) = '0' else
                resta_dm3 when signo_dm(3) = '0' else
                resta_dm2 when signo_dm(2) = '0' else
                resta_dm1 when signo_dm(1) = '0' else
                binario_i;

    -- unidades de mil
    RESTADOR_UM9 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0010001100101000", -- 9000
        magnitud_o => resta_um9,
        signo_o    => signo_um(9)
    );

    RESTADOR_UM8 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0001111101000000", -- 8000
        magnitud_o => resta_um8,
        signo_o    => signo_um(8)
    );

    RESTADOR_UM7 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0001101101011000", -- 7000
        magnitud_o => resta_um7,
        signo_o    => signo_um(7)
    );

    RESTADOR_UM6 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0001011101110000", -- 6000
        magnitud_o => resta_um6,
        signo_o    => signo_um(6)
    );

    RESTADOR_UM5 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0001001110001000", -- 5000
        magnitud_o => resta_um5,
        signo_o    => signo_um(5)
    );

    RESTADOR_UM4 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0000111110100000", -- 4000
        magnitud_o => resta_um4,
        signo_o    => signo_um(4)
    );

    RESTADOR_UM3 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0000101110111000", -- 3000
        magnitud_o => resta_um3,
        signo_o    => signo_um(3)
    );

    RESTADOR_UM2 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0000011111010000", -- 2000
        magnitud_o => resta_um2,
        signo_o    => signo_um(2)
    );

    RESTADOR_UM1 : restador_16bit port map
    (
        A_i        => resto_dm,
        B_i        => "0000001111101000", -- 1000
        magnitud_o => resta_um1,
        signo_o    => signo_um(1)
    );

    unidades_mil_o <= "1001" when signo_um(9) = '0' else
                      "1000" when signo_um(8) = '0' else
                      "0111" when signo_um(7) = '0' else
                      "0110" when signo_um(6) = '0' else
                      "0101" when signo_um(5) = '0' else
                      "0100" when signo_um(4) = '0' else
                      "0011" when signo_um(3) = '0' else
                      "0010" when signo_um(2) = '0' else
                      "0001" when signo_um(1) = '0' else
                      "0000";

    resto_um <= resta_um9 when signo_um(9) = '0' else
                resta_um8 when signo_um(8) = '0' else
                resta_um7 when signo_um(7) = '0' else
                resta_um6 when signo_um(6) = '0' else
                resta_um5 when signo_um(5) = '0' else
                resta_um4 when signo_um(4) = '0' else
                resta_um3 when signo_um(3) = '0' else
                resta_um2 when signo_um(2) = '0' else
                resta_um1 when signo_um(1) = '0' else
                resto_dm;

    -- centenas
    RESTADOR_C9 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000001110000100", -- 900
        magnitud_o => resta_c9,
        signo_o    => signo_c(9)
    );

    RESTADOR_C8 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000001100100000", -- 800
        magnitud_o => resta_c8,
        signo_o    => signo_c(8)
    );

    RESTADOR_C7 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000001010111100", -- 700
        magnitud_o => resta_c7,
        signo_o    => signo_c(7)
    );

    RESTADOR_C6 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000001001011000", -- 600
        magnitud_o => resta_c6,
        signo_o    => signo_c(6)
    );

    RESTADOR_C5 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000000111110100", -- 500
        magnitud_o => resta_c5,
        signo_o    => signo_c(5)
    );

    RESTADOR_C4 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000000110010000", -- 400
        magnitud_o => resta_c4,
        signo_o    => signo_c(4)
    );

    RESTADOR_C3 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000000100101100", -- 300
        magnitud_o => resta_c3,
        signo_o    => signo_c(3)
    );

    RESTADOR_C2 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000000011001000", -- 200
        magnitud_o => resta_c2,
        signo_o    => signo_c(2)
    );

    RESTADOR_C1 : restador_16bit port map
    (
        A_i        => resto_um,
        B_i        => "0000000001100100", -- 100
        magnitud_o => resta_c1,
        signo_o    => signo_c(1)
    );

    centenas_o <= "1001" when signo_c(9) = '0' else
                  "1000" when signo_c(8) = '0' else
                  "0111" when signo_c(7) = '0' else
                  "0110" when signo_c(6) = '0' else
                  "0101" when signo_c(5) = '0' else
                  "0100" when signo_c(4) = '0' else
                  "0011" when signo_c(3) = '0' else
                  "0010" when signo_c(2) = '0' else
                  "0001" when signo_c(1) = '0' else
                  "0000";

    resto_c <= resta_c9 when signo_c(9) = '0' else
               resta_c8 when signo_c(8) = '0' else
               resta_c7 when signo_c(7) = '0' else
               resta_c6 when signo_c(6) = '0' else
               resta_c5 when signo_c(5) = '0' else
               resta_c4 when signo_c(4) = '0' else
               resta_c3 when signo_c(3) = '0' else
               resta_c2 when signo_c(2) = '0' else
               resta_c1 when signo_c(1) = '0' else
               resto_um;

    -- decenas
    RESTADOR_D9 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000001011010", -- 90
        magnitud_o => resta_d9,
        signo_o    => signo_d(9)
    );

    RESTADOR_D8 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000001010000", -- 80
        magnitud_o => resta_d8,
        signo_o    => signo_d(8)
    );

    RESTADOR_D7 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000001000110", -- 70
        magnitud_o => resta_d7,
        signo_o    => signo_d(7)
    );

    RESTADOR_D6 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000111100", -- 60
        magnitud_o => resta_d6,
        signo_o    => signo_d(6)
    );

    RESTADOR_D5 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000110010", -- 50
        magnitud_o => resta_d5,
        signo_o    => signo_d(5)
    );

    RESTADOR_D4 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000101000", -- 40
        magnitud_o => resta_d4,
        signo_o    => signo_d(4)
    );

    RESTADOR_D3 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000011110", -- 30
        magnitud_o => resta_d3,
        signo_o    => signo_d(3)
    );

    RESTADOR_D2 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000010100", -- 20
        magnitud_o => resta_d2,
        signo_o    => signo_d(2)
    );

    RESTADOR_D1 : restador_16bit port map
    (
        A_i        => resto_c,
        B_i        => "0000000000001010", -- 10
        magnitud_o => resta_d1,
        signo_o    => signo_d(1)
    );

    decenas_o <= "1001" when signo_d(9) = '0' else
                 "1000" when signo_d(8) = '0' else
                 "0111" when signo_d(7) = '0' else
                 "0110" when signo_d(6) = '0' else
                 "0101" when signo_d(5) = '0' else
                 "0100" when signo_d(4) = '0' else
                 "0011" when signo_d(3) = '0' else
                 "0010" when signo_d(2) = '0' else
                 "0001" when signo_d(1) = '0' else
                 "0000";

    resto_d <= resta_d9 when signo_d(9) = '0' else
               resta_d8 when signo_d(8) = '0' else
               resta_d7 when signo_d(7) = '0' else
               resta_d6 when signo_d(6) = '0' else
               resta_d5 when signo_d(5) = '0' else
               resta_d4 when signo_d(4) = '0' else
               resta_d3 when signo_d(3) = '0' else
               resta_d2 when signo_d(2) = '0' else
               resta_d1 when signo_d(1) = '0' else
               resto_c;

    -- unidades
    unidades_o <= resto_d(3 downto 0);

end Behavioral;
