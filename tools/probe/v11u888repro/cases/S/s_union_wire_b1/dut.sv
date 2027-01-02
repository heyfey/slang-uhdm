module t;
  typedef union packed { logic [1:0] a; bit [1:0] b; } s_t;
  wire s_t x = 1'b1;
endmodule
