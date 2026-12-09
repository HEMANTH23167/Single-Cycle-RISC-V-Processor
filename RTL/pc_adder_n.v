
module pc_adder #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] pc_in,
    output wire [DATA_WIDTH-1:0] pc_plus4
);

    assign pc_plus4 = pc_in + {{(DATA_WIDTH-3){1'b0}}, 3'd4};

endmodule
