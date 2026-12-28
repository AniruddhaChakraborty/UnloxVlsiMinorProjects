module demux_dataflow(output[7:0] y, input din, input en, input[2:0] sel);
y=7'b0000000;
assign y[sel]=(en==1)?din:y[sel];
endmodule
