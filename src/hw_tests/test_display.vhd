----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Kirby Burke Jr.
-- 
-- Create Date: 08/05/2026 04:50:34 AM
-- Design Name: Hardware Display Test
-- Module Name: test_display
-- Project Name: Cmod A7-35T FPGA ALU
-- Target Devices: xc7a35tcpg236-1 (Cmod A7-35T, rev. C)
-- Tool Versions: Vivado 2025.2
-- Description: Live display test to validate 7-seg and decimal point output.
-- 
-- Dependencies: display.vhd
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.ALL;
use work.constants.all;

entity test_display is
    Port (
        clock : in std_logic; -- 12 MHz system clock 
        
        sw  : in std_logic_vector(7 downto 0);
        led : out std_logic_vector(7 downto 0);
    
        an  : out std_logic_vector(3 downto 0);
        dp  : out std_logic;
        seg : out std_logic_vector(6 downto 0)
);
end test_display;


architecture rtl of test_display is
    signal clk : std_logic; -- 100 MHz MMCM clock
	
    constant DELAY_SEC   : positive := 1; 
    constant DELAY_LIMIT : positive := CLK_FREQ_HZ * DELAY_SEC;
	constant TEST_CNT    : positive := 34;
	
	signal counter    : integer range 0 to DELAY_LIMIT - 1 := 0;
	signal en         : std_logic := '0'; -- Enable next result
	signal test_state : integer range 0 to TEST_CNT - 1 := 0;
	
    signal digit3, digit2, digit1, digit0 : std_logic_vector(3 downto 0) 
        := (others => '0');
	signal dp_arr : std_logic_vector(3 downto 0) := "1111";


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
    -- One-second delay prior to each test case
    ------------------------------------------------------------------------------
	process(clk)
	begin
		if rising_edge(clk) then
			if counter = DELAY_LIMIT - 1 then
				counter <= 0;
				en <= '1';
			else
				counter <= counter + 1;
				en <= '0';
			end if;
		end if;
	end process;

    ------------------------------------------------------------------------------
    -- Advance to the next test case
    ------------------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                if test_state = TEST_CNT - 1 then
                    null; -- Hold final test case
                else
                    test_state <= test_state + 1;
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------------------
    -- Test case values
    ------------------------------------------------------------------------------
	process(test_state)
	begin
		-- Initial values
		digit3 <= (others => '0');
		digit2 <= (others => '0');
		digit1 <= (others => '0');
		digit0 <= (others => '0');
		dp_arr <= "1111";
		
		case test_state is

            -- Digit tests --		
			when 0  => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1111";
			when 1  => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0001"; dp_arr <= "1111";
			when 2  => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0001"; digit0 <= "0010"; dp_arr <= "1111";
			when 3  => digit3 <= "0000"; digit2 <= "0001"; digit1 <= "0010"; digit0 <= "0011"; dp_arr <= "1111";
			when 4  => digit3 <= "0001"; digit2 <= "0010"; digit1 <= "0011"; digit0 <= "0100"; dp_arr <= "1111";
			when 5  => digit3 <= "0010"; digit2 <= "0011"; digit1 <= "0100"; digit0 <= "0101"; dp_arr <= "1111";
			when 6  => digit3 <= "0011"; digit2 <= "0100"; digit1 <= "0101"; digit0 <= "0110"; dp_arr <= "1111";
			when 7  => digit3 <= "0100"; digit2 <= "0101"; digit1 <= "0110"; digit0 <= "0111"; dp_arr <= "1111";
			when 8  => digit3 <= "0101"; digit2 <= "0110"; digit1 <= "0111"; digit0 <= "1000"; dp_arr <= "1111";
			when 9  => digit3 <= "0110"; digit2 <= "0111"; digit1 <= "1000"; digit0 <= "1001"; dp_arr <= "1111";
			when 10 => digit3 <= "0111"; digit2 <= "1000"; digit1 <= "1001"; digit0 <= "1010"; dp_arr <= "1111";
			when 11 => digit3 <= "1000"; digit2 <= "1001"; digit1 <= "1010"; digit0 <= "1011"; dp_arr <= "1111";
			when 12 => digit3 <= "1001"; digit2 <= "1010"; digit1 <= "1011"; digit0 <= "1100"; dp_arr <= "1111";
			when 13 => digit3 <= "1010"; digit2 <= "1011"; digit1 <= "1100"; digit0 <= "1101"; dp_arr <= "1111";
			when 14 => digit3 <= "1011"; digit2 <= "1100"; digit1 <= "1101"; digit0 <= "1110"; dp_arr <= "1111";
			when 15 => digit3 <= "1100"; digit2 <= "1101"; digit1 <= "1110"; digit0 <= "1111"; dp_arr <= "1111";
			when 16 => digit3 <= "1101"; digit2 <= "1110"; digit1 <= "1111"; digit0 <= "1111"; dp_arr <= "1111";
			when 17 => digit3 <= "1110"; digit2 <= "1111"; digit1 <= "1111"; digit0 <= "1111"; dp_arr <= "1111";
			when 18 => digit3 <= "1111"; digit2 <= "1111"; digit1 <= "1111"; digit0 <= "1111"; dp_arr <= "1111";

            -- Decimal point tests --
			when 19 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1110";
			when 20 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1101";
			when 21 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1100";
			when 22 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1011";
			when 23 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1010";
			when 24 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1001";
			when 25 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "1000";
			when 26 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0111";
			when 27 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0110";
			when 28 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0101";
			when 29 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0100";
			when 30 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0011";
			when 31 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0010";
			when 32 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0001";
			when 33 => digit3 <= "0000"; digit2 <= "0000"; digit1 <= "0000"; digit0 <= "0000"; dp_arr <= "0000";
			
			when others => null;

		end case;
	end process;
	
end rtl;
