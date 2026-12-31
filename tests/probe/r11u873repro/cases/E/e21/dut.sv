module m (output .p(r[3:0]));
logic [7:0] r;
initial r = 8'h5a;
always @(r) r[7] = 1'b0;
endmodule
