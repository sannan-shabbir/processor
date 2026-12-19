`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 09:19:21 PM
// Design Name: 
// Module Name: Instruction_Memory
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


module Instruction_Memory(rst, A, RD);

    input rst;
    input [31:0] A;
    output [31:0] RD;

    reg [31:0] mem [1023:0];

    assign RD = (~rst) ? {32{1'b0}} : mem[A];
//    initial begin
    
////    $readmemh("C:\Users\lenovo\Desktop\processor\hexafile.txt",mem);
    
////    $display(" mem zero valuse: %0h", mem[1]);
//    end
    initial begin
         mem[0] = 32'h00a00213;
        mem[4] = 32'h01400293;
         mem[8] = 32'h00428333;
        mem[12] = 32'h00602023;
        mem[16] = 32'h00002383;
        mem[20] = 32'h40438433;
        mem[24] = 32'h00002a23;
    end

endmodule