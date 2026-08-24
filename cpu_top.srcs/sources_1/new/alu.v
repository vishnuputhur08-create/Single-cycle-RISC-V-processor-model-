//ALU for single-cycle RISC-V processor
module alu(input [31:0] rd_data1_regfile, input [31:0] rd_data2_mux, input [3:0] alu_op_control, 
output reg [31:0] result_alu, output zero_alu);
always @(*) begin
case (alu_op_control)
    4'b0000: result_alu = rd_data1_regfile + rd_data2_mux;                                    //add
    4'b0001: result_alu = rd_data1_regfile - rd_data2_mux;                                    //sub
    4'b0010: result_alu = rd_data1_regfile & rd_data2_mux;                                    //and
    4'b0011: result_alu = rd_data1_regfile | rd_data2_mux;                                    //or
    4'b0100: result_alu = rd_data1_regfile ^ rd_data2_mux;                                    //xor
    4'b0101: result_alu = ($signed(rd_data1_regfile)<$signed(rd_data2_mux))?32'b1:32'b0;      //slt
    4'b1001: result_alu = ~(rd_data1_regfile | rd_data2_mux);                                 //nor
    4'b1010: result_alu = rd_data1_regfile << rd_data2_mux;                                   //sll
    4'b1011: result_alu = rd_data1_regfile >> rd_data2_mux;                                   //slr
    default: result_alu = 32'bx;
endcase
end
assign zero_alu=($signed(rd_data1_regfile)-$signed(rd_data2_mux)==32'd0);
endmodule