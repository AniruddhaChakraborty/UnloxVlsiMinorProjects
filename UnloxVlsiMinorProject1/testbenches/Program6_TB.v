`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 12:01:42
// Design Name: 
// Module Name: Program6_TB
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


module Program6_TB();
reg a,b,c;
wire out;
integer i;
Program6 inst(.out(out),.a(a),.b(b),.c(c));
initial 
begin
for(i=0;i<8;i=i+1)
begin
{a,b,c}=i;
#10
$display("a:%b | b:%b | c:%b | out:%b",a,b,c,out);
end
end
initial
begin
	$dumpfile("dump.vcd");
	$dumpvars(1);
	#100 $finish;
end
endmodule