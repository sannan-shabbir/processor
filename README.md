# RISC-V processor in Verilog and SystemVerilog

Two RV32I processor designs I wrote in autumn 2024 during the NAVTTC chip design training, where I later also taught. Both target the Xilinx Vivado flow; this repository runs them with Icarus Verilog so anyone can reproduce the results.

![simulate](https://github.com/sannan-shabbir/processor/actions/workflows/sim.yml/badge.svg)

## 1. Single-cycle core (`rtl/single_cycle`): working

A single-cycle RV32I subset following the classic datapath from Harris and Harris, *Digital Design and Computer Architecture: RISC-V Edition*: program counter, instruction memory, register file, immediate sign extension, ALU with its decoder, data memory and the result multiplexer.

| Supported | Instructions |
|---|---|
| R-type | `add`, `sub`, `and`, `or`, `slt` |
| I-type | `addi`, `lw` |
| S-type | `sw` |
| Not yet | branches (`beq` is decoded but the `Branch` signal is not connected to the PC), jumps, shifts, `lui`/`auipc` |

The ALU also produces zero, negative, carry and overflow flags.

**Verification.** `tb/tb_single_cycle_check.v` runs the program in `Instruction_Memory.v`

```
addi x4, x0, 10
addi x5, x0, 20
add  x6, x5, x4
sw   x6, 0(x0)
lw   x7, 0(x0)
sub  x8, x7, x4
sw   x0, 20(x0)
```

and checks every architectural result (x4 = 10, x5 = 20, x6 = 30, x7 = 30, x8 = 20, memory word 0 = 30). It passes, and GitHub Actions reruns it on every push. `tb/Single_Cycle_Top_Tb.v` is the original Vivado testbench that prints the PC, instruction and ALU result each cycle.

```sh
./sim/run_single_cycle.sh      # needs iverilog
```

Reset is active low: `rst = 0` holds the core in reset.

## 2. Modular five-unit design (`rtl/modular_wip`): work in progress

A second, more structured design in SystemVerilog, split into fetch, decode, execute, memory and write-back units with parameterised widths. The control decoder classifies all six RV32I formats (R, I, S, B, U, J), drives register and memory write enables, selects immediates and jump paths, and sets word, halfword and byte flags so the memory unit can mask `sw`, `sh` and `sb` stores.

Status, honestly stated: every unit compiles and the full design elaborates, but the units are not yet integrated end to end. The top level still passes a 12-bit immediate into a 32-bit port, and `tb_processor_wip.sv` was written while the interfaces were changing, so it does not run a program yet. Finishing the integration and adding a self-checking test like the one above is the next step.

## Repository layout

```
rtl/single_cycle/   working single-cycle core (Verilog)
rtl/modular_wip/    five-unit design (SystemVerilog), not yet integrated
tb/                 testbenches
sim/                simulation script
archive/            first versions of the five units, committed on 2 and 4 Oct 2024
```

## History

The units in `archive/` were committed through the GitHub web editor on 2 and 4 October 2024. The later versions in `rtl/` come from my Vivado projects of 8 to 23 October 2024 and were added here in December 2026, together with the self-checking testbench, the simulation script and CI.
