module dut;
  typedef union packed signed {logic [7:0] lo; logic [7:0] hi;} word_u;
  word_u mem [4];
endmodule
