
module pc #(
    parameter DATA_WIDTH = 32
)(
    input  wire                  clk,
    input  wire                  reset,
    input  wire [DATA_WIDTH-1:0] pc_next,   // from pc_mux
    output reg  [DATA_WIDTH-1:0] pc_out     // current PC
);

    always @(posedge clk) begin
        if (reset)
            pc_out <= {DATA_WIDTH{1'b0}};
        else
            pc_out <= pc_next;
    end

endmodule
