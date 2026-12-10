package p;
  localparam W = 8;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top import p::*; (input logic [19:0] a, output logic y);
  assign y = a == U;
endmodule
