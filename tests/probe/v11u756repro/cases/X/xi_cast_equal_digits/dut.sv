package p;
  localparam W = 12;
  localparam M = W'('h0??);
endpackage
module top;
  import p::*;
endmodule
