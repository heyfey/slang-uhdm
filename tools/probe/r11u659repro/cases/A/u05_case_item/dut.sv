package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  always_comb case (a) U: y = 1; default: y = 0; endcase
endmodule
