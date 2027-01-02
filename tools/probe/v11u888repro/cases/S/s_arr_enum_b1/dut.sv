module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  s_t [1:0] x = 2'b01;
endmodule
