package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = 40'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  localparam V = U;
  assign y = a == V;
endmodule
