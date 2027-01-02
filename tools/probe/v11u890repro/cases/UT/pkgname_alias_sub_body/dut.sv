package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
import p::w_t;
module sub(input [3:0] x, output y);
  w_t n;
  assign n = x;
  assign y = n[0];
endmodule
module top(input [3:0] a, output b);
  sub u(.x(a), .y(b));
endmodule
