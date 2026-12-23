package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
endpackage
module top (input logic [31:0] i, output logic [31:0] o);
  p::t v;
  assign v = i;
  assign o = v;
endmodule
