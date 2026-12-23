package p;
  localparam U = 'h8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
