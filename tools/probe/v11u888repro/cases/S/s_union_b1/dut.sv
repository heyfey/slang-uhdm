module t;
  parameter P = 1;
  typedef union packed { logic [1:0] a; bit [1:0] b; } s_t;
  s_t x = 1'b1;
endmodule
