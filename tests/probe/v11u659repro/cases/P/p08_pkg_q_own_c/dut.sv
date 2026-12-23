package p;
  localparam W = 8;
endpackage
package q;
  import p::*;
  localparam U = 8'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import q::*;
  assign y = a == U;
endmodule
