

module tb_top;

    reg clk;
    reg reset;

    integer error_count;


    top DUT (
        .clk(clk),
        .reset(reset)
    );


    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        error_count = 0;

 

        reset = 1;


        DUT.RF.regfile[1] = 32'd10;   // x1 = 10
        DUT.RF.regfile[2] = 32'd5;    // x2 = 5

        #15;   // hold reset

        reset = 0;   // release reset



        repeat (20) @(posedge clk);

        #1;  


        // CHECK RESULTS


        if (DUT.RF.regfile[3] !== 32'd15) begin
            $display("FAIL: x3 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[4] !== 32'd5) begin
            $display("FAIL: x4 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[5] !== 32'd0) begin
            $display("FAIL: x5 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[6] !== 32'd15) begin
            $display("FAIL: x6 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[7] !== 32'd15) begin
            $display("FAIL: x7 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[8] !== 32'd0) begin
            $display("FAIL: x8 incorrect");
            error_count = error_count + 1;
        end

        if (DUT.RF.regfile[9] !== 32'd12) begin
            $display("FAIL: x9 incorrect");
            error_count = error_count + 1;
        end


        // FINAL RESULT


        if (error_count == 0)
            $display("CPU TEST PASSED ");
        else
            $display("CPU TEST FAILED Errors: %0d", error_count);



        $finish;
    end

endmodule
