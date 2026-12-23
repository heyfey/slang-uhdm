package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  localparam word_t P = 3;
  assign b = a ^ P;
endmodule
