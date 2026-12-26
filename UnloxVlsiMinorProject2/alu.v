`timescale 1ns / 1ps
module alu(output[3:0] result, output carry, output zero, input[3:0] A, input[3:0] B, input[2:0] opcode);

reg [3:0]res, c, z;
always@(*)
begin
z = 1'b0;
case (opcode)
3'b000: res=A+B;c=(A+B)>15?1:0;
3'b001: res=A-B;c=(A-B)<0?1:0;
3'b010: res=A&B;
3'b011: res=A|B;
3'b100: res=A^B;
3'b101: res=~A;
3'b110: res=A<<1;
3'b111: res=A>>1; 
endcase
if(result==4'b0000)
begin
z=1'b1;
end
end
assign result=res;
assign carry=c;
assign zero=z;
endmodule
