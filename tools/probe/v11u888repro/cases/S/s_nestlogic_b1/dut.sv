module t;
  parameter P = 1;
  typedef struct packed { logic a; } i_t;
  typedef struct packed { i_t f; } s_t;
  s_t x = 1'b1;
endmodule
