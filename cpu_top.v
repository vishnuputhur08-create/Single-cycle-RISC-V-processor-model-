module cpu_top(
    input clk, 
    input rst, 
    output [31:0] pc, 
    output [31:0] instruction,
    output [2:0] type_dec, 
    output [3:0] opcode_dec, 
    output [4:0] rd_adr1_dec, 
    output [4:0] rd_adr2_dec, 
    output [4:0] wr_adr_dec, 
    output [14:0] immediate_dec,
    output [31:0] immediate_ext, 
    output [3:0] alu_op_control,
    output wr_en_control, 
    output mem_rd_control, 
    output mem_wr_control,
    output mem_reg_control,
    output jump_control,
    output jump_store_control,
    output jump_reg_control,
    output branch_control,
    output immediate_sel,
    output zero_alu,  
    output [31:0] result_alu, 
    output [31:0] rd_data1_regfile,
    output [31:0] rd_data2_regfile, 
    output [31:0] rd_data2_mux,   
    output pc_src,  
    output [31:0] load_data_mem, 
    output [31:0] result_data_mux);

wire [31:0] next_pc_mux;
wire [31:0] branch_target;
wire [31:0] pc4;

// if_id
wire [31:0] pc_if_id;
wire [31:0] pc4_if_id;
wire [31:0] instr_if_id;

// id_ex
wire [31:0] pc_id_ex;
wire [31:0] pc4_id_ex;
wire [31:0] rd_data1_regfile_id_ex;
wire [31:0] rd_data2_regfile_id_ex;
wire [31:0] immediate_ext_id_ex;
wire [4:0] wr_adr_dec_id_ex;
wire immediate_sel_id_ex;
wire [3:0] alu_op_control_id_ex;
wire mem_rd_control_id_ex;
wire mem_reg_control_id_ex;
wire mem_wr_control_id_ex;
wire jump_control_id_ex;
wire jump_reg_control_id_ex;
wire jump_store_control_id_ex;
wire branch_control_id_ex;
wire wr_en_control_id_ex;

// ex_mem
wire [31:0] pc4_ex_mem;
wire [31:0] rd_data2_regfile_ex_mem;
wire [4:0] wr_adr_dec_ex_mem;
wire mem_rd_control_ex_mem;
wire mem_reg_control_ex_mem;
wire mem_wr_control_ex_mem;
wire jump_store_control_ex_mem;
wire wr_en_control_ex_mem;
wire [31:0] result_alu_ex_mem;

// mem_wb
wire [31:0] pc4_mem_wb;
wire [31:0] rd_data2_regfile_mem_wb;
wire [4:0] wr_adr_dec_mem_wb;
wire mem_reg_control_mem_wb;
wire jump_store_control_mem_wb;
wire wr_en_control_mem_wb;
wire [31:0] result_alu_mem_wb;
wire [31:0] load_data_mem_mem_wb;

program_counter pc_inst(
    .clk(clk),
    .rst(rst),
    .next_pc_mux(next_pc_mux),
    .pc(pc)
);

instruction_memory instr_inst(
    .pc(pc),
    .instruction(instruction)
);

if_id_reg if_id_inst(
    .clk(clk),
    .rst(rst),
    .pc_in(pc),
    .pc4_in(pc4),
    .instr_in(instruction),
    .pc_out(pc_if_id),
    .pc4_out(pc4_if_id),
    .instr_out(instr_if_id)
);

instruction_decoder instr_dec_inst(
    .instruction(instr_if_id),
    .type_dec(type_dec),
    .rd_adr1_dec(rd_adr1_dec),
    .rd_adr2_dec(rd_adr2_dec),
    .wr_adr_dec(wr_adr_dec),
    .immediate_dec(immediate_dec),
    .opcode_dec(opcode_dec)
);

sign_block sign_block_inst(
    .immediate_dec(immediate_dec),
    .immediate_ext(immediate_ext)
);

reg_file reg_inst(
    .rd_adr1_dec(rd_adr1_dec),
    .rd_adr2_dec(rd_adr2_dec),
    .wr_en_control(wr_en_control_mem_wb),
    .wr_adr_dec(wr_adr_dec_mem_wb),
    .result_data_mux(result_data_mux),
    .clk(clk),
    .rd_data1_regfile(rd_data1_regfile),
    .rd_data2_regfile(rd_data2_regfile)
);

control_unit control_inst(
    .opcode_dec(opcode_dec),
    .type_dec(type_dec),
    .alu_op_control(alu_op_control),
    .branch_control(branch_control),
    .jump_control(jump_control),
    .jump_store_control(jump_store_control),
    .jump_reg_control(jump_reg_control),
    .wr_en_control(wr_en_control),
    .mem_reg_control(mem_reg_control),
    .mem_rd_control(mem_rd_control),
    .mem_wr_control(mem_wr_control),
    .immediate_sel(immediate_sel)
);

