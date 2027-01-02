package p;
typedef struct packed { logic [1:0] f; logic g; } w_t;
endpackage
import p::w_t;
module leaf(input w_t x, output y);
  assign y = x;
endmodule
module mid(input w_t x, output y);
  leaf l(.x(x), .y(y));
endmodule
module top(input [3:0] a, output b);
  mid m(.x(a), .y(b));
endmodule
