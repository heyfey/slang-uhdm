package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
  localparam V = U;
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == V;
endmodule
