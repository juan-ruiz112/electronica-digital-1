library ieee;
use ieee.std_logic_1164.all;

entity salida_displays is
    port
    (
        dato_i : in  std_logic_vector(7 downto 0);
        op_i   : in  std_logic_vector(1 downto 0);
        on_i   : in  std_logic;
        HEX0_o : out std_logic_vector(6 downto 0);
        HEX1_o : out std_logic_vector(6 downto 0);
        HEX2_o : out std_logic_vector(6 downto 0);
        HEX3_o : out std_logic_vector(6 downto 0)
    );
end salida_displays;

architecture Behavioral of salida_displays is

    component binario_a_bcd is
        port
        (
            binario_i  : in  std_logic_vector(7 downto 0);
            centenas_o : out std_logic_vector(3 downto 0);
            decenas_o  : out std_logic_vector(3 downto 0);
            unidades_o : out std_logic_vector(3 downto 0)
        );
    end component;

    component bcd_a_7seg is
        port
        (
            bcd_i : in  std_logic_vector(3 downto 0);
            seg_o : out std_logic_vector(6 downto 0)
        );
    end component;

    signal magnitud   : std_logic_vector(7 downto 0);
    signal negativo   : std_logic;
    signal centenas   : std_logic_vector(3 downto 0);
    signal decenas    : std_logic_vector(3 downto 0);
    signal unidades   : std_logic_vector(3 downto 0);
    signal centenas_d : std_logic_vector(3 downto 0);
    signal decenas_d  : std_logic_vector(3 downto 0);
    signal unidades_d : std_logic_vector(3 downto 0);

begin

    magnitud <= "0000" & dato_i(3 downto 0) when op_i = "10" else dato_i;
    negativo <= dato_i(7)                   when op_i = "10" else '0';

    BCD : binario_a_bcd port map
    (
        binario_i  => magnitud,
        centenas_o => centenas,
        decenas_o  => decenas,
        unidades_o => unidades
    );

    centenas_d <= "1111" when on_i = '0' or centenas = "0000"                       else centenas;
    decenas_d  <= "1111" when on_i = '0' or (centenas = "0000" and decenas = "0000") else decenas;
    unidades_d <= "1111" when on_i = '0'                                            else unidades;

    DISPLAY_CENTENAS : bcd_a_7seg port map
    (
        bcd_i => centenas_d,
        seg_o => HEX2_o
    );

    DISPLAY_DECENAS : bcd_a_7seg port map
    (
        bcd_i => decenas_d,
        seg_o => HEX1_o
    );

    DISPLAY_UNIDADES : bcd_a_7seg port map
    (
        bcd_i => unidades_d,
        seg_o => HEX0_o
    );

    HEX3_o(5 downto 0) <= "111111";
    HEX3_o(6)          <= not (negativo and on_i);

end Behavioral;
