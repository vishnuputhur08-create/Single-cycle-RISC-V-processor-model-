module cpu_top_tb;
    reg clk; 
    reg rst; 
    wire [31:0] pc; 
    wire [31:0] instruction;
    wire [2:0] type_dec;
    wire [3:0] opcode_dec; 
    wire [4:0] rd_adr1_dec; 
    wire [4:0] rd_adr2_dec; 
    wire [4:0] wr_adr_dec;
    wire [14:0] immediate_dec;
    wire [31:0] immediate_ext; 
    wire [3:0] alu_op_control;
    wire wr_en_control;
    wire mem_rd_control; 
    wire mem_wr_control;
    wire mem_reg_control;
    wire jump_control;
    wire jump_store_control;
    wire jump_reg_control;
    wire branch_control;
    wire immediate_sel;
    wire zero_alu;
    wire [31:0] result_alu; 
    wire [31:0] rd_data1_regfile;
    wire [31:0] rd_data2_regfile; 
    wire [31:0] rd_data2_mux;
    wire pc_src;
    wire [31:0] load_data_mem; 
    wire [31:0] result_data_mux;
cpu_top uut(
    .clk(clk),
    .rst(rst),
    .pc(pc),
    .instruction(instruction),
    .opcode_dec(opcode_dec),
    .type_dec(type_dec),
    .wr_en_control(wr_en_control),
    .alu_op_control(alu_op_control),
    .result_alu(result_alu),
    .rd_data1_regfile(rd_data1_regfile),
    .rd_data2_regfile(rd_data2_regfile),
    .rd_data2_mux(rd_data2_mux),
    .rd_adr1_dec(rd_adr1_dec),
    .rd_adr2_dec(rd_adr2_dec),
    .wr_adr_dec(wr_adr_dec),
    .immediate_dec(immediate_dec),
    .immediate_ext(immediate_ext),
    .immediate_sel(immediate_sel),
    .branch_control(branch_control),
    .zero_alu(zero_alu),
    .jump_control(jump_control),
    .jump_store_control(jump_store_control),
    .jump_reg_control(jump_reg_control),
    .pc_src(pc_src),
    .load_data_mem(load_data_mem),
    .mem_rd_control(mem_rd_control),
    .mem_wr_control(mem_wr_control),
    .mem_reg_control(mem_reg_control),
    .result_data_mux(result_data_mux));
always #5 clk=~clk;
initial begin
clk=0;
rst=1;
#20;
rst=0;
#1000;
end
endmodule