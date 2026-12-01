
#========================================
# SDC Constraints for 8-bit Ripple Carry Adder
#========================================

# Virtual clock
create_clock -name virtual_clk -period 10

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks virtual_clk]

# Input delay constraints
set_input_delay 2 -clock virtual_clk [get_ports {A[*]}]
set_input_delay 2 -clock virtual_clk [get_ports {B[*]}]

# Output delay constraints
set_output_delay 2 -clock virtual_clk [get_ports {SUM[*]}]
set_output_delay 2 -clock virtual_clk [get_ports COUT]

# Input transition
set_input_transition 0.1 [get_ports {A[*]}]
set_input_transition 0.1 [get_ports {B[*]}]

# Output load
set_load 0.05 [get_ports {SUM[*]}]
set_load 0.05 [get_ports COUT]

#========================================
# End of SDC
#========================================
