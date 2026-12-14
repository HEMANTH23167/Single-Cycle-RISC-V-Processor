module inst_mem_tb;

reg [4:0] addr;
reg inst_en;
wire [31:0] instruction;

integer error_count;

inst_mem dut (.addr(addr),
.inst_en(inst_en),
.instruction(instruction)
);

reg [31:0] expected_mem [0:31];
initial begin

 expected_mem[0] = 32'b0000000_00010_00001_000_00011_0110011;
        expected_mem[1] = 32'b0100000_00010_00001_000_00100_0110011;
        expected_mem[2] = 32'b0000000_00010_00001_111_00101_0110011;
        expected_mem[3] = 32'b0000000_00010_00001_110_00110_0110011;
        expected_mem[4] = 32'b0000000_00010_00001_100_00111_0110011;
        expected_mem[5] = 32'b0000000_00010_00001_010_01000_0110011;
        expected_mem[6] = 32'b000000000010_00001_000_01001_0010011;
        expected_mem[7] = 32'b000000000100_00001_010_01010_0000011;
        expected_mem[8] = 32'b0000000_01010_00001_010_10000_0100011;

        expected_mem[9]  = 32'h00000013;
        expected_mem[10] = 32'h00000013;
        expected_mem[11] = 32'h00000013;
        expected_mem[12] = 32'h00000013;
        expected_mem[13] = 32'h00000013;
        expected_mem[14] = 32'h00000013;
        expected_mem[15] = 32'h00000013;
    end

initial begin
error_count = 0;

//Test 1: Enable off check
inst_en = 0;
addr = 5'd0;
#1;
if(instruction !== 32'b0) begin
$display("[Test 1] Enable OFF.............FAIL");
error_count = error_count + 1;
end
else
$display("[Test 2] Enable OFF.............PASS");

//Test 2: Read all valid instructions
inst_en = 1;
repeat (16) begin
#1;
if(instruction !== expected_mem[addr]) begin
$display("[Test 2] Addr %0d .....FAIL",addr);
error_count = error_count + 1;
end
else
$display("[Test 2] Addr %0d .....PASS", addr);
addr = addr + 1;
end

//Test 3: Boundary check
addr = 5'd31;
#1;
if(instruction !== expected_mem[31]) begin
$display("[test 3] .....Boundary_FAIL");
error_count = error_count + 1;
end
else
$display("[test 3] .....Boundary_PASS");

$display("Final summary");
if(error_count == 0)
$display("All Tessts are Passed");
else
$display("Total failures: %0d", error_count);

$finish;
end
endmodule

