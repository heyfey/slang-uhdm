package p;
  typedef struct packed {
    logic a;
    logic b;
  } st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
