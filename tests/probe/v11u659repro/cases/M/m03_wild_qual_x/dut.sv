package p;
  localparam W = 8;
  localparam U = 20'h0_8???;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == p::U;
endmodule
