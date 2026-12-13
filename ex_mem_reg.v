module ex_mem_reg(
    input clk,
    input rst,
    input [31:0] pc4_in,
    input [4:0] wr_adr_dec_in,
    input [31:0] result_alu_in,
    input mem_rd_control_in,
    input mem_reg_control_in,
    input mem_wr_control_in,
    input jump_store_control_in,
    input [31:0] rd_data2_regfile_in,
    input wr_en_control_in,
    output reg [31:0] pc4_out,
    output reg [4:0] wr_adr_dec_out,
    output reg [31:0] result_alu_out,
    output reg mem_rd_control_out,
    output reg mem_reg_control_out,
    output reg mem_wr_control_out,
    output reg jump_store_control_out,
    output reg [31:0] rd_data2_regfile_out,
    output reg wr_en_control_out
);
always @(posedge clk) begin
    if (rst) begin
        pc4_out <= 32'd0;
        wr_adr_dec_out <= 5'd0;
        result_alu_out <= 32'd0;
        mem_rd_control_out <= 1'd0;
        mem_reg_control_out <= 1'd0;
        mem_wr_control_out <= 1'd0;
        jump_store_control_out <= 1'd0;
        rd_data2_regfile_out <= 32'd0;
        wr_en_control_out <= 1'd0;
    end
    else begin
        pc4_out <= pc4_in;
        wr_adr_dec_out <= wr_adr_dec_in;
        result_alu_out <= result_alu_in;
        mem_rd_control_out <= mem_rd_control_in;
        mem_reg_control_out <= mem_reg_control_in;
        mem_wr_control_out <= mem_wr_control_in;
        jump_store_control_out <= jump_store_control_in;
        rd_data2_regfile_out <= rd_data2_regfile_in;
        wr_en_control_out <= wr_en_control_in;
    end
end
endmodule