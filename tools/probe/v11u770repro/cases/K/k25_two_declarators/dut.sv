package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e a[2], b;
endpackage
module top;
  import p::*;
  st_e s;
endmodule
