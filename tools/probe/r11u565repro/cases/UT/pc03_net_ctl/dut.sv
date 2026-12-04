// package control of ut03_net
package p; typedef logic [5:0] word_t; endpackage
module dut(input logic [5:0] a, output logic [5:0] z);
  wire p::word_t w = a;
  assign z = w;
endmodule
