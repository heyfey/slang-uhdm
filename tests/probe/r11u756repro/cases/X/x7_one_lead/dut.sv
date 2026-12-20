package p;
  localparam W = 20;
  localparam M = W'('h0_1??);
endpackage
module top;
  import p::*;
endmodule
