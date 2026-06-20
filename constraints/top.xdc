# Smart Home Automation Controller FPGA Constraints

# NOTE:

# This project was verified using Icarus Verilog and GTKWave.

# FPGA pin mappings can be customized based on the target FPGA board.

# Example Basys3 Clock

# set_property PACKAGE_PIN W5 [get_ports clk]

# set_property IOSTANDARD LVCMOS33 [get_ports clk]

# Example Reset Button

# set_property PACKAGE_PIN U18 [get_ports rst]

# set_property IOSTANDARD LVCMOS33 [get_ports rst]

# Example Output LEDs

# light_pwm

# fan_pwm

# alarm

# energy_save
