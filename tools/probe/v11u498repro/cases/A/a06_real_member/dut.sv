package rp;
  typedef struct { real gain; int unsigned k; } rs_t;
  localparam rs_t RG = '{gain: 1.5, k: 3};
endpackage
module top;
  real r;
  assign r = rp::RG.gain;
endmodule
