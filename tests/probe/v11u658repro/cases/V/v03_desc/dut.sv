module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  word_u mem [3:0];
endmodule
