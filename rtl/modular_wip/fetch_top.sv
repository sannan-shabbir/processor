`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 21:14:52
// Design Name: 
// Module Name: fetch_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module fetch_top #(
    parameter reg_len = 32,
    parameter reg_dep = 32
)(
    output [reg_len-1:0] instruction_out,  // Output fetched instruction to the decode stage
    input [reg_len-1:0] exec_off,          // Offset from execution (branch/jump offset)
    input jump_flag,                       // Control signal from decode
    input clk                              // Clock signal
);

    // Internal wires for connecting submodules
    wire [reg_len-1:0] current_addr;       // Current PC address from PC register
    wire [reg_len-1:0] instr_read;         // Instruction fetched from instruction memory
    wire [reg_len-1:0] jump_off;           // Selected jump offset from the fetch mux
    wire [reg_len-1:0] next_addr;          // Next PC address after adder

    // Fetch Mux (for selecting jump offset or PC + 4)
    fetch_mux #(
        .reg_len(reg_len)
    ) mux (
        .exec_off(exec_off),               // Execution offset from branch or jump
        .jump_flag(jump_flag),             // Jump control signal from decode
        .jump_off(jump_off)                // Output selected offset to adder
    );

    // Fetch Adder (calculates the next PC address)
    fetch_adder #(
        .reg_len(reg_len)
    ) adder (
        .jump_addr(jump_off),              // Selected jump offset from the mux
        .current_addr(current_addr),       // Current PC address
        .next_addr(next_addr)              // Calculated next PC address
    );

    // PC Register (holds the current PC address and provides it to the instruction memory)
    fetch_pc #(
        .reg_len(reg_len)
    ) pc (
        .instruction(instr_read),          // Fetched instruction from instruction memory
        .current_addr_out(current_addr),   // Current PC address to other modules
        .ins_read(instr_read),             // Instruction from instruction memory
        .next_addr(next_addr),             // Next address to update the PC
        .clk(clk)                          // Clock signal
    );

    // Output the fetched instruction
    assign instruction_out = instr_read;

endmodule
