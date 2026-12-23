package p;
  localparam W = 20;
  localparam M = W'('h0_a??);
endpackage
module top;
  import p::*;
endmodule
