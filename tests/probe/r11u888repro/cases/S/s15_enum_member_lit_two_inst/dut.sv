typedef enum logic {A, B} e_t;
typedef struct packed { e_t f; logic [2:0] g; } s_t;
module c;
  s_t x = 4'h9;
endmodule
module t;
  c a();
  c b();
endmodule
