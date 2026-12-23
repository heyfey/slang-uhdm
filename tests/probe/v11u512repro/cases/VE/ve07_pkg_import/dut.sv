package p;
  typedef enum {N[1:3] = 7, M} n_t;
endpackage
module top();
  import p::*;
  n_t a = N2;
  n_t b = M;
endmodule
