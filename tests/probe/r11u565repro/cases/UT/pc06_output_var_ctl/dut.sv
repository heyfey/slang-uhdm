// package control of ut06_output_var
package p; typedef logic [5:0] word_t; endpackage
module dut(input logic [5:0] a, output var p::word_t z);
  assign z = a;
endmodule
