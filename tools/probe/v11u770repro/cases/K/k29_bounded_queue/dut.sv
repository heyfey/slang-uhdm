package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$:7];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
