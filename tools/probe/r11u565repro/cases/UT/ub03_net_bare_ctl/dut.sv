// bare control of ut03_net
typedef logic [5:0] word_t;
module dut(input logic [5:0] a, output logic [5:0] z);
  wire word_t w = a;
  assign z = w;
endmodule
