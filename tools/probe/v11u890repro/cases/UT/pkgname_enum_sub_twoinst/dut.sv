package p;
typedef enum logic [1:0] {A0, A1} w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x;
endmodule
module top(input [3:0] a, output b, c);
  sub u1(.x(a), .y(b));
  sub u2(.x(a), .y(c));
endmodule
