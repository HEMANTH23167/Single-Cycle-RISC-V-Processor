module gpr #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 5
)(
    input  wire                  clk,
    input  wire                  reset,
    input  wire [ADDR_WIDTH-1:0] rs1_addr,
    input  wire [ADDR_WIDTH-1:0] rs2_addr,
    output wire [DATA_WIDTH-1:0] rs1_data,
    output wire [DATA_WIDTH-1:0] rs2_data,
    input  wire [ADDR_WIDTH-1:0] rd_addr,
    input  wire                  reg_write,
    input  wire [DATA_WIDTH-1:0] write_data
);

    reg [DATA_WIDTH-1:0] regfile [0:31];
    integer i;

    // Simplified reset with loop
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                regfile[i] <= 32'd0;
        end else if (reg_write && (rd_addr != 5'd0)) begin
            regfile[rd_addr] <= write_data;
        end
    end

    // Combinational read
    assign rs1_data = (rs1_addr == 5'd0) ? 32'd0 : regfile[rs1_addr];
    assign rs2_data = (rs2_addr == 5'd0) ? 32'd0 : regfile[rs2_addr];

endmodule
