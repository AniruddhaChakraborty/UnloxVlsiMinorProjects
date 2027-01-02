module Decode5To32();
reg[4:0] in;
reg en;
wire[31:0] out;
integer i;
Decoder5to32 dut(in,en,out);
initial
begin
en=1;
for(i=0;i<32;i=i+1)
begin
in=i;
#10
$display("in=%b | out=%b", in, out);
end
end
endmodule