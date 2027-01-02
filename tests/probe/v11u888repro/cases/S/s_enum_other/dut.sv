module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  s_t y = 1'b0;
  s_t x = y;
endmodule
