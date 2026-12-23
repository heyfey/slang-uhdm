module dut;
  typedef union packed {bit [7:0] lo; bit [7:0] hi;} word_u;
  word_u mem [4];
endmodule
