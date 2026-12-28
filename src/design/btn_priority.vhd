----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Button Processor
-- Module Name: btn_priority
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Assign button output pulse and value from debounced input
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

entity btn_priority is
	Port ( 
        clk : in  std_logic;
        rst : in std_logic;
        
        btn_clean : in  std_logic_vector(4 downto 0);
		
		btn_pulse : out std_logic;
		btn_val   : out sel_t
	);
end btn_priority;


architecture rtl of btn_priority is
	signal btn_prev  : std_logic_vector(4 downto 0) := (others => '0');
	signal btn_val_i : sel_t := SEL_NONE;


begin
    ------------------------------------------------------------------------------
    -- Button value priority encoding (See BTN_MAP in constants.vhd for rankings)
    ------------------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
			btn_pulse <= '0'; -- Reset pulse each rising edge
		
		    if rst = '1' then
		        btn_prev  <= (others => '0');
				btn_val_i <= SEL_NONE;
		    else
                -- Assign from highest-to-lowest priority; skip BTN_NONE --
				for i in 0 to 4 loop
                    if btn_clean(BTN_MAP(i).btn_index) = '1' then
                        btn_val_i <= BTN_MAP(i).selection;
    
                        -- Pulse only for initial button press --
                        btn_pulse <= not btn_prev(BTN_MAP(i).btn_index);
                        exit;
                    end if;
                end loop;
    
                -- Store current state for next comparison --
                btn_prev <= btn_clean;
                
            end if;
		end if;
	end process;
	
	btn_val <= btn_val_i;
	
end rtl;
