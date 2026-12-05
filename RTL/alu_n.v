
module alu #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] A,
    input  wire [DATA_WIDTH-1:0] B,
    input  wire [3:0]            alu_sel,
    output reg  [DATA_WIDTH-1:0] result,
    // Branch flags (as shown in architecture: "Zero" output)
    output wire                  zero,       // A == B
    output wire                  negative,   // signed A < B
    output wire                  less_u      // unsigned A < B
);

    always @(*) begin
        case (alu_sel)
            4'b0000: result = A + B;                                    // ADD
            4'b0001: result = A - B;                                    // SUB
            4'b0010: result = A ^ B;                                    // XOR
            4'b0011: result = A | B;                                    // OR
            4'b0100: result = A & B;                                    // AND
            4'b0101: result = A << B[4:0];                              // SLL
            4'b0110: result = A >> B[4:0];                              // SRL
            4'b0111: result = $signed(A) >>> B[4:0];                   // SRA
            4'b1000: result = ($signed(A) < $signed(B)) ? 32'd1:32'd0; // SLT
            4'b1001: result = (A < B)                   ? 32'd1:32'd0; // SLTU
            4'b1010: result = B;                                        // PASS B (LUI)
            default: result = {DATA_WIDTH{1'b0}};
        endcase
    end

    // Branch condition flags always from A-B comparison
    wire [DATA_WIDTH-1:0] diff;
    assign diff     = A - B;
    assign zero     = (A == B);
    assign negative = diff[DATA_WIDTH-1];  // MSB=1 means signed A < B
    assign less_u   = (A < B);             // unsigned less-than flag

endmodule
