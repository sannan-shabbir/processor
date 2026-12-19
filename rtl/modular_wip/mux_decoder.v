`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.10.2024 20:45:49
// Design Name: 
// Module Name: mux_decoder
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


module mux_decoder #(parameter
    reg_len=32
)(
    output wire [reg_len-1:0] operand_b,
    input wire [reg_len-1:0] rs2_val,
    input wire [reg_len-1:0] imm_ext,
    input wire imm_flag
    );

assign operand_b = imm_flag ? imm_ext : rs2_val;

endmodule
