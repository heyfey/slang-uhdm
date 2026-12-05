package p;
  parameter int W = 8;
endpackage
module top(input logic [p::W-1:0] a, output logic [p::W-1:0] b);
  typedef logic [p::W-1:0] word_t;
  word_t c;
  assign c = a;
  assign b = c;
endmodule
