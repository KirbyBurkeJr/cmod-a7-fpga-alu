----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Hexadecimal to 7-Segment Decoder
-- Module Name: hex_to_7seg
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Converts hexadecimal digits into 7-segment patterns.
-- 
-- Dependencies: TBD
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity hex_to_7seg is
	Port(	
        digit   : in  std_logic_vector(3 downto 0);
		segment : out std_logic_vector(6 downto 0)
	);
end hex_to_7seg;


architecture rtl of hex_to_7seg is

begin
	process(digit)
	begin
		case digit is
			-- Segments are active-low and reverse-indexed: {g, f, e, d, c, b, a}
			when "0000" => segment <= "1000000"; -- 0
			when "0001" => segment <= "1111001"; -- 1
			when "0010" => segment <= "0100100"; -- 2
			when "0011" => segment <= "0110000"; -- 3
			when "0100" => segment <= "0011001"; -- 4
			when "0101" => segment <= "0010010"; -- 5
			when "0110" => segment <= "0000010"; -- 6
			when "0111" => segment <= "1111000"; -- 7
			when "1000" => segment <= "0000000"; -- 8
			when "1001" => segment <= "0010000"; -- 9
			when "1010" => segment <= "0001000"; -- A
			when "1011" => segment <= "0000011"; -- b
			when "1100" => segment <= "1000110"; -- C
			when "1101" => segment <= "0100001"; -- d
			when "1110" => segment <= "0000110"; -- E
			when "1111" => segment <= "0001110"; -- F
			when others => segment <= "1111111"; -- (all segments off)

		end case;		
	end process;
	
end rtl;