id_ex_reg id_ex_inst(
    .clk(clk),
    .rst(rst),
    .rd_data1_regfile_in(rd_data1_regfile),
    .rd_data2_regfile_in(rd_data2_regfile),
    .immediate_ext_in(immediate_ext),
    .wr_adr_dec_in(wr_adr_dec),
    .pc_in(pc_if_id),
    .pc4_in(pc4_if_id),
    .immediate_sel_in(immediate_sel),
    .alu_op_control_in(alu_op_control),
    .mem_rd_control_in(mem_rd_control),
    .mem_reg_control_in(mem_reg_control),
    .mem_wr_control_in(mem_wr_control),
    .jump_control_in(jump_control),
    .jump_reg_control_in(jump_reg_control),
    .jump_store_control_in(jump_store_control),
    .branch_control_in(branch_control),
    .wr_en_control_in(wr_en_control),
    .rd_data1_regfile_out(rd_data1_regfile_id_ex),
    .rd_data2_regfile_out(rd_data2_regfile_id_ex),
    .immediate_ext_out(immediate_ext_id_ex),
    .wr_adr_dec_out(wr_adr_dec_id_ex),
    .pc_out(pc_id_ex),
    .pc4_out(pc4_id_ex),
    .immediate_sel_out(immediate_sel_id_ex),
    .alu_op_control_out(alu_op_control_id_ex),
    .mem_rd_control_out(mem_rd_control_id_ex),
    .mem_reg_control_out(mem_reg_control_id_ex),
    .mem_wr_control_out(mem_wr_control_id_ex),
    .jump_control_out(jump_control_id_ex),
    .jump_reg_control_out(jump_reg_control_id_ex),
    .jump_store_control_out(jump_store_control_id_ex),
    .branch_control_out(branch_control_id_ex),
    .wr_en_control_out(wr_en_control_id_ex)
);

assign rd_data2_mux=(immediate_sel_id_ex)?immediate_ext_id_ex:rd_data2_regfile_id_ex;
assign pc_src=jump_control_id_ex|(branch_control_id_ex & zero_alu);
assign branch_target=pc_id_ex+(immediate_ext_id_ex<<2);
assign pc4=pc+32'd4;
assign next_pc_mux=jump_reg_control_id_ex?((rd_data2_regfile_id_ex<<32'd2)+pc_id_ex):((pc_src)?branch_target:pc4);

alu alu_inst(
    .rd_data1_regfile(rd_data1_regfile_id_ex),
    .rd_data2_mux(rd_data2_mux),
    .alu_op_control(alu_op_control_id_ex),
    .result_alu(result_alu),
    .zero_alu(zero_alu)
);

ex_mem_reg ex_mem_inst(
    .clk(clk),
    .rst(rst),
    .pc4_in(pc4_id_ex),
    .wr_adr_dec_in(wr_adr_dec_id_ex),
    .result_alu_in(result_alu),
    .mem_rd_control_in(mem_rd_control_id_ex),
    .mem_reg_control_in(mem_reg_control_id_ex),
    .mem_wr_control_in(mem_wr_control_id_ex),
    .jump_store_control_in(jump_store_control_id_ex),
    .rd_data2_regfile_in(rd_data2_regfile_id_ex),
    .wr_en_control_in(wr_en_control_id_ex),
    .pc4_out(pc4_ex_mem),
    .wr_adr_dec_out(wr_adr_dec_ex_mem),
    .result_alu_out(result_alu_ex_mem),
    .mem_rd_control_out(mem_rd_control_ex_mem),
    .mem_reg_control_out(mem_reg_control_ex_mem),
    .mem_wr_control_out(mem_wr_control_ex_mem),
    .jump_store_control_out(jump_store_control_ex_mem),
    .rd_data2_regfile_out(rd_data2_regfile_ex_mem),
    .wr_en_control_out(wr_en_control_ex_mem)
);

data_memory data_mem_inst(
    .clk(clk),
    .result_alu(result_alu_ex_mem),
    .mem_rd_control(mem_rd_control_ex_mem),
    .mem_wr_control(mem_wr_control_ex_mem),
    .rd_data2_regfile(rd_data2_regfile_ex_mem),
    .load_data_mem(load_data_mem)
);

mem_wb_reg mem_wb_inst(
    .clk(clk),
    .rst(rst),
    .pc4_in(pc4_ex_mem),
    .result_alu_in(result_alu_ex_mem),
    .wr_adr_dec_in(wr_adr_dec_ex_mem),
    .load_data_mem_in(load_data_mem),
    .mem_reg_control_in(mem_reg_control_ex_mem),
    .jump_store_control_in(jump_store_control_ex_mem),
    .wr_en_control_in(wr_en_control_ex_mem),
    .pc4_out(pc4_mem_wb),
    .result_alu_out(result_alu_mem_wb),
    .wr_adr_dec_out(wr_adr_dec_mem_wb),
    .load_data_mem_out(load_data_mem_mem_wb),
    .mem_reg_control_out(mem_reg_control_mem_wb),
    .jump_store_control_out(jump_store_control_mem_wb),
    .wr_en_control_out(wr_en_control_mem_wb)
);

assign result_data_mux=jump_store_control_mem_wb?(pc4_mem_wb):(mem_reg_control_mem_wb?load_data_mem_mem_wb:result_alu_mem_wb);

endmodule