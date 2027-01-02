package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { e_t f; logic g; } s_t;
endpackage
module t;
  p::s_t x = 3'b101;
endmodule
