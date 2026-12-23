package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
module sub (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U, K};
endmodule
module top (input logic [7:0] a, output logic y, output logic z);
  sub u0 (.a(a), .y(y));
  sub u1 (.a(a), .y(z));
endmodule
