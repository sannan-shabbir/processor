#!/usr/bin/env sh
# Simulate the single-cycle core with Icarus Verilog and run both self-checking tests.
set -e
cd "$(dirname "$0")/.."
for t in tb_single_cycle_check tb_sum_loop; do
    echo "== $t"
    iverilog -g2012 -o sim/$t.vvp tb/$t.v rtl/single_cycle/*.v
    vvp sim/$t.vvp | tee sim/$t.log
    grep -q "PASS: all checks" sim/$t.log
done
