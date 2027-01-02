module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  parameter P = 1;
  s_t x = P;
endmodule
