module decoder_tb;
reg [31:0] instruction;
wire [4:0] rs1_addr;
wire [4:0] rs2_addr;
wire [4:0] rd_addr;
wire [11:0] imm_value;

integer error_count;

decoder dut (
.instruction(instruction),
.rs1_addr(rs1_addr),
.rs2_addr(rs2_addr),
.rd_addr(rd_addr),
.imm_value(imm_value)
);

initial begin
error_count = 0;

//Test 1: R-type(add x3, x1, x2)
instruction = 32'b0000000_00010_00001_000_00011_0110011;
#1;

if(rs1_addr != 5'd1 || rs2_addr != 5'd2 || rd_addr != 5'd3 || imm_value != 5'd0) begin
$display("[Test 1] r-type..... FAIL");
error_count = error_count +1;
end
else
$display("[Test 1] R-type.....PASS");

//Test 2: ADDI(addi x9, x1,2)
instruction = 32'b000000000010_00001_000_01001_0010011;
        #1;

        if (rs1_addr != 5'd1 || rd_addr != 5'd9 || imm_value != 12'd2) begin
            $display("[TEST 2] ADDI ..... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 2] ADDI ..... PASS");

        
        // TEST 3: LW
        // lw x10, 4(x1)

        instruction = 32'b000000000100_00001_010_01010_0000011;
        #1;

        if (rs1_addr != 5'd1 || rd_addr != 5'd10 || imm_value != 12'd4) begin
            $display("[TEST 3] LW ..... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] LW ..... PASS");


        // TEST 4: SW
        // sw x10, 16(x1)

        instruction = 32'b0000000_01010_00001_010_10000_0100011;
        #1;

        if (rs1_addr != 5'd1 || rs2_addr != 5'd10 || imm_value != 12'd16) begin
            $display("[TEST 4] SW ..... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] SW ..... PASS");


        // TEST 5: Unknown opcode

        instruction = 32'hFFFFFFFF;
        #1;

        if (rs1_addr != 0 || rs2_addr != 0 || rd_addr != 0 || imm_value != 0) begin
            $display("[TEST 5] Unknown Opcode ..... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 5] Unknown Opcode ..... PASS");


        // Final Summary

        $display("Final Summary");
        if (error_count == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TOTAL FAILURES: %0d", error_count);

        $finish;
    end

endmodule
