package p;
  typedef logic signed [3:0] t_t;
endpackage
import p::*;
module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = x[0];
endmodule
