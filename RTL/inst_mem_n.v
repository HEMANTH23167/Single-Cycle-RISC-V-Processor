module inst_mem #(
    parameter DEPTH      = 64,
    parameter DATA_WIDTH = 32
)(
    input  wire [DATA_WIDTH-1:0] pc_in,
    output wire [DATA_WIDTH-1:0] instruction
);

    reg [DATA_WIDTH-1:0] imem [0:DEPTH-1];
    
    // Simplified initialization - no begin/end label
    integer k;
    initial begin
        // R-TYPE
        imem[0]  = 32'h002081b3;
        imem[1]  = 32'h40208233;
        imem[2]  = 32'h0020f2b3;
        imem[3]  = 32'h0020e333;
        imem[4]  = 32'h0020c3b3;
        imem[5]  = 32'h0020a433;
        imem[6]  = 32'h0020b4b3;
        imem[7]  = 32'h00209533;
        imem[8]  = 32'h0020d5b3;
        imem[9]  = 32'h4020d633;
        // I-TYPE ALU
        imem[10] = 32'h00508693;
        imem[11] = 32'h0050c713;
        imem[12] = 32'h0050e793;
        imem[13] = 32'h0050f813;
        imem[14] = 32'h0050a893;
        imem[15] = 32'h0050b913;
        imem[16] = 32'h00109993;
        imem[17] = 32'h0010da13;
        imem[18] = 32'h4010da93;
        // I-TYPE LOAD
        imem[19] = 32'h00002b03;
        imem[20] = 32'h00000b83;
        imem[21] = 32'h00001c03;
        imem[22] = 32'h00004c83;
        imem[23] = 32'h00005d03;
        // S-TYPE
        imem[24] = 32'h00302023;
        imem[25] = 32'h00400223;
        imem[26] = 32'h00501423;
        // U-TYPE
        imem[27] = 32'h00001db7;
        imem[28] = 32'h00001e17;
        // J-TYPE
        imem[29] = 32'h00800eef;
        imem[30] = 32'h00000013;
        imem[31] = 32'h008e8f67;
        // B-TYPE
        imem[32] = 32'h00108463;
        imem[33] = 32'h00000013;
        imem[34] = 32'h00209463;
        imem[35] = 32'h00000013;
        imem[36] = 32'h00114463;
        imem[37] = 32'h00000013;
        imem[38] = 32'h0020d463;
        imem[39] = 32'h00000013;
        imem[40] = 32'h0020e463;
        imem[41] = 32'h00000013;
        imem[42] = 32'h0010f463;
        imem[43] = 32'h00000013;
        
        // Fill remaining with NOPs - simple for loop without named block
        for (k = 44; k < DEPTH; k = k + 1)
            imem[k] = 32'h00000013;
    end

    assign instruction = imem[pc_in[7:2]];

endmodule
