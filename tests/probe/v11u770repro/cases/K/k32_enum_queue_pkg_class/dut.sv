package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
  class base;
  endclass
endpackage
module top;
  import p::*;
  base b = new;
endmodule
