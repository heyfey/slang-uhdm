package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef bit [0:p::W-1] word_t;
module top(input word_t a, output word_t b);
  assign b = a;
endmodule
