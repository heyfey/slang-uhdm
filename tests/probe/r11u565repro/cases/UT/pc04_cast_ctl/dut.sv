// package control of ut04_cast
package p; typedef logic [5:0] word_t; endpackage
module dut(input logic [7:0] a, output logic [5:0] z);
  assign z = p::word_t'(a);
endmodule
