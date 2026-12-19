`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 10:52:23
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory;

    // Testbench signals
    reg clk;
    reg rst;

    // Wires for outputs from the processor
    wire [31:0] pc_out;          // PC output from the processor
    wire [31:0] instruction_out; // Instruction being fetched

    // Instruction memory (register array to store instructions)
    reg [31:0] instruction_mem [0:15];  // Memory for 16 instructions

    // Processor module instance (connect the processor in the testbench)
    processor proc_inst (
    .clk(clk),
    .instruction_out(instruction_out) // Ensure this is the same signal
);

    // Fetch the instruction from memory based on the processor's PC
    assign instruction_out = instruction_mem[pc_out[3:0]]; // Fetch instruction based on the lower 4 bits of PC

    // Clock generation
    always #5 clk = ~clk;  // 10ns clock period

    // Initializing the instructions in the memory
    initial begin
        // Initialize clock and reset
        clk = 0;
        rst = 1;

        // Insert your instructions here
        instruction_mem[0] = 32'b00000000000100000000000110110011;  // ADD x3, x1, x1
        instruction_mem[1] = 32'b00000000001000001000000110110011;  // ADD x3, x1, x2
        instruction_mem[2] = 32'b00000000001100000010001000110011;  // SUB x4, x1, x3
        instruction_mem[3] = 32'b00000000000100001000000010110011;  // ADDI x1, x1, 1
        instruction_mem[4] = 32'b00000000000100001000000100110011;  // AND x2, x1, x1
        instruction_mem[5] = 32'b00000000001000010000000100110111;  // LUI x2, 2
        instruction_mem[6] = 32'b00000000000000000000000001100011;  // BEQ x0, x0, 4
        instruction_mem[7] = 32'b00000000000100000000000011101111;  // JAL x0, 1
        instruction_mem[8] = 32'b00000000000100010000000010100011;  // SW x1, 0(x2)
        instruction_mem[9] = 32'b00000000000100000000000010000011;  // LW x1, 0(x2)
        instruction_mem[10] = 32'b00000000000000000000000000000000; // NOP
        instruction_mem[11] = 32'b00000000000000000000000000000000; // NOP
        instruction_mem[12] = 32'b00000000000000000000000000000000; // NOP
        instruction_mem[13] = 32'b00000000000000000000000000000000; // NOP
        instruction_mem[14] = 32'b00000000000000000000000000000000; // NOP
        instruction_mem[15] = 32'b00000000000000000000000000000000; // NOP

        // Release reset after a few cycles
        #10 rst = 0;
        #5  rst=1;
        #5  rst=0;
    end

    // Test simulation
    initial begin
        // Wait for reset to be deasserted
        #30;
        // Monitor PC and instructions as they are fetched
        repeat (16) begin
            #10 $display("PC: %h, Instruction: %b", pc_out, instruction_out);
        end
        $finish;
    end

endmodule
