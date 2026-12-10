package p;
  localparam [19:0] U = 20'h0_8???;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
