module control_unit(
  input [2:0] type_dec, 
  input [3:0] opcode_dec, 
  output reg [3:0] alu_op_control,
  output reg branch_control, 
  output reg wr_en_control, 
  output reg mem_reg_control, 
  output reg mem_rd_control, 
  output reg mem_wr_control, 
  output reg immediate_sel,
  output reg jump_control,
  output reg jump_store_control,
  output reg jump_reg_control
);

always @(*) begin
case(type_dec)
    3'b000:begin                           //R-type
      alu_op_control=opcode_dec;
      branch_control=1'b0;
      wr_en_control=1'b1;
      mem_reg_control=1'b0;
      mem_rd_control=1'b0;
      mem_wr_control=1'b0;
      immediate_sel=1'b0;
      jump_control=1'b0;
      jump_store_control=1'b0;
      jump_reg_control=1'b0;
    end
    3'b001:begin                           //I-type
    if (opcode_dec==4'b0111) begin        //load
      alu_op_control=4'b0000;
      branch_control=1'b0;
      wr_en_control=1'b1;
      mem_reg_control=1'b1;
      mem_rd_control=1'b1;
      mem_wr_control=1'b0;
      immediate_sel=1'b1;
      jump_control=1'b0;
      jump_store_control=1'b0;
      jump_reg_control=1'b0;
    end
    else begin                            //other I-type
      alu_op_control=opcode_dec;
      branch_control=1'b0;
      wr_en_control=1'b1;
      mem_reg_control=1'b0;
      mem_rd_control=1'b0;
      mem_wr_control=1'b0;
      immediate_sel=1'b1; 
      jump_control=1'b0;  
      jump_store_control=1'b0;
      jump_reg_control=1'b0;  
    end
    end
      3'b010: begin                        //S-type
      alu_op_control=4'b0000;
      branch_control=1'b0;
      wr_en_control=1'b0;
      mem_reg_control=1'b0;
      mem_rd_control=1'b0;
      mem_wr_control=1'b1;
      immediate_sel=1'b1;
      jump_control=1'b0;
      jump_store_control=1'b0;
      jump_reg_control=1'b0;
    end
    3'b011: begin                          //B-type
      alu_op_control=4'b0001;
      branch_control=1'b1;
      wr_en_control=1'b0;
      mem_reg_control=1'b0;
      mem_rd_control=1'b0;
      mem_wr_control=1'b0;
      immediate_sel=1'b1;
      jump_control=1'b0;
      jump_store_control=1'b0;
      jump_reg_control=1'b0;
    end
    3'b100: begin                          //J-type
      alu_op_control=opcode_dec;
      branch_control=1'b1;
      mem_reg_control=1'b0;
      mem_rd_control=1'b0;
      mem_wr_control=1'b0;
      immediate_sel=1'b1;
      jump_control=1'b1;
      case(opcode_dec)
        4'b0000: begin
          wr_en_control=1'b0;
          jump_store_control=1'b0;
          jump_reg_control=1'b0;
        end
        4'b0001: begin
          wr_en_control=1'b1;
          jump_store_control=1'b1;
          jump_reg_control=1'b0;
        end
        4'b0010: begin
          wr_en_control=1'b0;
          jump_store_control=1'b0;
          jump_reg_control=1'b1;
        end
        4'b0011: begin
          wr_en_control=1'b1;
          jump_store_control=1'b1;
          jump_reg_control=1'b1;
        end 
      endcase
      end
    default: begin
      alu_op_control=4'dx;
      branch_control=1'dx;
      wr_en_control=1'dx;
      mem_reg_control=1'dx;
      mem_rd_control=1'dx;
      mem_wr_control=1'dx;
      immediate_sel=1'bx;
      jump_control=1'bx;
      jump_store_control=1'bx;
      jump_reg_control=1'bx;
    end
  endcase
  end
endmodule
