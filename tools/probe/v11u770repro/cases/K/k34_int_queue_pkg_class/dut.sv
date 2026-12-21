package p;
  typedef int unsigned st_e;
  st_e m[$];
  class base;
  endclass
endpackage
module top;
  import p::*;
  base b = new;
endmodule
