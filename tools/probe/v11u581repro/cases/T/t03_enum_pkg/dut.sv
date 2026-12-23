package p;
  parameter int W = 8;
endpackage
typedef enum logic [p::W-1:0] {E0, E1} word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  wire word_t w;
  assign w = word_t'(a);
  assign b = w;
endmodule
