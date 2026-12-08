
module decoder (
    input  wire [31:0] instruction,
    output reg  [4:0]  rs1_addr,
    output reg  [4:0]  rs2_addr,
    output reg  [4:0]  rd_addr,
    output reg  [31:0] imm_value
);

    always @(*) begin
        // defaults
        rs1_addr  = 5'd0;
        rs2_addr  = 5'd0;
        rd_addr   = 5'd0;
        imm_value = 32'd0;

        case (instruction[6:0])

            // ---- R-type ----
            // ADD, SUB, AND, OR, XOR, SLL, SRL, SRA, SLT, SLTU
            7'b0110011: begin
                rs1_addr = instruction[19:15];
                rs2_addr = instruction[24:20];
                rd_addr  = instruction[11:7];
            end

            // ---- I-type ALU ----
            // ADDI, XORI, ORI, ANDI, SLTI, SLTIU, SLLI, SRLI, SRAI
            7'b0010011: begin
                rs1_addr  = instruction[19:15];
                rd_addr   = instruction[11:7];
                imm_value = {{20{instruction[31]}}, instruction[31:20]};
            end

            // ---- I-type Load ----
            // LB, LH, LW, LBU, LHU
            7'b0000011: begin
                rs1_addr  = instruction[19:15];
                rd_addr   = instruction[11:7];
                imm_value = {{20{instruction[31]}}, instruction[31:20]};
            end

            // ---- I-type JALR ----
            7'b1100111: begin
                rs1_addr  = instruction[19:15];
                rd_addr   = instruction[11:7];
                imm_value = {{20{instruction[31]}}, instruction[31:20]};
            end

            // ---- S-type Store ----
            // SB, SH, SW
            7'b0100011: begin
                rs1_addr  = instruction[19:15];
                rs2_addr  = instruction[24:20];
                imm_value = {{20{instruction[31]}},
                              instruction[31:25],
                              instruction[11:7]};
            end

            // ---- B-type Branch ----
            // BEQ, BNE, BLT, BGE, BLTU, BGEU
            7'b1100011: begin
                rs1_addr  = instruction[19:15];
                rs2_addr  = instruction[24:20];
                imm_value = {{19{instruction[31]}},
                              instruction[31],
                              instruction[7],
                              instruction[30:25],
                              instruction[11:8],
                              1'b0};
            end

            // ---- U-type LUI ----
            7'b0110111: begin
                rd_addr   = instruction[11:7];
                imm_value = {instruction[31:12], 12'd0};
            end

            // ---- U-type AUIPC ----
            7'b0010111: begin
                rd_addr   = instruction[11:7];
                imm_value = {instruction[31:12], 12'd0};
            end

            // ---- J-type JAL ----
            7'b1101111: begin
                rd_addr   = instruction[11:7];
                imm_value = {{11{instruction[31]}},
                              instruction[31],
                              instruction[19:12],
                              instruction[20],
                              instruction[30:21],
                              1'b0};
            end

        endcase
    end

endmodule
