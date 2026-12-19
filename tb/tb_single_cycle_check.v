`timescale 1ns / 1ps
// Self-checking testbench for rtl/single_cycle (added Dec 2026).
// Runs the 7-instruction program hard-coded in Instruction_Memory.v and
// checks the architectural results. Reset is active low (rst = 0 holds reset).
module tb_single_cycle_check;
    reg clk = 0, rst = 0;
    integer errors = 0;
    Single_Cycle_Top DUT (.clk(clk), .rst(rst));
    always #5 clk = ~clk;

    task check(input [8*8-1:0] name, input [31:0] got, input [31:0] exp);
        begin
            if (got !== exp) begin
                $display("FAIL %0s = %0d (expected %0d)", name, got, exp);
                errors = errors + 1;
            end else
                $display("ok   %0s = %0d", name, got);
        end
    endtask

    initial begin
        #12 rst = 1;          // release reset
        #70;                  // 7 instructions, 10 ns each
        // Program: addi x4,x0,10; addi x5,x0,20; add x6,x5,x4;
        //          sw x6,0(x0); lw x7,0(x0); sub x8,x7,x4; sw x0,20(x0)
        check("x4",     DUT.Register_File.Register[4], 32'd10);
        check("x5",     DUT.Register_File.Register[5], 32'd20);
        check("x6",     DUT.Register_File.Register[6], 32'd30);
        check("x7",     DUT.Register_File.Register[7], 32'd30);
        check("x8",     DUT.Register_File.Register[8], 32'd20);
        check("mem[0]", DUT.Data_Memory.mem[0],        32'd30);
        if (errors == 0) $display("PASS: all checks");
        else             $display("FAILED: %0d check(s)", errors);
        $finish;
    end
endmodule
