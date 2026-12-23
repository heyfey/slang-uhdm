package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
endpackage
module leaf;
  import p::*;
  st_e s;
endmodule
module top;
  leaf u1();
  leaf u2();
endmodule
