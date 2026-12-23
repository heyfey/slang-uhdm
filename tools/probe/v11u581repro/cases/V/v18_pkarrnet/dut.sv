package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  wire word_t [1:0] w;
  assign w[0] = a;
  assign w[1] = a;
  assign b = w[0];
endmodule
