module pc_tb;
reg clk;
reg reset;
reg en;
wire [4:0] pc_out;

program_counter dut(.clk(clk),
.reset(reset),
.en(en),
.pc_out(pc_out)
);

initial clk=0;
always #5 clk= ~clk;

integer expected_pc;

initial begin
expected_pc=0;

//Test 1: Reset check
reset = 1;
en = 0;
@(posedge clk);
#1;
if(pc_out !==0)
$display("FAIL:Reset failed");
else
$display("PASS: Reset OK");

reset =0;
//Test 2: Enable Increment
en=1;
repeat (5) begin
@(posedge clk);
expected_pc = expected_pc + 4;
#1;
if(pc_out !== expected_pc[6:2])
$display("FAIL: Increment mismatch");
else
$display("Enable Passed");
end

//Test 3: Hold condition
en=0;
@(posedge clk);
#1;
if (pc_out !== expected_pc[6:2])
$display("FAIL: Hold failed");
else
$display("Hold condition passed");

//Test 4: Reset in middle
reset  =1;
@(posedge clk);
#1;
if (pc_out !==0)
$display("FAIL: Mid-reset failed");
else
$display("Reset in Middle passed");


$display("Test completed");
$finish;
end
endmodule

