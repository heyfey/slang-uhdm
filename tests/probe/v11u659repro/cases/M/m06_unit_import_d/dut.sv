package p;
  localparam W = 8;
  localparam U = 20'h0_8000;
endpackage
import p::*;
module top (input logic [19:0] a, output logic y);
  assign y = a == U;
endmodule
