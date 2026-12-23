package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
package pq;
  import pk::*;
  localparam K2 = K;
  localparam U2 = U;
endpackage
module top(input logic [7:0] a, output logic o);
  import pq::*;
  logic [7:0] x;
  assign x = K2;
  assign o = x[0] ^ (a inside {U2});
endmodule
