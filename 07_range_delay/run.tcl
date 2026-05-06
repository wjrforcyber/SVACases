# JasperGold Formal Verification Script
# Assertion type: range_delay
#
# Usage: jg -fpv run.tcl -proj ~/jgproject_range_delay

# Clear previous session
clear -all

# Analyze SystemVerilog source (design + assertions)
analyze -sv12 design.sv

# Elaborate the top module
elaborate -top range_delay

# Set up Clock and Reset
clock clk
reset ~rst

# Get design information to check general complexity
get_design_info

# Prove all assertions
prove -all

# Report proof results
report
exit
