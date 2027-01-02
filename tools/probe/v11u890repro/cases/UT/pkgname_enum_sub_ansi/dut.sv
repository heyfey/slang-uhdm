package p;
typedef enum logic [1:0] {A0, A1} w_t;
endpackage
import p::w_t;
module sub(input w_t x, output y);
  assign y = x;
endmodule
module top(input w_t a, output b);
  sub u(.x(a), .y(b));
endmodule
