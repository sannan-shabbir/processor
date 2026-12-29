# Single-cycle RISC-V processor in Verilog

![simulate](https://github.com/sannan-shabbir/processor/actions/workflows/sim.yml/badge.svg)

**Status: complete.** A single-cycle RV32I core that runs programs with loops and jumps, verified by self-checking tests on every push.

## Outcome

| | |
|---|---|
| Instructions | `add`, `sub`, `and`, `or`, `slt`, `addi`, `lw`, `sw`, `beq`, `bne`, `jal` |
| Verification | Two self-checking testbenches, both passing in Icarus Verilog and in GitHub Actions |
| Test programs | A data-path program (arithmetic, store, load back) and a loop that sums 10 down to 1 with `bne`, stores the result and jumps over an instruction with `jal` |
| Tools | Verilog, Xilinx Vivado (original development), Icarus Verilog (CI) |

## Design

The datapath follows the single-cycle RISC-V design in Harris and Harris, *Digital Design and Computer Architecture: RISC-V Edition*:

- **Fetch:** PC register, PC + 4 adder, and a second adder for branch and jump targets (PC + immediate).
- **Decode:** main decoder and ALU decoder; immediate generator for the I, S, B and J formats.
- **Execute:** 32-bit ALU (add, subtract, and, or, set-less-than) with zero, negative, carry and overflow flags.
- **Memory:** word-addressed instruction and data memories (1024 words each); programs are loaded from hex files.
- **Write-back:** selects the ALU result, the loaded word, or PC + 4 as the link address for `jal`.

Branch decision: `PCSrc = (Branch & (Zero ^ funct3[0])) | Jump`, so `beq` is taken when the ALU difference is zero, `bne` when it is not, and `jal` always.

## Verification

| Test | Program | Checks |
|---|---|---|
| `tb/tb_single_cycle_check.v` | `programs/basic.s` | x4 = 10, x5 = 20, x6 = 30, x7 = 30 (loaded back from memory), x8 = 20, memory word 0 = 30 |
| `tb/tb_sum_loop.v` | `programs/sum_loop.s` | sum x6 = 55 after ten loop iterations, counter x5 = 0, memory word 0 = 55, link register x1 = 0x1c, the skipped instruction never wrote x7, PC parked at 0x20 |

```sh
./sim/run_single_cycle.sh      # needs iverilog
```

Reset is active low: `rst = 0` holds the core in reset. In Vivado, put the `programs/` folder in the simulation directory so `$readmemh` finds the hex file.

## Scope

Not implemented: the other branch conditions (`blt`, `bge` and unsigned variants), `jalr`, shifts, `xor`, `lui` and `auipc`, byte and halfword memory access, and pipelining.

## Source and credit

The 2024 core started from a template used in the NAVTTC chip design training. That code matches the open-source project [RISCV_Single_Cycle_Core](https://github.com/merldsu/RISCV_Single_Cycle_Core) by MERL-DSU (Copyright 2023 MERL-DSU, Apache License 2.0, full text in `LICENSE-MERL-DSU`). The ALU, ALU decoder, multiplexer and PC adder are unchanged. The other modules in `rtl/single_cycle/` are modified versions, mainly to support `addi`, branches and jumps, to correct the `funct7` connection and to run the test programs in `programs/`. The two self-checking testbenches, the test programs and the designs in `explorations/` do not come from that project.

## History

- **2 to 4 Oct 2024:** first versions of the fetch, decode, execute, memory and register units, written in the GitHub web editor (`explorations/first_web_versions/`).
- **8 to 10 Oct 2024:** a parameterised five-unit SystemVerilog design (`explorations/modular_five_unit/`). Each unit compiles and the control decoder covers all six RV32I formats; I stopped before integrating the units and moved to the single-cycle core. CI still checks that it compiles.
- **Oct 2024:** the single-cycle core in Vivado, with arithmetic, logic, load and store verified in Vivado simulation, during the NAVTTC chip design training.
- **Dec 2026:** completed the branch path that the 2024 PC module had started (B and J immediates, target adder, PC select, link write-back), added `bne` and `jal`, hex program loading, two self-checking testbenches and CI.
