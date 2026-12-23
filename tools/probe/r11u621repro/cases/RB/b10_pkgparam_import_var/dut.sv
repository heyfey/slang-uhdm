package p;
  parameter int unsigned W = 33;
endpackage
module top import p::*; ();
  logic [W:0] v;
endmodule
