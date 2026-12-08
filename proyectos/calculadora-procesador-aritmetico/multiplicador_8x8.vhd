-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity multiplicador_8x8 is
    port 
    (
        A_i        : in  std_logic_vector(7 downto 0);
        B_i        : in  std_logic_vector(7 downto 0);
        producto_o : out std_logic_vector(15 downto 0)
    );
end multiplicador_8x8;

architecture Behavioral of multiplicador_8x8 is

    component sumador_9bit is
        port
        (
            A_i    : in  std_logic_vector(8 downto 0);
            B_i    : in  std_logic_vector(8 downto 0);
            suma_o : out std_logic_vector(9 downto 0)
        );
    end component;

    component sumador_10bit is
        port
        (
            A_i    : in  std_logic_vector(9 downto 0);
            B_i    : in  std_logic_vector(9 downto 0);
            suma_o : out std_logic_vector(10 downto 0)
        );
    end component;

    component sumador_11bit is
        port
        (
            A_i    : in  std_logic_vector(10 downto 0);
            B_i    : in  std_logic_vector(10 downto 0);
            suma_o : out std_logic_vector(11 downto 0)
        );
    end component;

    component sumador_12bit is
        port
        (
            A_i    : in  std_logic_vector(11 downto 0);
            B_i    : in  std_logic_vector(11 downto 0);
            suma_o : out std_logic_vector(12 downto 0)
        );
    end component;

    component sumador_13bit is
        port
        (
            A_i    : in  std_logic_vector(12 downto 0);
            B_i    : in  std_logic_vector(12 downto 0);
            suma_o : out std_logic_vector(13 downto 0)
        );
    end component;

    component sumador_14bit is
        port
        (
            A_i    : in  std_logic_vector(13 downto 0);
            B_i    : in  std_logic_vector(13 downto 0);
            suma_o : out std_logic_vector(14 downto 0)
        );
    end component;

    component sumador_15bit is
        port
        (
            A_i    : in  std_logic_vector(14 downto 0);
            B_i    : in  std_logic_vector(14 downto 0);
            suma_o : out std_logic_vector(15 downto 0)
        );
    end component;

    signal fila0 : std_logic_vector(7 downto 0);
    signal fila1 : std_logic_vector(7 downto 0);
    signal fila2 : std_logic_vector(7 downto 0);
    signal fila3 : std_logic_vector(7 downto 0);
    signal fila4 : std_logic_vector(7 downto 0);
    signal fila5 : std_logic_vector(7 downto 0);
    signal fila6 : std_logic_vector(7 downto 0);
    signal fila7 : std_logic_vector(7 downto 0);

    signal fila1_corrida : std_logic_vector(8 downto 0);
    signal fila2_corrida : std_logic_vector(9 downto 0);
    signal fila3_corrida : std_logic_vector(10 downto 0);
    signal fila4_corrida : std_logic_vector(11 downto 0);
    signal fila5_corrida : std_logic_vector(12 downto 0);
    signal fila6_corrida : std_logic_vector(13 downto 0);
    signal fila7_corrida : std_logic_vector(14 downto 0);

    signal acumulado0 : std_logic_vector(8 downto 0);
    signal acumulado1 : std_logic_vector(9 downto 0);
    signal acumulado2 : std_logic_vector(10 downto 0);
    signal acumulado3 : std_logic_vector(11 downto 0);
    signal acumulado4 : std_logic_vector(12 downto 0);
    signal acumulado5 : std_logic_vector(13 downto 0);
    signal acumulado6 : std_logic_vector(14 downto 0);
    signal acumulado7 : std_logic_vector(15 downto 0);

