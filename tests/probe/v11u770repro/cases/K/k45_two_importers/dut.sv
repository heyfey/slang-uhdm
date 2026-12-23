package p;
  typedef enum {
    S0,
    S1
  } st_e;
  st_e m[$];
endpackage
module a;
  import p::*;
  st_e s;
endmodule
module b;
  import p::*;
  st_e s;
endmodule
module top;
  a u();
  b v();
endmodule
