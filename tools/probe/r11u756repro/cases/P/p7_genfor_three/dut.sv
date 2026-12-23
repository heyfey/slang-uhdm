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
module m
  import p::*;
#(parameter e_t S = E0
  , localparam s_t L = ALL[S]
  , localparam A = L.a
  )
  ();
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m #(.S(p::e_t'(i % 2))) u ();
  end
endmodule
