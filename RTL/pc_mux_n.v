
module pc_mux #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] pc_plus4,
    input  wire [DATA_WIDTH-1:0] branch_target,
    input  wire [DATA_WIDTH-1:0] jump_target,
    input  wire [1:0]            pc_sel,       // 00=PC+4  01=Branch  10=Jump
    output reg  [DATA_WIDTH-1:0] pc_next
);

    always @(*) begin
        case (pc_sel)
            2'b00:   pc_next = pc_plus4;
            2'b01:   pc_next = branch_target;
            2'b10:   pc_next = jump_target;
            default: pc_next = pc_plus4;
        endcase
    end

endmodule
