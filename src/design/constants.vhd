----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Constants Package
-- Module Name: constants
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Global constant values for clock timing and values for ALU
--     operations and buttons
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package constants is

    ------------------------------------------------------------------------------
    -- System clock constants
    ------------------------------------------------------------------------------
    constant CLK_FREQ_HZ      : positive := 100_000_000; -- 100 MHz
    constant CLK_TICKS_PER_MS : positive := CLK_FREQ_HZ / 1_000;

    ------------------------------------------------------------------------------
    -- Button indices, in descending priority
    ------------------------------------------------------------------------------
    constant BTN_U : natural := 0;
    constant BTN_D : natural := 1;
    constant BTN_L : natural := 2;
    constant BTN_C : natural := 3;
    constant BTN_R : natural := 4;

    constant BTN_NONE : natural := 9; -- Default button state

    ------------------------------------------------------------------------------
    -- ALU operation selector labels, in descending priority
    ------------------------------------------------------------------------------
    type sel_t is (
        SEL_ADD,
        SEL_SUB,
        SEL_AND,
        SEL_OR,
        SEL_XOR,
        
        SEL_NONE
    );

    ------------------------------------------------------------------------------
    -- Button and ALU operation value lookup table
    ------------------------------------------------------------------------------    
    type btn_entry_t is record
        btn_index : natural;
        btn_value : std_logic_vector(2 downto 0);
        selection : sel_t;
    end record;

    type btn_map_t is array (0 to 5) of btn_entry_t;

	constant BTN_MAP : btn_map_t := (
		(btn_index => BTN_U, selection => SEL_ADD, btn_value => "001"),
		(btn_index => BTN_D, selection => SEL_SUB, btn_value => "010"),
		(btn_index => BTN_L, selection => SEL_AND, btn_value => "011"),
		(btn_index => BTN_C, selection => SEL_OR,  btn_value => "100"),
		(btn_index => BTN_R, selection => SEL_XOR, btn_value => "101"),
		
        (btn_index => BTN_NONE, selection => SEL_NONE, btn_value => "000")
	);

end package;
