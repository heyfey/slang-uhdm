package p;
  typedef logic signed [3:0] t_t;
endpackage
import p::*;
module t(input [3:0] a, output o);
  wire t_t x = a;
  assign o = x[0];
endmodule
