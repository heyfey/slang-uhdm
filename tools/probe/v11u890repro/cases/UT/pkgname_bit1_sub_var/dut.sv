package p;
typedef logic w_t;
endpackage
import p::w_t;
module sub(input i, output var w_t y);
  always_comb y = w_t'(i);
endmodule
module top(input a, output [3:0] b);
  sub u(.i(a), .y(b));
endmodule
