package p;
  typedef logic [8-1:0] T;
endpackage
module m;
  import p::*;
  T a;
  T b;
  assign a = 1;
  assign b = 2;
endmodule
module top;
  m u1();
  m u2();
  m u3();
endmodule
