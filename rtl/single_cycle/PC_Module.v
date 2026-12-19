`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/09/2024 09:24:22 PM
// Design Name: 
// Module Name: PC_Module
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


module PC_Module(clk,rst,PC,PC_Next,branch_taken,offset);
    input clk,rst;
    input [31:0]PC_Next;
    output reg [31:0]PC;
    input branch_taken;
    input offset;

    always @(posedge clk)
    begin
        if(~rst)
            PC <= {32{1'b0}};
        
         
            
            else if (branch_taken)
            PC <= PC + offset;
            
            else
               PC <= PC_Next;
    end
endmodule









