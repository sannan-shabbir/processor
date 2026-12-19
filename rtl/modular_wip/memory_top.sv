`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 23:18:40
// Design Name: 
// Module Name: memory_top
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


module memory_top #(parameter
    reg_len = 32,
    reg_dep = 32
)(
    input wire [reg_len-1:0] address,          // Address from execution stage
    input wire [reg_len-1:0] store_in,         // Data to store from register file (decoder)
    input wire w_flag,                         // Write full word (sw) flag
    input wire h_flag,                         // Write half-word (sh) flag
    input wire b_flag,                         // Write byte (sb) flag
    input wire wr_en_mem,                      // Write enable signal from decode stage
    input wire clk,                            // Clock signal for synchronous memory operations
    output wire [reg_len-1:0] load_out         // Data to load into register file (decoder)
);

    // Intermediate signals between memory_mask and memory_unit
    wire [reg_len-1:0] m_store;                // Data to store into memory
    wire [$clog2(reg_dep)-1:0] m_addr;         // Memory address to write to/read from
    wire [reg_len-1:0] mem_read;               // Data read from memory (for read-modify-write)

    // Memory Mask Module
    memory_mask #(
        .reg_len(reg_len),
        .reg_dep(reg_dep)
    ) mem_mask_inst (
        .m_store(m_store),               // Output: data to write to memory
        .m_addr(m_addr),                 // Output: memory address to memory_unit
        .address(address),               // Input: address from execute
        .store_in(store_in),             // Input: data to store from register file
        .mem_read(mem_read),             // Input: current data from memory for read-modify-write
        .w_flag(w_flag),                 // Input: write full word (sw)
        .h_flag(h_flag),                 // Input: write half-word (sh)
        .b_flag(b_flag)                  // Input: write byte (sb)
    );

    // Memory Unit Module
    memory_unit #(
        .reg_len(reg_len),
        .reg_dep(reg_dep)
    ) mem_unit_inst (
        .load_out(load_out),             // Output: data to load into register file
        .mem_read(mem_read),             // Output: current memory data to memory_mask for masking
        .m_addr(m_addr),                 // Input: memory address from memory_mask
        .m_store(m_store),               // Input: data to store from memory_mask
        .wr_en_mem(wr_en_mem),           // Input: write enable from decode stage
        .clk(clk)                        // Input: clock signal
    );

endmodule
