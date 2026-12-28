----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Arithmetic Logic Unit (ALU)
-- Module Name: ALU
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Parent container for Basys 3 Artix-7 FPGA ALU.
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
use IEEE.NUMERIC_STD.ALL;
use work.constants.all;

entity alu is
	Port (
		in_a : in std_logic_vector(3 downto 0);
		in_b : in std_logic_vector(3 downto 0);
		sel  : in sel_t; -- from constants BTN_MAP
		
		carryout : out std_logic;
		overflow : out std_logic;
		result   : out std_logic_vector(3 downto 0)
	);
end alu;


architecture rtl of alu is

begin
    process(in_a, in_b, sel)
        variable a_signed   : signed(3 downto 0);
        variable b_signed   : signed(3 downto 0);
        variable add_result : unsigned(4 downto 0);
        variable sub_result : signed(3 downto 0);
        
    begin
        carryout <= '0';
        overflow <= '0';

        case sel is
			----------------------------------------------------------------------        
			-- Arithmetic operations
			----------------------------------------------------------------------        
            when SEL_ADD => -- Unsigned ADD
                add_result := ('0' & unsigned(in_a)) + ('0' & unsigned(in_b));
                result     <= std_logic_vector(add_result(3 downto 0));
                carryout   <= add_result(4);

            when SEL_SUB => -- Signed SUB
                a_signed   := signed(in_a);
                b_signed   := signed(in_b);
                sub_result := a_signed - b_signed;

                result <= std_logic_vector(sub_result);

                if (a_signed(3) /= b_signed(3))
                   and (a_signed(3) /= sub_result(3)) then
                    overflow <= '1';
                end if;

			----------------------------------------------------------------------        
			-- Bitwise operations
			----------------------------------------------------------------------  
            when SEL_AND =>
                result <= in_a and in_b;

            when SEL_OR =>
                result <= in_a or in_b;

            when SEL_XOR =>
                result <= in_a xor in_b;
				
			----------------------------------------------------------------------        
			-- Fallback result
			---------------------------------------------------------------------- 
            when others =>
                result <= (others => '0');
        
		end case;
    end process;
	
end rtl;
