module id_ex_reg(
    input clk,
    input rst,
    input [31:0] rd_data1_regfile_in,
    input [31:0] rd_data2_regfile_in,
    input [31:0] immediate_ext_in,
    input [4:0] wr_adr_dec_in,
    input [31:0] pc_in,
    input [31:0] pc4_in,
    input immediate_sel_in,
    input [3:0] alu_op_control_in,
    input mem_rd_control_in,
    input mem_reg_control_in,
    input mem_wr_control_in,
    input jump_control_in,
    input jump_reg_control_in,
    input jump_store_control_in,
    input branch_control_in,
    input wr_en_control_in,
    output reg [31:0] rd_data1_regfile_out,
    output reg [31:0] rd_data2_regfile_out,
    output reg [31:0] immediate_ext_out,
    output reg [4:0] wr_adr_dec_out,
    output reg [31:0] pc_out,
    output reg [31:0] pc4_out,
    output reg immediate_sel_out,
    output reg [3:0] alu_op_control_out,
    output reg mem_rd_control_out,
    output reg mem_reg_control_out,
    output reg mem_wr_control_out,
    output reg jump_control_out,
    output reg jump_reg_control_out,
    output reg jump_store_control_out,
    output reg branch_control_out,
    output reg wr_en_control_out
);

always @(posedge clk) begin
    if (rst) begin
    rd_data1_regfile_out <= 32'b0;
    rd_data2_regfile_out <= 32'b0;
    immediate_ext_out <= 32'b0;
    wr_adr_dec_out <= 5'b0;
    pc_out <= 32'b0;
    pc4_out <= 32'b0;
    immediate_sel_out <= 1'b0;
    alu_op_control_out <= 4'b0;
    mem_rd_control_out <= 1'b0;
    mem_reg_control_out <= 1'b0;
    mem_wr_control_out <= 1'b0;
    jump_control_out <= 1'b0;
    jump_reg_control_out <= 1'b0;
    jump_store_control_out <= 1'b0;
    branch_control_out <= 1'b0;
    wr_en_control_out <= 1'd0;
    end
    else begin
    rd_data1_regfile_out <= rd_data1_regfile_in;
    rd_data2_regfile_out <= rd_data2_regfile_in;
    immediate_ext_out <= immediate_ext_in;
    wr_adr_dec_out <= wr_adr_dec_in;
    pc_out <= pc_in;
    pc4_out <= pc4_in;
    immediate_sel_out <= immediate_sel_in;
    alu_op_control_out <= alu_op_control_in;
    mem_rd_control_out <= mem_rd_control_in;
    mem_reg_control_out <= mem_reg_control_in;
    mem_wr_control_out <= mem_wr_control_in;
    jump_control_out <= jump_control_in;
    jump_reg_control_out <= jump_reg_control_in;
    jump_store_control_out <= jump_store_control_in;
    branch_control_out <= branch_control_in;
    wr_en_control_out <= wr_en_control_in;
    end
end
endmodule