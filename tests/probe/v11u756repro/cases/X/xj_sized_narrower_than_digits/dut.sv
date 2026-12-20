package p;
  localparam W = 20;
  localparam M = W'(8'h0??);
endpackage
module top;
  import p::*;
endmodule
