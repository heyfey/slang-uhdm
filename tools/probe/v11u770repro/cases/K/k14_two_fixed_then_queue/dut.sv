package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e n[3];
  st_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
