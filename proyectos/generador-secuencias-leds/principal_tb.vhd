-- Quartus II VHDL Template


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity principal_tb is
    -- port (    );
end principal_tb;


architecture Behavioral of principal_tb is


signal    clk_tb : std_logic := '0';
signal enable_tb : std_logic := '1';
signal select_tb : std_logic := '0';
signal   leds_tb : std_logic_vector(7 downto 0) := x"00";

begin


    clk_tb <= not clk_tb after 1ns;
    select_tb <= '1' after 400ns;		-- 0 = rutina A (verde), 1 = rutina B (amarilla)

    MEM_tb: entity work.principal port map
    (
           clk_i =>    clk_tb,
        enable_i => enable_tb,
        select_i => select_tb,
          leds_o =>   leds_tb
    );


end Behavioral;
