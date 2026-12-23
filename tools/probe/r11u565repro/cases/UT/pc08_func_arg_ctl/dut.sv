// package control of ut08_func_arg
package p; typedef logic [5:0] word_t; endpackage
module dut(input logic [5:0] a, output logic [5:0] z);
  function automatic logic [5:0] g(p::word_t x);
    return ~x;
  endfunction
  assign z = g(a);
endmodule
