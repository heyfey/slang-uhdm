// package control of ut01_input_port
package p; typedef logic [5:0] word_t; endpackage
module dut(input p::word_t a, output logic [5:0] z);
  assign z = a;
endmodule
