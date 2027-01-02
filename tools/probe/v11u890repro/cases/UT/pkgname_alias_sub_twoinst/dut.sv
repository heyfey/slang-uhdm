package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x[0];
endmodule
module top(input [3:0] a, output b, c);
  sub u1(.x(a), .y(b));
  sub u2(.x(a), .y(c));
endmodule
