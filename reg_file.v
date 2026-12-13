module reg_file(
    input [4:0] rd_adr1_dec, 
    input [4:0] rd_adr2_dec, 
    input wr_en_control, 
    input [4:0] wr_adr_dec, 
    input [31:0] result_data_mux, 
    input clk, 
    output [31:0] rd_data1_regfile, 
    output [31:0] rd_data2_regfile
    );
    
reg [31:0] registers [0:31];
assign rd_data1_regfile=registers[rd_adr1_dec];
assign rd_data2_regfile=registers[rd_adr2_dec];
always @(posedge clk) begin
if (wr_en_control) registers[wr_adr_dec]<=result_data_mux;
end
initial begin
registers[0]=32'b0;
registers[1]=32'd20;
registers[2]=32'd8;
registers[10]=32'd90;
registers[8]=32'd2;
end
endmodule