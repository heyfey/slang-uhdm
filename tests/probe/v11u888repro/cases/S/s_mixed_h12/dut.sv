module t;
  parameter P = 1;
  typedef enum logic {A, B} e_t;
  typedef struct packed { logic g; e_t f; } s_t;
  s_t x = 8'h12;
endmodule
