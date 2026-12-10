package p;
  localparam W = 8;
  localparam U = 8'(24);
endpackage
module top #(parameter Q = 1) (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd24;
endmodule
