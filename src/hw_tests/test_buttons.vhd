----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Hardware Button Test
-- Module Name: test_buttons
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Live test to validate buttons and display mapped values.
-- 
-- Dependencies: display.vhd and inputs.vhd
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.ALL;
use work.constants.all;

entity test_buttons is
    Port (
        clock : in std_logic; -- 12 MHz system clock 
        reset : in std_logic; -- Physical reset button
		
        btnU : in std_logic;
        btnD : in std_logic;
        btnL : in std_logic;
        btnC : in std_logic;
        btnR : in std_logic;
        		
        sw  : in std_logic_vector(7 downto 0);
        led : out std_logic_vector(7 downto 0);
    
        an  : out std_logic_vector(3 downto 0);
        dp  : out std_logic;
        seg : out std_logic_vector(6 downto 0)
);
end test_buttons;


architecture rtl of test_buttons is
    signal clk      : std_logic;  -- 100 MHz MMCM output
    signal rst_sync : std_logic;  -- Synchronized reset

	signal digit3 : std_logic_vector(3 downto 0);
	signal digit2 : std_logic_vector(3 downto 0);
	signal digit1 : std_logic_vector(3 downto 0);
	signal digit0 : std_logic_vector(3 downto 0);
	signal dp_arr : std_logic_vector(3 downto 0);

    -- Execution/ALU signals
	signal in_a : std_logic_vector(3 downto 0) := "0000";
	signal in_b : std_logic_vector(3 downto 0) := "0000";
	signal sel  : sel_t; -- from constants BTN_MAP
	

component clk_wiz_0
    port (
        clk_in1 : in  std_logic;
        reset   : in  std_logic;
        
        clk_out1 : out std_logic;
        locked   : out std_logic
    );
end component;


begin

	-- Clock Wizard: 12 MHz in → 100 MHz out
    u_clock : clk_wiz_0
        port map (
            clk_in1  => clock,  -- entity port (12 MHz)
            reset    => '0',
            locked   => open,
            clk_out1 => clk     -- internal 100 MHz signal										 
        );

	u_inputs : entity work.inputs
		port map(
			clk => clk,
            rst   => reset,  -- entity port (physical button)
			
			btnU => btnU,
			btnD => btnD,
			btnL => btnL,
			btnC => btnC,
			btnR => btnR,

			sw   => sw,
			led  => led,
			
			in_a => in_a,
			in_b => in_b,
			sel  => sel,
			
            reset => rst_sync					
		);
		
	u_display : entity work.display
		port map(
			clk => clk,
			
			digit3 => digit3,
			digit2 => digit2,
			digit1 => digit1,
			digit0 => digit0,
			dp_arr => dp_arr,
			
			an  => an,
			dp  => dp,
			seg => seg
		);

    ------------------------------------------------------------------------------
    -- Drive button value to digit0
    ------------------------------------------------------------------------------
	process(sel)
	begin
		digit0 <= '0' & BTN_MAP(BTN_MAP'high).btn_value; -- Default "0 & BTN_NONE"

		-- Evaluate only the five physical buttons --
		for i in 0 to 4 loop
			if sel = BTN_MAP(i).selection then
				digit0 <= '0' & BTN_MAP(i).btn_value;
				exit;
			end if;
		end loop;
	end process;
	
    ------------------------------------------------------------------------------
    -- Set remaining digits to "000" and clear decimal points
    ------------------------------------------------------------------------------
    digit1 <= "0000";
    digit2 <= "0000";
    digit3 <= "0000";
	dp_arr <= "1111";

end rtl;
