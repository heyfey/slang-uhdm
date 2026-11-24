package p;
  localparam [19:0] FREEZE = 20'h0_0008;
endpackage
module top import p::*; (input logic [19:0] a, output logic y);
  assign y = (a == FREEZE);
endmodule
