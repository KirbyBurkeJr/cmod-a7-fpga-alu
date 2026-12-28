----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07/31/2026 05:37:46 AM
-- Design Name: ALU Test Bench
-- Module Name: tb_alu - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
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
use IEEE.MATH_REAL.ALL; -- No fake math allowed
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;
use STD.ENV.ALL;

use work.constants.all;


entity tb_alu is
--  Port ( );
end tb_alu;


architecture Behavioral of tb_alu is

    signal in_a : std_logic_vector(3 downto 0) := (others => '0');
    signal in_b : std_logic_vector(3 downto 0) := (others => '0');
    signal sel  : sel_t := SEL_ADD; -- Default selection

    signal result   : std_logic_vector(3 downto 0);
    signal carryout : std_logic;
    signal overflow : std_logic;


begin

	dut : entity work.alu
		port map (
			in_a => in_a,
			in_b => in_b,
			sel  => sel,
			
			carryout => carryout,
			overflow => overflow,
			result   => result
		);


	stimulus : process
	----------------------------------------------------------------------------------
	-- String to STD logic vector conversion
	----------------------------------------------------------------------------------	
        function string_to_slv(
            constant s : string
        ) return std_logic_vector is
        
            variable v : std_logic_vector(s'length - 1 downto 0);
        
        begin
        
            for i in s'range loop
                case s(i) is
                    when '0' =>
                        v(s'high - i) := '0';
        
                    when '1' =>
                        v(s'high - i) := '1';
        
                    when others =>
                        assert false
                            report "Invalid binary character in CSV"
                            severity failure;
                end case;
            end loop;
        
            return v;
        
        end function;


	----------------------------------------------------------------------------------
	-- I/O for CSV files
	----------------------------------------------------------------------------------
		file log_file  : text open write_mode is "tb_alu_results.csv";
		file test_file : text open read_mode is "expected_results.csv";

		variable csv_index  : natural;
		variable csv_sel    : sel_t;
		variable csv_a      : std_logic_vector(3 downto 0);
		variable csv_b      : std_logic_vector(3 downto 0);
		variable csv_result : std_logic_vector(3 downto 0);
		variable csv_flag   : std_logic;
		variable field      : string(1 to 16);
		variable field_len  : natural;

		variable log_line     : line;
        variable test_line    : line;
		variable pass_count   : natural := 0;
		variable pass_percent : real := 0.0;		
		variable summary_line : line;
		variable test_count   : natural := 0;


	----------------------------------------------------------------------------------
    -- Test automation procedure
	----------------------------------------------------------------------------------
    procedure run_test(
        constant test_sel   : in sel_t;
        constant test_a     : in std_logic_vector(3 downto 0);
        constant test_b     : in std_logic_vector(3 downto 0);
        constant exp_result : in std_logic_vector(3 downto 0);
        constant exp_flag   : in std_logic
    ) is
    begin
        test_count := test_count + 1;

        sel  <= test_sel;
        in_a <= test_a;
        in_b <= test_b;

        wait for 10 ns;

        write(log_line, test_count);
        write(log_line, string'(","));
        write(log_line, now / 1 ns);
        write(log_line, string'(" ns"));
        write(log_line, string'(","));

        
        case test_sel is
            when SEL_ADD =>
                write(log_line, string'("ADD"));
        
            when SEL_SUB =>
                write(log_line, string'("SUB"));
        
            when SEL_AND =>
                write(log_line, string'("AND"));
        
            when SEL_OR =>
                write(log_line, string'("OR"));
        
            when SEL_XOR =>
                write(log_line, string'("XOR"));
                
            when others =>
                write(log_line, string'("ERR"));
        end case;        
        
        write(log_line, string'(","));
        write(log_line, test_a);
        write(log_line, string'(","));
        write(log_line, test_b);
        write(log_line, string'(","));
        write(log_line, exp_result);
        write(log_line, string'(","));
        write(log_line, result);
        write(log_line, string'(","));
        write(log_line, exp_flag);
        write(log_line, string'(","));

        if test_sel = SEL_ADD then
            write(log_line, carryout);

            if result = exp_result and carryout = exp_flag then
                pass_count := pass_count + 1;
                write(log_line, string'(",PASS"));
            else
                write(log_line, string'(",FAIL"));
            end if;

        elsif test_sel = SEL_SUB then
            write(log_line, overflow);

            if result = exp_result and overflow = exp_flag then
                pass_count := pass_count + 1;
                write(log_line, string'(",PASS"));
            else
                write(log_line, string'(",FAIL"));
            end if;

        else
			write(log_line, string'("0"));

            if result = exp_result then
                pass_count := pass_count + 1;
                write(log_line, string'(",PASS"));
            else
                write(log_line, string'(",FAIL"));
            end if;
        end if;

        writeline(log_file, log_line);

    end procedure;


	----------------------------------------------------------------------------------
	-- CSV read procedure
	----------------------------------------------------------------------------------
	procedure read_csv_field(
		variable l     : inout line;
		variable field : out string;
		variable len   : inout natural
	) is
		variable c : character;
	begin
		len := 0;

		while l'length > 0 loop
			read(l, c);

			exit when c = ',';

			len := len + 1;
			field(len) := c;
		end loop;
	end procedure;


	begin

		-- CSV header --
		write(log_line, string'("Index,Time,Operation,A,B,Result (Expected),Result (Actual),Flag (Expected),Flag (Actual),Outcome"));
		writeline(log_file, log_line);


		----------------------------------------------------------------------------------
		-- Load and execute CSV test cases
		----------------------------------------------------------------------------------
		readline(test_file, test_line); -- Skip header


		while not endfile(test_file) loop

			readline(test_file, test_line);

			-- index
			read_csv_field(test_line, field, field_len);
			csv_index := natural'value(field(1 to field_len));

			-- sel
			read_csv_field(test_line, field, field_len);
			csv_sel := sel_t'value(field(1 to field_len));

            -- in_a
            read_csv_field(test_line, field, field_len);
            csv_a := string_to_slv(field(1 to field_len));
            
            -- in_b
            read_csv_field(test_line, field, field_len);
            csv_b := string_to_slv(field(1 to field_len));
            
            -- expected result
            read_csv_field(test_line, field, field_len);
            csv_result := string_to_slv(field(1 to field_len));

			-- flag is final field, so read it directly
            read_csv_field(test_line, field, field_len);
            
            if field(1) = '0' then
                csv_flag := '0';
            else
                csv_flag := '1';
            end if;

			run_test(
				csv_sel,
				csv_a,
				csv_b,
				csv_result,
				csv_flag
			);

		end loop;


		----------------------------------------------------------------------------------
        -- End tests and print success metrics
		----------------------------------------------------------------------------------
		pass_percent := real(pass_count) / real(test_count) * 100.0;

		write(summary_line, string'("Test cases passed: "));
		write(summary_line, pass_count);
		write(summary_line, string'(" / "));
		write(summary_line, test_count);
		write(summary_line, string'(" ("));
		write(summary_line, pass_percent, digits => 2);
		write(summary_line, string'("%)"));

		report summary_line.all
			severity note;

        finish;

    end process;
end behavioral;