// bare control of ut07_nonansi
typedef logic [5:0] word_t;
module dut(a, z);
  input logic [5:0] a;
  output word_t z;
  assign z = a;
endmodule
