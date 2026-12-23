package p;
  typedef logic [8-1:0] T;
endpackage
module top;
  import p::*;
  if (1) begin : g
    T a;
    T b;
    assign a = 1;
    assign b = 'hf;
  end
endmodule
