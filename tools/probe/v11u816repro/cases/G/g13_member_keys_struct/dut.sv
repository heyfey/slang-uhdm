package p;
  typedef struct packed { logic [1:0] a; logic t; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1};
endpackage
module top(output logic [5:0] o);
  import p::*;
  typedef struct packed { st_t x; st_t y; } w_t;
  w_t w;
  initial w = '{x: D, default: D};
endmodule
