----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Display Output
-- Module Name: display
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

entity display is
	Port (
		clk : in std_logic;
		
		digit3 : in std_logic_vector(3 downto 0);
		digit2 : in std_logic_vector(3 downto 0);
		digit1 : in std_logic_vector(3 downto 0);
		digit0 : in std_logic_vector(3 downto 0);
		dp_arr : in std_logic_vector(3 downto 0);

		an  : out std_logic_vector(3 downto 0);
		dp  : out std_logic;
		seg : out std_logic_vector(6 downto 0)
	);
end display;

architecture rtl of display is

	signal digit_sel : integer range 0 to 3;
	signal segment3  : std_logic_vector(6 downto 0);
	signal segment2  : std_logic_vector(6 downto 0);
	signal segment1  : std_logic_vector(6 downto 0);
	signal segment0  : std_logic_vector(6 downto 0);


begin
	-- One instance per input digit / output segment pattern
	u_seg3 : entity work.hex_to_7seg
		port map (
			digit   => digit3,
			segment => segment3
		);
	u_seg2 : entity work.hex_to_7seg
		port map (
			digit   => digit2,
			segment => segment2
		);		
	u_seg1 : entity work.hex_to_7seg
		port map (
			digit   => digit1, 
			segment => segment1
		);
	u_seg0 : entity work.hex_to_7seg
		port map (
			digit   => digit0, 
			segment => segment0
		);


	u_display_counter : entity work.display_counter
		port map (
			clk => clk,
			
			digit_sel => digit_sel
		);


	u_display_mux : entity work.display_mux
		port map(
			digit_sel => digit_sel,
			segment3  => segment3,
			segment2  => segment2,
			segment1  => segment1,
			segment0  => segment0,
			dp_arr    => dp_arr,

			an  => an,
			dp  => dp,
			seg => seg
		);
		
end rtl;
