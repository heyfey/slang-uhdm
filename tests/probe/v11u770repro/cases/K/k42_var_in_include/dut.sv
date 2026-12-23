package p;
  typedef enum {
    S0,
    S1
  } st_e;
`include "var.svh"
endpackage
module top;
  import p::*;
  st_e s;
endmodule
