`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 17:09:27
// Design Name: 
// Module Name: control_decoder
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


module control_decoder #(parameter
    reg_len = 32,
    reg_dep = 32,
    opcode_len = 7,
    func_3_len = 3,
    func_7_len = 7,
    imm_len = 20,
    ins_len = 32
)(
    input wire clk,                          
    input wire reset_n,
    input wire [ins_len-1:0] instruction,    // Instruction input from fetch

    output wire R_flag, // to decoder
    output wire I_flag, // to decoder
    output wire S_flag, // to decoder
    output wire B_flag, // to decoder
    output wire U_flag, // to decoder
    output wire J_flag, // to decoder
    output wire wr_en_rf,  // to register file
    output wire wr_en_mem, // to memory_unit
    output wire w_flag, // to memory_mask
    output wire h_flag, // to memory_mask
    output wire b_flag, // to memory_mask
    output wire ext_flag, // to extend_unit
    output wire imm_flag,  //to decoder_mux
    output wire jump_flag // to fetch mux
);

// Flags to decode instruction types
assign R_flag = (instruction[opcode_len-1:0] == 7'b0110011) ? 1 : 0;
assign I_flag = (instruction[opcode_len-1:0] == 7'b0000011 || instruction[opcode_len-1:0] == 7'b0010011) ? 1 : 0;
assign S_flag = (instruction[opcode_len-1:0] == 7'b0100011) ? 1 : 0;
assign B_flag = (instruction[opcode_len-1:0] == 7'b1100011) ? 1 : 0;
assign U_flag = (instruction[opcode_len-1:0] == 7'b0010111 || instruction[opcode_len-1:0] == 7'b0110111) ? 1 : 0;
assign J_flag = (instruction[opcode_len-1:0] == 7'b1101111) ? 1 : 0; // JAL

// Write enable flag for register file (added U_flag and J_flag for rd)
assign wr_en_rf = (R_flag || I_flag || U_flag || J_flag) ? 1: 0;

// Write enable flag for memory (only for S-type instructions)
assign wr_en_mem = S_flag ? 1 : 0;

// Data size flags for store/load operations (clarified this section for load/store)
assign w_flag = (instruction[14:12] == 3'b010 && S_flag) ? 1 : 0;
assign h_flag = (instruction[14:12] == 3'b001 && S_flag) ? 1 : 0;
assign b_flag = (instruction[14:12] == 3'b000 && S_flag) ? 1 : 0;

// Immediate flag for instructions that use immediates (J-type added)
assign imm_flag = (I_flag || S_flag || B_flag || U_flag || J_flag) ? 1 : 0;

// Extension flag - Default to sign extension for loads
assign ext_flag = (I_flag && (instruction[14:12] == 3'b000 || instruction[14:12] == 3'b001)) ? 0 : 1; // Zero extend for byte/halfword loads

assign jump_flag = B_flag || J_flag ? 1 : 0;

endmodule
