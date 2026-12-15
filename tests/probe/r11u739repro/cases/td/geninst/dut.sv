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
  for (genvar i = 0; i < 2; i++) begin : g
    m u();
  end
endmodule
