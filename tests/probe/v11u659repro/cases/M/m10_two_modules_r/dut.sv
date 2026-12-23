package p;
  localparam W = 8;
  localparam [19:0] U = 20'h0_8000;
endpackage
module sub (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
module top (input logic [19:0] a, output logic y, output logic z);
  import p::*;
  assign z = a == U;
  sub s (.a(a), .y(y));
endmodule
