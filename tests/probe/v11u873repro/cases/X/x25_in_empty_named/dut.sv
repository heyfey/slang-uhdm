module m (input .p(w[3:0]));
wire [7:0] w;
endmodule
module top;
  m u (.p());
endmodule
