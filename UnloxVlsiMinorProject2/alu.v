`timescale 1ns / 1ps
module alu(output reg[3:0] result, output reg carry, output reg zero, input[3:0] A, input[3:0] B, input[2:0] opcode);
reg [4:0] sum;
always@(*)
begin
carry = 1'b0;
zero = 1'b0;
case (opcode)
3'b000: begin sum={1'b0,A}+{1'b0,B}; result=sum[3:0]; carry=sum[4]; end
3'b001: begin result=A-B; carry=A<B?1:0; end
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
