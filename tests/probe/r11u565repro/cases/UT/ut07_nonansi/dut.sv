// a $unit:: type on a non-ANSI output
typedef logic [5:0] word_t;
module dut(a, z);
  input logic [5:0] a;
  output $unit::word_t z;
  assign z = a;
endmodule
