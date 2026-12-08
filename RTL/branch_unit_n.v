
module branch_unit (
    input  wire [2:0] funct3,        // branch type: Instruction[14:12]
    input  wire       branch,        // from Control: this is a branch
    input  wire       zero,          // ALU: A == B
    input  wire       negative,      // ALU: signed A < B
    input  wire       less_u,        // ALU: unsigned A < B
    output reg        branch_taken   // 1 = take branch (? pc_sel=01)
);

    always @(*) begin
        branch_taken = 1'b0;
        if (branch) begin
            case (funct3)
                3'b000: branch_taken =  zero;              // BEQ
                3'b001: branch_taken = ~zero;              // BNE
                3'b100: branch_taken =  negative;          // BLT  (signed)
                3'b101: branch_taken = ~negative | zero;   // BGE  (signed)
                3'b110: branch_taken =  less_u;            // BLTU (unsigned)
                3'b111: branch_taken = ~less_u  | zero;    // BGEU (unsigned)
                default: branch_taken = 1'b0;
            endcase
        end
    end

endmodule
