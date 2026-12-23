package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [1:0][p::W-1:0] word_t;
module top(input word_t a, output word_t b);
  assign b = a;
endmodule
