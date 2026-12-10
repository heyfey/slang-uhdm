module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  wire word_u mem [4];
endmodule
