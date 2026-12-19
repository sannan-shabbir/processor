`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.10.2024 20:51:41
// Design Name: 
// Module Name: decoder_top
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


module decoder_top #(parameter
    reg_len = 32,
    reg_dep = 32,
    opcode_len = 7,
    func_3_len = 3,
    func_7_len = 7,
    imm_len = 20,
    ins_len = 32
)(
    input wire clk,
    input wire reset_n,
    input wire [ins_len-1:0] instruction, // Input instruction
    input wire [reg_len-1:0] write_data,  // Data to be written to the register file
    input wire wr_en_rf,                  // Write enable for the register file

    output wire [reg_len-1:0] operand_a,  // First operand from register file
    output wire [reg_len-1:0] operand_b   // Second operand (either from reg file or immediate)
);

// Internal wires
wire R_flag, I_flag, S_flag, B_flag, U_flag, J_flag;
wire wr_en, wr_en_mem, w_flag, h_flag, b_flag, ext_flag, imm_flag;
wire [$clog2(reg_len)-1:0] rs1_addr, rs2_addr, rd_addr;
wire [imm_len-1:0] imm_in;
wire [reg_len-1:0] imm_ext;

// Instantiate the control_decoder
control_decoder #(
    .reg_len(reg_len),
    .reg_dep(reg_dep),
    .opcode_len(opcode_len),
    .func_3_len(func_3_len),
    .func_7_len(func_7_len),
    .imm_len(imm_len),
    .ins_len(ins_len)
) control_unit (
    .clk(clk),
    .reset_n(reset_n),
    .instruction(instruction),
    .R_flag(R_flag),
    .I_flag(I_flag),
    .S_flag(S_flag),
    .B_flag(B_flag),
    .U_flag(U_flag),
    .J_flag(J_flag),
    .wr_en_rf(wr_en_rf),
    .wr_en_mem(wr_en_mem),
    .w_flag(w_flag),
    .h_flag(h_flag),
    .b_flag(b_flag),
    .ext_flag(ext_flag),
    .imm_flag(imm_flag)
);

// Instantiate the decoder (to extract rs1, rs2, rd, and imm)
decoder #(
    .opcode_len(opcode_len),
    .reg_len(reg_len),
    .func_3_len(func_3_len),
    .func_7_len(func_7_len),
    .imm_len(imm_len),
    .ins_len(ins_len),
    .reg_dep(reg_dep)
) instruction_decoder (
    .instruction(instruction),
    .rs1_addr(rs1_addr),
    .rs2_addr(rs2_addr),
    .rd_addr(rd_addr),
    .imm_in(imm_in)
);

// Instantiate the register_file
register_file #(
    .reg_len(reg_len),
    .reg_dep(reg_dep)
) reg_file (
    .clk(clk),
    .rs1_addr(rs1_addr),
    .rs2_addr(rs2_addr),
    .rd_addr(rd_addr),
    .write_data(write_data),
    .wr_en_rf(wr_en_rf & wr_en), // Control write enable
    .operand_a(operand_a),
    .operand_b(operand_b) // Temporary, will be modified by mux_decoder
);

// Instantiate the extend_decoder for immediate extension
extend_decoder imm_extender (
    .imm_in(imm_in),
    .imm_sel({U_flag, J_flag}), // Assuming imm_sel is based on U or J flag
    .sign_flag(ext_flag),        // Sign extend or zero extend
    .imm_out(imm_ext)
);

// Instantiate the mux_decoder to choose between rs2 or immediate
mux_decoder #(
    .reg_len(reg_len)
) operand_b_mux (
    .rs2_val(operand_b), // This comes from the register file (initially)
    .imm_ext(imm_ext),   // Immediate extended value
    .imm_flag(imm_flag), // Flag from control decoder
    .operand_b(operand_b) // Final operand_b after mux selection
);

endmodule
