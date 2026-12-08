library ieee;
use ieee.std_logic_1164.all;

entity unidad_operaciones is
    port
    (
        A_i         : in  std_logic_vector(3 downto 0);
        B_i         : in  std_logic_vector(3 downto 0);
        op_i        : in  std_logic_vector(1 downto 0);
        resultado_o : out std_logic_vector(7 downto 0)
    );
end unidad_operaciones;

architecture Behavioral of unidad_operaciones is

    component sumador_4bit is
        port
        (
            A_i    : in  std_logic_vector(3 downto 0);
            B_i    : in  std_logic_vector(3 downto 0);
            suma_o : out std_logic_vector(4 downto 0)
        );
    end component;

    component restador_4bit is
        port
        (
            A_i        : in  std_logic_vector(3 downto 0);
            B_i        : in  std_logic_vector(3 downto 0);
            magnitud_o : out std_logic_vector(3 downto 0);
            signo_o    : out std_logic
        );
    end component;

    component multiplicador_4x4 is
        port
        (
            A_i        : in  std_logic_vector(3 downto 0);
            B_i        : in  std_logic_vector(3 downto 0);
            producto_o : out std_logic_vector(7 downto 0)
        );
    end component;

    component comparador_4bit is
        port
        (
            A_i   : in  std_logic_vector(3 downto 0);
            B_i   : in  std_logic_vector(3 downto 0);
            may_o : out std_logic;
            men_o : out std_logic;
            igu_o : out std_logic
        );
    end component;

    signal suma     : std_logic_vector(4 downto 0);
    signal magnitud : std_logic_vector(3 downto 0);
    signal signo    : std_logic;
    signal producto : std_logic_vector(7 downto 0);
    signal mayor    : std_logic;
    signal menor    : std_logic;
    signal igual    : std_logic;

begin

    SUMA_AB : sumador_4bit port map
    (
        A_i    => A_i,
        B_i    => B_i,
        suma_o => suma
    );

    RESTA_AB : restador_4bit port map
    (
        A_i        => A_i,
        B_i        => B_i,
        magnitud_o => magnitud,
        signo_o    => signo
    );

    MULT_AB : multiplicador_4x4 port map
    (
        A_i        => A_i,
        B_i        => B_i,
        producto_o => producto
    );

    COMP_AB : comparador_4bit port map
    (
        A_i   => A_i,
        B_i   => B_i,
        may_o => mayor,
        men_o => menor,
        igu_o => igual
    );


    with op_i select
        resultado_o <= "000" & suma               when "11",
                       signo & "000" & magnitud   when "10",
                       producto                   when "01",
                       "00000" & mayor & igual & menor when others;

end Behavioral;
