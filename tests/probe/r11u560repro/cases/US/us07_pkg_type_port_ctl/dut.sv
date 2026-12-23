// control of us02: a package-qualified type on an output port
package p; typedef logic [5:0] word_t; endpackage
module dut(input p::word_t a, output p::word_t z);
  assign z = a;
endmodule
