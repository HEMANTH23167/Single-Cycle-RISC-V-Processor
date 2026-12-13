

module data_mem_tb;

    reg clk;
    reg mem_read;
    reg mem_write;
    reg [31:0] addr;
    reg [31:0] write_data;
    wire [31:0] read_data;

    integer error_count;


    data_mem DUT (
        .clk(clk),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .addr(addr),
        .write_data(write_data),
        .read_data(read_data)
    );


    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        error_count = 0;

        // Initialize control signals
        mem_read  = 0;
        mem_write = 0;
        addr      = 0;
        write_data = 0;


        // TEST 1: Write Operation

        @(posedge clk);
        mem_write = 1;
        addr      = 32'd16;     // word index = 16/4 = 4
        write_data = 32'hA5A5A5A5;

        @(posedge clk);
        mem_write = 0;

        if (DUT.mem[4] !== 32'hA5A5A5A5) begin
            $display("FAIL: Write operation");
            error_count = error_count + 1;
        end else
            $display("PASS: Write operation");


        // TEST 2: Read Operation

        mem_read = 1;
        addr     = 32'd16;

        #1;

        if (read_data !== 32'hA5A5A5A5) begin
            $display("FAIL: Read operation");
            error_count = error_count + 1;
        end else
            $display("PASS: Read operation");

        mem_read = 0;


        // TEST 3: mem_read = 0 should output 0

        #1;
        if (read_data !== 32'd0) begin
            $display("FAIL: mem_read disable");
            error_count = error_count + 1;
        end else
            $display("PASS: mem_read disable");


        // TEST 4: Multiple Writes

        @(posedge clk);
        mem_write = 1;
        addr      = 32'd32;   // word index = 8
        write_data = 32'h12345678;

        @(posedge clk);
        mem_write = 0;

        if (DUT.mem[8] !== 32'h12345678) begin
            $display("FAIL: Multiple write test");
            error_count = error_count + 1;
        end else
            $display("PASS: Multiple write test");

        
        // FINAL RESULT
        
        if (error_count == 0)
            $display("ALL DATA MEMORY TESTS PASSED ");
        else
            $display("DATA MEMORY TEST FAILED  Errors: %0d", error_count);



        $finish;
    end

endmodule
