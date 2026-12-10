package p;
  localparam [4:0] U = 5'd3;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a[U];
endmodule
