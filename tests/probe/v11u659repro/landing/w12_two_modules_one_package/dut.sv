package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
module m1(input logic [7:0] a, output logic o);
  import pk::*;
  assign o = a inside {U};
endmodule
module m2(input logic [7:0] a, output logic o);
  assign o = a inside {pk::X};
endmodule
module top(input logic [7:0] a, output logic p, output logic q);
  m1 u1 (.a(a), .o(p));
  m2 u2 (.a(a), .o(q));
endmodule
