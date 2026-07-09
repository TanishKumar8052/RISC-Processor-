`timescale 1ns / 1ps
`include "params.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.11.2024 18:32:20
// Design Name: 
// Module Name: data_mem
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


module data_mem(
 input clk,
 // address input, shared by read and write port
 input [15:0]   mem_access_addr,
 
 // write port
 input [15:0]   mem_write_data,
 input     mem_write_en,
 input mem_read,
 // read port
 output [15:0]   mem_read_data
    );
    
    
reg [`col - 1:0] memory [`row_d - 1:0];
integer i;
wire [2:0] ram_addr=mem_access_addr[2:0];
initial begin
    // Initialize all memory locations to zero
    for (i = 0; i < (8*1024)-1; i = i + 1) begin
        memory[i] = 16'd0; // Default initialization
    end

    // Preload specific memory addresses
    memory[0] = 16'b0000_0000_0000_0001;  // Store 23 at address 0
    memory[1] = 16'd2;  // Store 56 at address 1
    memory[2] = 16'd3;  // Store 56 at address 1
    memory[3] = 16'd4;  // Store 56 at address 1
    memory[4] = 16'd5;  // Store 56 at address 1
    memory[10] = 16'd10; // Example: Store 100 at address 10
end

 always @(posedge clk) begin
  if (mem_write_en)
   memory[ram_addr] <= mem_write_data;
 end
 assign mem_read_data = (mem_read==1'b1) ? memory[ram_addr]: 16'd0; 

endmodule
