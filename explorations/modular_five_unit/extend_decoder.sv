`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.10.2024 22:39:04
// Design Name: 
// Module Name: extend_decoder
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


module extend_decoder(
    input [19:0] imm_in,       // 20-bit immediate input (can be 12 or 20 bits)
    input [1:0] imm_sel,       // Select 00 for 12-bit, 01 for 20-bit, others can be customized
    input sign_flag,           // Sign extension control: 1 for sign-extend, 0 for zero-extend
    output [31:0] imm_out      // 32-bit output immediate
);

    wire [31:0] imm_12bit_sign_ext;
    wire [31:0] imm_12bit_zero_ext;
    wire [31:0] imm_20bit_sign_ext;
    wire [31:0] imm_20bit_zero_ext;

    // 12-bit sign and zero extension
    assign imm_12bit_sign_ext = {{20{imm_in[11]}}, imm_in[11:0]};
    assign imm_12bit_zero_ext = {{20'b0}, imm_in[11:0]};

    // 20-bit sign and zero extension
    assign imm_20bit_sign_ext = {{12{imm_in[19]}}, imm_in[19:0]};
    assign imm_20bit_zero_ext = {{12'b0}, imm_in[19:0]};

    // Select the output based on imm_sel and sign_flag
    assign imm_out = (imm_sel == 2'b00) ? (sign_flag ? imm_12bit_sign_ext : imm_12bit_zero_ext) :
                     (imm_sel == 2'b01) ? (sign_flag ? imm_20bit_sign_ext : imm_20bit_zero_ext) :
                     32'b0;  // Default case if imm_sel is not 00 or 01
endmodule