module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  typedef word_u [1:0] pair_t;
  pair_t mem [4];
endmodule
