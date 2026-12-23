package p;
  parameter int W = 8;
endpackage
typedef struct packed { logic [p::W-1:0] x; } word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  wire word_t w;
  assign w = a;
  assign b = w;
endmodule
