package p;
  localparam W = 20;
  localparam M = W'(12'h0??);
endpackage
module top;
  import p::*;
endmodule
