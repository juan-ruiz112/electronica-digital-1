library ieee;
use ieee.std_logic_1164.all;

entity multiplicador_4x4 is
    port
    (
        A_i        : in  std_logic_vector(3 downto 0);
        B_i        : in  std_logic_vector(3 downto 0);
        producto_o : out std_logic_vector(7 downto 0)
    );
end multiplicador_4x4;

architecture Behavioral of multiplicador_4x4 is

    component sumador_5bit is
        port
        (
            A_i    : in  std_logic_vector(4 downto 0);
            B_i    : in  std_logic_vector(4 downto 0);
            suma_o : out std_logic_vector(5 downto 0)
        );
    end component;

    component sumador_6bit is
        port
        (
            A_i    : in  std_logic_vector(5 downto 0);
            B_i    : in  std_logic_vector(5 downto 0);
            suma_o : out std_logic_vector(6 downto 0)
        );
    end component;

    component sumador_7bit is
        port
        (
            A_i    : in  std_logic_vector(6 downto 0);
            B_i    : in  std_logic_vector(6 downto 0);
            suma_o : out std_logic_vector(7 downto 0)
        );
    end component;

    signal fila0 : std_logic_vector(3 downto 0);
    signal fila1 : std_logic_vector(3 downto 0);
    signal fila2 : std_logic_vector(3 downto 0);
    signal fila3 : std_logic_vector(3 downto 0);

    signal fila1_corrida : std_logic_vector(4 downto 0);
    signal fila2_corrida : std_logic_vector(5 downto 0);
    signal fila3_corrida : std_logic_vector(6 downto 0);

    signal acumulado0 : std_logic_vector(4 downto 0);
    signal acumulado1 : std_logic_vector(5 downto 0);
    signal acumulado2 : std_logic_vector(6 downto 0);
    signal acumulado3 : std_logic_vector(7 downto 0);

begin

    fila0(0) <= A_i(0) and B_i(0);
    fila0(1) <= A_i(1) and B_i(0);
    fila0(2) <= A_i(2) and B_i(0);
    fila0(3) <= A_i(3) and B_i(0);

    fila1(0) <= A_i(0) and B_i(1);
    fila1(1) <= A_i(1) and B_i(1);
    fila1(2) <= A_i(2) and B_i(1);
    fila1(3) <= A_i(3) and B_i(1);

    fila2(0) <= A_i(0) and B_i(2);
    fila2(1) <= A_i(1) and B_i(2);
    fila2(2) <= A_i(2) and B_i(2);
    fila2(3) <= A_i(3) and B_i(2);

    fila3(0) <= A_i(0) and B_i(3);
    fila3(1) <= A_i(1) and B_i(3);
    fila3(2) <= A_i(2) and B_i(3);
    fila3(3) <= A_i(3) and B_i(3);

    acumulado0    <= '0' & fila0;
    fila1_corrida <= fila1 & '0';
    fila2_corrida <= fila2 & "00";
    fila3_corrida <= fila3 & "000";

    ETAPA1 : sumador_5bit port map
    (
        A_i    => acumulado0,
        B_i    => fila1_corrida,
        suma_o => acumulado1
    );

    ETAPA2 : sumador_6bit port map
    (
        A_i    => acumulado1,
        B_i    => fila2_corrida,
        suma_o => acumulado2
    );

    ETAPA3 : sumador_7bit port map
    (
        A_i    => acumulado2,
        B_i    => fila3_corrida,
        suma_o => acumulado3
    );

    producto_o <= acumulado3;

end Behavioral;
