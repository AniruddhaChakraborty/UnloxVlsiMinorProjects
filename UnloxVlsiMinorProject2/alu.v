`timescale 1ns / 1ps
module alu(output result[3:0], output carry, output zero, input A[3:0], input B[3:0], input opcode[2:0]);
always@(*)
begin
zero = 1'b0;
case (opcode)
3'b000: result=A+B;carry=(A+B)>15?1:0;
3'b001: result=A-B;carry=(A-B)<0?1:0;
3'b010: result=A&B;
3'b011: result=A|B;
3'b100: result=A^B;
3'b101: result=~A;
3'b110: result=A<<1;
3'b111: result=A>>1; 
end
if(result==4'b0000)
begin
zero=1'b1;
end
end module
