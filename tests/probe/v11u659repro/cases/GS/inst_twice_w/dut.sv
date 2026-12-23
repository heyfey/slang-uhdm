package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module sub (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U};
endmodule
module top (input logic [7:0] a, output logic [1:0] z);
  sub s0 (.a(a), .y(z[0]));
  sub s1 (.a(a), .y(z[1]));
endmodule
