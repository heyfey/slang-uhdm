package p;
  typedef logic [8-1:0] T;
endpackage
module top;
  import p::*;
  wire T a;
  wire T b;
  assign a = 1;
  assign b = 2;
endmodule
