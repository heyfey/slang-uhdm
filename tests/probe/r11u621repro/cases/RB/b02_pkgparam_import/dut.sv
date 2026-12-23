package p;
  parameter int unsigned W = 33;
endpackage
module top import p::*; (input logic [W:0] x);
endmodule
