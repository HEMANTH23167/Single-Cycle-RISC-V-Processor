
module control (
    input  wire [6:0] opcode,

    // ---- Architecture signals (exactly as diagram) ----
    output reg        branch,      // Branch
    output reg        mem_read,    // MemRead
    output reg [1:0]  mem_to_reg,  // MemtoReg: 00=ALU 01=MEM 10=PC+4
    output reg [1:0]  alu_op,      // ALUOp: 00=add 01=sub 10=R/I-type 11=lui/auipc
    output reg        mem_write,   // MemWrite
    output reg        alu_src,     // ALUSrc: 0=rs2  1=imm
    output reg        reg_write,   // RegWrite

    // ---- Extra signals for full RV32I ----
    output reg        jump,        // 1 = JAL or JALR
    output reg        alu_src_pc,  // 1 = ALU A = PC (AUIPC)
    output reg        lui_sel      // 1 = bypass ALU, write imm directly (LUI)
);

    always @(*) begin
        // Safe defaults
        branch     = 0;
        mem_read   = 0;
        mem_to_reg = 2'b00;
        alu_op     = 2'b00;
        mem_write  = 0;
        alu_src    = 0;
        reg_write  = 0;
        jump       = 0;
        alu_src_pc = 0;
        lui_sel    = 0;

        case (opcode)

            // ---- R-type ----
            7'b0110011: begin
                reg_write  = 1;
                alu_op     = 2'b10; // ALU control decodes funct3/funct7
            end

            // ---- I-type ALU (ADDI, XORI, ORI, ANDI, SLTI, SLTIU, SLLI, SRLI, SRAI) ----
            7'b0010011: begin
                reg_write  = 1;
                alu_src    = 1;
                alu_op     = 2'b10;
            end

            // ---- Load (LB, LH, LW, LBU, LHU) ----
            7'b0000011: begin
                reg_write  = 1;
                alu_src    = 1;
                mem_read   = 1;
                mem_to_reg = 2'b01; // writeback from memory
                alu_op     = 2'b00; // ADD for address
            end

            // ---- Store (SB, SH, SW) ----
            7'b0100011: begin
                alu_src   = 1;
                mem_write = 1;
                alu_op    = 2'b00; // ADD for address
            end

            // ---- Branch (BEQ, BNE, BLT, BGE, BLTU, BGEU) ----
            7'b1100011: begin
                branch = 1;
                alu_op = 2'b01; // SUB for comparison
            end

            // ---- JAL ----
            7'b1101111: begin
                reg_write  = 1;
                jump       = 1;
                mem_to_reg = 2'b10; // writeback PC+4
            end

            // ---- JALR ----
            7'b1100111: begin
                reg_write  = 1;
                jump       = 1;
                alu_src    = 1;
                mem_to_reg = 2'b10; // writeback PC+4
                alu_op     = 2'b00; // ADD: rs1 + imm
            end

            // ---- LUI ----
            7'b0110111: begin
                reg_write  = 1;
                lui_sel    = 1;    // bypass ALU: write imm<<12 directly
                alu_src    = 1;
            end

            // ---- AUIPC ----
            7'b0010111: begin
                reg_write  = 1;
                alu_src    = 1;
                alu_src_pc = 1;    // ALU A = PC
                alu_op     = 2'b00; // ADD: PC + imm<<12
            end

        endcase
    end

endmodule
