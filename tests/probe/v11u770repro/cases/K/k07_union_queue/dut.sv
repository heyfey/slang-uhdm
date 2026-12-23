package p;
  typedef union packed {
    logic [1:0] a;
    logic [1:0] b;
  } st_e;
  st_e m[$];
endpackage
module top;
  import p::*;
  st_e s;
endmodule
