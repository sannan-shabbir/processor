module write_back #(parameter
    reg_len = 32
)(
    input wire [reg_len-1:0] alu_result,     // ALU result (from execute stage)
    input wire [reg_len-1:0] mem_data,       // Data loaded from memory (from memory stage)
    input wire mem_to_reg,                   // Control signal: 1 if data from memory, 0 if ALU result
    input wire wr_en_rf,                     // Write enable for the register file
    input wire [$clog2(reg_len)-1:0] rd_addr,// Destination register address
    output wire [reg_len-1:0] write_data     // Data to be written back to register file
);

    // Mux to select between ALU result or memory data
    assign write_data = (mem_to_reg) ? mem_data : alu_result;

endmodule