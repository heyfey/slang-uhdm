package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
module sub(input i, output var p::w_t y);
  always_comb y = {4{i}};
endmodule
module top(input a, output [3:0] b);
  sub u(.i(a), .y(b));
endmodule
