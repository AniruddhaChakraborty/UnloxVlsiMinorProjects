`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 14:24:40
// Design Name: 
// Module Name: Program3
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



module Program3(
output out,input a,input b
    );
    wire o;
    assign out = o;
    assign o = a&b;
    initial
    begin
   $display("a= %0d | b=%0d | out= %0d", a, b, out);
   end
endmodule
