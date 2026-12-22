create_clock [get_ports clk] -name core_clock -period 10.0
set_input_delay 2.0 -clock [get_clocks core_clock] [all_inputs]
set_output_delay 2.0 -clock [get_clocks core_clock] [all_outputs]
set_input_delay 0.0 -clock [get_clocks core_clock] [get_ports clk]
set_clock_uncertainty 0.25 [get_clocks core_clock]
set_load 0.0334 [all_outputs]
