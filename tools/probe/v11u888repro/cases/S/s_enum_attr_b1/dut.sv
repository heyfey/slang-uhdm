module t;
  typedef enum logic {A, B} e_t;
  typedef struct packed { e_t f; } s_t;
  (* keep *) s_t x = 1'b1;
endmodule
