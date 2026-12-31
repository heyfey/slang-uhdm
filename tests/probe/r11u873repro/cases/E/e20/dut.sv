module m (input .p(w[3:0]));
wire [7:0] w;
wire y;
wire z = w[2];
assign y = w[1];
endmodule
