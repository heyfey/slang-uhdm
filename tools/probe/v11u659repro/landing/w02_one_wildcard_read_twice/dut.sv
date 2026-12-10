package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
module top(input logic [7:0] a, output logic o);
  import pk::*;
  logic p, q;
  assign p = a inside {U};
  assign q = (a ^ 8'h0f) inside {U};
  assign o = p & q;
endmodule
