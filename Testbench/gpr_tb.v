module gpr_tb;
reg clk;
reg reset;
reg [4:0] rs1_addr;
reg [4:0] rs2_addr;
reg [4:0] rd_addr;
reg write_en;
reg [31:0] write_data;
wire [31:0] rs1_data_out;
wire [31:0] rs2_data_out;

integer error_count;
gpr dut(
.clk(clk),
.reset(reset),
.rs1_addr(rs1_addr),
.rs2_addr(rs2_addr),
.rd_addr(rd_addr),
.write_en(write_en),
.write_data(write_data),
.rs1_data_out(rs1_data_out),
.rs2_data_out(rs2_data_out)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
error_count = 0;

//Test 1: reset x0
reset = 1;
write_en = 0;
@(posedge clk);
reset = 0;

rs1_addr = 0;
#1;

if(rs1_data_out !== 32'b0) begin
$display("[Test 1] reset x0 .....FAIL");
error_count = error_count +1;
end
else
$display("[Test 1] reset x0.....Pass");

// TEST 2: Write to Register
rd_addr    = 5'd5;
write_data = 32'hA5A5A5A5;
write_en   = 1;
rs1_addr   = 5'd0;  // irrelevant during write

@(posedge clk);   // write happens here
#1;               // allow non-blocking update

write_en = 0;     // disable after clock edge

rs1_addr = 5'd5;  // now read
#1;

if (rs1_data_out !== 32'hA5A5A5A5) begin
    $display("[TEST 2] Write Register ..... FAIL");
    error_count = error_count + 1;
end else
    $display("[TEST 2] Write Register ..... PASS");


        // TEST 3: Write Disabled

        rd_addr = 5'd6;
        write_data = 32'hFFFFFFFF;
        write_en = 0;
        @(posedge clk);

        rs1_addr = 5'd6;
        #1;

        if (rs1_data_out === 32'hFFFFFFFF) begin
            $display("[TEST 3] Write Disabled ..... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] Write Disabled ..... PASS");


        // TEST 4: x0 Write Protection

        rd_addr = 5'd0;
        write_data = 32'hDEADBEEF;
        write_en = 1;
        @(posedge clk);

        write_en = 0;
        rs1_addr = 5'd0;
        #1;

        if (rs1_data_out !== 32'b0) begin
            $display("[TEST 4] x0 Protection ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] x0 Protection ...... PASS");


        // Write to register 10
rd_addr    = 5'd10;
write_data = 32'h12345678;
write_en   = 1;

@(posedge clk);   // write happens
#1;

write_en = 0;

// Now set read addresses AFTER write
rs1_addr = 5'd10;
rs2_addr = 5'd5;
#1;

if (rs1_data_out !== 32'h12345678 ||
    rs2_data_out !== 32'hA5A5A5A5) begin
    $display("[TEST 5] Dual Read .......... FAIL");
    error_count = error_count + 1;
end else
    $display("[TEST 5] Dual Read .......... PASS");

        // Final Summary


        if (error_count == 0)
            $display("ALL TESTS PASSED ");
        else
            $display("TOTAL FAILURES: %0d ", error_count);


        $finish;
    end

endmodule
