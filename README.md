# Cmod A7-35T FPGA Arithmetic Logic Unit (ALU)

![Cmod A7-35T FPGA ALU example output](https://github.com/KirbyBurkeJr/cmod-a7-fpga-alu/blob/main/doc/cmod_a7_fpga_alu_test.webp)

## Overview

This project is a fork of my [Basys 3 FPGA ALU repository](https://github.com/KirbyBurkeJr/basys-3-fpga-alu), updated to run the ALU design with a Cmod A7-35T FPGA and custom board of I/O components instead to prove the modularity of the initial design.

This updated design mirrors the functionality of the initial Basys 3 design. The design varies only in the use of a mixed-mode clock manager (MMCM) to match the Basys 3's system clock speed of 100 MHz and the integration of I/O components from a custom circuit board.
 
For more information, visit the [Cmod A7 FPGA ALU](https://kirbyburkejr.com/projects/cmod-a7-fpga-alu) project page on my portfolio site.

## Features

Like the Basys 3 design, this ALU accepts two 4-bit binary input values from the slide switches. Next, it executes one of five ALU operations, mapped to the onboard buttons. Finally, it prints the 4-bit result to the onboard 4-digit display and sets specific decimal points to denote carryout and overflow flags from the ADD and SUB operations.

### ALU operations

- Unsigned addition (ADD)
- Signed subtraction (SUB)
- Logical AND
- Logical OR
- Logical XOR

### Reset function

This design also includes an external reset button to clear the displayed output and set it to 0000. Otherwise, the latest ALU result persists on the display.

## Directories

**doc/**

Contains an example photo of ALU output.

**doc/circuit_designs**

Contains circuit schematics and port mapping for the system's three I/O component subsystems: buttons, display, and switches/LEDs.

**doc/fpga_design_reports**

Contains FPGA implementation reports, from both the Basys 3 and Cmod A7 designs, for power, timing, and utilization.

**src/constr**

Contains the Cmod A7 FPGA hardware constraints file with the system clock definition and I/O device port mapping, including the external reset pushbutton.

**src/design/**

Contains the cmod_a7_alu.vhd design file and its 11 dependencies, including the clocking wizard module for the MMCM instance.

**src/hw_tests/**

Contains three design files for unit and integration testing of the I/O devices.

**src/testbench/**

Contains a test bench file to simulate each of the 1200 possible ALU input and operation combinations and a CSV reference file required to run it.

**sim/**

Contains a full waveform diagram of every test bench result and a validated CSV report of the same.


## Instructions

### Cloning the Repository

```bash
git clone https://github.com/KirbyBurkeJr/cmod-a7-fpga-alu.git
cd cmod-a7-fpga-alu
```

### Running the Simulation

The simulation includes a sequence of all 1200 possible test cases to validate the execution of each ALU operation.

1. Open Vivado and create a new project.
2. Add the files from each `src/` subdirectory.
3. Run the simulation using the `src/testbench/tb_alu.vhd` testbench file.
 a. Select "Run Simulation" to initiate the simulation.
 b. Select "Run All" to complete the simulation because its duration exceeds the stardand Vivado time limit.

Simulation output includes the display of a performance summary in the Tcl console and creates two output files: a detailed performance report to a CSV file (tb_alu_results.csv) and a waveform diagram.

### Custom Circuit Board Components

I used these specific models where general components appear in the circuit schematics:
- Buttons: 6 x 6 x 5 mm 5-pin momentary tactile push button switches
- LEDs: 3mm, green, rated at I/VF: 20 mA / 3-3.2 V
- Switches: model SS12D00G, knob length of 3mm

The 'R_PD' resistors are purely symbolic and represent of the equivalent resistance from the Cmod A7's internal pulldown network for buttons and switches.

## Documentation

Visit the [Cmod A7 FPGA ALU](https://kirbyburkejr.com/projects/cmod-a7-fpga-alu) page on my portfolio site for extensive documentation about this project.

### Tools Used

[Vivado v2025.2 (64-bit)](https://www.amd.com/en/support/downloads/adaptive-socs-and-fpgas/development-tools/2025-2.html) for Verilog module design, MMCM integration, and waveform generation.

## License

This project is licensed under the [MIT License](LICENSE).

## Contributing

Feel free to submit issues or pull requests to improve this project.
