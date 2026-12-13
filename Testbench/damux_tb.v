module wb_mux_tb;

reg [31:0] alu_result;
reg [31:0] mem_data;
reg mem_to_reg;
wire [31:0] wb_data;

integer error_count;

wb_mux dut (.alu_result(alu_result),
.mem_data(mem_data),
.mem_to_reg(mem_to_reg),
.wb_data(wb_data)
);

initial begin
error_count = 0;

//Test 1: mem_to_reg = 0
alu_result = 32'hA5A5A5A5;
mem_data = 32'h12345678;
mem_to_reg = 0;
#1;

if (wb_data !== alu_result) begin
$display("[Test 1] select ALU..... FAIL");
error_count = error_count + 1;
end
else
$display("[Test 1] Select ALU..... PASS");

// Test 2: mem_to_reg = 1
mem_to_reg = 1;
#1;
if (wb_data != mem_data) begin
$display("[test 2] select MEM.....FAIL");
error_count = error_count+1;
end
else
$display("[Test 2] Select MEM.....PASS");

//test 3: Zero values
alu_result = 32'h00000000;
mem_data = 32'hFFFFFFFF;
mem_to_reg = 0;
#1;

if (wb_data !== 32'h00000000) begin
$display("[Test 3] Zero Case......Fail");
error_count = error_count +1;
end
else
$display ("[Test 3] zero Case.....Pass");

//Test 4: Random test
alu_result = 32'hCAFEBABE;
mem_data = 32'hDEADBEEF;
mem_to_reg = 1;
#1;

if(wb_data !== 32'hDEADBEEF) begin
$display("[Test 4] Random Case..... FAIL");
error_count = error_count + 1;
end
else
$display("[Test 4] Randmo case .....Pass");

//Final summary
if (error_count ==0)
$display("All Tests are Passed");
else
$display("Total failures: %0d", error_count);
$finish;
end
endmodule
