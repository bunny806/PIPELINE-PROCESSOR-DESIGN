module pipeline_processor (
    input  wire        clk,
    input  wire        reset,
    output wire [15:0] if_instr_out,
    output wire [15:0] id_instr_out,
    output wire [15:0] ex_instr_out,
    output wire [15:0] wb_instr_out,
    output wire [7:0]  reg0_out,
    output wire [7:0]  reg1_out,
    output wire [7:0]  reg2_out,
    output wire [7:0]  reg3_out,
    output wire [7:0]  reg4_out,
    output reg  [31:0] cycle_count
);

    localparam OPCODE_NOP  = 4'h0;
    localparam OPCODE_ADD  = 4'h1;
    localparam OPCODE_SUB  = 4'h2;
    localparam OPCODE_LOAD = 4'h3;

    reg [15:0] instr_mem [0:15];
    reg [7:0]  data_mem  [0:15];
    reg [7:0]  reg_file  [0:15];

    reg [3:0] pc;

    reg        if_id_valid;
    reg [15:0] if_id_instr;

    reg        id_ex_valid;
    reg [15:0] id_ex_instr;
    reg [3:0]  id_ex_opcode;
    reg [3:0]  id_ex_rd;
    reg [7:0]  id_ex_op_a;
    reg [7:0]  id_ex_op_b;
    reg [3:0]  id_ex_addr;

    reg        ex_wb_valid;
    reg [15:0] ex_wb_instr;
    reg [3:0]  ex_wb_opcode;
    reg [3:0]  ex_wb_rd;
    reg [7:0]  ex_wb_result;

    integer i;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc          <= 4'd0;
            cycle_count <= 32'd0;

            if_id_valid <= 1'b0;
            if_id_instr <= 16'h0000;

            id_ex_valid  <= 1'b0;
            id_ex_instr  <= 16'h0000;
            id_ex_opcode <= OPCODE_NOP;
            id_ex_rd     <= 4'd0;
            id_ex_op_a   <= 8'd0;
            id_ex_op_b   <= 8'd0;
            id_ex_addr   <= 4'd0;

            ex_wb_valid  <= 1'b0;
            ex_wb_instr  <= 16'h0000;
            ex_wb_opcode <= OPCODE_NOP;
            ex_wb_rd     <= 4'd0;
            ex_wb_result <= 8'd0;

            for (i = 0; i < 16; i = i + 1) begin
                reg_file[i] <= 8'd0;
            end
        end else begin
            cycle_count <= cycle_count + 32'd1;

            // WB stage
            if (ex_wb_valid) begin
                case (ex_wb_opcode)
                    OPCODE_ADD,
                    OPCODE_SUB,
                    OPCODE_LOAD: reg_file[ex_wb_rd] <= ex_wb_result;
                    default: reg_file[ex_wb_rd] <= reg_file[ex_wb_rd];
                endcase
            end

            // EX stage
            ex_wb_valid  <= id_ex_valid;
            ex_wb_instr  <= id_ex_instr;
            ex_wb_opcode <= id_ex_opcode;
            ex_wb_rd     <= id_ex_rd;
            case (id_ex_opcode)
                OPCODE_ADD:  ex_wb_result <= id_ex_op_a + id_ex_op_b;
                OPCODE_SUB:  ex_wb_result <= id_ex_op_a - id_ex_op_b;
                OPCODE_LOAD: ex_wb_result <= data_mem[id_ex_addr];
                default:     ex_wb_result <= 8'd0;
            endcase

            // ID stage
            id_ex_valid  <= if_id_valid;
            id_ex_instr  <= if_id_instr;
            id_ex_opcode <= if_id_instr[15:12];
            id_ex_rd     <= if_id_instr[11:8];
            id_ex_op_a   <= reg_file[if_id_instr[7:4]];
            id_ex_op_b   <= reg_file[if_id_instr[3:0]];
            id_ex_addr   <= if_id_instr[3:0];

            // IF stage
            if_id_valid <= 1'b1;
            if_id_instr <= instr_mem[pc];
            pc          <= pc + 4'd1;
        end
    end

    assign if_instr_out = if_id_instr;
    assign id_instr_out = id_ex_instr;
    assign ex_instr_out = ex_wb_instr;
    assign wb_instr_out = ex_wb_valid ? ex_wb_instr : 16'h0000;

    assign reg0_out = reg_file[0];
    assign reg1_out = reg_file[1];
    assign reg2_out = reg_file[2];
    assign reg3_out = reg_file[3];
    assign reg4_out = reg_file[4];

endmodule
