`timescale 1ns / 1ps
module alu(output[3:0] reg result, output reg carry, output reg zero, input[3:0] A, input[3:0] B, input[2:0] opcode);
always@(*)
begin
zero = 1'b0;
case (opcode)
3'b000: begin
							result=A+B;
							carry=(A+B)>15?1:0;
					end
3'b001: begin
							result=A-B;
							carry=(A-B)<0?1:0;
					end
3'b010: result=A&B;
3'b011: result=A|B;
3'b100: result=A^B;
3'b101: result=~A;
3'b110: result=A<<1;
3'b111: result=A>>1; 
endcase
zero=(result==4'b0000);
end
endmodule
