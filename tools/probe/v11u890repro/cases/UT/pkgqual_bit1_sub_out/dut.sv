package p;
typedef logic w_t;
endpackage
module sub(input i, output p::w_t y);
  assign y = p::w_t'(i);
endmodule
module top(input a, output [3:0] b);
  sub u(.i(a), .y(b));
endmodule
