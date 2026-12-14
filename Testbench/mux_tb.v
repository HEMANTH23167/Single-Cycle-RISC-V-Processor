

module mux_tb;

    reg  [31:0] rs2_data;
    reg  [31:0] imm_ext;
    reg         imm_valid;
    wire [31:0] op_b;

    integer error_count;

    alu_operand_mux dut (
        .rs2_data(rs2_data),
        .imm_ext(imm_ext),
        .imm_valid(imm_valid),
        .op_b(op_b)
    );

    initial begin
        error_count = 0;

      

        // TEST 1: Select rs2_data

        rs2_data  = 32'hAAAAAAAA;
        imm_ext   = 32'h55555555;
        imm_valid = 0;
        #1;

        if (op_b !== rs2_data) begin
            $display("[TEST 1] Select RS2 ........ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 1] Select RS2 ........ PASS");


        // TEST 2: Select immediate

        imm_valid = 1;
        #1;

        if (op_b !== imm_ext) begin
            $display("[TEST 2] Select IMM ........ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 2] Select IMM ........ PASS");


        // TEST 3: Zero case

        rs2_data  = 32'h00000000;
        imm_ext   = 32'hFFFFFFFF;
        imm_valid = 0;
        #1;

        if (op_b !== 32'h00000000) begin
            $display("[TEST 3] Zero Case ......... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] Zero Case ......... PASS");


        // TEST 4: Negative Immediate

        imm_ext   = 32'hFFFFFFF0;  // -16
        imm_valid = 1;
        #1;

        if (op_b !== 32'hFFFFFFF0) begin
            $display("[TEST 4] Negative IMM ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] Negative IMM ...... PASS");


        // TEST 5: Rapid Switching

        rs2_data  = 32'h12345678;
        imm_ext   = 32'h87654321;

        imm_valid = 0; #1;
        if (op_b !== 32'h12345678) error_count = error_count + 1;

        imm_valid = 1; #1;
        if (op_b !== 32'h87654321) error_count = error_count + 1;

        if (error_count == 0)
    $display("[TEST 5] Rapid Switch ........ PASS");
else
    $display("[TEST 5] Rapid Switch ........ FAIL");


        // Final Summary


        if (error_count == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TOTAL FAILURES: %0d", error_count);


        $finish;
    end

endmodule
