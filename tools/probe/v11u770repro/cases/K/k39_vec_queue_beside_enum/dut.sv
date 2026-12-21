package p;
  typedef enum {
    S0,
    S1
  } st_e;
  typedef logic [7:0] byte_t;
  byte_t mem[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
