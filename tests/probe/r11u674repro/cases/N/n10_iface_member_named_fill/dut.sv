typedef struct packed { logic [3:0] a; logic b; logic [7:0] c; } s_t;
interface I;
  s_t h;
endinterface
module top (input logic [3:0] x, output s_t y);
  I i ();
  always_comb i.h = '{a: x, b: '0, c: '0};
  assign y = i.h;
endmodule
