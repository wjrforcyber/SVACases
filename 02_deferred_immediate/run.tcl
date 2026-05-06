# JasperGold Formal Verification Script
# Assertion type: deferred_immediate
#
# Usage: jg -fpv run.tcl -proj ~/jgproject_deferred_immediate

# Clear previous session
clear -all

# Analyze SystemVerilog source (design + assertions)
analyze -sv12 design.sv

# Elaborate the top module
elaborate -top deferred_immediate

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
