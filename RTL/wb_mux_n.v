
module wb_mux #(
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] alu_result,
    input  wire [DATA_WIDTH-1:0] mem_data,
    input  wire [DATA_WIDTH-1:0] pc_plus4,
    input  wire [1:0]            mem_to_reg,
    output reg  [DATA_WIDTH-1:0] wb_data
);

    always @(*) begin
        case (mem_to_reg)
            2'b00:   wb_data = alu_result;
            2'b01:   wb_data = mem_data;
            2'b10:   wb_data = pc_plus4;
            default: wb_data = alu_result;
        endcase
    end

endmodule
