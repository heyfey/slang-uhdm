package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = 32'hac533bf4;
endpackage
module top import p::t, p::D; #(
    parameter t P = D
) (output logic [31:0] o);
  assign o = P;
endmodule
