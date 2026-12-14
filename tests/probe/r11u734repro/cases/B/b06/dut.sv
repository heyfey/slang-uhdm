package p;
  parameter int W = 32;
  typedef logic [$clog2(W)-1:0] t;
  parameter t D = 5'h3;
endpackage
module top import p::*; #(
    parameter t P = D
) (output logic [4:0] o);
  assign o = P;
endmodule
