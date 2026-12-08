-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity sumador_16bit is
    port 
    (
        A_i    : in  std_logic_vector(15 downto 0);
        B_i    : in  std_logic_vector(15 downto 0);
        suma_o : out std_logic_vector(16 downto 0)
    );
end sumador_16bit;

architecture Behavioral of sumador_16bit is

    component semisumador is
        port
        (
            a_i       : in  std_logic;
            b_i       : in  std_logic;
            suma_o    : out std_logic;
            acarreo_o : out std_logic
        );
    end component;

    component sumador_completo is
        port
        (
            a_i       : in  std_logic;
            b_i       : in  std_logic;
            acarreo_i : in  std_logic;
            suma_o    : out std_logic;
            acarreo_o : out std_logic
        );
    end component;

    signal acarreo : std_logic_vector(16 downto 1);

begin

    BIT0 : semisumador port map
    (
        a_i       => A_i(0),
        b_i       => B_i(0),
        suma_o    => suma_o(0),
        acarreo_o => acarreo(1)
    );

    BIT1 : sumador_completo port map
    (
        a_i       => A_i(1),
        b_i       => B_i(1),
        acarreo_i => acarreo(1),
        suma_o    => suma_o(1),
        acarreo_o => acarreo(2)
    );

    BIT2 : sumador_completo port map
    (
        a_i       => A_i(2),
        b_i       => B_i(2),
        acarreo_i => acarreo(2),
        suma_o    => suma_o(2),
        acarreo_o => acarreo(3)
    );

    BIT3 : sumador_completo port map
    (
        a_i       => A_i(3),
        b_i       => B_i(3),
        acarreo_i => acarreo(3),
        suma_o    => suma_o(3),
        acarreo_o => acarreo(4)
    );

    BIT4 : sumador_completo port map
    (
        a_i       => A_i(4),
        b_i       => B_i(4),
        acarreo_i => acarreo(4),
        suma_o    => suma_o(4),
        acarreo_o => acarreo(5)
    );

    BIT5 : sumador_completo port map
    (
        a_i       => A_i(5),
        b_i       => B_i(5),
        acarreo_i => acarreo(5),
        suma_o    => suma_o(5),
        acarreo_o => acarreo(6)
    );

    BIT6 : sumador_completo port map
    (
        a_i       => A_i(6),
        b_i       => B_i(6),
        acarreo_i => acarreo(6),
        suma_o    => suma_o(6),
        acarreo_o => acarreo(7)
    );

    BIT7 : sumador_completo port map
    (
        a_i       => A_i(7),
        b_i       => B_i(7),
        acarreo_i => acarreo(7),
        suma_o    => suma_o(7),
        acarreo_o => acarreo(8)
    );

    BIT8 : sumador_completo port map
    (
        a_i       => A_i(8),
        b_i       => B_i(8),
        acarreo_i => acarreo(8),
        suma_o    => suma_o(8),
        acarreo_o => acarreo(9)
    );

    BIT9 : sumador_completo port map
    (
        a_i       => A_i(9),
        b_i       => B_i(9),
        acarreo_i => acarreo(9),
        suma_o    => suma_o(9),
        acarreo_o => acarreo(10)
    );

    BIT10 : sumador_completo port map
    (
        a_i       => A_i(10),
        b_i       => B_i(10),
        acarreo_i => acarreo(10),
        suma_o    => suma_o(10),
        acarreo_o => acarreo(11)
    );

    BIT11 : sumador_completo port map
    (
        a_i       => A_i(11),
        b_i       => B_i(11),
        acarreo_i => acarreo(11),
        suma_o    => suma_o(11),
        acarreo_o => acarreo(12)
    );

    BIT12 : sumador_completo port map
    (
        a_i       => A_i(12),
        b_i       => B_i(12),
        acarreo_i => acarreo(12),
        suma_o    => suma_o(12),
        acarreo_o => acarreo(13)
    );

    BIT13 : sumador_completo port map
    (
        a_i       => A_i(13),
        b_i       => B_i(13),
        acarreo_i => acarreo(13),
        suma_o    => suma_o(13),
        acarreo_o => acarreo(14)
    );

    BIT14 : sumador_completo port map
    (
        a_i       => A_i(14),
        b_i       => B_i(14),
        acarreo_i => acarreo(14),
        suma_o    => suma_o(14),
        acarreo_o => acarreo(15)
    );

    BIT15 : sumador_completo port map
    (
        a_i       => A_i(15),
        b_i       => B_i(15),
        acarreo_i => acarreo(15),
        suma_o    => suma_o(15),
        acarreo_o => acarreo(16)
    );

    suma_o(16) <= acarreo(16);

end Behavioral;
