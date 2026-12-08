library ieee;
use ieee.std_logic_1164.all;

entity sumador_4bit is
    port 
    (
        A_i    : in  std_logic_vector(3 downto 0);
        B_i    : in  std_logic_vector(3 downto 0);
        suma_o : out std_logic_vector(4 downto 0)
    );
end sumador_4bit;

architecture Behavioral of sumador_4bit is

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

    signal acarreo : std_logic_vector(4 downto 1);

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

    suma_o(4) <= acarreo(4);

end Behavioral;
