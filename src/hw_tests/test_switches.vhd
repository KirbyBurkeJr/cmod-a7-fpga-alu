----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Hardware Switch Test
-- Module Name: test_switches
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Live test to validate switch inputs and LED responses.
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.ALL;
use work.constants.all;

entity test_switches is
    Port (
        clock : in std_logic; -- 12 MHz system clock 
        reset : in std_logic; -- Physical reset button
		      
        sw  : in std_logic_vector(7 downto 0);
        led : out std_logic_vector(7 downto 0)
);
end test_switches;


architecture rtl of test_switches is
    signal clk      : std_logic;  -- 100 MHz MMCM output
    signal rst_sync : std_logic;  -- Synchronized reset
	
    signal sw_synced : std_logic_vector(7 downto 0);
    signal sw_wip    : std_logic_vector(7 downto 0);

	signal rst_wip : std_logic := '0';
	signal reset_i : std_logic := '0';

    attribute ASYNC_REG : string;
    attribute ASYNC_REG of rst_wip : signal is "TRUE";
    attribute ASYNC_REG of reset_i : signal is "TRUE"; -- Synchronized reset signal
    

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
		
    ------------------------------------------------------------------------------
    -- Two-stage synchronizers, via inferred flip-flops (FFs)
    ------------------------------------------------------------------------------
    -- Reset button --
    process(clk)
    begin
        if rising_edge(clk) then
            rst_wip <= rst_sync; -- FF #1 out = work-in-progress
            reset_i <= rst_wip;  -- FF #2 out = synchronized
        end if;
    end process;

    -- ALU input switches --
    process(clk)
    begin
        if rising_edge(clk) then
            if reset_i = '1' then
                sw_synced  <= (others => '0');
                sw_wip     <= (others => '0');
            else
                sw_wip     <= sw;
                sw_synced  <= sw_wip;
            end if;            
        end if;
    end process;

    ------------------------------------------------------------------------------
    -- Drive syncronized switch output to LEDs
    ------------------------------------------------------------------------------
	led <= sw_synced;

end rtl;
