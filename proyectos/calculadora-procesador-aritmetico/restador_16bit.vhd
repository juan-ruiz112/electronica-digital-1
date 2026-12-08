-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity restador_16bit is
    port 
    (
        A_i        : in  std_logic_vector(15 downto 0);
        B_i        : in  std_logic_vector(15 downto 0);
        magnitud_o : out std_logic_vector(15 downto 0);
        signo_o    : out std_logic
    );
end restador_16bit;

architecture Behavioral of restador_16bit is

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

    signal B_inv          : std_logic_vector(15 downto 0);
    signal acarreo_etapa1 : std_logic_vector(16 downto 0);
    signal resta_inicial  : std_logic_vector(15 downto 0);
    signal acarreo_final  : std_logic;
    signal es_negativo    : std_logic;

    signal resta_inicial_inv : std_logic_vector(15 downto 0);
    signal acarreo_etapa2    : std_logic_vector(16 downto 0);
    signal resta_positiva    : std_logic_vector(15 downto 0);

    signal magnitud_final : std_logic_vector(15 downto 0);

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

    E1_BIT7 : sumador_completo port map
    (
        a_i       => A_i(7),
        b_i       => B_inv(7),
        acarreo_i => acarreo_etapa1(7),
        suma_o    => resta_inicial(7),
        acarreo_o => acarreo_etapa1(8)
    );

    E1_BIT8 : sumador_completo port map
    (
        a_i       => A_i(8),
        b_i       => B_inv(8),
        acarreo_i => acarreo_etapa1(8),
        suma_o    => resta_inicial(8),
        acarreo_o => acarreo_etapa1(9)
    );

    E1_BIT9 : sumador_completo port map
    (
        a_i       => A_i(9),
        b_i       => B_inv(9),
        acarreo_i => acarreo_etapa1(9),
        suma_o    => resta_inicial(9),
        acarreo_o => acarreo_etapa1(10)
    );

    E1_BIT10 : sumador_completo port map
    (
        a_i       => A_i(10),
        b_i       => B_inv(10),
        acarreo_i => acarreo_etapa1(10),
        suma_o    => resta_inicial(10),
        acarreo_o => acarreo_etapa1(11)
    );

    E1_BIT11 : sumador_completo port map
    (
        a_i       => A_i(11),
        b_i       => B_inv(11),
        acarreo_i => acarreo_etapa1(11),
        suma_o    => resta_inicial(11),
        acarreo_o => acarreo_etapa1(12)
    );

    E1_BIT12 : sumador_completo port map
    (
        a_i       => A_i(12),
        b_i       => B_inv(12),
        acarreo_i => acarreo_etapa1(12),
        suma_o    => resta_inicial(12),
        acarreo_o => acarreo_etapa1(13)
    );

    E1_BIT13 : sumador_completo port map
    (
        a_i       => A_i(13),
        b_i       => B_inv(13),
        acarreo_i => acarreo_etapa1(13),
        suma_o    => resta_inicial(13),
        acarreo_o => acarreo_etapa1(14)
    );

    E1_BIT14 : sumador_completo port map
    (
        a_i       => A_i(14),
        b_i       => B_inv(14),
        acarreo_i => acarreo_etapa1(14),
        suma_o    => resta_inicial(14),
        acarreo_o => acarreo_etapa1(15)
    );

    E1_BIT15 : sumador_completo port map
    (
        a_i       => A_i(15),
        b_i       => B_inv(15),
        acarreo_i => acarreo_etapa1(15),
        suma_o    => resta_inicial(15),
        acarreo_o => acarreo_etapa1(16)
    );

    acarreo_final <= acarreo_etapa1(16);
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

    E2_BIT7 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(7),
        acarreo_i => acarreo_etapa2(7),
        suma_o    => resta_positiva(7),
        acarreo_o => acarreo_etapa2(8)
    );

    E2_BIT8 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(8),
        acarreo_i => acarreo_etapa2(8),
        suma_o    => resta_positiva(8),
        acarreo_o => acarreo_etapa2(9)
    );

    E2_BIT9 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(9),
        acarreo_i => acarreo_etapa2(9),
        suma_o    => resta_positiva(9),
        acarreo_o => acarreo_etapa2(10)
    );

    E2_BIT10 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(10),
        acarreo_i => acarreo_etapa2(10),
        suma_o    => resta_positiva(10),
        acarreo_o => acarreo_etapa2(11)
    );

    E2_BIT11 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(11),
        acarreo_i => acarreo_etapa2(11),
        suma_o    => resta_positiva(11),
        acarreo_o => acarreo_etapa2(12)
    );

    E2_BIT12 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(12),
        acarreo_i => acarreo_etapa2(12),
        suma_o    => resta_positiva(12),
        acarreo_o => acarreo_etapa2(13)
    );

    E2_BIT13 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(13),
        acarreo_i => acarreo_etapa2(13),
        suma_o    => resta_positiva(13),
        acarreo_o => acarreo_etapa2(14)
    );

    E2_BIT14 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(14),
        acarreo_i => acarreo_etapa2(14),
        suma_o    => resta_positiva(14),
        acarreo_o => acarreo_etapa2(15)
    );

    E2_BIT15 : sumador_completo port map
    (
        a_i       => '0',
        b_i       => resta_inicial_inv(15),
        acarreo_i => acarreo_etapa2(15),
        suma_o    => resta_positiva(15),
        acarreo_o => acarreo_etapa2(16)
    );

    magnitud_final(0)  <= resta_positiva(0) when es_negativo = '1' else resta_inicial(0);
    magnitud_final(1)  <= resta_positiva(1) when es_negativo = '1' else resta_inicial(1);
    magnitud_final(2)  <= resta_positiva(2) when es_negativo = '1' else resta_inicial(2);
    magnitud_final(3)  <= resta_positiva(3) when es_negativo = '1' else resta_inicial(3);
    magnitud_final(4)  <= resta_positiva(4) when es_negativo = '1' else resta_inicial(4);
    magnitud_final(5)  <= resta_positiva(5) when es_negativo = '1' else resta_inicial(5);
    magnitud_final(6)  <= resta_positiva(6) when es_negativo = '1' else resta_inicial(6);
    magnitud_final(7)  <= resta_positiva(7) when es_negativo = '1' else resta_inicial(7);
    magnitud_final(8)  <= resta_positiva(8) when es_negativo = '1' else resta_inicial(8);
    magnitud_final(9)  <= resta_positiva(9) when es_negativo = '1' else resta_inicial(9);
    magnitud_final(10) <= resta_positiva(10) when es_negativo = '1' else resta_inicial(10);
    magnitud_final(11) <= resta_positiva(11) when es_negativo = '1' else resta_inicial(11);
    magnitud_final(12) <= resta_positiva(12) when es_negativo = '1' else resta_inicial(12);
    magnitud_final(13) <= resta_positiva(13) when es_negativo = '1' else resta_inicial(13);
    magnitud_final(14) <= resta_positiva(14) when es_negativo = '1' else resta_inicial(14);
    magnitud_final(15) <= resta_positiva(15) when es_negativo = '1' else resta_inicial(15);

    magnitud_o <= magnitud_final;
    signo_o    <= es_negativo;

end Behavioral;
