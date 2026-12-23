package p;
  parameter int W = 32;
endpackage
module top import p::*; (output logic [31:0] o);
  typedef logic [W-1:0] t;
  parameter t P = 32'hac533bf4;
  assign o = P;
endmodule
