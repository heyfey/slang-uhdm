// bare control of ut08_func_arg
typedef logic [5:0] word_t;
module dut(input logic [5:0] a, output logic [5:0] z);
  function automatic logic [5:0] g(word_t x);
    return ~x;
  endfunction
  assign z = g(a);
endmodule
