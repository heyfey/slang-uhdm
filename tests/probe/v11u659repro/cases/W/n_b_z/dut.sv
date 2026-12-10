package p;
  localparam W = 8;
  localparam U = (W)'('b1z0z_1z0z);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd0;
endmodule
