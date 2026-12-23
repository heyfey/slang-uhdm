package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(a, b);
  input logic [7:0] a;
  output b;
  wire word_t b;
  assign b = a;
endmodule
