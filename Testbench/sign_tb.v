

module tb_imm_gen;

    reg  [11:0] imm_in;
    wire [31:0] imm_out;

    integer error_count;

    imm_gen dut (
        .imm_in(imm_in),
        .imm_out(imm_out)
    );

    initial begin
        error_count = 0;





        // TEST 1: Positive Immediate

        imm_in = 12'd10;
        #1;
        if (imm_out !== 32'd10) begin
            $display("[TEST 1] Positive IMM ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 1] Positive IMM ...... PASS");


        // TEST 2: Zero

        imm_in = 12'd0;
        #1;
        if (imm_out !== 32'd0) begin
            $display("[TEST 2] Zero IMM .......... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 2] Zero IMM .......... PASS");


        // TEST 3: Maximum Positive (0x7FF)

        imm_in = 12'h7FF;  // 2047
        #1;
        if (imm_out !== 32'd2047) begin
            $display("[TEST 3] Max Positive ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] Max Positive ...... PASS");


        // TEST 4: Maximum Negative (0x800)

        imm_in = 12'h800;  // -2048
        #1;
        if (imm_out !== 32'hFFFFF800) begin
            $display("[TEST 4] Max Negative ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] Max Negative ...... PASS");


        // TEST 5: -1 (0xFFF)

        imm_in = 12'hFFF;  // -1
        #1;
        if (imm_out !== 32'hFFFFFFFF) begin
            $display("[TEST 5] -1 Case ........... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 5] -1 Case ........... PASS");


        // Final Summary


        if (error_count == 0)
            $display("ALL TESTS PASSED ");
        else
            $display("TOTAL FAILURES: %0d ", error_count);


        $finish;
    end

endmodule
