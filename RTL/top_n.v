module top #(
    parameter DATA_WIDTH = 32
)(
    input  wire clk,
    input  wire reset,
    // ============================================
    // DEBUG OUTPUTS - ADDED TO PREVENT OPTIMIZATION
    // These preserve the logic during synthesis
    // ============================================
    output wire [DATA_WIDTH-1:0] debug_pc,
    output wire [DATA_WIDTH-1:0] debug_instruction,
    output wire [DATA_WIDTH-1:0] debug_alu_result,
    output wire [DATA_WIDTH-1:0] debug_wb_data,
    output wire                  debug_reg_write,
    output wire                  debug_branch_taken
);

    // --- PC stage ---
    wire [DATA_WIDTH-1:0] pc_current;
    wire [DATA_WIDTH-1:0] pc_plus4;
    wire [DATA_WIDTH-1:0] pc_next;
    wire [DATA_WIDTH-1:0] branch_target;
    wire [DATA_WIDTH-1:0] jump_target;
    wire [1:0]            pc_sel;

    // --- Instruction ---
    wire [DATA_WIDTH-1:0] instruction;

    // --- Decoder outputs ---
    wire [4:0]  rs1_addr, rs2_addr, rd_addr;
    wire [31:0] imm_value_dec;

    // Extracted directly from instruction fields (architecture standard)
    wire [6:0]  opcode = instruction[6:0];
    wire [2:0]  funct3 = instruction[14:12];
    wire [6:0]  funct7 = instruction[31:25];

    // --- Control outputs ---
    wire        branch;
    wire        mem_read;
    wire [1:0]  mem_to_reg;
    wire [1:0]  alu_op;
    wire        mem_write;
    wire        alu_src;
    wire        reg_write;
    wire        jump;
    wire        alu_src_pc;
    wire        lui_sel;

    // --- Register file ---
    wire [DATA_WIDTH-1:0] rs1_data, rs2_data;

    // --- Immediate generator ---
    wire [DATA_WIDTH-1:0] imm_ext;

    // --- ALU Control ---
    wire [3:0]  alu_sel;

    // --- ALU inputs / outputs ---
    wire [DATA_WIDTH-1:0] alu_a;
    wire [DATA_WIDTH-1:0] alu_b;
    wire [DATA_WIDTH-1:0] alu_result;
    wire [DATA_WIDTH-1:0] alu_result_wb;
    wire                  zero, negative, less_u;

    // --- Branch ---
    wire branch_taken;

    // --- Data memory ---
    wire [DATA_WIDTH-1:0] mem_read_data;

    // --- Writeback ---
    wire [DATA_WIDTH-1:0] wb_data;

    // ============================================
    // ASSIGN OUTPUTS TO PRESERVE LOGIC
    // This prevents Genus from optimizing away everything
    // ============================================
    assign debug_pc = pc_current;
    assign debug_instruction = instruction;
    assign debug_alu_result = alu_result_wb;
    assign debug_wb_data = wb_data;
    assign debug_reg_write = reg_write;
    assign debug_branch_taken = branch_taken;

    // PC STAGE

    pc_adder #(.DATA_WIDTH(DATA_WIDTH)) U_PC_ADDER (
        .pc_in    (pc_current),
        .pc_plus4 (pc_plus4)
    );

    branch_adder #(.DATA_WIDTH(DATA_WIDTH)) U_BRANCH_ADDER (
        .pc_in         (pc_current),
        .imm_ext       (imm_ext),
        .branch_target (branch_target)
    );

    assign jump_target = (opcode == 7'b1100111)
                         ? ((rs1_data + imm_ext) & ~32'd1)
                         : (pc_current + imm_ext);

    assign pc_sel = jump         ? 2'b10 :
                    branch_taken ? 2'b01 :
                                   2'b00;

    pc_mux #(.DATA_WIDTH(DATA_WIDTH)) U_PC_MUX (
        .pc_plus4      (pc_plus4),
        .branch_target (branch_target),
        .jump_target   (jump_target),
        .pc_sel        (pc_sel),
        .pc_next       (pc_next)
    );

    pc #(.DATA_WIDTH(DATA_WIDTH)) U_PC (
        .clk     (clk),
        .reset   (reset),
        .pc_next (pc_next),
        .pc_out  (pc_current)
    );

    // INSTRUCTION MEMORY
    inst_mem U_IMEM (
        .pc_in       (pc_current),
        .instruction (instruction)
    );

    // DECODER
    decoder U_DEC (
        .instruction (instruction),
        .rs1_addr    (rs1_addr),
        .rs2_addr    (rs2_addr),
        .rd_addr     (rd_addr),
        .imm_value   (imm_value_dec)
    );

    // MAIN CONTROL UNIT
    control U_CTRL (
        .opcode      (opcode),
        .branch      (branch),
        .mem_read    (mem_read),
        .mem_to_reg  (mem_to_reg),
        .alu_op      (alu_op),
        .mem_write   (mem_write),
        .alu_src     (alu_src),
        .reg_write   (reg_write),
        .jump        (jump),
        .alu_src_pc  (alu_src_pc),
        .lui_sel     (lui_sel)
    );

    // REGISTER FILE
    gpr #(.DATA_WIDTH(DATA_WIDTH)) U_GPR (
        .clk        (clk),
        .reset      (reset),
        .rs1_addr   (rs1_addr),
        .rs2_addr   (rs2_addr),
        .rs1_data   (rs1_data),
        .rs2_data   (rs2_data),
        .rd_addr    (rd_addr),
        .reg_write  (reg_write),
        .write_data (wb_data)
    );

    // IMMEDIATE GENERATOR
    imm_gen #(.DATA_WIDTH(DATA_WIDTH)) U_IMM_GEN (
        .instruction (instruction),
        .imm_out     (imm_ext)
    );

    // ALU CONTROL
    alu_control U_ALU_CTRL (
        .alu_op   (alu_op),
        .funct3   (funct3),
        .funct7_5 (funct7[5]),
        .alu_sel  (alu_sel)
    );

    // ALU OPERAND A MUX
    assign alu_a = alu_src_pc ? pc_current : rs1_data;

    // ALU SOURCE MUX
    alu_src_mux #(.DATA_WIDTH(DATA_WIDTH)) U_ALUSRC_MUX (
        .rs2_data (rs2_data),
        .imm_ext  (imm_ext),
        .alu_src  (alu_src),
        .alu_b    (alu_b)
    );

    // ALU
    alu #(.DATA_WIDTH(DATA_WIDTH)) U_ALU (
        .A        (alu_a),
        .B        (alu_b),
        .alu_sel  (alu_sel),
        .result   (alu_result),
        .zero     (zero),
        .negative (negative),
        .less_u   (less_u)
    );

    assign alu_result_wb = lui_sel ? imm_ext : alu_result;

    // BRANCH UNIT
    branch_unit U_BRANCH (
        .funct3       (funct3),
        .branch       (branch),
        .zero         (zero),
        .negative     (negative),
        .less_u       (less_u),
        .branch_taken (branch_taken)
    );

    // DATA MEMORY
    data_mem #(.DATA_WIDTH(DATA_WIDTH)) U_DMEM (
        .clk        (clk),
        .mem_read   (mem_read),
        .mem_write  (mem_write),
        .funct3     (funct3),
        .addr       (alu_result_wb),
        .write_data (rs2_data),
        .read_data  (mem_read_data)
    );

    // WRITEBACK MUX
    wb_mux #(.DATA_WIDTH(DATA_WIDTH)) U_WB_MUX (
        .alu_result (alu_result_wb),
        .mem_data   (mem_read_data),
        .pc_plus4   (pc_plus4),
        .mem_to_reg (mem_to_reg),
        .wb_data    (wb_data)
    );

    // DEBUG DISPLAY (simulation only)
`ifndef SYNTHESIS
    always @(posedge clk) begin
        if (!reset) begin
            $display(
                "PC=%03d | INST=%08h | OP=%07b | rs1=x%02d(%4d) rs2=x%02d(%4d) rd=x%02d | IMM=%6d | ALU=%6d | WB=%6d | WE=%b | BR=%b JMP=%b | pc_sel=%b",
                pc_current,
                instruction,
                opcode,
                rs1_addr, $signed(rs1_data),
                rs2_addr, $signed(rs2_data),
                rd_addr,
                $signed(imm_ext),
                $signed(alu_result_wb),
                $signed(wb_data),
                reg_write,
                branch_taken,
                jump,
                pc_sel
            );
        end
    end
`endif

endmodule
