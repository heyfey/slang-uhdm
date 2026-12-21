package p;
  typedef enum {
    S0,
    S1
  } st_e;
  typedef st_e st2_e;
  st2_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
