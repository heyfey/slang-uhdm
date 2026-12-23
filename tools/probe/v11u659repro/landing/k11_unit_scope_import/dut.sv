package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
import pk::*;
module top(input logic [7:0] a, output logic o);
  logic [7:0] x;
  assign x = K;
  assign o = x[0] ^ (a inside {U});
endmodule
