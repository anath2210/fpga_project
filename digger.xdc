## constraints for our Cmod A7-35T Dig Dug implementation

## make the project standalone
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]


## clock (12 MHz)
set_property -dict { PACKAGE_PIN L17 IOSTANDARD LVCMOS33 } [get_ports { sysclk }]
create_clock -add -name sys_clk_pin -period 83.33 -waveform {0 41.66} [get_ports { sysclk }]

## on-board LEDs
set_property -dict { PACKAGE_PIN A17 IOSTANDARD LVCMOS33 } [get_ports { led[0] }]; # on = clock locked
set_property -dict { PACKAGE_PIN C16 IOSTANDARD LVCMOS33 } [get_ports { led[1] }]; # on = playing

## on-board buttons (active high)
set_property -dict { PACKAGE_PIN A18 IOSTANDARD LVCMOS33 } [get_ports { btn[0] }]; # reset
set_property -dict { PACKAGE_PIN B18 IOSTANDARD LVCMOS33 } [get_ports { btn[1] }]; # start / restart

## VGA pmod module - pin mapping copied from xdc of the VGA mini lab
set_property -dict { PACKAGE_PIN H17 IOSTANDARD LVCMOS33 } [get_ports { vga_r[1] }];
set_property -dict { PACKAGE_PIN G17 IOSTANDARD LVCMOS33 } [get_ports { vga_r[0] }];
set_property -dict { PACKAGE_PIN H19 IOSTANDARD LVCMOS33 } [get_ports { vga_g[1] }];
set_property -dict { PACKAGE_PIN G19 IOSTANDARD LVCMOS33 } [get_ports { vga_g[0] }];
set_property -dict { PACKAGE_PIN J19 IOSTANDARD LVCMOS33 } [get_ports { vga_b[1] }];
set_property -dict { PACKAGE_PIN N18 IOSTANDARD LVCMOS33 } [get_ports { vga_b[0] }];
set_property -dict { PACKAGE_PIN K18 IOSTANDARD LVCMOS33 } [get_ports { vga_hs }];
set_property -dict { PACKAGE_PIN L18 IOSTANDARD LVCMOS33 } [get_ports { vga_vs }];

## game buttons - each between their pin and GND (use internal pull-ups)
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 PULLUP true } [get_ports { key_up }];    # pin 9
set_property -dict { PACKAGE_PIN J3  IOSTANDARD LVCMOS33 PULLUP true } [get_ports { key_down }];  # pin 10 
set_property -dict { PACKAGE_PIN J1  IOSTANDARD LVCMOS33 PULLUP true } [get_ports { key_left }];  # pin 11
set_property -dict { PACKAGE_PIN K2  IOSTANDARD LVCMOS33 PULLUP true } [get_ports { key_right }]; # pin 12
set_property -dict { PACKAGE_PIN L1  IOSTANDARD LVCMOS33 PULLUP true } [get_ports { key_pump }];  # pin 13

## timing - paths asynchronous from the rest of the design
set_false_path -from [get_ports { btn[*] key_* }]
set_false_path -to   [get_ports { led[*] vga_* }]

## configuration
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## game logic runs once per frame (game.vhd updates state at 60 Hz)
set_multicycle_path -setup 16 -from [get_cells -hier -filter {NAME =~ logic/*}] -to [get_cells -hier -filter {NAME =~ logic/s_reg*}]
set_multicycle_path -hold  15 -from [get_cells -hier -filter {NAME =~ logic/*}] -to [get_cells -hier -filter {NAME =~ logic/s_reg*}]
