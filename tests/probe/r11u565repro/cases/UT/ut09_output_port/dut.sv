// a $unit:: type on an output port (pass 560 US/us02)
typedef logic [5:0] word_t;
module dut(input word_t a, output $unit::word_t z);
  assign z = a;
endmodule
