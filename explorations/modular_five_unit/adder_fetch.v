`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 10:52:23
// Design Name: 
// Module Name: adder_fetch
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


module fetch_adder #(
    parameter reg_len = 32
)(
    input [reg_len-1:0] jump_addr,     // from mux
    input [reg_len-1:0] current_addr,  // from pc
    output [reg_len-1:0] next_addr     // to pc
);
    
assign next_addr = jump_addr + current_addr;

endmodule

