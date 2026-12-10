module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  typedef word_u alt_u;
  alt_u mem [4];
endmodule
