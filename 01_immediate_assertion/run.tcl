# JasperGold Formal Verification Script
# Assertion type: immediate_assertion
#
# Usage: jg -fpv run.tcl -proj ~/jgproject_immediate_assertion

# Clear previous session
clear -all

# Analyze SystemVerilog source (design + assertions)
analyze -sv12 design.sv

# Elaborate the top module
elaborate -top immediate_assertion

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
