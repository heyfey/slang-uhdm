package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [7:0] word_t [p::W-1:0];
module top(input logic [7:0] a, output logic [7:0] b);
  word_t m;
  assign m[0] = a;
  assign b = m[0];
endmodule
