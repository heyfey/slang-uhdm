package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
module sub(input word_t a, output word_t b);
  assign b = a;
endmodule
module top(input word_t a, output word_t b);
  sub u0(.a(a), .b(b));
endmodule
