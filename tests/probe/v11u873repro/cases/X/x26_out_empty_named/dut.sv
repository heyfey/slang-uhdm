module m (output .p(r[3:0]));
logic [7:0] r;
endmodule
module top;
  m u (.p());
endmodule
