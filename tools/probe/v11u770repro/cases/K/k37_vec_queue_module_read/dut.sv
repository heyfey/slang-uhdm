package p;
  typedef logic [7:0] st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  initial m[0] = 0;
endmodule
