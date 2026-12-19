`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 21:23:15
// Design Name: 
// Module Name: memory_mask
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


module memory_mask #(
    parameter reg_len = 32,
    parameter reg_dep = 32
)(
    output reg [reg_len-1:0] m_store,       // Data to store in memory
    output reg [$clog2(reg_dep)-1:0] m_addr,  // Address to memory unit
    
    input wire [reg_len-1:0] address,       // Address from execution
    input wire [reg_len-1:0] store_in,      // Data from register file
    input wire [reg_len-1:0] mem_read,      // Current data at memory address
    input wire w_flag,                      // Write full word (sw) flag
    input wire h_flag,                      // Write half-word (sh) flag
    input wire b_flag                       // Write byte (sb) flag
);

always @(*) begin
    m_addr = address[$clog2(reg_dep)-1:0]; // Take address from execution

    if (w_flag) begin
        // Full word store
        m_store = store_in; // Store the full 32-bit word
    end
    else if (h_flag) begin
        m_store = {mem_read[31:16], store_in[15:0]}; // Mask upper 16 bits
    end
    else if (b_flag) begin
        m_store = {mem_read[31:8], store_in[7:0]}; // Mask upper 24 bits
    end
    else begin
        m_store = mem_read;
    end
end

endmodule
