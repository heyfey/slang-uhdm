package p;
  localparam W = 8;
  localparam U = 8'(24);
  localparam V = U;
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == V;
endmodule
