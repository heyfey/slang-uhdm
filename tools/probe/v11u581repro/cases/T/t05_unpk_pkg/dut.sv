package p;
  parameter int W = 8;
endpackage
typedef logic [7:0] word_t [p::W-1:0];
module dut(input logic [7:0] a, output logic [7:0] b);
  word_t m;
  assign b = m[0] ^ a;
endmodule
