module dut;
  typedef union packed {logic [7:0] x; logic [7:0] y;} in_u;
  typedef union packed {in_u i; logic [7:0] raw;} word_u;
  word_u mem [4];
endmodule
