module t;
  typedef enum logic [1:0] {A, B} e_t;
  typedef struct packed { e_t f; logic [1:0] g; } s_t;
  var s_t x = 1'b1;
endmodule
