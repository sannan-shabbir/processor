`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 10:52:23
// Design Name: 
// Module Name: mux_fetch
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


module fetch_mux #(
    parameter reg_len = 32
)(
    input [reg_len-1:0] exec_off,   // Offset from execution unit 
    input jump_flag,                // Control signal from decode stage
    output [reg_len-1:0] jump_off   // Output: selected jump offset to PC
);
    
assign jump_off = jump_flag ? exec_off : 32'd4;  // Select exec_off or PC+4 based on jump_flag

endmodule

