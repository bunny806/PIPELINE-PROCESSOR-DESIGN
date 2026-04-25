module tb_pipeline_processor;

    reg clk;
    reg reset;

    wire [15:0] if_instr_out;
    wire [15:0] id_instr_out;
    wire [15:0] ex_instr_out;
    wire [15:0] wb_instr_out;

    wire [7:0] reg0_out;
    wire [7:0] reg1_out;
    wire [7:0] reg2_out;
    wire [7:0] reg3_out;
    wire [7:0] reg4_out;

    wire [31:0] cycle_count;

    pipeline_processor uut (
        .clk(clk),
        .reset(reset),
        .if_instr_out(if_instr_out),
        .id_instr_out(id_instr_out),
        .ex_instr_out(ex_instr_out),
        .wb_instr_out(wb_instr_out),
        .reg0_out(reg0_out),
        .reg1_out(reg1_out),
        .reg2_out(reg2_out),
        .reg3_out(reg3_out),
        .reg4_out(reg4_out),
        .cycle_count(cycle_count)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1'b1;

        // Clear instruction and data memories before starting.
        uut.instr_mem[0]  = 16'h0000;
        uut.instr_mem[1]  = 16'h0000;
        uut.instr_mem[2]  = 16'h0000;
        uut.instr_mem[3]  = 16'h0000;
        uut.instr_mem[4]  = 16'h0000;
        uut.instr_mem[5]  = 16'h0000;
        uut.instr_mem[6]  = 16'h0000;
        uut.instr_mem[7]  = 16'h0000;
        uut.instr_mem[8]  = 16'h0000;
        uut.instr_mem[9]  = 16'h0000;
        uut.instr_mem[10] = 16'h0000;
        uut.instr_mem[11] = 16'h0000;
        uut.instr_mem[12] = 16'h0000;
        uut.instr_mem[13] = 16'h0000;
        uut.instr_mem[14] = 16'h0000;
        uut.instr_mem[15] = 16'h0000;

        uut.data_mem[0]  = 8'h0f;
        uut.data_mem[1]  = 8'h03;
        uut.data_mem[2]  = 8'h00;
        uut.data_mem[3]  = 8'h00;
        uut.data_mem[4]  = 8'h00;
        uut.data_mem[5]  = 8'h00;
        uut.data_mem[6]  = 8'h00;
        uut.data_mem[7]  = 8'h00;
        uut.data_mem[8]  = 8'h00;
        uut.data_mem[9]  = 8'h00;
        uut.data_mem[10] = 8'h00;
        uut.data_mem[11] = 8'h00;
        uut.data_mem[12] = 8'h00;
        uut.data_mem[13] = 8'h00;
        uut.data_mem[14] = 8'h00;
        uut.data_mem[15] = 8'h00;

        // Program:
        // 3100 -> LOAD R1, [0]
        // 3201 -> LOAD R2, [1]
        // 0000 -> NOP
        // 0000 -> NOP
        // 1312 -> ADD  R3, R1, R2
        // 2412 -> SUB  R4, R1, R2
        uut.instr_mem[0] = 16'h3100;
        uut.instr_mem[1] = 16'h3201;
        uut.instr_mem[2] = 16'h0000;
        uut.instr_mem[3] = 16'h0000;
        uut.instr_mem[4] = 16'h1312;
        uut.instr_mem[5] = 16'h2412;

        #12;
        reset = 1'b0;

        #140;

        $display("Final Register Values: R1=%h R2=%h R3=%h R4=%h",
                 reg1_out, reg2_out, reg3_out, reg4_out);

        if (reg1_out == 8'h0f &&
            reg2_out == 8'h03 &&
            reg3_out == 8'h12 &&
            reg4_out == 8'h0c) begin
            $display("TEST PASSED");
        end else begin
            $display("TEST FAILED");
        end

        $finish;
    end

    initial begin
        $monitor("T=%0t | CYCLE=%0d | IF=%h ID=%h EX=%h WB=%h | R1=%h R2=%h R3=%h R4=%h",
                 $time, cycle_count, if_instr_out, id_instr_out, ex_instr_out, wb_instr_out,
                 reg1_out, reg2_out, reg3_out, reg4_out);
    end

endmodule
