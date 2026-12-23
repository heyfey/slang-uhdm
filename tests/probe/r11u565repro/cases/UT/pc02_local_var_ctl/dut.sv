// package control of ut02_local_var
package p; typedef logic [5:0] word_t; endpackage
module dut(input logic [5:0] a, output logic [5:0] z);
  p::word_t v;
  assign v = a;
  assign z = v;
endmodule
