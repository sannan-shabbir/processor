`timescale 1ns / 1ps
// Self-checking test of branches and jumps (added Dec 2026).
// Runs programs/sum_loop.s: a bne loop that sums 10..1, a store, and a jal
// that skips one instruction.
module tb_sum_loop;
    reg clk = 0, rst = 0;
    integer errors = 0;
    Single_Cycle_Top DUT (.clk(clk), .rst(rst));
    defparam DUT.Instruction_Memory.PROGRAM = "programs/sum_loop.hex";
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
        #12 rst = 1;
        #500;                 // 2 + 10*3 + 2 instructions, then parked at 0x20
        check("sum x6", DUT.Register_File.Register[6], 32'd55);
        check("i x5",   DUT.Register_File.Register[5], 32'd0);
        check("mem[0]", DUT.Data_Memory.mem[0],        32'd55);
        check("link x1",DUT.Register_File.Register[1], 32'h1c);
        check("x7",     DUT.Register_File.Register[7], 32'bx);   // skipped, never written
        check("PC",     DUT.PC_Top,                    32'h20);
        if (errors == 0) $display("PASS: all checks");
        else             $display("FAILED: %0d check(s)", errors);
        $finish;
    end
endmodule
