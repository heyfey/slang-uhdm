package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
endpackage
module sub (input logic [7:0] a, output logic y, output logic z);
  import p::*;
  assign y = a inside {U};
  assign z = a ==? S;
endmodule
module top (input logic [7:0] a, output logic [1:0] y, output logic [1:0] z);
  sub u0 (.a(a), .y(y[0]), .z(z[0]));
  sub u1 (.a(a), .y(y[1]), .z(z[1]));
endmodule
