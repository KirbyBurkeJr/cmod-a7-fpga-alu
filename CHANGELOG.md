# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).


## [1.0.0] - 2026-12-27

### Added

#### General

- [**LICENSE**](LICENSE)
- [**README.md**](README.md)

#### Design Modules (src/design/)

- **cmod_a7_alu.vhd**: Parent design container
- **constants.vhd**: Global constants and Button lookup table

- **inputs.vhd**: Parent Input state container
- **btn_debounce.vhd**: Pushbutton debounce module
- **btn_priority.vhd**: Pushbutton priority encoding module

- **execution.vhd**: Parent Execution state container
- **alu.vhd**: Arithmetic Logic Unit (ALU)

- **display.vhd**: Parent Display state container
- **display_counter.vhd**: Display counter for 7-seg anode iteration
- **display_mux.vhd**: Display multiplexer for output to each 7-seg panel
- **hex_to_7seg.vhd**: Hexadecimal to 7-segment decoder unit

#### Clocking Wizard (src/design/ip/clk_wiz_0)

**clk_wiz_0.xci**: Mixed-mode clocking manager (MMCM) integration to support the 100 MHz system clock requirement from the initial Basys 3 FPGA design

#### Hardware Constraints (src/constr)

**cmod_a7_alu.xdc**: Definitions for system clock and I/O port mapping

#### Test Bench (src/testbench/)

- **tb_alu.vhd**: Test bench for simulation of every possible input combination
- **expected_results.csv**: Required reference file for test bench

#### Hardware Tests (src/hw_tests)

- **test_buttons.vhd**: Hardware integration test for pushbuttons
- **test_display.vhd**: Hardware unit test for 4-digit 7-seg display
- **test_switches.vhd**: Hardware unit test for slide switches and LEDs

#### Documentation (doc/)

- **cmod_a7_fpga_alu_test.webp**: Example hardware output image

#### Custom Circuit Schematics (doc/circuit_designs)

Circuit schematics with port mapping information for the following:
- **circuit_buttons.webp**: Pushbuttons
- **circuit_display.webp**: 4-panel 7-segment display module
- **circuit_switches_leds.webp**: Slide switches and LEDs

#### FPGA Design Reporting (doc/fpga_design_reports)

Vivado Implementation reports from both the Basys 3 and Cmod A7 FPGA ALU designs:
- Power: **basys3_impl_power_1.txt**, **cmod_a7_impl_power_1.txt**
- Timing: **basys3_impl_timing_report.txt**, **cmod_a7_impl_timing_report.txt**
- Utilization: **basys3_impl_utilization_report.txt**, **cmod_a7_impl_utilization_report.txt**

#### Simulation Output (sim/)

- **tb_alu_behav.wcfg**: Waveform output from every simulation test case
- **tb_alu_results.csv**: Validated output from every simulation test case
