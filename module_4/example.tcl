# 1. Load standard cell timing library
read_liberty osu018_stdcells.lib

# 2. Read synthesized gate-level netlist
read_verilog gcd_synth.v

# 3. Link top-level module
link_design gcd

# 4. Read timing constraints (.sdc)
read_sdc gcd.sdc

# 5. Generate setup/hold timing reports
report_checks -path_delay min_max
