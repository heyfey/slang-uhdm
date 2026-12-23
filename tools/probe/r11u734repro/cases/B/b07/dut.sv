package p;
  parameter int W = 32;
  typedef logic [W-1:0][$clog2(W)-1:0] t;
  parameter t D = '0;
endpackage
module top import p::*; #(
    parameter t P = D
) (output logic [159:0] o);
  assign o = P;
endmodule
