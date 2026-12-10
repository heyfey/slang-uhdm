package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = $bits(logic [7:0])'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd24;
endmodule
