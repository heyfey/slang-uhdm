module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  word_u mem [4];
  always_comb mem[1].lo = 8'h5;
endmodule
