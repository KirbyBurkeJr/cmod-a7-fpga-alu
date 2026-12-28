----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Display Counter
-- Module Name: display_counter
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Parent container for Cmod A7-35T FPGA ALU.
-- 
-- Dependencies: TBD
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.ALL;
use work.constants.all;

entity display_counter is
	Port (
		clk : in std_logic;

		digit_sel : out integer range 0 to 3
	);
end display_counter;


architecture rtl of display_counter is

    constant DISPLAY_PERIOD_MS : positive := 1; 
    constant DISPLAY_LIMIT     : positive :=
        CLK_TICKS_PER_MS * DISPLAY_PERIOD_MS; 

	signal digit_sel_i : integer range 0 to 3 := 0;	
	signal refresh_cnt : integer range 0 to DISPLAY_LIMIT -1 := 0;


begin
    ------------------------------------------------------------------------------
    -- Iterate through panel selections
    ------------------------------------------------------------------------------
	process(clk)
	begin
		if rising_edge(clk) then
            if refresh_cnt = DISPLAY_LIMIT - 1 then
				refresh_cnt <= 0;
				digit_sel_i <= (digit_sel_i + 1) mod 4;
            else
				refresh_cnt <= refresh_cnt + 1;				
			end if;
			
		end if;
	end process;
	
	digit_sel <= digit_sel_i; -- Drive outbound signal

end rtl;
