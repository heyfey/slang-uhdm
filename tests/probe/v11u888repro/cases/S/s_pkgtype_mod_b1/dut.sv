package pk;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
endpackage
module t;
  pk::s_t x = 1'b1;
endmodule
