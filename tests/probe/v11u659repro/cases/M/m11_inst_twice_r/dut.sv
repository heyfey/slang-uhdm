package p;
  localparam W = 8;
  localparam [19:0] U = 20'h0_8000;
endpackage
module sub (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
module top (input logic [19:0] a, output logic [1:0] y);
  sub s0 (.a(a), .y(y[0]));
  sub s1 (.a(a), .y(y[1]));
endmodule
