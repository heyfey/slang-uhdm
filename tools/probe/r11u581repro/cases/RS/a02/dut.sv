package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
parameter int K = 2;
typedef logic [p::W-K:0] word_t;
module top(input word_t a, output word_t b);
  assign b = a;
endmodule
