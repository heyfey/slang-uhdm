package p;
  typedef logic [8-1:0] T;
endpackage
module top;
  import p::*;
  T a;
  T b;
  assign a = 1;
  assign b = 2;
endmodule
