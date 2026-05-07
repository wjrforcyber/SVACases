# JasperGold Formal Verification Script
# Assertion type: bind properties (separate design from assertions)
#
# This follows the official Cadence JasperGold FPV pattern:
#   - design.sv     : RTL design (analyzed with -sv)
#   - properties.sva: assertion module (analyzed with -sva)
#   - bindings.sva  : bind assertion module to design (analyzed with -sva)
#
# Usage: jg -fpv run.tcl -proj ~/jgproject_top_bind

# Clear previous session
clear -all

# Step 1: Analyze design files
analyze -sv12 design.sv

# Step 2: Analyze assertion/property files SEPARATELY with -sva flag
analyze -sva properties.sva bindings.sva

# Step 3: Elaborate the top module
elaborate -top top_bind

# Step 4: Set up Clock and Reset
clock clk
reset ~rst

# Step 5: Get design information to check general complexity
get_design_info

# Step 6: Prove all assertions
prove -all

# Step 7: Report proof results
report
exit
