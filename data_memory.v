module data_memory(
    input clk, 
    input [31:0] result_alu, 
    input mem_rd_control, 
    input mem_wr_control,
    input [31:0] rd_data2_regfile, 
    output reg [31:0] load_data_mem
);

reg [31:0] memory [0:31];
always @(posedge clk) begin
    if (mem_wr_control) memory[result_alu] <= rd_data2_regfile;
end
always @(*) begin
    if (mem_rd_control) load_data_mem = memory[result_alu];
    else load_data_mem=32'b0; 
end
initial begin
    memory[28]=32'd100;
end
endmodule
