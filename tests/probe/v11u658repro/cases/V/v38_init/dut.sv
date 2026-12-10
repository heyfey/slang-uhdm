module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  word_u mem [2] = '{default: '0};
endmodule
