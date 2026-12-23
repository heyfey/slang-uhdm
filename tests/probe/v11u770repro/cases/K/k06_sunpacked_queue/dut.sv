package p;
  typedef struct {
    int a;
    int b;
  } st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
