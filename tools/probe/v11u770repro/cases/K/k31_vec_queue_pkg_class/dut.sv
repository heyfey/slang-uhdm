package p;
  typedef logic [7:0] st_e;
  st_e m[$];
  class base;
  endclass
endpackage
module top;
  import p::*;
  base b = new;
endmodule
