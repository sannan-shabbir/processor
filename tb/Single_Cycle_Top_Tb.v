// Based on RISCV_Single_Cycle_Core, Copyright 2023 MERL-DSU, Apache License 2.0 (see LICENSE-MERL-DSU).
// Modified by Sannan Shabbir, 2024 and 2026, see README.md.
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 09:37:13 PM
// Design Name: 
// Module Name: Single_Cycle_Top_Tb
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


module Single_Cycle_Top_Tb;

    // Testbench signals
    reg clk;
    reg rst;
    
    // Instantiate the DUT (Device Under Test)
    Single_Cycle_Top DUT (
        .clk(clk),
        .rst(rst)
    );
    
    // Clock generation
    always #5 clk = ~clk;  // 100 MHz clock -> period = 10 ns (5 ns high, 5 ns low)
    
    // Test procedure
    initial begin
        // Initialize signals
        clk = 0;
        rst = 1;
        
        // Apply reset for a few clock cycles
        #10;
        rst = 0;
        
        // Wait for a few cycles to observe the behavior
        #100;
        
        // Apply reset again
        rst = 1;
        #10;        
        // Run the simulation for a certain period to observe behavior
        #200;
        
        // Finish the simulation
        $finish;
    end
    
    // Monitor important signals to observe values during simulation
    initial begin
        $monitor("Time: %0t | PC: %h | Instr: %h | ALUResult: %h | RegWrite: %b",
                 $time, DUT.PC_Top, DUT.RD_Instr, DUT.ALUResult, DUT.RegWrite);
    end

endmodule
