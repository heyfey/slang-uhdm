package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
package q;
  import p::*;
  localparam [19:0] V = U + 1;
endpackage
module top (input logic [19:0] a, output logic y);
  import q::*;
  assign y = a == V;
endmodule
