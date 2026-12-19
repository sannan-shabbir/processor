`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.10.2024 22:52:29
// Design Name: 
// Module Name: decoder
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

//should be on a clock! I think because of flag issue between decode and control
module decoder#(parameter
    opcode_len = 7,
    reg_len = 32,
    func_3_len = 3,
    func_7_len = 3,
    imm_len = 20,
    ins_len = 32,
    reg_dep = 32
)(
    output wire [$clog2(reg_len)-1:0] rs1_addr, //to reg file
    output wire [$clog2(reg_len)-1:0] rs2_addr, // to reg file
    output wire [$clog2(reg_len)-1:0] rd_addr,  // to reg file
    output wire [imm_len-1:0] imm_in,           // to extend
    input [ins_len-1:0] instruction             // from fetch
);
    
wire R_flag, I_flag, S_flag, B_flag, U_flag, J_flag;

assign rs1_addr = (R_flag || I_flag || S_flag || B_flag) ? instruction[19:15] : 32'b0;
assign rs2_addr = (R_flag || S_flag || B_flag) ? instruction[24:20] : 32'b0;
assign rd_addr = (R_flag || I_flag || U_flag || J_flag) ? instruction[11:7] : 32'b0;

// Updated immediate encoding for different instruction types
assign imm_in = I_flag ? instruction[31:20] : 
                S_flag ? {instruction[31:25], instruction[11:7]} : 
                B_flag ? {instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0} : 
                U_flag ? instruction[31:12] : 
                J_flag ? {instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0} : 
                32'b0;
endmodule