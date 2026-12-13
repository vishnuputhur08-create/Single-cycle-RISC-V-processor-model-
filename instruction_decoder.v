module instruction_decoder(
  input [31:0] instruction, 
  output [2:0] type_dec, 
  output reg [4:0] rd_adr1_dec, 
  output reg [4:0] rd_adr2_dec, 
  output reg [4:0] wr_adr_dec, 
  output reg [14:0] immediate_dec, 
  output reg [3:0] opcode_dec
);

assign type_dec=instruction[31:29];
always @(*) begin
  opcode_dec=4'b0;
  rd_adr1_dec=5'd0;
  rd_adr2_dec=5'd0;
  immediate_dec=5'd0;
  wr_adr_dec=5'd0;
case (instruction[31:29])
    3'b000: begin                                //R-type
        opcode_dec = instruction[28:25];
        rd_adr1_dec = instruction[14:10];       //Input register 1
        rd_adr2_dec = instruction[19:15];       //Input register 2
        wr_adr_dec = instruction[24:20];        //Destination register
      end
    3'b001: begin                                //I-type
        opcode_dec = instruction[28:25];
        immediate_dec = instruction[14:0];      //Offset
        rd_adr1_dec = instruction[19:15];       //Base register(load) and Input register 1
        wr_adr_dec = instruction[24:20];        //Write address to regfile
      end
    3'b010: begin                                //S-type
        opcode_dec = instruction[28:25];
        rd_adr2_dec = instruction[24:20];       //Base register(store)
        rd_adr1_dec = instruction[19:15];       //Register to be read
        immediate_dec = instruction[14:0];
      end
    3'b011: begin                                //B_type
        opcode_dec = instruction[28:25];
        rd_adr1_dec = instruction[24:20];       //Input 1
        rd_adr2_dec = instruction[19:15];       //input 2
        immediate_dec = instruction[14:0];      //Branch to
      end
    3'b100 :begin                               //J-type
        opcode_dec = instruction[28:25];
        wr_adr_dec = instruction[19:15];        //to store pc+4 in regfile
        rd_adr2_dec = instruction[24:20];       //Jump to(stored in register)
        immediate_dec = instruction[14:0];      //Jump to(stored as immediate)       
    end
endcase
end 
endmodule
