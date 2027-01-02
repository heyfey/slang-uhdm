module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  s_t x = 1'b1;
  initial $display(x.f);
endmodule
