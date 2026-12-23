package p;
  localparam W = 20;
  localparam M = W'('o00??);
endpackage
module top;
  import p::*;
endmodule
