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
assign pc_src=jump_control|(branch_control & zero_alu);
assign branch_target=pc+(immediate_ext<<2);
wire [31:0] pc_plus4;
assign pc_plus4=pc+32'd4;
assign next_pc_mux=jump_reg_control?((rd_data2_regfile<<32'd2)+pc):((pc_src)?branch_target:pc_plus4);
assign result_data_mux=jump_store_control?(pc_plus4):(mem_reg_control?load_data_mem:result_alu);
assign rd_data2_mux=(immediate_sel)?immediate_ext:rd_data2_regfile;


reg_file reg_inst(
    .rd_adr1_dec(rd_adr1_dec),
    .rd_adr2_dec(rd_adr2_dec),
    .wr_en_control(wr_en_control),
    .wr_adr_dec(wr_adr_dec),
    .result_data_mux(result_data_mux),.clk(clk),.rd_data1_regfile(rd_data1_regfile),
    .rd_data2_regfile(rd_data2_regfile));

program_counter pc_inst(
    .clk(clk),
    .rst(rst),
    .pc(pc),
    .next_pc_mux(next_pc_mux));

instruction_memory instr_inst(
    .pc(pc),
    .instruction(instruction));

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
    .immediate_sel(immediate_sel));

alu alu_inst(
    .rd_data1_regfile(rd_data1_regfile),
    .rd_data2_mux(rd_data2_mux),
    .alu_op_control(alu_op_control),
    .result_alu(result_alu),
    .zero_alu(zero_alu));

instruction_decoder instr_dec_inst(
    .instruction(instruction),
    .type_dec(type_dec),
    .rd_adr1_dec(rd_adr1_dec),
    .rd_adr2_dec(rd_adr2_dec),
    .opcode_dec(opcode_dec),
    .immediate_dec(immediate_dec),
    .wr_adr_dec(wr_adr_dec));

data_memory data_mem_inst(
    .clk(clk),
    .result_alu(result_alu),
    .mem_rd_control(mem_rd_control),
    .mem_wr_control(mem_wr_control),
    .rd_data2_regfile(rd_data2_regfile),
    .load_data_mem(load_data_mem));

sign_block sign_block_inst(
    .immediate_dec(immediate_dec),
    .immediate_ext(immediate_ext));

endmodule

