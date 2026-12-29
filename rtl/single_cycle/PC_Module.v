// Based on RISCV_Single_Cycle_Core, Copyright 2023 MERL-DSU, Apache License 2.0 (see LICENSE-MERL-DSU).
// Modified by Sannan Shabbir, 2024 and 2026, see README.md.
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 09:24:22 PM
// Design Name: 
// Module Name: PC_Module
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


module PC_Module(clk,rst,PC,PC_Next);
    input clk,rst;
    input [31:0]PC_Next;
    output reg [31:0]PC;

    // Next-PC selection (PC + 4, branch or jump target) is done in
    // Single_Cycle_Top; this module only holds the PC register.
    always @(posedge clk)
    begin
        if(~rst)
            PC <= {32{1'b0}};
        else
            PC <= PC_Next;
    end
endmodule
