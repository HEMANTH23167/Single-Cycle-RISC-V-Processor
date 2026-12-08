
module alu_control (
    input  wire [1:0] alu_op,          // from main Control
    input  wire [2:0] funct3,          // Instruction[14:12]
    input  wire       funct7_5,        // Instruction[30]
    output reg  [3:0] alu_sel          // to ALU
);

    always @(*) begin
        case (alu_op)

            // ---- ADD (Load/Store/AUIPC/JALR address) ----
            2'b00: alu_sel = 4'b0000; // ADD

            // ---- SUB (Branch) ----
            2'b01: alu_sel = 4'b0001; // SUB

            // ---- R-type / I-type ALU ----
            2'b10: begin
                case (funct3)
                    3'b000: alu_sel = (funct7_5) ? 4'b0001 : 4'b0000; // SUB : ADD
                    3'b100: alu_sel = 4'b0010; // XOR
                    3'b110: alu_sel = 4'b0011; // OR
                    3'b111: alu_sel = 4'b0100; // AND
                    3'b001: alu_sel = 4'b0101; // SLL / SLLI
                    3'b101: alu_sel = (funct7_5) ? 4'b0111 : 4'b0110; // SRA : SRL
                    3'b010: alu_sel = 4'b1000; // SLT  / SLTI
                    3'b011: alu_sel = 4'b1001; // SLTU / SLTIU
                    default: alu_sel = 4'b0000;
                endcase
            end

            // ---- LUI: pass immediate (lui_sel overrides in top) ----
            2'b11: alu_sel = 4'b1010; // PASS B

            default: alu_sel = 4'b0000;
        endcase
    end

endmodule
