package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
module sub(x, y);
  input p::w_t x;
  output y;
  assign y = x[0];
endmodule
module top(input [3:0] a, output b);
  sub u(a, b);
endmodule
