-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity restador_7bit is
    port 
    (
        A_i        : in  std_logic_vector(6 downto 0);
        B_i        : in  std_logic_vector(6 downto 0);
        magnitud_o : out std_logic_vector(6 downto 0);
        signo_o    : out std_logic
    );
end restador_7bit;

architecture Behavioral of restador_7bit is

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

    signal B_inv          : std_logic_vector(6 downto 0);
    signal acarreo_etapa1 : std_logic_vector(7 downto 0);
    signal resta_inicial  : std_logic_vector(6 downto 0);
    signal acarreo_final  : std_logic;
    signal es_negativo    : std_logic;

    signal resta_inicial_inv : std_logic_vector(6 downto 0);
    signal acarreo_etapa2    : std_logic_vector(7 downto 0);
    signal resta_positiva    : std_logic_vector(6 downto 0);

    signal magnitud_final : std_logic_vector(6 downto 0);

begin

    B_inv <= not B_i;

    acarreo_etapa1(0) <= '1';

    E1_BIT0 : sumador_completo port map
    (
        a_i       => A_i(0),
        b_i       => B_inv(0),
        acarreo_i => acarreo_etapa1(0),
        suma_o    => resta_inicial(0),
        acarreo_o => acarreo_etapa1(1)
    );

    E1_BIT1 : sumador_completo port map
    (
        a_i       => A_i(1),
        b_i       => B_inv(1),
        acarreo_i => acarreo_etapa1(1),
        suma_o    => resta_inicial(1),
        acarreo_o => acarreo_etapa1(2)
    );

    E1_BIT2 : sumador_completo port map
    (
        a_i       => A_i(2),
        b_i       => B_inv(2),
        acarreo_i => acarreo_etapa1(2),
        suma_o    => resta_inicial(2),
        acarreo_o => acarreo_etapa1(3)
    );

    E1_BIT3 : sumador_completo port map
    (
        a_i       => A_i(3),
        b_i       => B_inv(3),
        acarreo_i => acarreo_etapa1(3),
        suma_o    => resta_inicial(3),
        acarreo_o => acarreo_etapa1(4)
    );

    E1_BIT4 : sumador_completo port map
    (
        a_i       => A_i(4),
        b_i       => B_inv(4),
        acarreo_i => acarreo_etapa1(4),
        suma_o    => resta_inicial(4),
        acarreo_o => acarreo_etapa1(5)
    );

    E1_BIT5 : sumador_completo port map
    (
        a_i       => A_i(5),
        b_i       => B_inv(5),
        acarreo_i => acarreo_etapa1(5),
        suma_o    => resta_inicial(5),
        acarreo_o => acarreo_etapa1(6)
    );

    E1_BIT6 : sumador_completo port map
    (
        a_i       => A_i(6),
        b_i       => B_inv(6),
        acarreo_i => acarreo_etapa1(6),
        suma_o    => resta_inicial(6),
        acarreo_o => acarreo_etapa1(7)
    );

    acarreo_final <= acarreo_etapa1(7);
    es_negativo   <= not acarreo_final;

    resta_inicial_inv <= not resta_inicial;

    acarreo_etapa2(0) <= '1';

    E2_BIT0 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(0),
        acarreo_i => acarreo_etapa2(0),
        suma_o    => resta_positiva(0),
        acarreo_o => acarreo_etapa2(1)
    );

    E2_BIT1 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(1),
        acarreo_i => acarreo_etapa2(1),
        suma_o    => resta_positiva(1),
        acarreo_o => acarreo_etapa2(2)
    );

    E2_BIT2 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(2),
        acarreo_i => acarreo_etapa2(2),
        suma_o    => resta_positiva(2),
        acarreo_o => acarreo_etapa2(3)
    );

    E2_BIT3 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(3),
        acarreo_i => acarreo_etapa2(3),
        suma_o    => resta_positiva(3),
        acarreo_o => acarreo_etapa2(4)
    );

    E2_BIT4 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(4),
        acarreo_i => acarreo_etapa2(4),
        suma_o    => resta_positiva(4),
        acarreo_o => acarreo_etapa2(5)
    );

    E2_BIT5 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(5),
        acarreo_i => acarreo_etapa2(5),
        suma_o    => resta_positiva(5),
        acarreo_o => acarreo_etapa2(6)
    );

    E2_BIT6 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(6),
        acarreo_i => acarreo_etapa2(6),
        suma_o    => resta_positiva(6),
        acarreo_o => acarreo_etapa2(7)
    );

    magnitud_final(0) <= resta_positiva(0) when es_negativo = '1' else resta_inicial(0);
    magnitud_final(1) <= resta_positiva(1) when es_negativo = '1' else resta_inicial(1);
    magnitud_final(2) <= resta_positiva(2) when es_negativo = '1' else resta_inicial(2);
    magnitud_final(3) <= resta_positiva(3) when es_negativo = '1' else resta_inicial(3);
    magnitud_final(4) <= resta_positiva(4) when es_negativo = '1' else resta_inicial(4);
    magnitud_final(5) <= resta_positiva(5) when es_negativo = '1' else resta_inicial(5);
    magnitud_final(6) <= resta_positiva(6) when es_negativo = '1' else resta_inicial(6);

    magnitud_o <= magnitud_final;
    signo_o    <= es_negativo;

end Behavioral;
