package p;
  parameter int unsigned W = 32;
  typedef logic [W-1:0] t;
endpackage
module top import p::*; (input logic [31:0] i, output logic [31:0] o);
  t v;
  assign v = i;
  assign o = v;
endmodule
