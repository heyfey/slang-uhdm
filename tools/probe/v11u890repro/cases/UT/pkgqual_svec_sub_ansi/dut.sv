package p;
typedef logic signed [3:0] w_t;
endpackage
module sub(input p::w_t x, output y);
  assign y = x[0];
endmodule
module top(input p::w_t a, output b);
  sub u(.x(a), .y(b));
endmodule
