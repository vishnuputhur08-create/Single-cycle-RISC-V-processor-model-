module program_counter(
    input clk, 
    input rst, 
    input [31:0] next_pc_mux, 
    output reg [31:0] pc
);

always @(posedge clk) begin
if(rst) pc<=32'd0;
else pc <= next_pc_mux;
end
endmodule