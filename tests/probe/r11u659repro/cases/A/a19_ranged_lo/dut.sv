package p;
  localparam [0:19] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
