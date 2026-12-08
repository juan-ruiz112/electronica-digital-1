-- Quartus II VHDL Template

library ieee;
use ieee.std_logic_1164.all;

entity principal is
    port
    (
        KEY         : in  std_logic_vector(3 downto 0);
        SW          : in  std_logic_vector(9 downto 0);
        HEX0        : out std_logic_vector(6 downto 0);
        HEX1        : out std_logic_vector(6 downto 0);
        HEX2        : out std_logic_vector(6 downto 0);
        HEX3        : out std_logic_vector(6 downto 0);
        LEDR        : out std_logic_vector(9 downto 0);
        LEDG        : out std_logic_vector(7 downto 0);
        seg_a_dm    : out std_logic;
        seg_b_dm    : out std_logic;
        seg_c_dm    : out std_logic;
        seg_d_dm    : out std_logic;
        seg_e_dm    : out std_logic;
        seg_f_dm    : out std_logic;
        seg_g_dm    : out std_logic;
        seg_a_signo : out std_logic;
        seg_b_signo : out std_logic;
        seg_c_signo : out std_logic;
        seg_d_signo : out std_logic;
        seg_e_signo : out std_logic;
        seg_f_signo : out std_logic;
        seg_g_signo : out std_logic
    );
end principal;

architecture Behavioral of principal is

    component demux1x6 is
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
    end component;

    component comparador_7bit is
        port
        (
            A_i   : in  std_logic_vector(6 downto 0);
            B_i   : in  std_logic_vector(6 downto 0);
            may_o : out std_logic;
            men_o : out std_logic;
            igu_o : out std_logic
        );
    end component;

    component restador_7bit is
        port
        (
            A_i        : in  std_logic_vector(6 downto 0);
            B_i        : in  std_logic_vector(6 downto 0);
            magnitud_o : out std_logic_vector(6 downto 0);
            signo_o    : out std_logic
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

    component multiplicador_7x7 is
        port
        (
            A_i        : in  std_logic_vector(6 downto 0);
            B_i        : in  std_logic_vector(6 downto 0);
            producto_o : out std_logic_vector(13 downto 0)
        );
    end component;

    component multiplicador_8x8 is
        port
        (
            A_i        : in  std_logic_vector(7 downto 0);
            B_i        : in  std_logic_vector(7 downto 0);
            producto_o : out std_logic_vector(15 downto 0)
        );
    end component;

    component restador_16bit is
        port
        (
            A_i        : in  std_logic_vector(15 downto 0);
            B_i        : in  std_logic_vector(15 downto 0);
            magnitud_o : out std_logic_vector(15 downto 0);
            signo_o    : out std_logic
        );
    end component;

    component sumador_16bit is
        port
        (
            A_i    : in  std_logic_vector(15 downto 0);
            B_i    : in  std_logic_vector(15 downto 0);
            suma_o : out std_logic_vector(16 downto 0)
        );
    end component;

    component mux_resultados is
        port
        (
            es_igual_i          : in  std_logic;
            es_menor_i          : in  std_logic;
            signo_AB_i          : in  std_logic;
            caso_iguales_i      : in  std_logic_vector(15 downto 0);
            caso_menor_i        : in  std_logic_vector(15 downto 0);
            signo_menor_i       : in  std_logic;
            caso_mayor_suma_i   : in  std_logic_vector(15 downto 0);
            caso_mayor_resta_i  : in  std_logic_vector(15 downto 0);
            signo_mayor_resta_i : in  std_logic;
            resultado_o         : out std_logic_vector(15 downto 0);
            signo_o             : out std_logic
        );
    end component;

    component selector_salida is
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
    end component;

    component binario_a_bcd is
        port
        (
            binario_i      : in  std_logic_vector(15 downto 0);
            decenas_mil_o  : out std_logic_vector(3 downto 0);
            unidades_mil_o : out std_logic_vector(3 downto 0);
            centenas_o     : out std_logic_vector(3 downto 0);
            decenas_o      : out std_logic_vector(3 downto 0);
            unidades_o     : out std_logic_vector(3 downto 0)
        );
    end component;

    component decodificador_displays is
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
    end component;

    signal reg_A, reg_B, reg_C : std_logic_vector(6 downto 0);
    signal reg_D, reg_E, reg_F : std_logic_vector(6 downto 0);

    signal es_mayor, es_menor, es_igual : std_logic;

    signal mag_resta_AB : std_logic_vector(6 downto 0);
    signal signo_AB     : std_logic;
    signal suma_CD      : std_logic_vector(7 downto 0);
    signal mult_AB      : std_logic_vector(13 downto 0);
    signal mult_CD      : std_logic_vector(13 downto 0);

    signal caso_iguales      : std_logic_vector(15 downto 0);
    signal caso_menor        : std_logic_vector(15 downto 0);
    signal signo_menor       : std_logic;
    signal caso_mayor_suma   : std_logic_vector(16 downto 0);
    signal caso_mayor_resta  : std_logic_vector(15 downto 0);
    signal signo_mayor_resta : std_logic;

    signal resultado_X : std_logic_vector(15 downto 0);
    signal bit_signo   : std_logic;

    signal valor_display : std_logic_vector(15 downto 0);
    signal signo_display : std_logic;

    signal decenas_mil  : std_logic_vector(3 downto 0);
    signal unidades_mil : std_logic_vector(3 downto 0);
    signal centenas     : std_logic_vector(3 downto 0);
    signal decenas      : std_logic_vector(3 downto 0);
    signal unidades     : std_logic_vector(3 downto 0);

begin

    -- columna 1
    DEMUX : demux1x6 port map
    (
        dato_i     => SW(6 downto 0),
        sel_i      => SW(9 downto 7),
        boton_i    => KEY(0),
        salida_A_o => reg_A,
        salida_B_o => reg_B,
        salida_C_o => reg_C,
        salida_D_o => reg_D,
        salida_E_o => reg_E,
        salida_F_o => reg_F
    );

    -- columna 2
    COMPARADOR : comparador_7bit port map
    (
        A_i   => reg_E,
        B_i   => reg_F,
        may_o => es_mayor,
        men_o => es_menor,
        igu_o => es_igual
    );

    RESTADOR_AB : restador_7bit port map
    (
        A_i        => reg_A,
        B_i        => reg_B,
        magnitud_o => mag_resta_AB,
        signo_o    => signo_AB
    );

    SUMADOR_CD : sumador_7bit port map
    (
        A_i    => reg_C,
        B_i    => reg_D,
        suma_o => suma_CD
    );

    MULTIPLICADOR_AB : multiplicador_7x7 port map
    (
        A_i        => reg_A,
        B_i        => reg_B,
        producto_o => mult_AB
    );

    MULTIPLICADOR_CD : multiplicador_7x7 port map
    (
        A_i        => reg_C,
        B_i        => reg_D,
        producto_o => mult_CD
    );

    -- columna 3
    MULTIPLICADOR_IGUALES : multiplicador_8x8 port map
    (
        A_i(6 downto 0) => mag_resta_AB,
        A_i(7)          => '0',
        B_i             => suma_CD,
        producto_o      => caso_iguales
    );

    RESTADOR_MENOR : restador_16bit port map
    (
        A_i(13 downto 0)  => mult_AB,
        A_i(15 downto 14) => "00",
        B_i(7 downto 0)   => suma_CD,
        B_i(15 downto 8)  => "00000000",
        magnitud_o        => caso_menor,
        signo_o           => signo_menor
    );

    SUMADOR_MAYOR : sumador_16bit port map
    (
        A_i(13 downto 0)  => mult_CD,
        A_i(15 downto 14) => "00",
        B_i(6 downto 0)   => mag_resta_AB,
        B_i(15 downto 7)  => "000000000",
        suma_o            => caso_mayor_suma
    );

    RESTADOR_MAYOR : restador_16bit port map
    (
        A_i(13 downto 0)  => mult_CD,
        A_i(15 downto 14) => "00",
        B_i(6 downto 0)   => mag_resta_AB,
        B_i(15 downto 7)  => "000000000",
        magnitud_o        => caso_mayor_resta,
        signo_o           => signo_mayor_resta
    );

    -- columna 4
    ESCOGER_RESULTADO : mux_resultados port map
    (
        es_igual_i          => es_igual,
        es_menor_i          => es_menor,
        signo_AB_i          => signo_AB,
        caso_iguales_i      => caso_iguales,
        caso_menor_i        => caso_menor,
        signo_menor_i       => signo_menor,
        caso_mayor_suma_i   => caso_mayor_suma(15 downto 0),
        caso_mayor_resta_i  => caso_mayor_resta,
        signo_mayor_resta_i => signo_mayor_resta,
        resultado_o         => resultado_X,
        signo_o             => bit_signo
    );

    -- columna 5
    SALIDA : selector_salida port map
    (
        resultado_i => resultado_X,
        bit_signo_i => bit_signo,
        reg_A_i     => reg_A,
        reg_B_i     => reg_B,
        reg_C_i     => reg_C,
        reg_D_i     => reg_D,
        reg_E_i     => reg_E,
        reg_F_i     => reg_F,
        sel_i       => SW(9 downto 7),
        botones_i   => KEY(3 downto 1),
        es_igual_i  => es_igual,
        es_menor_i  => es_menor,
        es_mayor_i  => es_mayor,
        valor_o     => valor_display,
        signo_o     => signo_display,
        LEDR_o      => LEDR,
        LEDG_o      => LEDG
    );

    -- columna 6
    CONVERSOR : binario_a_bcd port map
    (
        binario_i      => valor_display,
        decenas_mil_o  => decenas_mil,
        unidades_mil_o => unidades_mil,
        centenas_o     => centenas,
        decenas_o      => decenas,
        unidades_o     => unidades
    );

    DISPLAYS : decodificador_displays port map
    (
        decenas_mil_i  => decenas_mil,
        unidades_mil_i => unidades_mil,
        centenas_i     => centenas,
        decenas_i      => decenas,
        unidades_i     => unidades,
        signo_i        => signo_display,
        HEX0_o         => HEX0,
        HEX1_o         => HEX1,
        HEX2_o         => HEX2,
        HEX3_o         => HEX3,
        seg_dm_o(0)    => seg_a_dm,
        seg_dm_o(1)    => seg_b_dm,
        seg_dm_o(2)    => seg_c_dm,
        seg_dm_o(3)    => seg_d_dm,
        seg_dm_o(4)    => seg_e_dm,
        seg_dm_o(5)    => seg_f_dm,
        seg_dm_o(6)    => seg_g_dm,
        seg_signo_o(0) => seg_a_signo,
        seg_signo_o(1) => seg_b_signo,
        seg_signo_o(2) => seg_c_signo,
        seg_signo_o(3) => seg_d_signo,
        seg_signo_o(4) => seg_e_signo,
        seg_signo_o(5) => seg_f_signo,
        seg_signo_o(6) => seg_g_signo
    );

end Behavioral;
