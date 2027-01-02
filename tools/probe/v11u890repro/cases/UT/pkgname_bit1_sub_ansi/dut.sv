package p;
typedef logic w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x;
endmodule
module top(input w_t a, output b);
  sub u(.x(a), .y(b));
endmodule
