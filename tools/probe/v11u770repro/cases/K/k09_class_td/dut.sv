package p;
  class c;
  endclass
  typedef c st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
