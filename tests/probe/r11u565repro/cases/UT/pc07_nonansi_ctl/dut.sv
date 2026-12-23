// package control of ut07_nonansi
package p; typedef logic [5:0] word_t; endpackage
module dut(a, z);
  input logic [5:0] a;
  output p::word_t z;
  assign z = a;
endmodule
