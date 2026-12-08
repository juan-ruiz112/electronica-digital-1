library ieee;
use ieee.std_logic_1164.all;

entity comparador_4bit is
    port 
    (
        A_i   : in  std_logic_vector(3 downto 0);
        B_i   : in  std_logic_vector(3 downto 0);
        may_o : out std_logic;
        men_o : out std_logic;
        igu_o : out std_logic
    );
end comparador_4bit;

architecture Behavioral of comparador_4bit is

    component comparador_1bit is
        port
        (
            a_i   : in  std_logic;
            b_i   : in  std_logic;
            may_o : out std_logic;
            men_o : out std_logic;
            igu_o : out std_logic
        );
    end component;

    signal mayor_bit : std_logic_vector(3 downto 0);
    signal menor_bit : std_logic_vector(3 downto 0);
    signal igual_bit : std_logic_vector(3 downto 0);

begin

    BIT0 : comparador_1bit port map
    (
        a_i   => A_i(0),
        b_i   => B_i(0),
        may_o => mayor_bit(0),
        men_o => menor_bit(0),
        igu_o => igual_bit(0)
    );

    BIT1 : comparador_1bit port map
    (
        a_i   => A_i(1),
        b_i   => B_i(1),
        may_o => mayor_bit(1),
        men_o => menor_bit(1),
        igu_o => igual_bit(1)
    );

    BIT2 : comparador_1bit port map
    (
        a_i   => A_i(2),
        b_i   => B_i(2),
        may_o => mayor_bit(2),
        men_o => menor_bit(2),
        igu_o => igual_bit(2)
    );

    BIT3 : comparador_1bit port map
    (
        a_i   => A_i(3),
        b_i   => B_i(3),
        may_o => mayor_bit(3),
        men_o => menor_bit(3),
        igu_o => igual_bit(3)
    );

    igu_o <= igual_bit(3) and igual_bit(2) and igual_bit(1) and igual_bit(0);

    may_o <= mayor_bit(3)
          or (igual_bit(3) and mayor_bit(2))
          or (igual_bit(3) and igual_bit(2) and mayor_bit(1))
          or (igual_bit(3) and igual_bit(2) and igual_bit(1) and mayor_bit(0));

    men_o <= menor_bit(3)
          or (igual_bit(3) and menor_bit(2))
          or (igual_bit(3) and igual_bit(2) and menor_bit(1))
          or (igual_bit(3) and igual_bit(2) and igual_bit(1) and menor_bit(0));

end Behavioral;
