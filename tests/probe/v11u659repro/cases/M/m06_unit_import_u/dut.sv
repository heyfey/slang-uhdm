package p;
  localparam W = 8;
  localparam U = 8'('h18);
endpackage
import p::*;
module top (input logic [7:0] a, output logic y);
  assign y = a == U;
endmodule
