module dut;
  typedef struct packed {logic [3:0] a; logic [3:0] b;} pair_s;
  typedef union packed {pair_s p; logic [7:0] raw;} word_u;
  word_u mem [4];
endmodule
