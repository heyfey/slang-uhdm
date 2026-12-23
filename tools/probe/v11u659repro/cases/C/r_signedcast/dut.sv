package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = signed'(8'd24);
endpackage
module top #(parameter Q = 1) (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
