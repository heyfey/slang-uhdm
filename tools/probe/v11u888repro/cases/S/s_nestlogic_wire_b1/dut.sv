module t;
  typedef struct packed { logic a; } i_t;
  typedef struct packed { i_t f; } s_t;
  wire s_t x = 1'b1;
endmodule
