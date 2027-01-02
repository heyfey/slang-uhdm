module t;
  parameter P = 1;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t a; } i_t;
  typedef struct packed { i_t f; } s_t;
  s_t x = 1'b1;
endmodule
