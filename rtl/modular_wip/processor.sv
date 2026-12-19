`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.10.2024 01:17:05
// Design Name: 
// Module Name: processor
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


module processor #(parameter
    reg_len = 32,
    reg_dep = 32
)(
    input wire clk,
     output wire [31:0] instruction_out 
);

// Internal wires for stage connections
wire [reg_len-1:0] instruction;          // Output from fetch to decode
wire [reg_len-1:0] operand_a, operand_b; // Outputs from decode to execution (register file data)
wire [reg_len-1:0] alu_result;           // Output from execution to memory
wire [reg_len-1:0] mem_data_out;         // Output from memory to write-back
wire [reg_len-1:0] write_data;           // Output from write-back to decode (register file)
wire [reg_len-1:0] next_pc;              // Output from execution (next PC) to fetch

// Control signals
wire wr_en_rf, wr_en_mem;  // Write enable for register file and memory
wire [2:0] mem_size;       // Memory size control for byte, half-word, word operations
wire jump_flag, branch_flag, mem_to_reg; // Control signals for jump, branch, memory write-back

// Fetch stage
fetch_top #(
    .reg_len(reg_len)
) fetch (
    .clk(clk),
    .exec_off(alu_result),    // Offset from execution stage
    .jump_flag(jump_flag),    // Jump control signal
    .instruction_out(instruction)  // Fetched instruction
);

// Decode stage
decoder_top #(
    .reg_len(reg_len),
    .reg_dep(reg_dep)
) decode (
    .clk(clk),
    .reset_n(reset_n),
    .instruction(instruction),   // Fetched instruction
    .write_data(write_data),     // Data from write-back stage
    .wr_en_rf(wr_en_rf),         // Write enable for register file
    .operand_a(operand_a),       // Output operand A to execution
    .operand_b(operand_b)        // Output operand B to execution
);

// Execution stage
execution_unit execute (
    .clk(clk),
    .rst(reset_n),
    .rs1_data(operand_a),          // First operand from register file (decode)
    .rs2_data(operand_b),          // Second operand or immediate
    .imm_in(instruction[31:20]),   // Immediate value from instruction (decode)
    .rd_addr(instruction[11:7]),   // Destination register address from instruction
    .pc_in(next_pc),               // Program counter from fetch
    .funct7(instruction[31:25]),   // Function 7 bits from instruction
    .funct3(instruction[14:12]),   // Function 3 bits from instruction
    .alu_op(instruction[6:2]),     // ALU operation from instruction
    .wr_en_rf(wr_en_rf),           // Write enable for register file
    .wr_en_mem(wr_en_mem),         // Write enable for memory
    .mem_size(mem_size),           // Memory size control signal
    .is_branch(branch_flag),       // Branch control signal
    .is_jump(jump_flag),           // Jump control signal
    .alu_result(alu_result),       // ALU result to memory
    .next_pc(next_pc)              // Next PC to fetch
);

// Memory stage
memory_top #(
    .reg_len(reg_len),
    .reg_dep(reg_dep)
) memory (
    .address(alu_result),          // Address from execution
    .store_in(operand_b),          // Data to store (from rs2 in decode)
    .w_flag(wr_en_mem),            // Write enable signal
    .h_flag(1'b0),                 // Half-word flag (not used here)
    .b_flag(1'b0),                 // Byte flag (not used here)
    .wr_en_mem(wr_en_mem),         // Memory write enable from decode
    .clk(clk),
    .load_out(mem_data_out)        // Data loaded from memory
);

// Write-back stage
write_back #(
    .reg_len(reg_len)
) wb (
    .alu_result(alu_result),       // ALU result from execution
    .mem_data(mem_data_out),       // Data from memory stage
    .mem_to_reg(mem_to_reg),       // Control signal: 1 if data from memory, 0 if ALU result
    .wr_en_rf(wr_en_rf),           // Write enable for register file
    .rd_addr(instruction[11:7]),   // Destination register from instruction
    .write_data(write_data)        // Data to be written back to register file
);

endmodule