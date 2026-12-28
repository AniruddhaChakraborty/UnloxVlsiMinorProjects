
module demux_TB();
reg[2:0] sel;
reg en;
reg din;
wire[7:0] y;
integer i,j;
demux_behav inst(.y(y),.din(din),.en(en),.sel(sel));
#demux_dataflow inst(.y(y),.din(din),.en(en),.sel(sel));
initial
begin
en=1'b1;
for(i=0;i<8;i=i+1)
begin
sel=i;
for(j=0;j<2;j++)
begin
din=j;
#10
$display("en:%b | din:%b | sel:%0d | y:%0d",en,din,sel,y);
end
end
end
endmodule
