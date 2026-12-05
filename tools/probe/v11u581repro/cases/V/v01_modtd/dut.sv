package p;
  parameter int W = 8;
endpackage
module dut(input logic [7:0] a, output logic [7:0] b);
  typedef logic [p::W-1:0] word_t;
  wire word_t w;
  assign w = a;
  assign b = w;
endmodule
