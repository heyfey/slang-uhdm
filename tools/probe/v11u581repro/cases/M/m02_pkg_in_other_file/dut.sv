typedef logic [p::W-1:0] word_t;
module dut(input word_t a, output word_t b);
  wire word_t w;
  assign w = a;
  assign b = w;
endmodule
