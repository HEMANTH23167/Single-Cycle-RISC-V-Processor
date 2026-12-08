module data_mem #(
    parameter DATA_WIDTH = 32,
    parameter DEPTH      = 256
)(
    input  wire                  clk,
    input  wire                  mem_read,
    input  wire                  mem_write,
    input  wire [2:0]            funct3,
    input  wire [DATA_WIDTH-1:0] addr,
    input  wire [DATA_WIDTH-1:0] write_data,
    output reg  [DATA_WIDTH-1:0] read_data
);

    reg [DATA_WIDTH-1:0] dmem [0:DEPTH-1];
    wire [7:0] word_idx = addr[9:2];

    // Combinational Read
    always @(*) begin
        read_data = 32'd0;
        if (mem_read) begin
            case (funct3)
                3'b010: read_data = dmem[word_idx];
                3'b000: read_data = {{24{dmem[word_idx][7]}}, dmem[word_idx][7:0]};
                3'b001: read_data = {{16{dmem[word_idx][15]}}, dmem[word_idx][15:0]};
                3'b100: read_data = {24'd0, dmem[word_idx][7:0]};
                3'b101: read_data = {16'd0, dmem[word_idx][15:0]};
                default: read_data = dmem[word_idx];
            endcase
        end
    end

    // Synchronous Write
    always @(posedge clk) begin
        if (mem_write) begin
            case (funct3)
                3'b010: dmem[word_idx]       <= write_data;
                3'b000: dmem[word_idx][7:0]  <= write_data[7:0];
                3'b001: dmem[word_idx][15:0] <= write_data[15:0];
                default: dmem[word_idx]      <= write_data;
            endcase
        end
    end

endmodule
