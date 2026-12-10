package p;
  localparam W = 8;
  localparam U = 8'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  localparam Q = 1;
  assign y = a == 8'd24;
endmodule
