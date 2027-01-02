module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t a; } i_t;
  typedef struct packed { i_t f; } s_t;
  wire s_t x = 1'b1;
endmodule
