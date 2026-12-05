package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
typedef word_t w2_t;
module top(input w2_t a, output w2_t b);
  assign b = a;
endmodule
