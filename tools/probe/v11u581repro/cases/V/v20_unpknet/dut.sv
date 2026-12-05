package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  wire word_t m [2];
  assign m[0] = a;
  assign m[1] = a;
  assign b = m[1];
endmodule
