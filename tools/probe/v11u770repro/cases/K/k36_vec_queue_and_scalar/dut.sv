package p;
  typedef logic [7:0] st_e;
  st_e m[$];
  st_e one;
endpackage
module top;
  import p::*;
  initial one = 0;
endmodule
