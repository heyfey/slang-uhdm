package p;
typedef logic signed [3:0] w_t;
endpackage
module sub(input p::w_t x, output y);
  assign y = x[0];
endmodule
module top(input [3:0] a, output b, c);
  sub u1(.x(a), .y(b));
  sub u2(.x(a), .y(c));
endmodule
