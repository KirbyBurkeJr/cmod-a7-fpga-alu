----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Button Debouncer
-- Module Name: btn_debounce
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Debounce button inputs and return stable output
-- 
-- Dependencies: constants.vhd 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.constants.all;

entity btn_debounce is
    Port ( 
        clk : in std_logic;
        rst : in std_logic;
        
        btn_synced : in std_logic_vector(4 downto 0);

        btn_clean : out std_logic_vector(4 downto 0)
    );
end btn_debounce;

architecture rtl of btn_debounce is

    constant DEBOUNCE_DELAY_MS : positive := 20; 
    constant DEBOUNCE_LIMIT    : positive :=
        CLK_TICKS_PER_MS * DEBOUNCE_DELAY_MS; 

    type counter_t is array (0 to 4)
        of integer range 0 to DEBOUNCE_LIMIT;

    signal debounce_cnt : counter_t := (others => 0);
    signal btn_clean_i  : std_logic_vector(4 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                btn_clean_i  <= (others => '0');
                debounce_cnt <= (others => 0);
                
            else
                for i in 0 to 4 loop
    
                    -- Button already in debounced state --
                    if btn_synced(i) = btn_clean_i(i) then
                        debounce_cnt(i) <= 0;
    
                    -- Debouncing in progress --
                    elsif debounce_cnt(i) < DEBOUNCE_LIMIT - 1 then
                        debounce_cnt(i) <= debounce_cnt(i) + 1;
    
                    -- Button reaches debounce threshold --
                    else
                        btn_clean_i(i)  <= btn_synced(i);
                        debounce_cnt(i) <= 0;
    
                    end if;
                end loop;
                
            end if;
        end if;
    end process;

	-- Assign debounced states --
    btn_clean <= btn_clean_i;

end rtl;
