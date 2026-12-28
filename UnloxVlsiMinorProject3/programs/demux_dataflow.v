module demux_dataflow(output wire[7:0] y, input din, input en, input[2:0] sel);
assign y=(en==1)?din<<sel:7'b0000000;
endmodule
