# liberty file path
read_libs /home/vlsi116/Cadence/FOUNDRY/digital/90nm/dig/lib/fast.lib
# top logic file name
read_hdl -sv cache_controller.sv
elaborate
# sdc file name
read_sdc cache_controller.sdc
# setting effort levels for 3 stages
set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium
# synthesis of generic gates
syn_generic
# synthesising for mapping
syn_map
# for optimization
syn_opt
# for sequential circuits
report_timing > cache_controller_timing.repo
# for combinational circuits
report_timing -unconstrained > cache_controller_timing.repo
# generating power report
report_power > cache_controller_power.repo
# generating area report
report_area > cache_controller_area.repo
# generating netlist from synthesis
write_hdl > cache_controller_netlist.sv
# generating sdc file from synthesis
write_sdc > cache_controller_output.sdc
# to see the schematic
gui_show
