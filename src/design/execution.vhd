----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Execution
-- Module Name: execution
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Performs ALU operation and formats the results and flags for use
--     with the Display module.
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

entity execution is
	Port (
	    clk : in std_logic;
	    rst : in std_logic;
	    
		in_a : in std_logic_vector(3 downto 0);
		in_b : in std_logic_vector(3 downto 0);
		sel  : in sel_t; -- from constants BTN_MAP
		
		digit3 : out std_logic_vector(3 downto 0);
		digit2 : out std_logic_vector(3 downto 0);
		digit1 : out std_logic_vector(3 downto 0);
		digit0 : out std_logic_vector(3 downto 0);
		dp_arr : out std_logic_vector(3 downto 0)
	);
end execution;


architecture rtl of execution is
	
	signal carryout : std_logic;
	signal overflow : std_logic;
	signal result   : std_logic_vector(3 downto 0);


begin

	u_alu : entity work.alu
		port map(
			in_a => in_a,
			in_b => in_b,
			sel  => sel,
			
			carryout => carryout,
			overflow => overflow,
			result   => result
		);


    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                digit3 <= "0000";
                digit2 <= "0000";
                digit1 <= "0000";
                digit0 <= "0000";
                dp_arr <= "1111";
            else
    ------------------------------------------------------------------------------
    -- Zero extend each bit from the ALU result bit to a 4-bit digit
    ------------------------------------------------------------------------------
                digit3 <= "000" & result(3);
                digit2 <= "000" & result(2);
                digit1 <= "000" & result(1);
                digit0 <= "000" & result(0);

    ------------------------------------------------------------------------------
    -- Store all decimal point values (active-low) into a 4-bit array
    ------------------------------------------------------------------------------		
                dp_arr <= (
                    3 => not overflow,
                    2 => '1',
                    1 => '1',
                    0 => not carryout
                );
            end if;
        end if;
    end process;

end rtl;
