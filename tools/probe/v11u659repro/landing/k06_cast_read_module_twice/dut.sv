package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
module ch(output logic [7:0] x);
  import pk::*;
  assign x = K;
endmodule
module top(output logic [7:0] p, output logic [7:0] q);
  ch c1 (.x(p));
  ch c2 (.x(q));
endmodule
