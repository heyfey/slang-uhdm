package p;
typedef struct packed { logic [1:0] f; logic g; } w_t;
endpackage
import p::w_t;
module sub(input [3:0] x, output y);
  w_t n;
  assign n = x;
  assign y = 1'b0;
endmodule
module top(input [3:0] a, output b);
  sub u(.x(a), .y(b));
endmodule
