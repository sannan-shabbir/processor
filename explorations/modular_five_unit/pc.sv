`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 10:52:23
// Design Name: 
// Module Name: pc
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


module fetch_pc #(
    parameter reg_len = 32
)(
    output [reg_len-1:0] instruction,       // to decode control and decode_unit
    output reg [reg_len-1:0] current_addr_out,  // to adder
    input [reg_len-1:0] ins_read,           // from instruction memory
    input [reg_len-1:0] next_addr,          // from adder
    input clk,                               // Clock signal
    input rst
);
    
reg [reg_len-1:0] current_addr; // Register to hold current PC address

always @(posedge clk or posedge rst) begin
    if (rst) begin
        current_addr <= 0; // Reset current_addr to 0
    end else begin
        current_addr <= next_addr; // Update current address to next address
    end
end

assign instruction = ins_read;      // Output the fetched instruction
assign current_addr_out = current_addr; // Output the current address

endmodule
