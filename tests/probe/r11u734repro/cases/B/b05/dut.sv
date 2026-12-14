package p;
  parameter int W = 32;
  typedef logic [31-1:0] t;
  parameter t D = 31'h2c533bf4;
endpackage
module top import p::*; #(
    parameter t P = D
) (output logic [30:0] o);
  assign o = P;
endmodule
