package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[2] = '{S0, S1};
endpackage
module top;
  import p::*;
  st_e s;
endmodule
