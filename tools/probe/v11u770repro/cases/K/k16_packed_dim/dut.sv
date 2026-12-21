package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e [1:0] m;
endpackage
module top;
  import p::*;
  st_e s;
endmodule
