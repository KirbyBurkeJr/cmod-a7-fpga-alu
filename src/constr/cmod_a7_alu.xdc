## Constraints for Cmod A7-35T (Rev C) FPGA ALU

## Clock Signal: (1/(12 MHz)) ~ 83.333 ns
set_property -dict { PACKAGE_PIN L17 IOSTANDARD LVCMOS33 } [get_ports clock]


## 7-Segment Display (Model 3461BS), Common-Anode (active-low)
## PIO 1:7 = seg[0:6] = {a:g},  PIO 8 = dp,  PIO 9:12 = an[0:3]
set_property -dict { PACKAGE_PIN M3  IOSTANDARD LVCMOS33 } [get_ports {seg[0]}]
set_property -dict { PACKAGE_PIN L3  IOSTANDARD LVCMOS33 } [get_ports {seg[1]}]
set_property -dict { PACKAGE_PIN A16 IOSTANDARD LVCMOS33 } [get_ports {seg[2]}]
set_property -dict { PACKAGE_PIN K3  IOSTANDARD LVCMOS33 } [get_ports {seg[3]}]
set_property -dict { PACKAGE_PIN C15 IOSTANDARD LVCMOS33 } [get_ports {seg[4]}]
set_property -dict { PACKAGE_PIN H1  IOSTANDARD LVCMOS33 } [get_ports {seg[5]}]
set_property -dict { PACKAGE_PIN A15 IOSTANDARD LVCMOS33 } [get_ports {seg[6]}]

set_property -dict { PACKAGE_PIN B15 IOSTANDARD LVCMOS33 } [get_ports {dp}]

set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports {an[0]}]
set_property -dict { PACKAGE_PIN J3  IOSTANDARD LVCMOS33 } [get_ports {an[1]}]
set_property -dict { PACKAGE_PIN J1  IOSTANDARD LVCMOS33 } [get_ports {an[2]}]
set_property -dict { PACKAGE_PIN K2  IOSTANDARD LVCMOS33 } [get_ports {an[3]}]


## Buttons, External;  PIO 18:22 for Basys 3 substitutes; PIO 23 for External Reset Button
set_property -dict { PACKAGE_PIN N3 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {btnU}]
set_property -dict { PACKAGE_PIN P3 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {btnD}]
set_property -dict { PACKAGE_PIN M2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {btnL}]
set_property -dict { PACKAGE_PIN N1 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {btnC}]
set_property -dict { PACKAGE_PIN N2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {btnR}]

set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN} [get_ports reset]


## Switches;  PIO 33:26 = sw[7:0]
set_property -dict { PACKAGE_PIN R3 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[7]}]
set_property -dict { PACKAGE_PIN T3 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[6]}]
set_property -dict { PACKAGE_PIN R2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[5]}]
set_property -dict { PACKAGE_PIN T1 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[4]}]
set_property -dict { PACKAGE_PIN T2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[3]}]
set_property -dict { PACKAGE_PIN U1 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[2]}]
set_property -dict { PACKAGE_PIN W2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[1]}]
set_property -dict { PACKAGE_PIN V2 IOSTANDARD LVCMOS33 PULLTYPE PULLDOWN } [get_ports {sw[0]}]


## LEDs, External;  PIO 41:34 = led[7:0]
set_property -dict { PACKAGE_PIN W3 IOSTANDARD LVCMOS33 } [get_ports {led[7]}]
set_property -dict { PACKAGE_PIN V3 IOSTANDARD LVCMOS33 } [get_ports {led[6]}]
set_property -dict { PACKAGE_PIN W5 IOSTANDARD LVCMOS33 } [get_ports {led[5]}]
set_property -dict { PACKAGE_PIN V4 IOSTANDARD LVCMOS33 } [get_ports {led[4]}]
set_property -dict { PACKAGE_PIN U4 IOSTANDARD LVCMOS33 } [get_ports {led[3]}]
set_property -dict { PACKAGE_PIN V5 IOSTANDARD LVCMOS33 } [get_ports {led[2]}]
set_property -dict { PACKAGE_PIN W4 IOSTANDARD LVCMOS33 } [get_ports {led[1]}]
set_property -dict { PACKAGE_PIN U5 IOSTANDARD LVCMOS33 } [get_ports {led[0]}]


## Power Configuration
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]


## Ignore timing for asynchronous I/O
set_false_path -from [get_ports {btnU btnD btnL btnC btnR reset sw[*]}]
set_false_path -to   [get_ports {led[*] an[*] dp seg[*]}]
