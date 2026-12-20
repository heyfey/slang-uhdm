package p;
  localparam W = 20;
  localparam M = W'('h0_0???);
endpackage
module top (input logic [19:0] i, output logic y);
  import p::*;
  assign y = (i ==? M);
endmodule
