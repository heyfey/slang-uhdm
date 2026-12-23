package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
  } s_t;
  typedef enum {E0, E1} e_t;
  localparam s_t C0 = '{a: 1, b: 2};
  localparam s_t O1 = '{a: 3, default: "inv"};
  localparam s_t C1 = '{a: (O1.a == "inv") ? C0.a : O1.a, b: (O1.b == "inv") ? C0.b : O1.b};
  parameter s_t [1:0] ALL = {C1, C0};
endpackage
module top
  import p::*;
#(parameter e_t S = E1
  , localparam s_t L = ALL[S]
  , localparam F = L.a
  , localparam int unsigned B = L.a[0] ? L.b : 7
  )
  ();
endmodule
