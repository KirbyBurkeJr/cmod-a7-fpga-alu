----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Display Multiplexer
-- Module Name: display_mux
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: TBD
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

entity display_mux is
	Port (
		digit_sel : in integer range 0 to 3;
		segment3  : in std_logic_vector(6 downto 0);
		segment2  : in std_logic_vector(6 downto 0);
		segment1  : in std_logic_vector(6 downto 0);
		segment0  : in std_logic_vector(6 downto 0);
		dp_arr    : in std_logic_vector(3 downto 0);

		an  : out std_logic_vector(3 downto 0);
		dp  : out std_logic;
		seg : out std_logic_vector(6 downto 0)
	);
end display_mux;


architecture rtl of display_mux is


begin
    ------------------------------------------------------------------------------
    -- Select anode (active-low), 7-seg pattern, and decimal point
    ------------------------------------------------------------------------------
	with digit_sel select
		an  <=  "1110" when 0,
				"1101" when 1, 
				"1011" when 2, 
				"0111" when others;

	with digit_sel select
		seg <=  segment0 when 0,
				segment1 when 1,
				segment2 when 2,
				segment3 when others;
				
    dp <= dp_arr(digit_sel);

end rtl;
