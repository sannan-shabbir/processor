`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 14:50:52
// Design Name: 
// Module Name: register_mem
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


module memory_unit #(parameter
    reg_len = 32,
    reg_dep = 32
)(
    output wire [reg_len-1:0] load_out,         // to register file in decoder
    output wire [reg_len-1:0] mem_read,         // to memory_mask for read-modify-write
    
    input wire [$clog2(reg_dep)-1:0] m_addr,    // from memory_mask
    input wire [reg_len-1:0] m_store,           // from memory_mask
    input wire wr_en_mem,                       // from decode
    input clk
);
    
reg [reg_len-1:0] memory_register [reg_dep-1:0];

// Read data from memory
assign mem_read = memory_register[m_addr];
assign load_out = memory_register[m_addr]; // Output for loads

// Write to memory
always @(posedge clk) begin
    if (wr_en_mem) begin
        memory_register[m_addr] <= m_store; // Write modified data back to memory
    end
end

endmodule
