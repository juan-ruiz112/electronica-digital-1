-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity demux1x6 is
    port
    (
        dato_i     : in  std_logic_vector(6 downto 0);
        sel_i      : in  std_logic_vector(2 downto 0);
        boton_i    : in  std_logic;
        salida_A_o : out std_logic_vector(6 downto 0);
        salida_B_o : out std_logic_vector(6 downto 0);
        salida_C_o : out std_logic_vector(6 downto 0);
        salida_D_o : out std_logic_vector(6 downto 0);
        salida_E_o : out std_logic_vector(6 downto 0);
        salida_F_o : out std_logic_vector(6 downto 0)
    );
end demux1x6;

architecture Behavioral of demux1x6 is

    signal guardar : std_logic;
    signal carga   : std_logic_vector(5 downto 0);

    signal valor_A : std_logic_vector(6 downto 0) := "0000000";
    signal valor_B : std_logic_vector(6 downto 0) := "0000000";
    signal valor_C : std_logic_vector(6 downto 0) := "0000000";
    signal valor_D : std_logic_vector(6 downto 0) := "0000000";
    signal valor_E : std_logic_vector(6 downto 0) := "0000000";
    signal valor_F : std_logic_vector(6 downto 0) := "0000000";

begin

    guardar <= not boton_i;

    carga(0) <= guardar when sel_i = "000" else '0';
    carga(1) <= guardar when sel_i = "001" else '0';
    carga(2) <= guardar when sel_i = "010" else '0';
    carga(3) <= guardar when sel_i = "011" else '0';
    carga(4) <= guardar when sel_i = "100" else '0';
    carga(5) <= guardar when sel_i = "101" else '0';

    valor_A <= dato_i when carga(0) = '1' else valor_A;
    valor_B <= dato_i when carga(1) = '1' else valor_B;
    valor_C <= dato_i when carga(2) = '1' else valor_C;
    valor_D <= dato_i when carga(3) = '1' else valor_D;
    valor_E <= dato_i when carga(4) = '1' else valor_E;
    valor_F <= dato_i when carga(5) = '1' else valor_F;

    salida_A_o <= valor_A;
    salida_B_o <= valor_B;
    salida_C_o <= valor_C;
    salida_D_o <= valor_D;
    salida_E_o <= valor_E;
    salida_F_o <= valor_F;

end Behavioral;
