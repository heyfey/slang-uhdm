module dut;
  typedef union packed {logic [15:0] w; logic [15:0] v;} word_u;
  word_u mem [4];
endmodule
