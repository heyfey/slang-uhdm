package p;
  localparam W = 20;
  localparam [W-1:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
