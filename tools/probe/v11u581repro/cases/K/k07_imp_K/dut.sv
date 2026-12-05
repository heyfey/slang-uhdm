package p;
  parameter int W = 8;
endpackage
import p::*;
parameter int K = W;
typedef logic [K-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  wire word_t w;
  assign w = a;
  assign b = w;
endmodule
