// Based on RISCV_Single_Cycle_Core, Copyright 2023 MERL-DSU, Apache License 2.0 (see LICENSE-MERL-DSU).
// Modified by Sannan Shabbir, 2024 and 2026, see README.md.
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 09:19:21 PM
// Design Name: 
// Module Name: Instruction_Memory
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


module Instruction_Memory(rst, A, RD);

    input rst;
    input [31:0] A;
    output [31:0] RD;

    // 1024 words; A is a byte address, so the word index is A[11:2].
    reg [31:0] mem [0:1023];
    parameter PROGRAM = "programs/basic.hex";

    assign RD = (~rst) ? {32{1'b0}} : mem[A[11:2]];

    integer i;
    initial begin
        for (i = 0; i < 1024; i = i + 1) mem[i] = 32'h00000063; // beq x0,x0,0: park the PC
        $readmemh(PROGRAM, mem);
    end

endmodule
