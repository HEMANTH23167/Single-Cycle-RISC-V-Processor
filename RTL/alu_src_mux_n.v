
module alu_src_mux #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] rs2_data,  // Read data 2 from registers
    input  wire [DATA_WIDTH-1:0] imm_ext,   // From Imm Gen
    input  wire                  alu_src,   // ALUSrc control signal
    output wire [DATA_WIDTH-1:0] alu_b      // ALU operand B
);

    assign alu_b = alu_src ? imm_ext : rs2_data;

endmodule
