-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity selector_salida is
    port
    (
        resultado_i : in  std_logic_vector(15 downto 0);
        bit_signo_i : in  std_logic;
        reg_A_i     : in  std_logic_vector(6 downto 0);
        reg_B_i     : in  std_logic_vector(6 downto 0);
        reg_C_i     : in  std_logic_vector(6 downto 0);
        reg_D_i     : in  std_logic_vector(6 downto 0);
        reg_E_i     : in  std_logic_vector(6 downto 0);
        reg_F_i     : in  std_logic_vector(6 downto 0);
        sel_i       : in  std_logic_vector(2 downto 0);
        botones_i   : in  std_logic_vector(3 downto 1);
        es_igual_i  : in  std_logic;
        es_menor_i  : in  std_logic;
        es_mayor_i  : in  std_logic;
        valor_o     : out std_logic_vector(15 downto 0);
        signo_o     : out std_logic;
        LEDR_o      : out std_logic_vector(9 downto 0);
        LEDG_o      : out std_logic_vector(7 downto 0)
    );
end selector_salida;

architecture Behavioral of selector_salida is

    signal reg_escogido : std_logic_vector(6 downto 0);
    signal ver_registro : std_logic;
    signal valor        : std_logic_vector(15 downto 0);

begin

    reg_escogido <= reg_A_i when sel_i = "000" else
                    reg_B_i when sel_i = "001" else
                    reg_C_i when sel_i = "010" else
                    reg_D_i when sel_i = "011" else
                    reg_E_i when sel_i = "100" else
                    reg_F_i when sel_i = "101" else
                    "0000000";

    ver_registro <= (not botones_i(2)) and botones_i(1) and botones_i(3);

    valor   <= ("000000000" & reg_escogido) when ver_registro = '1' else resultado_i;
    signo_o <= '0'                          when ver_registro = '1' else bit_signo_i;

    valor_o <= valor;

    LEDR_o(6 downto 0) <= reg_escogido;
    LEDR_o(7)          <= es_igual_i;
    LEDR_o(8)          <= es_menor_i;
    LEDR_o(9)          <= es_mayor_i;

    LEDG_o <= valor(7 downto 0);

end Behavioral;
