`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 12:16:03
// Design Name: 
// Module Name: Program1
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


module Program1(
output out,input a,input b
    );
    reg [3:0] x;
    reg [3:0] y;
    reg [3:0] o;
    initial
    begin
    x=5;
    y=7;
    o=x+y;
    $display("x= %0d | y=%0d | o= %0d", x, y, o);
    end
endmodule
