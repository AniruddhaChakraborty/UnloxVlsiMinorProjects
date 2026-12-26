`timescale 1ns / 1ps
module alu(output result[3:0], carry, zero, input A[3:0], B[3:0], opcode[2:0]);
zero = 1'b0;
always(*)
begin
case (opcode)
3'b 000: result=A+B;
						carry=(A+B)>15?1:0;
3'b 001: result=A-B;
						carry=(A-B)<0?1:0;
3'b 010: result=A&B;
3'b 011: result=A|B;
3'b 100: result=A^B;
3'b 101: result=~A;
3'b 110: result=<<A;
3'b 111: result=>>A; 
end
if(result==4'b0000)
begin
zero=1'b1;
end
end module
