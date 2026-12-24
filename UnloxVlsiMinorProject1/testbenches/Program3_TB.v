`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 11:28:18
// Design Name: 
// Module Name: Program3_TB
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


module Program3_TB();
reg a,b;
wire out;
integer i;
Program3 inst(.out(out),.a(a),.b(b));
initial 
begin
for(i=0;i<4;i=i+1)
begin
{a,b}=i;
#10
$display("a:%b | b:%b | out:%b",a,b,out);
end
end
endmodule
