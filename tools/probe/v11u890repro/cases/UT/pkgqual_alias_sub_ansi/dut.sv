package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
module sub(input p::w_t x, output y);
  assign y = x[0];
endmodule
module top(input p::w_t a, output b);
  sub u(.x(a), .y(b));
endmodule
