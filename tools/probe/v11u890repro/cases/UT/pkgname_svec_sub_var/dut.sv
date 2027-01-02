package p;
typedef logic signed [3:0] w_t;
endpackage
import p::w_t;
module sub(input i, output var w_t y);
  always_comb y = {4{i}};
endmodule
module top(input a, output [3:0] b);
  sub u(.i(a), .y(b));
endmodule
