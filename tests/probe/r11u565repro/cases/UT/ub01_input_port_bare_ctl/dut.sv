// bare control of ut01_input_port
typedef logic [5:0] word_t;
module dut(input word_t a, output logic [5:0] z);
  assign z = a;
endmodule
