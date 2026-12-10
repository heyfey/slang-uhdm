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
  logic [7:0] x, y;
  logic p, q;
  assign x = K;
  assign y = R;
  assign p = a inside {U, X};
  wire t = a inside {V};
  always_comb q = a inside {pk::U};
  assign o = x[0] ^ y[1] ^ p ^ t ^ q;
endmodule
