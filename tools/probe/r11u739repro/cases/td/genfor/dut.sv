package p;
  typedef logic [8-1:0] T;
endpackage
module top;
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    T a;
    T b;
    assign a = i;
    assign b = 4'hf;
  end
endmodule
