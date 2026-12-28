----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Input Conditioning
-- Module Name: inputs
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Synchronize button and switch inputs, debounce button inputs,
--     drive instant switch output to LEDs, and drive button and switch output
--     to ALU after debouncing button input
-- 
-- Dependencies: btn_debounce.vhd, btn_priority.vhd
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.ALL;
use work.constants.all;


entity inputs is
	Port (
		clk : in std_logic;
		rst : in std_logic;
		
		btnU : in std_logic;
		btnD : in std_logic;
		btnL : in std_logic;
		btnC : in std_logic;
		btnR : in std_logic;

		sw   : in std_logic_vector(7 downto 0);
		led  : out std_logic_vector(7 downto 0);
		
		in_a : out std_logic_vector(3 downto 0);
		in_b : out std_logic_vector(3 downto 0);
		sel  : out sel_t; -- from constants BTN_MAP
				
		reset : out std_logic
	);
end inputs;


architecture rtl of inputs is

	signal btn_arr    : std_logic_vector(4 downto 0);
	signal btn_clean  : std_logic_vector(4 downto 0);
	signal btn_pulse  : std_logic;
    signal btn_synced : std_logic_vector(4 downto 0);
    signal btn_val    : sel_t := SEL_NONE;
    signal btn_wip    : std_logic_vector(4 downto 0);

    signal sw_wip    : std_logic_vector(7 downto 0);
    signal sw_synced : std_logic_vector(7 downto 0);

	signal rst_wip : std_logic := '0';
	signal reset_i : std_logic := '0';

    attribute ASYNC_REG : string;
    attribute ASYNC_REG of rst_wip  : signal is "TRUE";
    attribute ASYNC_REG of reset_i  : signal is "TRUE";	
	
	
begin

	u_btn_debounce : entity work.btn_debounce
		port map(
			clk => clk,
			rst => reset_i,
			
			btn_synced => btn_synced,
            
			btn_clean  => btn_clean
		);
	
	u_btn_priority : entity work.btn_priority
		port map(
			clk => clk,
			rst => reset_i,
			
			btn_clean => btn_clean,
			
			btn_pulse => btn_pulse,
			btn_val   => btn_val
		);
		
    ------------------------------------------------------------------------------
    -- Map raw button inputs to an array
    ------------------------------------------------------------------------------
	btn_arr(0) <= btnU;
	btn_arr(1) <= btnD;
	btn_arr(2) <= btnL;
	btn_arr(3) <= btnC;
	btn_arr(4) <= btnR;

    ------------------------------------------------------------------------------
    -- Two-stage synchronizers, via inferred flip-flops (FFs)
    ------------------------------------------------------------------------------
    -- Reset button --
    process(clk)
    begin
        if rising_edge(clk) then
            rst_wip <= rst;     -- FF #1 out = work-in-progress
            reset_i <= rst_wip; -- FF #2 out = synchronized
        end if;
    end process;

    -- ALU input buttons and switches --
    process(clk)
    begin
        if rising_edge(clk) then
            if reset_i = '1' then
                btn_synced <= (others => '0');
                btn_wip    <= (others => '0');
                sw_synced  <= (others => '0');
                sw_wip     <= (others => '0');
            else
                btn_wip <= btn_arr;
                sw_wip  <= sw;
    
                btn_synced <= btn_wip;
                sw_synced  <= sw_wip;
            end if;            
        end if;
    end process;

    ------------------------------------------------------------------------------
    -- Drive button output
    ------------------------------------------------------------------------------
    process(btn_val)
    begin
        sel <= SEL_NONE; -- Default

        for i in 0 to 4 loop
            if btn_val = BTN_MAP(i).selection then
                sel <= btn_val;
                exit;
            end if;
        end loop;
    end process;

    ------------------------------------------------------------------------------
    -- Drive syncronized switch output
    ------------------------------------------------------------------------------
    led <= sw_synced; -- Asynchronous output for immediate user feedback

	-- Set ALU operands after button pulse --
    process(clk)
    begin
        if rising_edge(clk) then
            if reset_i = '1' then
				in_a <= (others => '0');
				in_b <= (others => '0');
			elsif btn_pulse = '1' then
				in_a <= sw_synced(7 downto 4);
				in_b <= sw_synced(3 downto 0);
			end if;
		end if;
	end process;

    ------------------------------------------------------------------------------
    -- Concurrent reset assignment
    ------------------------------------------------------------------------------
 	reset <= reset_i;
	
end rtl;
