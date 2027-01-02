package p;
typedef enum logic [1:0] {A0, A1} w_t;
endpackage
module sub(input [3:0] x, output y);
  p::w_t n;
  assign n = x;
  assign y = 1'b0;
endmodule
module top(input [3:0] a, output b);
  sub u(.x(a), .y(b));
endmodule
