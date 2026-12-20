package p;
  localparam W = 20;
  localparam M = W'('h00_1??);
endpackage
module top;
  import p::*;
endmodule
