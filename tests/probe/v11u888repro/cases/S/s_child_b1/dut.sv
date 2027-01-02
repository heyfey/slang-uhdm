module c;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  s_t x = 1'b1;
endmodule
module t;
  c u1();
  c u2();
endmodule
