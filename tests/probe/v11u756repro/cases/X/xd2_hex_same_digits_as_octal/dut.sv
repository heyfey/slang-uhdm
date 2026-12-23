package p;
  localparam W = 20;
  localparam M = W'('h00??);
endpackage
module top;
  import p::*;
endmodule
