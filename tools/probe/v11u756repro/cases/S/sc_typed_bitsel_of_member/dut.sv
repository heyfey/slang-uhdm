package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
  } s_t;
  typedef enum {E0, E1} e_t;
  localparam s_t C0 = '{a: 1, b: 2};
  localparam s_t C1 = '{a: 3, b: 4};
  parameter s_t [1:0] ALL = {C1, C0};
endpackage
module top
  import p::*;
#(parameter e_t S = E0
  , localparam s_t L = ALL[S]
  , localparam F = L.a
  , localparam int unsigned B = L.a[0] ? L.b : 7
  )
  ();
endmodule
