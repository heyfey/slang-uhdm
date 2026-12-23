package p;
  localparam W = 8;
  localparam U = 8'('h18);
endpackage
package q;
  import p::*;
  localparam V = U;
endpackage
module top (input logic [7:0] a, output logic y);
  import q::*;
  assign y = a == V;
endmodule
