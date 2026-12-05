package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(a, b);
  input word_t a;
  output word_t b;
  assign b = a;
endmodule
