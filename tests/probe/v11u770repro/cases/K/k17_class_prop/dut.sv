package p;
  typedef enum {
    S0,
    S1
  } st_e;
  class c;
    st_e m[$];
  endclass
endpackage
module top;
  import p::*;
  st_e s;
endmodule
