package p;
  localparam W = 8;
  localparam U = 20'h0_8???;
endpackage
package q;
  import p::*;
  localparam V = 1;
endpackage
module top (input logic [19:0] a, output logic y);
  import q::*;
  import p::*;
  assign y = a == U;
endmodule
