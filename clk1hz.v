`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.11.2024 01:51:52
// Design Name: 
// Module Name: clk1hz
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


module clk1hz(
    input clk,
    output reg clk1
    );
 reg  [26:0] tem;

initial begin   
tem <= 0;
clk1<=1;

end
always @(posedge clk)
begin
if (tem == 27'd99_999_999)
begin
    tem<=0;
    clk1<=~clk1;
    end
else
begin
    tem <= tem+1;
end
end

endmodule
