package p;
  localparam [7:0] U = 8'b1x0z_?101;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
