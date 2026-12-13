

module tb_alu;

    reg  [31:0] A;
    reg  [31:0] B;
    reg  [4:0]  opcode_alu;
    wire [31:0] result;

    integer error_count;

    alu dut (
        .A(A),
        .B(B),
        .opcode_alu(opcode_alu),
        .result(result)
    );

    initial begin
        error_count = 0;


        // TEST 1: ADD

        A = 32'd10;
        B = 32'd5;
        opcode_alu = 5'b00001;
        #1;

        if (result !== 32'd15) begin
            $display("[TEST 1] ADD ............... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 1] ADD ............... PASS");


        // TEST 2: SUB

        A = 32'd20;
        B = 32'd7;
        opcode_alu = 5'b00010;
        #1;

        if (result !== 32'd13) begin
            $display("[TEST 2] SUB ............... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 2] SUB ............... PASS");

        
        // TEST 3: XOR

        A = 32'hA5A5A5A5;
        B = 32'hFFFF0000;
        opcode_alu = 5'b00011;
        #1;

        if (result !== (A ^ B)) begin
            $display("[TEST 3] XOR ............... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] XOR ............... PASS");


        // TEST 4: OR

        opcode_alu = 5'b00100;
        #1;

        if (result !== (A | B)) begin
            $display("[TEST 4] OR ................ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] OR ................ PASS");


        // TEST 5: AND

        opcode_alu = 5'b00101;
        #1;

        if (result !== (A & B)) begin
            $display("[TEST 5] AND ............... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 5] AND ............... PASS");


        // TEST 6: SLT (signed)

        A = -5;   // 0xFFFFFFFB
        B = 3;
        opcode_alu = 5'b01001;
        #1;

        if (result !== 32'd1) begin
            $display("[TEST 6] SLT (signed) ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 6] SLT (signed) ...... PASS");


        // TEST 7: Default Case

        opcode_alu = 5'b11111;
        #1;

        if (result !== 32'd0) begin
            $display("[TEST 7] Default Case ...... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 7] Default Case ...... PASS");


        // Final Summary


        if (error_count == 0)
            $display("ALL TESTS PASSED ");
        else
            $display("TOTAL FAILURES: %0d ", error_count);


        $finish;
    end

endmodule
