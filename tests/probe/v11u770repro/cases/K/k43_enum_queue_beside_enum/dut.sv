package p;
  typedef enum {
    S0,
    S1
  } st_e;
  typedef enum {B0, B1} byte_t;
  byte_t mem[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
