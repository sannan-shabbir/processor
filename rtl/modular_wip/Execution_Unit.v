module execution_unit (
    input wire clk,
    input wire rst,
    
    // Inputs from decoder
    input wire [31:0] rs1_data,       // Data from rs1 register
    input wire [31:0] rs2_data,       // Data from rs2 register
    input wire [31:0] imm_in,         // Immediate value from decoder
    input wire [4:0] rd_addr,         // Destination register address
    input wire [31:0] pc_in,          // Current program counter
    input wire [6:0] funct7,          // Function 7 bits from instruction
    input wire [2:0] funct3,          // Function 3 bits from instruction
    input wire [4:0] alu_op,          // ALU operation code from control decoder

    // Control signals
    input wire wr_en_rf,              // Write enable for register file
    input wire wr_en_mem,             // Write enable for memory
    input wire [2:0] mem_size,        // Memory size (byte, halfword, word)
    input wire is_branch,             // Branch instruction flag
    input wire is_jump,               // Jump instruction flag

    // Outputs
    output wire [31:0] alu_result,    // Result from ALU
    output wire [31:0] mem_data_out,  // Data output from memory for loads
    output wire [31:0] next_pc,       // Next program counter
    output wire reg_write_en          // Register file write enable
);

    // Internal wires and registers
    reg [31:0] alu_out;
    reg [31:0] pc_next;
    reg branch_taken;

    // ALU Operation
    always @(*) begin
        case (alu_op)
            5'b00000: alu_out = rs1_data + rs2_data;       // ADD
            5'b00001: alu_out = rs1_data - rs2_data;       // SUB
            5'b00010: alu_out = rs1_data & rs2_data;       // AND
            5'b00011: alu_out = rs1_data | rs2_data;       // OR
            5'b00100: alu_out = rs1_data ^ rs2_data;       // XOR
            5'b00101: alu_out = rs1_data << imm_in[4:0];   // SLL (shift left)
            5'b00110: alu_out = rs1_data >> imm_in[4:0];   // SRL (shift right logical)
            5'b00111: alu_out = $signed(rs1_data) >>> imm_in[4:0];  // SRA (shift right arithmetic)
            // Add more ALU operations as needed (e.g., MUL, DIV, etc.)
            default: alu_out = 32'b0;
        endcase
    end

    assign alu_result = alu_out;

    // Branch Condition Logic
    always @(*) begin
        if (is_branch) begin
            case (funct3)
                3'b000: branch_taken = (rs1_data == rs2_data);   // BEQ
                3'b001: branch_taken = (rs1_data != rs2_data);   // BNE
                3'b100: branch_taken = ($signed(rs1_data) < $signed(rs2_data)); // BLT
                3'b101: branch_taken = ($signed(rs1_data) >= $signed(rs2_data)); // BGE
                3'b110: branch_taken = (rs1_data < rs2_data);    // BLTU (unsigned)
                3'b111: branch_taken = (rs1_data >= rs2_data);   // BGEU (unsigned)
                default: branch_taken = 0;
            endcase
        end else begin
            branch_taken = 0;
        end
    end

    // PC Update Logic
    always @(*) begin
        if (is_jump) begin
            pc_next = pc_in + imm_in;               // JAL and JALR
        end else if (branch_taken) begin
            pc_next = pc_in + imm_in;               // Taken branch
        end else begin
            pc_next = pc_in + 4;                    // Default increment
        end
    end

    assign next_pc = pc_next;

    // Memory Access Logic
    wire [31:0] mem_data_in;
    wire [31:0] mem_addr = alu_out;

    // Memory operations (loads)
    memory_top mem (
    .clk(clk),
    .address(mem_addr),              // Memory address
    .store_in(rs2_data),             // Data to store
    .wr_en_mem(wr_en_mem),           // Write enable signal
    .w_flag(wr_en_mem),              // This needs to be properly set based on your control logic
    .h_flag(1'b0),                   // Set this based on your logic, currently hardcoded
    .b_flag(1'b0),                   // Set this based on your logic, currently hardcoded
    .load_out(mem_data_out)          // Data to load into register file
);


    // Write-Back Logic to Register File
    assign reg_write_en = wr_en_rf && (rd_addr != 5'b00000);  // Avoid writing to x0

endmodule
