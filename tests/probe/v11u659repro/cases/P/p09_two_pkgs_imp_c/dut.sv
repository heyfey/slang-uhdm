package p;
  localparam W = 8;
  localparam U = 8'(24);
endpackage
package q;
  import p::*;
  localparam V = 3;
endpackage
package r;
  import p::*;
  localparam X = 4;
endpackage
module top (input logic [7:0] a, output logic y);
  import q::*;
  import r::*;
  import p::*;
  assign y = a == U;
endmodule
