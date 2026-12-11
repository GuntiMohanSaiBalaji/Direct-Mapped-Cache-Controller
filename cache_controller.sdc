# cache_controller.sdc
# Example SDC for synthesis/static timing analysis; NOT used by RTL simulation.
# Assumptions: 100 MHz clock and illustrative 2 ns external I/O delays.
# Replace I/O delays, uncertainty, and loads with actual system requirements.

create_clock -name clk -period 10.000 [get_ports clk]
set_clock_uncertainty 0.200 [get_clocks clk]

# Asynchronous active-low reset: excluded from ordinary synchronous data timing.
# Check reset recovery/removal according to the implementation methodology.
set_false_path -from [get_ports reset_n]

# CPU request inputs.
set_input_delay -clock clk -max 2.000 [get_ports {req write addr[*] wdata[*]}]
set_input_delay -clock clk -min 0.000 [get_ports {req write addr[*] wdata[*]}]

# Memory response inputs.
set_input_delay -clock clk -max 2.000 [get_ports {mem_rdata[*] mem_ready}]
set_input_delay -clock clk -min 0.000 [get_ports {mem_rdata[*] mem_ready}]

# CPU response outputs.
set_output_delay -clock clk -max 2.000 [get_ports {ready rdata[*]}]
set_output_delay -clock clk -min 0.000 [get_ports {ready rdata[*]}]

# Memory command outputs.
set_output_delay -clock clk -max 2.000 [get_ports {mem_req mem_write mem_addr[*] mem_wdata[*]}]
set_output_delay -clock clk -min 0.000 [get_ports {mem_req mem_write mem_addr[*] mem_wdata[*]}]

# Optional, technology/interface-dependent output load example:
# set_load 0.050 [get_ports {ready mem_req mem_write}]
