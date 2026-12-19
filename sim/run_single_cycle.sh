#!/usr/bin/env sh
# Simulate the single-cycle core with Icarus Verilog and run the self-checking test.
set -e
cd "$(dirname "$0")/.."
iverilog -g2012 -o sim/single_cycle.vvp tb/tb_single_cycle_check.v rtl/single_cycle/*.v
vvp sim/single_cycle.vvp | tee sim/single_cycle.log
grep -q "PASS: all checks" sim/single_cycle.log
