`timescale 1ns / 1ps

module alu_TB();
reg[3:0] A,B;
reg[2:0] opcode;
wire[3:0] result;
wire carry,zero;
integer i;
alu inst(.result(result),.carry(carry),.zero(zero),.A(A),.B(B),.opcode(opcode));
initial 
begin
A=4'b1010;
B=4'b1100;
for(i=0;i<8;i=i+1)
begin
opcode=i;
#10
$display("A:%0d | B:%0d | opcode:%0d | result:%0d | carry:%b | zero:%b",A,B,opcode,result,carry,zero);
end
end
initial
begin
	$dumpfile("dump.vcd");
	$dumpvars(1);
	#100 $finish;
end
endmodule