`ifndef PARAMETER_H_
`define PARAMETER_H_

// Parameter file
`define col 16 // 16 bits instruction memory, data memory
`define row_i 15 // instruction memory, instructions number, this number can be changed. Adding more instructions to verify your design is a good idea.
`define row_d 8*1024 // The number of data in data memory. We only use 8*1024 data. You can change the value of each data inside test.data file.  
//`define filename "C:\Stuff\SEM5\CO\EE326_RISC\test_prog.o"
`define simulation_time #160
`define HALT_OPCODE 4'b1111 // Define halt instruction opcode

`endif