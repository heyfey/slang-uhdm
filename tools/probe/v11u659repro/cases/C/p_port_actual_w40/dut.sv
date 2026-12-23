package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = 40'(24);
endpackage
module sub (input logic [7:0] i, output logic o);
  assign o = i[0];
endmodule
module top (input logic [7:0] a, output logic y);
  import p::*;
  sub s (.i(U[7:0]), .o(y));
endmodule
