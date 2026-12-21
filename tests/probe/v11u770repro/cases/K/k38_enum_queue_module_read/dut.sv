package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  initial m[0] = S0;
endmodule
