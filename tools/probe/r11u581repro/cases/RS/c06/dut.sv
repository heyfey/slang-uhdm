package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
module top(input logic [15:0] a, output logic [15:0] b);
  wire word_t [1:0] x;
  assign x = a;
  assign b = x;
endmodule
