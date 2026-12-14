package p;
  parameter int W = 32;
  typedef logic [W:0] t;
  parameter t D = 33'h0ac533bf4;
endpackage
module top import p::*; #(
    parameter t P = D
) (output logic [32:0] o);
  assign o = P;
endmodule
