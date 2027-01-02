module t;
  parameter P = 1;
  typedef struct packed { bit [3:0] f; } s_t;
  s_t x = 1'b1;
endmodule
