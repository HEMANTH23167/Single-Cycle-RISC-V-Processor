

module contr_tb;

    reg  [31:0] instruction;

    wire        write_en;
    wire [4:0]  opcode_alu;
    wire        imm_valid;
    wire        mem_read;
    wire        mem_write;
    wire        mem_to_reg;

    integer error_count;

    control dut (
        .instruction(instruction),
        .write_en(write_en),
        .opcode_alu(opcode_alu),
        .imm_valid(imm_valid),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg)
    );

    initial begin
        error_count = 0;



        // TEST 1: R-type ADD

        instruction = 32'b0000000_00010_00001_000_00011_0110011;
        #1;

        if (write_en != 1 || imm_valid != 0 || opcode_alu != 5'b00001 ||
            mem_read != 0 || mem_write != 0 || mem_to_reg != 0) begin
            $display("[TEST 1] R-type ADD ........ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 1] R-type ADD ........ PASS");


        // TEST 2: ADDI

        instruction = 32'b000000000010_00001_000_01001_0010011;
        #1;

        if (write_en != 1 || imm_valid != 1 || opcode_alu != 5'b00001) begin
            $display("[TEST 2] ADDI .............. FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 2] ADDI .............. PASS");


        // TEST 3: LW

        instruction = 32'b000000000100_00001_010_01010_0000011;
        #1;

        if (write_en != 1 || imm_valid != 1 ||
            mem_read != 1 || mem_to_reg != 1 ||
            opcode_alu != 5'b00001) begin
            $display("[TEST 3] LW ................ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 3] LW ................ PASS");


        // TEST 4: SW

        instruction = 32'b0000000_01010_00001_010_10000_0100011;
        #1;

        if (write_en != 0 || imm_valid != 1 ||
            mem_write != 1 || mem_read != 0) begin
            $display("[TEST 4] SW ................ FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 4] SW ................ PASS");


        // TEST 5: Unknown Opcode

        instruction = 32'hFFFFFFFF;
        #1;

        if (write_en != 0 || imm_valid != 0 ||
            mem_read != 0 || mem_write != 0 || mem_to_reg != 0) begin
            $display("[TEST 5] Unknown Opcode .... FAIL");
            error_count = error_count + 1;
        end else
            $display("[TEST 5] Unknown Opcode .... PASS");


        // Final Summary


        if (error_count == 0)
            $display("ALL TESTS PASSED ");
        else
            $display("TOTAL FAILURES: %0d ", error_count);


        $finish;
    end

endmodule