begin

    fila0(0) <= A_i(0) and B_i(0);
    fila0(1) <= A_i(1) and B_i(0);
    fila0(2) <= A_i(2) and B_i(0);
    fila0(3) <= A_i(3) and B_i(0);
    fila0(4) <= A_i(4) and B_i(0);
    fila0(5) <= A_i(5) and B_i(0);
    fila0(6) <= A_i(6) and B_i(0);
    fila0(7) <= A_i(7) and B_i(0);

    fila1(0) <= A_i(0) and B_i(1);
    fila1(1) <= A_i(1) and B_i(1);
    fila1(2) <= A_i(2) and B_i(1);
    fila1(3) <= A_i(3) and B_i(1);
    fila1(4) <= A_i(4) and B_i(1);
    fila1(5) <= A_i(5) and B_i(1);
    fila1(6) <= A_i(6) and B_i(1);
    fila1(7) <= A_i(7) and B_i(1);

    fila2(0) <= A_i(0) and B_i(2);
    fila2(1) <= A_i(1) and B_i(2);
    fila2(2) <= A_i(2) and B_i(2);
    fila2(3) <= A_i(3) and B_i(2);
    fila2(4) <= A_i(4) and B_i(2);
    fila2(5) <= A_i(5) and B_i(2);
    fila2(6) <= A_i(6) and B_i(2);
    fila2(7) <= A_i(7) and B_i(2);

    fila3(0) <= A_i(0) and B_i(3);
    fila3(1) <= A_i(1) and B_i(3);
    fila3(2) <= A_i(2) and B_i(3);
    fila3(3) <= A_i(3) and B_i(3);
    fila3(4) <= A_i(4) and B_i(3);
    fila3(5) <= A_i(5) and B_i(3);
    fila3(6) <= A_i(6) and B_i(3);
    fila3(7) <= A_i(7) and B_i(3);

    fila4(0) <= A_i(0) and B_i(4);
    fila4(1) <= A_i(1) and B_i(4);
    fila4(2) <= A_i(2) and B_i(4);
    fila4(3) <= A_i(3) and B_i(4);
    fila4(4) <= A_i(4) and B_i(4);
    fila4(5) <= A_i(5) and B_i(4);
    fila4(6) <= A_i(6) and B_i(4);
    fila4(7) <= A_i(7) and B_i(4);

    fila5(0) <= A_i(0) and B_i(5);
    fila5(1) <= A_i(1) and B_i(5);
    fila5(2) <= A_i(2) and B_i(5);
    fila5(3) <= A_i(3) and B_i(5);
    fila5(4) <= A_i(4) and B_i(5);
    fila5(5) <= A_i(5) and B_i(5);
    fila5(6) <= A_i(6) and B_i(5);
    fila5(7) <= A_i(7) and B_i(5);

    fila6(0) <= A_i(0) and B_i(6);
    fila6(1) <= A_i(1) and B_i(6);
    fila6(2) <= A_i(2) and B_i(6);
    fila6(3) <= A_i(3) and B_i(6);
    fila6(4) <= A_i(4) and B_i(6);
    fila6(5) <= A_i(5) and B_i(6);
    fila6(6) <= A_i(6) and B_i(6);
    fila6(7) <= A_i(7) and B_i(6);

    fila7(0) <= A_i(0) and B_i(7);
    fila7(1) <= A_i(1) and B_i(7);
    fila7(2) <= A_i(2) and B_i(7);
    fila7(3) <= A_i(3) and B_i(7);
    fila7(4) <= A_i(4) and B_i(7);
    fila7(5) <= A_i(5) and B_i(7);
    fila7(6) <= A_i(6) and B_i(7);
    fila7(7) <= A_i(7) and B_i(7);

    acumulado0 <= '0' & fila0;
    fila1_corrida <= fila1 & "0";
    fila2_corrida <= fila2 & "00";
    fila3_corrida <= fila3 & "000";
    fila4_corrida <= fila4 & "0000";
    fila5_corrida <= fila5 & "00000";
    fila6_corrida <= fila6 & "000000";
    fila7_corrida <= fila7 & "0000000";

    ETAPA1 : sumador_9bit port map
    (
        A_i    => acumulado0,
        B_i    => fila1_corrida,
        suma_o => acumulado1
    );

    ETAPA2 : sumador_10bit port map
    (
        A_i    => acumulado1,
        B_i    => fila2_corrida,
        suma_o => acumulado2
    );

    ETAPA3 : sumador_11bit port map
    (
        A_i    => acumulado2,
        B_i    => fila3_corrida,
        suma_o => acumulado3
    );

    ETAPA4 : sumador_12bit port map
    (
        A_i    => acumulado3,
        B_i    => fila4_corrida,
        suma_o => acumulado4
    );

    ETAPA5 : sumador_13bit port map
    (
        A_i    => acumulado4,
        B_i    => fila5_corrida,
        suma_o => acumulado5
    );

    ETAPA6 : sumador_14bit port map
    (
        A_i    => acumulado5,
        B_i    => fila6_corrida,
        suma_o => acumulado6
    );

    ETAPA7 : sumador_15bit port map
    (
        A_i    => acumulado6,
        B_i    => fila7_corrida,
        suma_o => acumulado7
    );

    producto_o <= acumulado7;

end Behavioral;
