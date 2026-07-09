`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2024 12:57:07
// Design Name: 
// Module Name: RISC
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////// 
// Verilog code for RISC Processor 

module Risc_16_bit(
 input clk,
 input switch,
 output v1,v2,v3
);
 wire jump,bne,beq,mem_read,mem_write,alu_src,reg_dst,mem_to_reg,reg_write,halt_flag,cl;
 wire[1:0] alu_op;
 wire [3:0] opcode;
 
clk1hz Cclk(.clk(clk),.clk1(cl));
 // Datapath
 Datapath_Unit DU
 (
 .switch(switch),
  .clk(clk),
//  .clk(cl),
  .jump(jump),
  .beq(beq),
  .mem_read(mem_read),
  .mem_write(mem_write),
  .alu_src(alu_src),
  .reg_dst(reg_dst),
  .mem_to_reg(mem_to_reg),
  .reg_write(reg_write),
  .bne(bne),
  .alu_op(alu_op),
  .opcode(opcode),
  .halt_flag(halt_flag)
 );
 // control unit
 Control_Unit control
 (
  .opcode(opcode),
  .reg_dst(reg_dst),
  .mem_to_reg(mem_to_reg),
  .alu_op(alu_op),
  .jump(jump),
  .bne(bne),
  .beq(beq),
  .mem_read(mem_read),
  .mem_write(mem_write),
  .alu_src(alu_src),
  .reg_write(reg_write),
   .halt_flag(halt_flag)
 );
assign switch = v2 ;
assign halt_flag = v1 ;
assign v3 =clk ;

endmodule