package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = 32'hac533bf4;
endpackage
module top #(
    parameter p::t P = p::D
) (output logic [31:0] o);
  assign o = P;
endmodule
