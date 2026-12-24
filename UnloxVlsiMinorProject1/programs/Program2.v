`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 13:15:09
// Design Name: 
// Module Name: Program2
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


module Program2(
output out,input a,input b
    );
    integer x;
    integer y;
    integer o;
    initial
    begin
    x=5;
    y=7;
    o=x+y;
    $display("x= %0d | y=%0d | o= %0d", x, y, o);
    end
endmodule
