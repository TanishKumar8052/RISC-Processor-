`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2024 13:02:15
// Design Name: 
// Module Name: instruct_reg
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

`include "C:\Stuff\SEM5\CO\EE326_RISC\EE326_RISC.srcs\sources_1\new\params.v"

// Verilog code for Instruction Memory
module Instruction_Memory(
 input[15:0] pc,
 output[15:0] instruction
);

 reg [`col - 1:0] memory [`row_i - 1:0];
 wire [3 : 0] rom_addr = pc[4 : 1];
 integer i;
// initial
// begin
////  $readmemb("test_prog.prog", memory,0,14);
//$readmemb("C:/Stuff/SEM5/CO/EE326_RISC/EE326_RISC.srcs/sources_1/new/test_prog.prog", memory, 0, 14);
//  $display(memory);
// end
initial begin
        // Manually loading instructions into memory
//        memory[0] = 16'b0000_0100_0000_0000; // load R0 <- Mem(R2 + 0)
//        memory[1] = 16'b0000_0100_0100_0001; // load R1 <- Mem(R2 + 1)
//        memory[2] = 16'b0010_0000_0101_0000; // Add R2 <- R0 + R1
//        memory[3] = 16'b0001_0010_1000_0000; // Store Mem(R1 + 0) <- R2
//        memory[4] = 16'b0011_0000_0101_0000; // sub R2 <- R0 - R1
//        memory[5] = 16'b0100_0000_0101_0000; // invert R2 <- !R0
//        memory[6] = 16'b1111_0000_0000_0000; // HALT
//        memory[7] = 16'b0101_0000_0101_0000; // logical shift left R2 <- R0 << R1
//        memory[8] = 16'b0110_0000_0101_0000; // logical shift right R2 <- R0 >> R1
//        memory[9] = 16'b0111_0000_0101_0000; // AND R2 <- R0 AND R1
//        memory[10] = 16'b1000_0000_0101_0000; // OR R2 <- R0 OR R1
//        memory[11] = 16'b1001_0000_0101_0000; // SLT R2 <- 1 if R0 < R1
//        memory[12] = 16'b0010_0000_0000_0000; // Add R0 <- R0 + R0
//        memory[13] = 16'b1011_0000_0100_0001; // BEQ branch to jump if R0 = R1, PCnew = PC + 2 + offset << 1 (offset = 1)
//        memory[14] = 16'b1100_0000_0100_0000; // BNE branch to jump if R0 != R1, PCnew = PC + 2 + offset << 1 (offset = 0)
//        memory[15] = 16'b1101_0000_0000_0000; // J jump to the beginning address (optional)
            
//        memory[0] = 16'b0000_0100_0000_0000; // load R0 <- Mem(R2 + 0)
//        memory[1] = 16'b0000_0100_0100_0001; // load R1 <- Mem(R2 + 1)
//        memory[2] = 16'b0010_0000_0101_0000; // Add R2 <- R0 + R1
//        memory[3] = 16'b0001_0010_1000_0000; // Store Mem(R1 + 0) <- R2
//        memory[4] = 16'b0011_0000_0101_0000; // sub R2 <- R0 - R1
//        memory[5] = 16'b0100_0000_0101_0000; // invert R2 <- !R0
//        memory[6] = 16'b0101_0000_0101_0000; // logical shift left R2 <- R0 << R1
//        memory[7] = 16'b0110_0000_0101_0000; // logical shift right R2 <- R0 >> R1
//        memory[8] = 16'b0111_0000_0101_0000; // AND R2 <- R0 AND R1
//        memory[9] = 16'b1000_0000_0101_0000; // OR R2 <- R0 OR R1
//        memory[10] = 16'b1001_0000_0101_0000; // SLT R2 <- 1 if R0 < R1
//        memory[11] = 16'b0010_0000_0000_0000; // Add R0 <- R0 + R0
//        memory[12] = 16'b1011_0000_0100_0001; // BEQ branch to jump if R0 = R1, PCnew = PC + 2 + offset << 1 (offset = 1)
//        memory[13] = 16'b1100_0000_0100_0000; // BNE branch to jump if R0 != R1, PCnew = PC + 2 + offset << 1 (offset = 0)
//        memory[14] = 16'b1101_0000_0000_0000; // J jump to the beginning address (optional)
        
        memory[0]  = 16'b0000_0100_0000_0000; // Load R0 <- Mem(R2 + 0)
        memory[1]  = 16'b0000_0100_0100_0001; // Load R1 <- Mem(R2 + 1)
        memory[2]  = 16'b0010_0000_0101_0000; // Add R2 <- R0 + R1
        memory[3]  = 16'b0001_0010_1000_0000; // Store Mem(R1 + 0) <- R2
        memory[4]  = 16'b0011_0000_0101_0000; // Sub R2 <- R0 - R1
        memory[5]  = 16'b0100_0000_0101_0000; // Invert R2 <- !R0
        memory[6]  = 16'b0101_0000_0101_0000; // Logical shift left R2 <- R0 << R1
        memory[7]  = 16'b0110_0000_0101_0000; // Logical shift right R2 <- R0 >> R1
        memory[8]  = 16'b0111_0000_0101_0000; // AND R2 <- R0 AND R1
        memory[9]  = 16'b1000_0000_0101_0000; // OR R2 <- R0 OR R1
        memory[10] = 16'b1001_0000_0101_0000; // SLT R2 <- 1 if R0 < R1
        memory[11] = 16'b1011_0000_0100_0001; // BEQ branch if R0 = R1, PCnew = PC + 2 + (offset = 1) << 1
        memory[12] = 16'b1100_0000_0100_0000; // BNE branch if R0 != R1, PCnew = PC + 2 + (offset = 0) << 1
        memory[13] = 16'b1101_0000_0000_0000; // J jump to address 0
        memory[14] = 16'b1111_0000_0000_0000; // Halt program
        memory[15] = 16'b0000_0010_0000_0010; // Load R2 <- Mem(R1 + 2)

        
    end
 assign instruction =  memory[rom_addr]; 

endmodule
