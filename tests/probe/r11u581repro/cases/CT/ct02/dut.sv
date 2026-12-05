parameter int W = 8;
typedef logic [W-1:0] word_t;
module top(input word_t a, output word_t b);
  assign b = a;
endmodule
