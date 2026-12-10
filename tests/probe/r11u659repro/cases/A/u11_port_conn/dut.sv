package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module sub (input logic [19:0] i, output logic o);
  assign o = i[0];
endmodule
module top (input logic [19:0] a, output logic y);
  import p::*;
  sub s(.i(U), .o(y));
endmodule
