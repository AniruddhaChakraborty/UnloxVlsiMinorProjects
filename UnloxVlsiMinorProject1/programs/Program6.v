`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 14:24:40
// Design Name: 
// Module Name: Program6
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



module Program6(
output out,input a,input b, input c
    );
    assign out = (a&b&c) + (c&a);
    initial
    begin
   $display("a= %0d | b=%0d | c=%0d | out= %0d", a, b, c, out);
   end
endmodule
