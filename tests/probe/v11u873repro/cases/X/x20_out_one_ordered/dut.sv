module m (output .p(r[3:0]));
logic [7:0] r;
endmodule
module top;
  wire [3:0] x;
  m u (x);
endmodule
