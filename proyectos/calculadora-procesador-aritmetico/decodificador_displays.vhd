-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity decodificador_displays is
    port
    (
        decenas_mil_i  : in  std_logic_vector(3 downto 0);
        unidades_mil_i : in  std_logic_vector(3 downto 0);
        centenas_i     : in  std_logic_vector(3 downto 0);
        decenas_i      : in  std_logic_vector(3 downto 0);
        unidades_i     : in  std_logic_vector(3 downto 0);
        signo_i        : in  std_logic;
        HEX0_o         : out std_logic_vector(6 downto 0);
        HEX1_o         : out std_logic_vector(6 downto 0);
        HEX2_o         : out std_logic_vector(6 downto 0);
        HEX3_o         : out std_logic_vector(6 downto 0);
        seg_dm_o       : out std_logic_vector(6 downto 0);
        seg_signo_o    : out std_logic_vector(6 downto 0)
    );
end decodificador_displays;

architecture Behavioral of decodificador_displays is

    component bcd_a_7seg is
        port
        (
            bcd_i : in  std_logic_vector(3 downto 0);
            seg_o : out std_logic_vector(6 downto 0)
        );
    end component;

begin

    DISPLAY_UNIDADES : bcd_a_7seg port map
    (
        bcd_i => unidades_i,
        seg_o => HEX0_o
    );

    DISPLAY_DECENAS : bcd_a_7seg port map
    (
        bcd_i => decenas_i,
        seg_o => HEX1_o
    );

    DISPLAY_CENTENAS : bcd_a_7seg port map
    (
        bcd_i => centenas_i,
        seg_o => HEX2_o
    );

    DISPLAY_UNIDADES_MIL : bcd_a_7seg port map
    (
        bcd_i => unidades_mil_i,
        seg_o => HEX3_o
    );

    DISPLAY_DECENAS_MIL : bcd_a_7seg port map
    (
        bcd_i => decenas_mil_i,
        seg_o => seg_dm_o
    );

    seg_signo_o(5 downto 0) <= "111111";
    seg_signo_o(6)          <= not signo_i;

end Behavioral;
