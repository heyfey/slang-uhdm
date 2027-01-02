module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { logic f; } s_t;
  s_t x = '{1'b1};
endmodule
