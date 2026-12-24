`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 14:26:46
// Design Name: 
// Module Name: Program4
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


module Program4();
reg a,b;
wire out;
integer i;
time t;
assign out=a^b;
initial 
begin
for(i=0;i<4;i=i+1)
begin
{a,b}=i;
#10
t=$time;
$display("time:%t | a:%b | b:%b | out:%b",t, a,b,out);
end
end
endmodule
