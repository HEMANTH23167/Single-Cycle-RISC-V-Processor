
module branch_adder #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] pc_in,
    input  wire [DATA_WIDTH-1:0] imm_ext,
    output wire [DATA_WIDTH-1:0] branch_target
);

    // imm_gen already has LSB=0 for B/J types (shift absorbed)
    assign branch_target = pc_in + imm_ext;

endmodule
