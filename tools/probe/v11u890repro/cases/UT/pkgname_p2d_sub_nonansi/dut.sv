package p;
typedef logic [1:0][3:0] w_t;
endpackage
import p::w_t;
module sub(x, y);
  input w_t x;
  output y;
  assign y = x[0];
endmodule
module top(input [3:0] a, output b);
  sub u(a, b);
endmodule
